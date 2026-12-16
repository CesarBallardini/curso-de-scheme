; ejemplos/v1/miembro.scm in Prolog syntax.
(define pertenencia-prolog
  #prolog{
    miembro(X, [X | _]).
    miembro(X, [_ | Resto]) :- miembro(X, Resto).
  })
