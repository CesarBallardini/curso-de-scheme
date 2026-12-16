; concatenar/3 (append/3), run forwards and backwards.
(define concatenacion
  '(((concatenar () ?l ?l))
    ((concatenar (?x . ?xs) ?ys (?x . ?zs)) (concatenar ?xs ?ys ?zs))))
