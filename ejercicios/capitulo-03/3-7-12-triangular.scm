; fuentes: USM-T4-2
;;; propuesto
; Los números triangulares son 1, 3, 6, 10, 15...: el k-ésimo es la suma
; de 1 a k, la cantidad de bolitas de un triángulo de k filas.
; triangular: el k-ésimo número triangular, con recursión simple (el
; triangular de 0 es 0).
; triangular-desde: s más la suma de 1 a k, con un proceso iterativo.
; Invariante: (triangular-desde k s) = s + (triangular k)
; triangular-de-cola: el k-ésimo triangular, con triangular-desde.
; triangular?: si un natural n mayor que 0 es triangular. Se le resta 1,
; después 2, después 3... mientras se pueda: es triangular si llega justo
; a 0. triangular-restando?, de cola, lleva el número que toca restar.
; (triangular 4) ; ⇒ 10
; (triangular? 10) ; ⇒ #t

; firma: natural -> natural
(define (triangular k)
  ...)

; firma: natural natural -> natural
(define (triangular-desde k s)
  ...)

; firma: natural -> natural
(define (triangular-de-cola k)
  ...)

; firma: natural natural -> booleano
(define (triangular-restando? n k)
  ...)

; firma: natural -> booleano
(define (triangular? n)
  ...)
;;; solucion
; firma: natural -> natural
(define (triangular k)
  (if (= k 0)
      0
      (+ k (triangular (- k 1)))))

; Invariante: (triangular-desde k s) = s + (triangular k)
; firma: natural natural -> natural
(define (triangular-desde k s)
  (if (= k 0)
      s
      (triangular-desde (- k 1) (+ s k))))

; firma: natural -> natural
(define (triangular-de-cola k)
  (triangular-desde k 0))

; n es lo que queda; k, el número que toca restar.
; firma: natural natural -> booleano
(define (triangular-restando? n k)
  (cond ((= n 0) #t)
        ((< n k) #f)
        (else (triangular-restando? (- n k) (+ k 1)))))

; firma: natural -> booleano
(define (triangular? n)
  (triangular-restando? n 1))
;;; alternativa buscando
; triangular? buscando un k cuyo triangular sea n: se prueban k = 1, 2,
; 3... hasta que el triangular llega a n o lo pasa.
; firma: natural -> natural
(define (triangular k)
  (if (= k 0)
      0
      (+ k (triangular (- k 1)))))

; firma: natural natural -> natural
(define (triangular-desde k s)
  (if (= k 0)
      s
      (triangular-desde (- k 1) (+ s k))))

; firma: natural -> natural
(define (triangular-de-cola k)
  (triangular-desde k 0))

; firma: natural natural -> booleano
(define (triangular-restando? n k)
  (cond ((= n 0) #t)
        ((< n k) #f)
        (else (triangular-restando? (- n k) (+ k 1)))))

; firma: natural natural -> booleano
(define (triangular-buscado? n k)
  (cond ((= (triangular-de-cola k) n) #t)
        ((> (triangular-de-cola k) n) #f)
        (else (triangular-buscado? n (+ k 1)))))

; firma: natural -> booleano
(define (triangular? n)
  (triangular-buscado? n 1))
;;; pruebas
(probar "el cuarto" (triangular 4) 10)
(probar "el cero" (triangular 0) 0)
(probar "de cola, el cuarto" (triangular-de-cola 4) 10)
(probar "de cola, el centésimo" (triangular-de-cola 100) 5050)
(probar "desde s" (triangular-desde 3 100) 106)
(probar "10 es triangular" (triangular? 10) #t)
(probar "1 es triangular" (triangular? 1) #t)
(probar "11 no" (triangular? 11) #f)
(probar "2 no" (triangular? 2) #f)
(probar "5050 sí" (triangular? 5050) #t)
(probar "5051 no" (triangular? 5051) #f)
