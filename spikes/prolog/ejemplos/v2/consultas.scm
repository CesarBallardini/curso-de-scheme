; A whole Prolog program with its queries, answered by resultados.
(define programa-con-consultas
  #prolog{
    padre(juan, carlos).
    padre(carlos, ana).
    abuelo(X, Z) :- padre(X, Y), padre(Y, Z).
    ?- abuelo(juan, Nieto).
    ?- abuelo(ana, _).
    ?- =(f(A, b), f(a, B)).
  })
