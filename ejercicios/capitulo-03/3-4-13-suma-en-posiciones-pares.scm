; fuentes: FRSF-tp3-2C2025-A-4
;;; propuesto
; suma-en-posiciones-pares: la suma de los elementos que están en las
; posiciones 0, 2, 4, …, contando desde 0.
; (suma-en-posiciones-pares '(5 1 7 2 9)) ; ⇒ 21

; firma: (lista-de numero) -> numero
(define (suma-en-posiciones-pares l)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (suma-en-posiciones-pares l)
  (cond ((null? l) 0)
        ((null? (cdr l)) (car l))
        (else (+ (car l) (suma-en-posiciones-pares (cdr (cdr l)))))))
;;; alternativa dos-funciones
; suma-en-posiciones-impares: la suma de los de las posiciones 1, 3, 5, …
; Cada una le pasa el resto a la otra, como en el ejercicio 3-2-22.
; firma: (lista-de numero) -> numero
(define (suma-en-posiciones-pares l)
  (if (null? l)
      0
      (+ (car l) (suma-en-posiciones-impares (cdr l)))))

; firma: (lista-de numero) -> numero
(define (suma-en-posiciones-impares l)
  (if (null? l)
      0
      (suma-en-posiciones-pares (cdr l))))
;;; alternativa con-indicador
; sumada-si-toca: la suma de los elementos de l en los que toca sumar; toca
; en el primero si toca? es #t, y después, uno sí y uno no.
; firma: booleano (lista-de numero) -> numero
(define (sumada-si-toca toca? l)
  (cond ((null? l) 0)
        (toca? (+ (car l) (sumada-si-toca #f (cdr l))))
        (else (sumada-si-toca #t (cdr l)))))

; firma: (lista-de numero) -> numero
(define (suma-en-posiciones-pares l)
  (sumada-si-toca #t l))
;;; pruebas
(probar "largo impar" (suma-en-posiciones-pares '(5 1 7 2 9)) 21)
(probar "largo par" (suma-en-posiciones-pares '(5 1 7 2)) 12)
(probar "un elemento" (suma-en-posiciones-pares '(8)) 8)
(probar "dos elementos" (suma-en-posiciones-pares '(8 100)) 8)
(probar "la vacía" (suma-en-posiciones-pares '()) 0)
(probar "con negativos" (suma-en-posiciones-pares '(-3 4 -3 4)) -6)
