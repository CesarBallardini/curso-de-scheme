; fuentes: AIMA-3-rumania
; ejemplos/v1/rutas.scm in Prolog syntax.
(define rutas-prolog
  #prolog{
    % carretera(Desde, Hasta, Km), one way only: the graph is acyclic.
    carretera(arad, zerind, 75).
    carretera(arad, sibiu, 140).
    carretera(arad, timisoara, 118).
    carretera(zerind, oradea, 71).
    carretera(oradea, sibiu, 151).
    camino(X, Y) :- carretera(X, Y, _).
    camino(X, Z) :- carretera(X, Y, _), camino(Y, Z).
    recorrido(X, Y, [X, Y]) :- carretera(X, Y, _).
    recorrido(X, Z, [X | R]) :- carretera(X, Y, _), recorrido(Y, Z, R).
  })
