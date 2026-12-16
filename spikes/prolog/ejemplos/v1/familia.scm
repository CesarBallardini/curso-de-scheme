; A family database: padre/2 facts and the rule abuelo/2.
(define familia
  '(((padre juan carlos))
    ((padre juan jose))
    ((padre carlos ana))
    ((padre jose pedro))
    ((padre jose lucia))
    ((abuelo ?x ?z) (padre ?x ?y) (padre ?y ?z))))
