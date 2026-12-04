; fuentes: ST98-PS2-T2, CS3-fa92-mt1-P2, CA-1.12
;;; propuesto
(define (diferencia-doble a b)
  (- (* 2 a) b))

; Parte A. Cada argumentos-N es la lista de los dos números que recibe
; diferencia-doble, de modo que (apply diferencia-doble argumentos-N)
; valga lo pedido.
; 1. Que valga 2.
(define argumentos-1 ...)
; 2. Que valga 2, con el primer argumento negativo.
(define argumentos-2 ...)
; 3. Que valga 2, con los dos argumentos iguales.
(define argumentos-3 ...)
; 4. Que valga 2, con el segundo argumento igual a 1/2.
(define argumentos-4 ...)
; 5. Que valga 0, con el primer argumento distinto de 0.
(define argumentos-5 ...)

; Parte B. Con este procedimiento:
(define (rotulo texto numero)
  (string-append texto "-" (number->string numero)))
; 6. Escribir, citada, una llamada a rotulo que no dé error, y el valor
;    que da: '(rotulo "a" 1) y "a-1", pero con otros argumentos.
(define llamada-6 ...)
(define valor-6 ...)

; Parte C. Con este procedimiento:
(define (cinco-o-producto x y)
  (if (odd? x)
      5
      (* x y)))
; 7. Dos enteros con los que valga 24 (la lista de los dos).
(define argumentos-7 ...)
; 8. Dos enteros con los que valga 5, con el segundo distinto de 1.
(define argumentos-8 ...)
;;; solucion
(define (diferencia-doble a b)
  (- (* 2 a) b))
(define argumentos-1 '(1 0))
(define argumentos-2 '(-1 -4))
(define argumentos-3 '(2 2))
(define argumentos-4 '(5/4 1/2))
(define argumentos-5 '(3 6))

(define (rotulo texto numero)
  (string-append texto "-" (number->string numero)))
(define llamada-6 '(rotulo "aula" 12))
(define valor-6 "aula-12")

(define (cinco-o-producto x y)
  (if (odd? x)
      5
      (* x y)))
(define argumentos-7 '(4 6))
(define argumentos-8 '(3 40))
;;; pruebas
(probar "1: vale 2" (= (apply diferencia-doble argumentos-1) 2) #t)
(probar "2: vale 2" (= (apply diferencia-doble argumentos-2) 2) #t)
(probar "2: el primero es negativo" (negative? (car argumentos-2)) #t)
(probar "3: vale 2" (= (apply diferencia-doble argumentos-3) 2) #t)
(probar "3: los dos son iguales" (= (car argumentos-3) (cadr argumentos-3)) #t)
(probar "4: vale 2" (= (apply diferencia-doble argumentos-4) 2) #t)
(probar "4: el segundo es 1/2" (= (cadr argumentos-4) 1/2) #t)
(probar "5: vale 0" (= (apply diferencia-doble argumentos-5) 0) #t)
(probar "5: el primero no es 0" (zero? (car argumentos-5)) #f)
(probar "6: la llamada es a rotulo" (car llamada-6) 'rotulo)
(probar "6: con otros argumentos que en el ejemplo" (equal? (cdr llamada-6) '("a" 1)) #f)
(probar "6: el valor es el de la llamada" (apply rotulo (cdr llamada-6)) valor-6)
(probar "7: vale 24" (= (apply cinco-o-producto argumentos-7) 24) #t)
(probar "7: son enteros" (and (integer? (car argumentos-7)) (integer? (cadr argumentos-7))) #t)
(probar "8: vale 5" (= (apply cinco-o-producto argumentos-8) 5) #t)
(probar "8: son enteros" (and (integer? (car argumentos-8)) (integer? (cadr argumentos-8))) #t)
(probar "8: el segundo no es 1" (= (cadr argumentos-8) 1) #f)
;;; clasificar
; Parte C, pregunta 9.
; opciones: sí, no
"¿Hay dos enteros con los que cinco-o-producto valga 15?" ; ⇒ no
; Con x impar vale 5. Con x par vale x·y, que es par porque x lo es, y 15
; es impar.
