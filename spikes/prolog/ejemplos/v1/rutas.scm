; fuentes: AIMA-3-rumania
; Five cities of the north-west of AIMA's Romania road map (Russell and
; Norvig, ch. 3, as aima-python's romania_map encodes it), with each road
; taken one way only, so that the graph is acyclic: carretera(desde, hasta, km).
(define rutas
  '(((carretera arad zerind 75))
    ((carretera arad sibiu 140))
    ((carretera arad timisoara 118))
    ((carretera zerind oradea 71))
    ((carretera oradea sibiu 151))
    ((camino ?x ?y) (carretera ?x ?y ?_))
    ((camino ?x ?z) (carretera ?x ?y ?_) (camino ?y ?z))
    ((recorrido ?x ?y (?x ?y)) (carretera ?x ?y ?_))
    ((recorrido ?x ?z (?x . ?r)) (carretera ?x ?y ?_) (recorrido ?y ?z ?r))))
