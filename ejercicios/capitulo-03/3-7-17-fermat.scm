; fuentes: CA-ej-numeros-de-fermat
;;; propuesto
; cuadrado-iterado: x elevado al cuadrado n veces. Pensando una capa:
; elevar x al cuadrado n veces es elevar x · x al cuadrado n - 1 veces.
; (cuadrado-iterado 3 2) es 3 al cuadrado, 9, y otra vez, 81.
; numero-de-fermat: el n-ésimo número de Fermat, 2 elevado a la 2^n, más 1:
; 2 al cuadrado n veces, más 1.
; Fermat creyó que todos eran primos. menor-divisor y primo?, del
; ejercicio 2-5-02, ya están escritas: con ellas se ve que el de n = 5 no
; lo es.
; (numero-de-fermat 3) ; ⇒ 257

; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: numero natural -> numero
(define (cuadrado-iterado x n)
  ...)

; firma: natural -> natural
(define (numero-de-fermat n)
  ...)
;;; solucion
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; La llamada está en cola: x es el acumulador.
; firma: numero natural -> numero
(define (cuadrado-iterado x n)
  (if (= n 0)
      x
      (cuadrado-iterado (* x x) (- n 1))))

; firma: natural -> natural
(define (numero-de-fermat n)
  (+ (cuadrado-iterado 2 n) 1))
;;; alternativa capa-de-afuera
; La otra capa: elevar x al cuadrado n veces es elevar al cuadrado el
; resultado de hacerlo n - 1 veces. El cuadrado queda pendiente.
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero natural -> numero
(define (cuadrado-iterado x n)
  (if (= n 0)
      x
      (cuadrado (cuadrado-iterado x (- n 1)))))

; firma: natural -> natural
(define (numero-de-fermat n)
  (+ (cuadrado-iterado 2 n) 1))
;;; pruebas
(probar "3 al cuadrado dos veces" (cuadrado-iterado 3 2) 81)
(probar "ninguna vez" (cuadrado-iterado 7 0) 7)
(probar "un racional" (cuadrado-iterado 1/2 3) 1/256)
(probar "el primero" (numero-de-fermat 0) 3)
(probar "el cuarto" (numero-de-fermat 3) 257)
(probar "el quinto" (numero-de-fermat 4) 65537)
(probar "el sexto" (numero-de-fermat 5) 4294967297)
(probar "el quinto es primo" (primo? (numero-de-fermat 4)) #t)
(probar "el sexto no es primo" (primo? (numero-de-fermat 5)) #f)
(probar "su menor divisor" (menor-divisor (numero-de-fermat 5)) 641)
