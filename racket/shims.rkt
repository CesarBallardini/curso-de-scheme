#lang racket/base
;;; shims.rkt -- what the course library (hoot/prelude.scm) takes from R7RS
;;; or from Hoot's runner and Racket's R5RS lacks.  The prelude sees all of
;;; these; the student's environment only sees `error` (SRFI 23 in Hoot).

(provide guard exact open-output-string get-output-string mensaje-de-error error)

(define (exact x) (inexact->exact x))

;; The prelude reports a failing test with this text; it is not compared.
(define (mensaje-de-error e)
  (if (exn? e) (exn-message e) (format "~s" e)))

;; Only the shape the prelude uses: (guard (var (test handler)) body ...).
(define-syntax-rule (guard (var (test handler)) body ...)
  (with-handlers ([(lambda (_) test) (lambda (var) handler)])
    body ...))
