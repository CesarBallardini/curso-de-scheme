;;; glue-preprocess.scm -- mechanism B: #prolog{ ... } in the site's runner
;;; with Hoot unchanged.
;;;
;;; build-hoot.sh makes build/runner-preprocess.scm from hoot/runner.scm: it
;;; renames the runner's `run` to `run-without-prolog`, then appends
;;; ../prolog-sintaxis.scm, this file and the runner's last line.  Before
;;; Hoot's `read` sees a block, `expand-prolog-blocks` replaces each
;;; #prolog{ ... } outside strings, comments and character literals with the
;;; written form of what the parser returns, (quote items), followed by as
;;; many newlines as the Prolog text held, so later lines keep their numbers.

(define (expand-prolog-blocks source)
  (let ((in (open-input-string source))
        (out (open-output-string)))
    (define (copy!)                     ; copies one character, returns it
      (let ((c (read-char in)))
        (unless (eof-object? c) (write-char c out))
        c))
    (define (copy-delimited! close)     ; after an opening " or |
      (let loop ()
        (let ((c (copy!)))
          (cond ((eof-object? c))
                ((char=? c #\\) (copy!) (loop))
                ((char=? c close))
                (else (loop))))))
    (define (copy-line!)
      (let loop ()
        (let ((c (copy!)))
          (unless (or (eof-object? c) (char=? c #\newline)) (loop)))))
    (define (copy-block-comment!)       ; after #|, nested
      (let loop ((depth 1))
        (let ((c (copy!)))
          (cond ((eof-object? c))
                ((and (char=? c #\|) (eqv? (peek-char in) #\#))
                 (copy!)
                 (unless (= depth 1) (loop (- depth 1))))
                ((and (char=? c #\#) (eqv? (peek-char in) #\|))
                 (copy!)
                 (loop (+ depth 1)))
                (else (loop depth))))))
    (let loop ()
      (let ((c (read-char in)))
        (cond
         ((eof-object? c) (get-output-string out))
         ((memv c '(#\" #\|))
          (write-char c out) (copy-delimited! c) (loop))
         ((char=? c #\;)
          (write-char c out) (copy-line!) (loop))
         ((and (char=? c #\#) (eqv? (peek-char in) #\\))
          (write-char c out) (copy!) (copy!) (loop))
         ((and (char=? c #\#) (eqv? (peek-char in) #\|))
          (write-char c out) (copy!) (copy-block-comment!) (loop))
         ((and (char=? c #\#) (eqv? (peek-char in) #\p))
          (let ((line (port-line in)))
            (write (lectura-de-prolog (read-char in) in) out)
            (do ((i line (+ i 1))) ((= i (port-line in)))
              (newline out))
            (loop)))
         (else (write-char c out) (loop)))))))

;; The runner's run, with the expansion first; a syntax error in the Prolog
;; text is reported as the runner reports one in Scheme text.
(define (run source)
  (let ((expanded
         (with-exception-handler
          (lambda (exn) (cons 'error (format-error exn)))
          (lambda () (cons 'ok (expand-prolog-blocks source)))
          #:unwind? #t)))
    (if (eq? (car expanded) 'ok)
        (run-without-prolog (cdr expanded))
        (reply (list (string-append "eerror de sintaxis: " (cdr expanded)))))))
