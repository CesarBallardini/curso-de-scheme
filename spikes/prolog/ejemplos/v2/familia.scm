; ejemplos/v1/familia.scm in Prolog syntax.
(define familia-prolog
  #prolog{
    % padre(Padre, Hijo)
    padre(juan, carlos).
    padre(juan, jose).
    padre(carlos, ana).
    padre(jose, pedro).
    padre(jose, lucia).
    abuelo(X, Z) :- padre(X, Y), padre(Y, Z).
  })
