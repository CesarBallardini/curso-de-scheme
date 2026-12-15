; fuentes: CA-2.20, CA-2.22
; Calcular a mano las primeras sumas y demostrar, por inducción sobre n,
; que para todo natural n
;   A. (suma-telescopica n) = (/ n (+ n 1)), la suma de 1/(i(i + 1)) para
;      i de 1 a n;
;   B. (suma-telescopica-de-impares n) = (/ n (+ (* 2 n) 1)), la suma de
;      1/(4i² − 1) para i de 1 a n.
;;; contexto
; suma-telescopica, del ejercicio 1-8-10.
; firma: natural -> numero
(define (suma-telescopica k)
  (if (= k 0)
      0
      (+ (/ 1 (* k (+ k 1))) (suma-telescopica (- k 1)))))

; suma-telescopica-de-impares: la suma de 1/(4i² − 1) para i de 1 a n.
; Cada denominador es el producto de dos impares consecutivos.
; firma: natural -> numero
(define (suma-telescopica-de-impares n)
  (if (= n 0)
      0
      (+ (/ 1 (- (* 4 n n) 1)) (suma-telescopica-de-impares (- n 1)))))

; El testigo de las filas «escribir»: el paso con n = 4.
(define n 4)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; predecir
; Antes de demostrar, las primeras sumas, calculadas a mano. Escribir cada
; valor como lo escribe Scheme: una fracción exacta, simplificada.
(suma-telescopica 1)                                                    ; ⇒ 1/2
; Un solo término, 1/(1 · 2).
(suma-telescopica 2)                                                    ; ⇒ 2/3
; 1/2 + 1/6 = 3/6 + 1/6 = 4/6, que simplificada es 2/3.
(suma-telescopica-de-impares 1)                                         ; ⇒ 1/3
; Un término, 1/(4 − 1).
(suma-telescopica-de-impares 2)                                         ; ⇒ 2/5
; 1/3 + 1/15 = 5/15 + 1/15 = 6/15 = 2/5.
(suma-telescopica-de-impares 3)                                         ; ⇒ 3/7
; 2/5 + 1/35 = 14/35 + 1/35 = 15/35 = 3/7. Las tres sugieren n/(2n + 1); la demostración dice que sigue así.
;;; clasificar
; A, paso: n mayor que 0, y la hipótesis inductiva para n − 1,
;   (suma-telescopica (- n 1)) = (/ (- n 1) n).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-telescopica, definición de suma-telescopica-de-impares, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-telescopica n) = (+ (/ 1 (* n (+ n 1))) (suma-telescopica (- n 1)))" ; ⇒ definición de suma-telescopica
; La segunda rama del if, porque n no es 0.
"(+ (/ 1 (* n (+ n 1))) (suma-telescopica (- n 1))) = (+ (/ 1 (* n (+ n 1))) (/ (- n 1) n))" ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por (n − 1)/((n − 1) + 1).
"(+ (/ 1 (* n (+ n 1))) (/ (- n 1) n)) = (/ n (+ (* n (+ n 1)) n))"     ; ⇒ no vale
; Suma numeradores con numeradores y denominadores con denominadores, y así no se suman fracciones. Con n = 4, 1/20 + 3/4 es 4/5, y la fila da 4/24 = 1/6.
"(+ (/ 1 (* n (+ n 1))) (/ (- n 1) n)) = (/ (+ 1 (* (- n 1) (+ n 1))) (* n (+ n 1)))" ; ⇒ aritmética
; Denominador común, n(n + 1).
"(/ (+ 1 (* (- n 1) (+ n 1))) (* n (+ n 1))) = (/ (* n n) (* n (+ n 1)))" ; ⇒ aritmética
; 1 + (n − 1)(n + 1) es 1 + n² − 1, que es n².
"(/ (* n n) (* n (+ n 1))) = (/ n (+ n 1))"                              ; ⇒ aritmética
; Se simplifica n, que no es 0.
;;; clasificar
; B, paso: n mayor que 0, y la hipótesis inductiva para n − 1,
;   (suma-telescopica-de-impares (- n 1)) = (/ (- n 1) (- (* 2 n) 1)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-telescopica, definición de suma-telescopica-de-impares, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-telescopica-de-impares n) = (+ (/ 1 (- (* 4 n n) 1)) (suma-telescopica-de-impares (- n 1)))" ; ⇒ definición de suma-telescopica-de-impares
; La segunda rama del if.
"(+ (/ 1 (- (* 4 n n) 1)) (suma-telescopica-de-impares (- n 1))) = (+ (/ 1 (- (* 4 n n) 1)) (/ n (+ (* 2 n) 1)))" ; ⇒ no vale
; Usa la fórmula de n, que es lo que se quiere demostrar: es circular, y además da otro número. Con n = 4, 1/63 + 4/9 = 29/63, y no 4/9.
"(+ (/ 1 (- (* 4 n n) 1)) (suma-telescopica-de-impares (- n 1))) = (+ (/ 1 (- (* 4 n n) 1)) (/ (- n 1) (- (* 2 n) 1)))" ; ⇒ hipótesis inductiva
; La fórmula con n − 1: (n − 1)/(2(n − 1) + 1), y 2(n − 1) + 1 es 2n − 1.
"(+ (/ 1 (- (* 4 n n) 1)) (/ (- n 1) (- (* 2 n) 1))) = (+ (/ 1 (* (- (* 2 n) 1) (+ (* 2 n) 1))) (/ (- n 1) (- (* 2 n) 1)))" ; ⇒ aritmética
; 4n² − 1 es una diferencia de cuadrados: (2n − 1)(2n + 1).
"(+ (/ 1 (* (- (* 2 n) 1) (+ (* 2 n) 1))) (/ (- n 1) (- (* 2 n) 1))) = (/ (+ 1 (* (- n 1) (+ (* 2 n) 1))) (* (- (* 2 n) 1) (+ (* 2 n) 1)))" ; ⇒ aritmética
; Denominador común, (2n − 1)(2n + 1).
"(/ (+ 1 (* (- n 1) (+ (* 2 n) 1))) (* (- (* 2 n) 1) (+ (* 2 n) 1))) = (/ (* n (- (* 2 n) 1)) (* (- (* 2 n) 1) (+ (* 2 n) 1)))" ; ⇒ aritmética
; 1 + (n − 1)(2n + 1) es 1 + 2n² − n − 1, que es 2n² − n = n(2n − 1).
"(/ (* n (- (* 2 n) 1)) (* (- (* 2 n) 1) (+ (* 2 n) 1))) = (/ n (+ (* 2 n) 1))" ; ⇒ aritmética
; Se simplifica 2n − 1, que no es 0 porque n es natural.
;;; escribir
; Con el testigo del contexto, n = 4.
; ? Lo que queda de (+ (/ 1 (* n (+ n 1))) (suma-telescopica (- n 1)))
;   después de aplicar la hipótesis inductiva de A.
(+ (/ 1 (* n (+ n 1))) (/ (- n 1) n))
; 1/20 + 3/4 = 16/20 = 4/5. Una respuesta con la fórmula de n, (/ n (+ n 1)), da 1/20 + 4/5 = 17/20.
; ? El denominador (- (* 4 n n) 1), escrito como el producto de dos
;   impares consecutivos.
(* (- (* 2 n) 1) (+ (* 2 n) 1))
; 7 · 9 = 63, que es 4 · 16 − 1. La factorización es la que permite el denominador común del paso de B.
; ? El lado derecho de B para n, escrito con n.
(/ n (+ (* 2 n) 1))
; 4/9. Una respuesta con (- (* 2 n) 1) en el denominador da 4/7: es el lado derecho para n − 1 escrito con el numerador equivocado.
; ? La fracción (/ 1 (* n (+ n 1))), escrita como la resta de dos
;   fracciones con numerador 1.
(- (/ 1 n) (/ 1 (+ n 1)))
; 1/4 − 1/5 = 1/20. Es lo que da el nombre de telescópica: al sumar, cada −1/(i + 1) se cancela con el 1/(i + 1) del término siguiente, y queda 1 − 1/(n + 1).
;;; predecir
; Las dos propiedades, en los naturales de 0 a 100.
(vale-hasta? (lambda (k) (= (suma-telescopica k) (/ k (+ k 1)))) 100) ; ⇒ #t
; Ciento un casos, con fracciones exactas; la demostración vale para todos.
(vale-hasta? (lambda (k) (= (suma-telescopica-de-impares k) (/ k (+ (* 2 k) 1)))) 100) ; ⇒ #t
; Lo mismo: comprobar no es demostrar.
