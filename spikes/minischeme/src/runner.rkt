
;;;
;;; JS-callable runner around WebRacket's MiniScheme (legacy top-level mode: no #lang;
;;; includes web-site/src/examples/minischeme/minischeme.rkt; compile with --ffi standard).
;;;
;;; Installs `globalThis.MiniScheme` with these functions (all args/results cross the
;;; FFI as FASL-encoded JS values: strings, booleans, numbers, arrays):
;;;
;;;   reset()          -> true             fresh global environment
;;;   split(src)       -> [ok, forms|msg]  read top-level forms; each form re-written with ~s
;;;   evalForm(text)   -> string           synchronous run-to-completion of one form
;;;   run(src)         -> [string ...]     reset + split + evalForm per form (synchronous)
;;;   start(text)      -> [status, out]    start a cooperative job for one form
;;;   step(n)          -> [status, out]    run at most n CEK transitions
;;;   stop()           -> true             request cooperative stop of current job
;;;
;;; status is one of "ready" "running" "done" "stopped" "error" "idle".

(include "reader.rkt")      ; ms-read, used by the patched minischeme.rkt
(include "minischeme.rkt")

;; split-forms : string -> vector
;;   Read every top-level datum; return #(#t (text ...)) or #(#f message).
(define (split-forms src)
  (define in (open-input-string src))
  (with-handlers ([(lambda (e) #t)
                   (lambda (e)
                     (vector #f (if (exn? e) (exn-message e) "read error")))])
    (let loop ([acc '()])
      (define datum (ms-read in))
      (if (eof-object? datum)
          (vector #t (list->vector (reverse acc)))
          (loop (cons (format "~s" datum) acc))))))

(define (eval-form text)
  (minischeme-process-input text))

(define (run-all src)
  (minischeme-reset-state!)
  (define split (split-forms src))
  (if (vector-ref split 0)
      ;; (for/vector needs `shrink-vector`, missing from the WebRacket runtime)
      (list->vector (map eval-form (vector->list (vector-ref split 1))))
      (vector (string-append "=> read error: " (vector-ref split 1)))))

(define (status+out status out)
  (vector (symbol->string status) out))

(define (start-form text)
  (call-with-values (lambda () (minischeme-start-job! text)) status+out))

(define (step-job n)
  (call-with-values (lambda () (minischeme-job-step! n)) status+out))

(define api (js-object (vector)))
(define (export! name proc)
  (js-set! api name (procedure->external proc)))

(export! "reset"    (lambda () (minischeme-reset-state!) #t))
(export! "split"    split-forms)
(export! "evalForm" eval-form)
(export! "run"      run-all)
(export! "start"    start-form)
(export! "step"     step-job)
(export! "stop"     (lambda () (minischeme-job-stop!) #t))

(js-set! (js-global-this) "MiniScheme" api)
(js-set! (js-global-this) "MiniSchemeReady" #t)
