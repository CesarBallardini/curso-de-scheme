; fuentes: TYS-6-ej1, L3-ej3, TEC-EX-11..12, ML-1-ej8, FRBA-S2/M4a, CA-ej-factorial, CA-ej-cadena-de-papel
; factorial de n: el producto de 1 a n. El de 0 vale 1, el producto vacío.
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
(factorial 0)                                 ; ⇒ 1
(factorial 1)                                 ; ⇒ 1
(factorial 5)                                 ; ⇒ 120
(factorial 10)                                ; ⇒ 3628800

; Los enteros exactos no se desbordan: crecen todo lo que haga falta.
(factorial 20)                                ; ⇒ 2432902008176640000
(factorial 25)                                ; ⇒ 15511210043330985984000000

; Cada factorial se arma con el anterior: n! = n · (n − 1)!
(= (factorial 6) (* 6 (factorial 5)))         ; ⇒ #t
(list (factorial 3) (factorial 4))            ; ⇒ (6 24)
