; fuentes: L99-P01, L99-P05
; P01, the last element of a list, and P05, the reverse of a list, with an
; accumulator: reversa/2 and reversa/3 are different predicates.
(define p99
  '(((ultimo (?x) ?x))
    ((ultimo (?_ . ?xs) ?x) (ultimo ?xs ?x))
    ((reversa ?l ?r) (reversa ?l () ?r))
    ((reversa () ?a ?a))
    ((reversa (?x . ?xs) ?a ?r) (reversa ?xs (?x . ?a) ?r))))
