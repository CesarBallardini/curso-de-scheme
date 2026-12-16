; miembro/2 (member/2).  The second clause's ?_ is the anonymous variable.
(define pertenencia
  '(((miembro ?x (?x . ?_)))
    ((miembro ?x (?_ . ?resto)) (miembro ?x ?resto))))
