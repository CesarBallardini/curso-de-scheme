; fuentes: L99-P34
;;; propuesto
; La función φ de Euler: (phi m) es la cantidad de naturales r entre 1 y m
; que son coprimos con m. Por ejemplo, (phi 10) es 4: 1, 3, 7 y 9. El
; bloque trae el mcd y coprimos? de la sección 2.6, y primo? de la 2.5.
; (phi 10) ; ⇒ 4
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))

; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: numero -> numero
(define (phi m)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))

; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; coprimos-hasta: cuántos naturales entre 1 y r son coprimos con m.
; firma: numero numero -> numero
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((coprimos? r m) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))

; firma: numero -> numero
(define (phi m)
  (coprimos-hasta m m))
;;; alternativa con-let-con-nombre
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))

; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: numero -> numero
(define (phi m)
  (let contar ((r 1) (cuenta 0))
    (cond ((> r m) cuenta)
          ((coprimos? r m) (contar (+ r 1) (+ cuenta 1)))
          (else (contar (+ r 1) cuenta)))))
;;; alternativa con-gcd
; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: numero numero -> numero
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((= (gcd r m) 1) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))

; firma: numero -> numero
(define (phi m)
  (coprimos-hasta m m))
;;; pruebas
(probar "(phi 10): 1, 3, 7 y 9" (phi 10) 4)
(probar "(phi 1): 1 es coprimo con 1" (phi 1) 1)
(probar "(phi 2)" (phi 2) 1)
(probar "(phi 36)" (phi 36) 12)
(probar "(phi 97), un primo" (phi 97) 96)
(probar "si n es primo, (phi n) es n - 1, de 2 a 60"
        (let revisar ((n 2))
          (cond ((> n 60) #t)
                ((and (primo? n) (not (= (phi n) (- n 1)))) #f)
                (else (revisar (+ n 1)))))
        #t)
(probar "si n no es primo y es mayor que 1, (phi n) es menor que n - 1, de 2 a 60"
        (let revisar ((n 2))
          (cond ((> n 60) #t)
                ((and (not (primo? n)) (>= (phi n) (- n 1))) #f)
                (else (revisar (+ n 1)))))
        #t)
(probar "con 4 y 9 coprimos, (phi 36) es (phi 4) por (phi 9)"
        (= (phi 36) (* (phi 4) (phi 9)))
        #t)
(probar "una potencia de un primo: (phi 81) es 81 - 27" (phi 81) 54)
