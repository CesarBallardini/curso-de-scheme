;;; runner.scm -- in-browser Scheme evaluator for the course (Guile Hoot 0.9.0).
;;;
;;; The program returns three procedures, which JS receives as the array that
;;; Scheme.load_main() resolves to: [run, loadPrelude, skipped].
;;;
;;;   (run source)        -> string
;;;       Reads SOURCE form by form and evaluates each one in a FRESH
;;;       environment (a new, empty module that imports the course's base
;;;       bindings plus everything the prelude defined).  The reply is one
;;;       line per item, each prefixed by a tag character:
;;;         "v" + written value     (one line per value; unspecified omitted)
;;;         "o" + captured output   (what display/write/newline printed)
;;;         "e" + error message
;;;         "f"                     (end of one top-level form)
;;;       Lines are separated by U+001E (record separator), so values that
;;;       contain newlines survive.  The "f" marker lets the caller tell which
;;;       values belong to which form (a `define` yields no value).
;;;       Evaluation stops at the first error, like a script.
;;;
;;;   (load-prelude! source) -> string
;;;       Evaluates SOURCE once into a prelude module; its definitions are
;;;       imported into every later fresh environment (no re-evaluation per
;;;       run).  Returns the same encoded reply as `run`.  The prelude, and
;;;       only the prelude, also sees the module (course internals), which
;;;       exports `mensaje-de-error`: the runner's Spanish formatter for a
;;;       raised condition, so the test library reports errors as `run` does.

(use-modules (hoot eval)
             (hoot modules)
             (hoot exceptions)
             (hoot control)
             (scheme base)
             (scheme write)
             ;; Pulled in only so they are registered at run time
             ;; (-fruntime-modules) for the student environment.
             ((scheme r5rs) #:select ())
             ((scheme char) #:select ())
             ((scheme cxr) #:select ())
             ((scheme complex) #:select ())
             ((scheme inexact) #:select ())
             ((scheme lazy) #:select ())
             ((scheme case-lambda) #:select ()))

(define root (the-root-module))

;; Libraries whose exports make up the student's environment.  The first one
;; that provides a name wins; later duplicates are skipped (module-import!
;; refuses to import a name twice).
(define base-library-names
  '((scheme r5rs) (scheme base) (scheme char) (scheme cxr) (scheme complex)
    (scheme inexact) (scheme lazy) (scheme write) (scheme case-lambda)))

(define base-libraries
  (map (lambda (name)
         (or (resolve-module root name)
             (error "library not registered at run time" name)))
       base-library-names))

;; Some exported names cannot be resolved at run time in Hoot 0.9.0 (for
;; example (scheme r5rs) exports inexact->exact but the run-time module does
;; not hold it), and module-import! raises for them.  So the importable
;; (library . name) pairs are worked out once, at start-up, into a probe
;; module; the names that failed are kept for diagnosis.
(define skipped-names '())

(define base-bindings
  (let ((probe (make-empty-module #:name (list 'probe) #:root root)))
    (let loop ((libs base-libraries) (acc '()))
      (if (null? libs)
          (reverse acc)
          (let inner ((ids (module-exported-names (car libs))) (acc acc))
            (cond
             ((null? ids) (loop (cdr libs) acc))
             ((module-bound? probe (car ids) #:private? #t) (inner (cdr ids) acc))
             ((with-exception-handler
               (lambda (exn) #f)
               (lambda () (module-import! probe (car libs) (car ids)) #t)
               #:unwind? #t)
              (inner (cdr ids) (cons (cons (car libs) (car ids)) acc)))
             (else
              (set! skipped-names (cons (car ids) skipped-names))
              (inner (cdr ids) acc))))))))

;; Modules that student code refers to must be registered in the root module:
;; the evaluator resolves an imported variable through its home module's name.
(define (registered-module name)
  (resolve-module root name #:define? #t))

;; Bindings that Hoot 0.9.0's run-time evaluator gets wrong, replaced by
;; plain procedures compiled here (they take precedence over the libraries):
;; - exact->inexact, inexact->exact: (scheme r5rs) gets them through a
;;   renaming import that cannot be resolved at run time.
;; - - and /: library macros; in eval, (- x) fails with "wrong number of
;;   arguments" and a bare `-` (e.g. (apply - ...), (map - ...)) refers to a
;;   hidden %generic binding that does not exist at run time.
;; - < <= = >= >: same hidden-binding problem when used as a value.
(define compat-bindings
  `((exact->inexact . ,inexact)
    (inexact->exact . ,exact)
    (- . ,(case-lambda ((x) (- x)) ((x y) (- x y)) ((x y . z) (apply - x y z))))
    (/ . ,(case-lambda ((x) (/ x)) ((x y) (/ x y)) ((x y . z) (apply / x y z))))
    (< . ,(case-lambda ((a b) (< a b)) ((a b . c) (apply < a b c))))
    (<= . ,(case-lambda ((a b) (<= a b)) ((a b . c) (apply <= a b c))))
    (= . ,(case-lambda ((a b) (= a b)) ((a b . c) (apply = a b c))))
    (>= . ,(case-lambda ((a b) (>= a b)) ((a b . c) (apply >= a b c))))
    (> . ,(case-lambda ((a b) (> a b)) ((a b . c) (apply > a b c))))))

(define compat
  (let ((m (registered-module '(course compat))))
    (for-each (lambda (binding)
                (module-define! m (car binding) (cdr binding))
                (module-export! m (car binding)))
              compat-bindings)
    m))

(define prelude #f)   ; module holding the preloaded library, or #f

(define (populate! env)
  (define (import-from! src id)
    (unless (module-bound? env id #:private? #t) (module-import! env src id)))
  (when prelude
    (for-each (lambda (id) (import-from! prelude id))
              (module-exported-names prelude)))
  (for-each (lambda (id) (import-from! compat id))
            (module-exported-names compat))
  (for-each (lambda (binding) (import-from! (car binding) (cdr binding)))
            base-bindings)
  env)

;; A fresh environment is a new, unregistered, empty module: definitions made
;; by one run are unreachable from any other run.
(define (fresh-environment)
  (populate! (make-empty-module #:name (list 'student) #:root root)))

(define unspecified (if #f #f))

;;; Error messages -----------------------------------------------------------

(define (write-to-string x)
  (let ((p (open-output-string))) (write x p) (get-output-string p)))

(define (display-to-string x)
  (let ((p (open-output-string))) (display x p) (get-output-string p)))

(define (simple-components exn)
  (if (compound-exception? exn) (compound-exception-components exn) (list exn)))

(define (string-prefix? prefix s)
  (and (<= (string-length prefix) (string-length s))
       (string=? prefix (substring s 0 (string-length prefix)))))

(define (string-index-of s ch start)
  (let loop ((i start))
    (cond ((>= i (string-length s)) #f)
          ((char=? (string-ref s i) ch) i)
          (else (loop (+ i 1))))))

;; Fills ~A/~a (display) and ~S/~s (write) in MESSAGE with IRRITANTS; returns
;; the text and the irritants left over.
(define (fill-message message irritants)
  (let ((out (open-output-string)))
    (let loop ((i 0) (irritants irritants))
      (cond
       ((>= i (string-length message))
        (values (get-output-string out) irritants))
       ((and (char=? (string-ref message i) #\~)
             (< (+ i 1) (string-length message))
             (memv (string-ref message (+ i 1)) '(#\A #\a #\S #\s))
             (pair? irritants))
        (if (memv (string-ref message (+ i 1)) '(#\A #\a))
            (display (car irritants) out)
            (write (car irritants) out))
        (loop (+ i 2) (cdr irritants)))
       (else
        (write-char (string-ref message i) out)
        (loop (+ i 1) irritants))))))

;; "#<&undefined-variable module: #<module (student)> name: foo>" -> "foo"
(define (undefined-variable-name exn)
  (let loop ((cs (simple-components exn)))
    (and (pair? cs)
         (let ((text (write-to-string (car cs))))
           (if (string-prefix? "#<&undefined-variable" text)
               (let* ((key "name: ")
                      (start (let find ((i 0))
                               (cond ((> (+ i (string-length key)) (string-length text)) #f)
                                     ((string=? key (substring text i (+ i (string-length key))))
                                      (+ i (string-length key)))
                                     (else (find (+ i 1)))))))
                 (and start
                      (substring text start (- (string-length text) 1))))
               (loop (cdr cs)))))))

;; Spanish wording for the messages a beginner meets most often.
(define translations
  '(("type check failed" . "argumento de tipo incorrecto")
    ("wrong number of arguments" . "cantidad incorrecta de argumentos")
    ("index out of range" . "índice fuera de rango")
    ("value out of range" . "valor fuera de rango")
    ;; Raised by the fixed (hoot primitive-eval): fix 7 in hoot/Dockerfile.
    ("uninitialized variable" . "variable no inicializada")))

(define (named? x) (or (symbol? x) (string? x)))

(define (format-condition exn)
  (let* ((message (and (exception-with-message? exn) (exception-message exn)))
         (irritants (if (exception-with-irritants? exn)
                        (let ((i (exception-irritants exn)))
                          (if (list? i) i (list i)))
                        '()))
         (origin (and (exception-with-origin? exn) (exception-origin exn)))
         (port (open-output-string)))
    ;; (error 'quien "mensaje" ...) -- the SRFI-23/Guile calling convention.
    (when (and (symbol? message) (pair? irritants) (string? (car irritants)))
      (set! origin message)
      (set! message (car irritants))
      (set! irritants (cdr irritants)))
    (cond
     ((and (equal? origin "apply") (failed-type-check? exn) (pair? irritants))
      (display "no es un procedimiento: " port)
      (write (car irritants) port))
     (else
      (when (named? origin)
        (display origin port)
        (display ": " port))
      (cond
       ((string? message)
        (call-with-values (lambda () (fill-message message irritants))
          (lambda (text rest)
            (display (cond ((assoc text translations) => cdr) (else text)) port)
            (when (failed-type-check? exn)
              (let ((pred (failed-type-check-predicate exn)))
                (when (named? pred)
                  (display " (se esperaba " port)
                  (display pred port)
                  (display ")" port))))
            (unless (or (null? rest)
                        (and (> (string-length text) 0)
                             (char=? (string-ref text (- (string-length text) 1)) #\:)))
              (display ":" port))
            (for-each (lambda (x) (display " " port) (write x port))
                      (if (and (string=? text "value out of range") (= (length rest) 3))
                          ;; irritants are (min value max); min/max may be #f
                          (list (cadr rest))
                          rest)))))
       (message
        (write message port)
        (for-each (lambda (x) (display " " port) (write x port)) irritants))
       (else
        ;; No message: show the condition records themselves.
        (for-each (lambda (c) (write c port) (display " " port))
                  (simple-components exn))))))
    (get-output-string port)))

;; Never lets an exception escape: an exception that leaves the runner makes
;; Hoot quit the instance (SchemeQuitError in JS).
(define (format-error exn)
  (with-exception-handler
   (lambda (e) (string-append "error: " (write-to-string exn)))
   (lambda ()
     (cond
      ((not (exception? exn))
       (string-append "se lanzó un valor que no es un error: " (write-to-string exn)))
      ((undefined-variable-name exn)
       => (lambda (name) (string-append "variable no definida: " name)))
      (else (format-condition exn))))
   #:unwind? #t))

;;; Reply encoding ------------------------------------------------------------

(define separator (string (integer->char 30)))

(define (reply items)                   ; items: list of strings, in order
  (if (null? items)
      ""
      (let loop ((items (cdr items)) (acc (list (car items))))
        (if (null? items)
            (apply string-append (reverse acc))
            (loop (cdr items) (cons* (car items) separator acc))))))

(define (cons* a b rest) (cons a (cons b rest)))

;;; Evaluation ----------------------------------------------------------------

;; Evaluates one form with its own default prompt (needed by call/cc, which
;; Hoot implements with delimited continuations), capturing stdout.
;; Returns (values kind payload output): kind is 'ok (payload = list of
;; values) or 'error (payload = message).
(define (eval-form form env)
  (let ((out (open-output-string)))
    (define result
      (with-exception-handler
       (lambda (exn) (cons 'error (format-error exn)))
       (lambda ()
         (parameterize ((current-output-port out))
           (call-with-prompt (default-prompt-tag)
             (lambda ()
               (call-with-values (lambda () (eval form env))
                 (lambda vals (cons 'ok vals))))
             default-prompt-handler)))
       #:unwind? #t))
    (values (car result) (cdr result) (get-output-string out))))

(define (read-form port)
  (with-exception-handler
   (lambda (exn) (cons 'error (string-append "error de sintaxis: "
                                             (format-error exn))))
   (lambda () (cons 'ok (read port)))
   #:unwind? #t))

(define (eval-source source env)
  (let ((port (open-input-string source)))
    (let loop ((acc '()))
      (let ((r (read-form port)))
        (cond
         ((eq? (car r) 'error)
          (reverse (cons (string-append "e" (cdr r)) acc)))
         ((eof-object? (cdr r))
          (reverse acc))
         (else
          (call-with-values (lambda () (eval-form (cdr r) env))
            (lambda (kind payload output)
              (let ((acc (if (string=? output "")
                             acc
                             (cons (string-append "o" output) acc))))
                (if (eq? kind 'error)
                    (reverse (cons (string-append "e" payload) acc))
                    (loop (cons "f"
                                (append
                                 (reverse
                                  (map (lambda (v) (string-append "v" (write-to-string v)))
                                       (filter-out-unspecified payload)))
                                 acc)))))))))))))

(define (filter-out-unspecified vals)
  (cond ((null? vals) '())
        ((eq? (car vals) unspecified) (filter-out-unspecified (cdr vals)))
        (else (cons (car vals) (filter-out-unspecified (cdr vals))))))

(define (run source)
  (reply (eval-source source (fresh-environment))))

;; Hoot 0.9.0 exports no procedure that lists a module's own definitions, so
;; the prelude names its public bindings itself, ending with
;;   (define *exports* '(name1 name2 ...))
;; Each call registers a new module (course prelude-N) and replaces the
;; previous prelude; earlier ones are not chained.
(define prelude-count 0)

;; Bindings only the prelude sees (see the header).
(define internals
  (let ((m (registered-module '(course internals))))
    (module-define! m 'mensaje-de-error format-error)
    (module-export! m 'mensaje-de-error)
    m))

(define (load-prelude! source)
  (set! prelude-count (+ prelude-count 1))
  (let* ((env (populate!
               (registered-module
                (list 'course
                      (string->symbol
                       (string-append "prelude-" (number->string prelude-count)))))))
         (items (begin
                  (module-import! env internals 'mensaje-de-error)
                  (eval-source source env))))
    (when (module-bound? env '*exports* #:private? #t)
      (for-each (lambda (id) (module-export! env id))
                (module-ref env '*exports* #:private? #t)))
    (set! prelude env)
    (reply items)))

;; Diagnostic: names of the base libraries that could not be imported, and
;; base names that fail when evaluated as an expression (expected for syntax
;; keywords such as `if`; unexpected for procedures).
(define (skipped)
  (let ((env (fresh-environment)) (bad (quote ())))
    (for-each (lambda (binding)
                (let ((id (cdr binding)))
                  (with-exception-handler
                   (lambda (exn) (set! bad (cons id bad)))
                   (lambda () (eval id env))
                   #:unwind? #t)))
              base-bindings)
    (write-to-string (list (quote skipped) skipped-names
                           (quote not-values) (reverse bad)))))

;; load_main() returns these three procedures, in this order.
(values run load-prelude! skipped)
