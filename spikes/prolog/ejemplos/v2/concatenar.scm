; ejemplos/v1/concatenar.scm in Prolog syntax.
(define concatenacion-prolog
  #prolog{
    concatenar([], L, L).
    concatenar([X | Xs], Ys, [X | Zs]) :- concatenar(Xs, Ys, Zs).
  })
