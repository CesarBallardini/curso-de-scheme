; error-de-sintaxis? for pruebas/sintaxis.scm, in R7RS (the site's runner);
; the Racket driver defines it with with-handlers.
(define (error-de-sintaxis? texto)
  (guard (e (#t #t))
    (programa-de-texto texto)
    #f))
