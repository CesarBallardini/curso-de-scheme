; fuentes: L99-P01, L99-P05
; ejemplos/v1/p99.scm in Prolog syntax.
(define p99-prolog
  #prolog{
    ultimo([X], X).
    ultimo([_ | Xs], X) :- ultimo(Xs, X).
    reversa(L, R) :- reversa(L, [], R).
    reversa([], A, A).
    reversa([X | Xs], A, R) :- reversa(Xs, [X | A], R).
  })
