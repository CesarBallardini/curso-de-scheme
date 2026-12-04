#lang racket/base
;;; runner.rkt -- the course's Scheme under Racket 9.0's R5RS, the
;;; counterpart of hoot/runner.scm for `make racket`.
;;;
;;;   racket racket/runner.rkt hoot/prelude.scm
;;;
;;; A long-lived process: one JSON request per line of stdin,
;;;   {"source": "...", "timeoutMs": 5000}
;;; and one JSON reply per line of stdout, with the shape of
;;; src/core/results/evaluation.ts:
;;;   {"status":"ok","forms":[{"values":["3"],"output":""}, ...]}
;;;   {"status":"error","forms":[...],"output":"...","message":"..."}
;;;   {"status":"interrupted","reason":"timeout"}
;;;
;;; Every request runs form by form in a fresh top-level namespace, as
;;; `plt-r5rs file` does and as Hoot's runner does: R5RS, the course library
;;; and `error`.  Top-level values that are #<void> are omitted, as Hoot
;;; omits the unspecified value.  A run that passes its time limit, or 512 MB
;;; of memory (a recursion that never ends), is interrupted as a timeout.

(require racket/port
         racket/runtime-path
         json
         (only-in r5rs)
         ;; plt-r5rs's settings: case-folding reader, no brackets or braces
         ;; as parentheses, pairs written without curly braces.
         (only-in r5rs/init)
         (only-in "shims.rkt"))

(define-runtime-path shims-path "shims.rkt")
(define-namespace-anchor anchor)

(define memory-limit (* 512 1024 1024))

(define runner-namespace (namespace-anchor->empty-namespace anchor))
(parameterize ([current-namespace runner-namespace])
  (namespace-require 'racket/base))

(define (read-all port)
  (parameterize ([read-case-sensitive #f] [read-accept-reader #f] [read-accept-lang #f])
    (let loop ([forms '()])
      (define datum (read port))
      (if (eof-object? datum) (reverse forms) (loop (cons datum forms))))))

;; The course library, unchanged, becomes a module in the r5rs language that
;; provides the names its *exports* list.
(define (load-prelude! path)
  (define forms (call-with-input-file path read-all))
  (define exports
    (for/or ([form (in-list forms)])
      (and (pair? form) (eq? (car form) 'define) (eq? (cadr form) '*exports*)
           (cadr (caddr form)))))
  (unless exports (error 'runner "~a defines no *exports*" path))
  (define shims `(file ,(path->string shims-path)))
  (parameterize ([current-namespace runner-namespace] [read-case-sensitive #f])
    (eval `(module course-prelude r5rs
             (#%require (only ,shims guard exact open-output-string get-output-string mensaje-de-error))
             ,@forms
             (#%provide ,@exports)))
    (namespace-require ''course-prelude)))

(define (fresh-namespace)
  (define namespace (make-base-empty-namespace))
  (namespace-attach-module runner-namespace 'r5rs namespace)
  (namespace-attach-module runner-namespace ''course-prelude namespace)
  (namespace-attach-module runner-namespace shims-path namespace)
  (parameterize ([current-namespace namespace])
    (namespace-require 'r5rs)
    (namespace-require ''course-prelude)
    (namespace-require `(only (file ,(path->string shims-path)) error)))
  namespace)

(define (written value)
  (with-output-to-string (lambda () (write value))))

;; Only "variable no definida" is translated, as the evaluator contract asks;
;; other messages stay in English: `make racket` does not compare them.
(define (error-text e)
  (cond [(exn:fail:contract:variable? e)
         (format "variable no definida: ~a" (exn:fail:contract:variable-id e))]
        [(exn? e) (exn-message e)]
        [else (format "se lanzó un valor que no es un error: ~s" e)]))

(define (evaluate source)
  (define namespace (fresh-namespace))
  (define (reply status forms . more)
    (apply hasheq 'status status 'forms (reverse forms) more))
  (with-handlers ([exn:fail:read?
                   (lambda (e)
                     (reply "error" '() 'output "" 'message (string-append "error de sintaxis: " (exn-message e))))])
    (let loop ([data (read-all (open-input-string source))] [forms '()])
      (cond
        [(null? data) (reply "ok" forms)]
        [else
         (define out (open-output-string))
         (define result
           (with-handlers ([(lambda (_) #t) (lambda (e) (cons 'error (error-text e)))])
             (parameterize ([current-namespace namespace] [current-output-port out])
               (call-with-values
                (lambda () (eval (namespace-syntax-introduce (datum->syntax #f (car data)))))
                (lambda values (cons 'ok values))))))
         (define output (get-output-string out))
         (if (eq? (car result) 'error)
             (reply "error" forms 'output output 'message (cdr result))
             (loop (cdr data)
                   (cons (hasheq 'values (for/list ([v (in-list (cdr result))] #:unless (void? v)) (written v))
                                 'output output)
                         forms)))]))))

(define (evaluate/limited source timeout-ms)
  (define custodian (make-custodian))
  (custodian-limit-memory custodian memory-limit custodian)
  (define done (make-channel))
  (parameterize ([current-custodian custodian])
    (thread
     (lambda ()
       (channel-put done
                    (with-handlers ([(lambda (_) #t)
                                     (lambda (e)
                                       (hasheq 'status "error" 'forms '() 'output ""
                                               'message (format "runner: ~a" (error-text e))))])
                      (evaluate source))))))
  (define result
    (sync/timeout (/ timeout-ms 1000.0) done (make-custodian-box custodian #t)))
  (custodian-shutdown-all custodian)
  (if (hash? result) result (hasheq 'status "interrupted" 'reason "timeout")))

(load-prelude! (vector-ref (current-command-line-arguments) 0))

(let loop ()
  (define line (read-line (current-input-port) 'any))
  (unless (eof-object? line)
    (define request (string->jsexpr line))
    (write-json (evaluate/limited (hash-ref request 'source) (hash-ref request 'timeoutMs 20000)))
    (newline)
    (flush-output)
    (loop)))
