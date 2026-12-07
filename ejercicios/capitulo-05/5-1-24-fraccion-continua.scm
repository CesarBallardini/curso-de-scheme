; fuentes: UCO-P3-E7, FT97-PS2
;;; propuesto
; Una fracción continua finita de k términos es
;   N1 / (D1 + N2 / (D2 + … + Nk / Dk))
; donde los numeradores Ni y los denominadores Di los dan dos funciones
; del índice i, n y d. Con k >= 1.
; A. fraccion-continua: su valor, con un proceso recursivo: una
;    auxiliar que calcula la fracción desde el término i deja pendiente
;    la división Ni / (Di + …).
; B. fraccion-continua-iterativa: lo mismo, con un proceso iterativo: se
;    calcula de abajo hacia arriba, desde el término k hasta el 1, con
;    un acumulador.
; C. denominador-de-euler: los denominadores 1, 2, 1, 1, 4, 1, 1, 6, 1,
;    1, 8, …: Di vale 2(i + 1)/3 cuando i deja resto 2 al dividirlo por
;    3, y 1 en los demás. Con numeradores 1, la fracción se acerca a
;    e - 2. e-por-fraccion-continua: 2 más la fracción de k términos.
; (fraccion-continua (lambda (i) 1) (lambda (i) 1) 5) ; ⇒ 5/8
; (e-por-fraccion-continua 5) ; ⇒ 87/32

; firma: (natural -> numero) (natural -> numero) natural -> numero
(define (fraccion-continua n d k)
  ...)

; firma: (natural -> numero) (natural -> numero) natural -> numero
(define (fraccion-continua-iterativa n d k)
  ...)

; firma: natural -> natural
(define (denominador-de-euler i)
  ...)

; firma: natural -> numero
(define (e-por-fraccion-continua k)
  ...)
;;; solucion
; desde: la fracción que empieza en el término i,
;   Ni / (Di + Ni+1 / (… + Nk / Dk)), y 0 cuando i pasó de k.
; firma: (natural -> numero) (natural -> numero) natural -> numero
(define (fraccion-continua n d k)
  (define (desde i)
    (if (> i k)
        0
        (/ (n i) (+ (d i) (desde (+ i 1))))))
  (desde 1))

; Invariante: resultado es la fracción que empieza en el término i + 1.
; firma: (natural -> numero) (natural -> numero) natural -> numero
(define (fraccion-continua-iterativa n d k)
  (let hacia-arriba ((i k) (resultado 0))
    (if (= i 0)
        resultado
        (hacia-arriba (- i 1) (/ (n i) (+ (d i) resultado))))))

; firma: natural -> natural
(define (denominador-de-euler i)
  (if (= (remainder i 3) 2)
      (/ (* 2 (+ i 1)) 3)
      1))

; firma: natural -> numero
(define (e-por-fraccion-continua k)
  (+ 2 (fraccion-continua (lambda (i) 1) denominador-de-euler k)))
;;; alternativa con-let-con-nombre
; La recursiva con un let con nombre en lugar de la definición interna:
; la llamada a desde no está en posición de cola, porque queda pendiente
; la división.
; firma: (natural -> numero) (natural -> numero) natural -> numero
(define (fraccion-continua n d k)
  (let desde ((i 1))
    (if (> i k)
        0
        (/ (n i) (+ (d i) (desde (+ i 1)))))))

; La iterativa con una definición interna con dos parámetros.
; firma: (natural -> numero) (natural -> numero) natural -> numero
(define (fraccion-continua-iterativa n d k)
  (define (hacia-arriba i resultado)
    (if (= i 0)
        resultado
        (hacia-arriba (- i 1) (/ (n i) (+ (d i) resultado)))))
  (hacia-arriba k 0))

; firma: natural -> natural
(define (denominador-de-euler i)
  (if (= (remainder (+ i 1) 3) 0)
      (* 2 (quotient (+ i 1) 3))
      1))

; firma: natural -> numero
(define (e-por-fraccion-continua k)
  (+ 2 (fraccion-continua-iterativa (lambda (i) 1) denominador-de-euler k)))
;;; pruebas
(define phi (/ (+ 1 (sqrt 5.0)) 2))
(probar "A: un término" (fraccion-continua (lambda (i) 1) (lambda (i) 1) 1) 1)
(probar "A: cinco términos de unos" (fraccion-continua (lambda (i) 1) (lambda (i) 1) 5) 5/8)
(probar "A: diez términos de unos" (fraccion-continua (lambda (i) 1) (lambda (i) 1) 10) 55/89)
(probar "A: denominadores 2" (fraccion-continua (lambda (i) 1) (lambda (i) 2) 3) 5/12)
(probar "A: numeradores i" (fraccion-continua (lambda (i) i) (lambda (i) 1) 3) 2/3)
(probar "A: denominadores i" (fraccion-continua (lambda (i) 1) (lambda (i) i) 3) 7/10)
(probar-aprox "A: 1/φ con veinte términos"
              (fraccion-continua (lambda (i) 1.0) (lambda (i) 1.0) 20) (/ 1 phi) 1e-6)
(probar "B: un término" (fraccion-continua-iterativa (lambda (i) 1) (lambda (i) 1) 1) 1)
(probar "B: diez términos de unos"
        (fraccion-continua-iterativa (lambda (i) 1) (lambda (i) 1) 10) 55/89)
(probar "B: numeradores i" (fraccion-continua-iterativa (lambda (i) i) (lambda (i) 1) 3) 2/3)
(probar "B: denominadores i, de abajo hacia arriba"
        (fraccion-continua-iterativa (lambda (i) 1) (lambda (i) i) 3) 7/10)
(probar-aprox "B: 1/φ con veinte términos"
              (fraccion-continua-iterativa (lambda (i) 1.0) (lambda (i) 1.0) 20) (/ 1 phi) 1e-6)
(probar "B: lo mismo que la recursiva"
        (fraccion-continua-iterativa (lambda (i) (* i i)) (lambda (i) (+ i 1)) 8)
        (fraccion-continua (lambda (i) (* i i)) (lambda (i) (+ i 1)) 8))
(probar "C: los once primeros denominadores" (map denominador-de-euler '(1 2 3 4 5 6 7 8 9 10 11))
        '(1 2 1 1 4 1 1 6 1 1 8))
(probar "C: el denominador 32" (denominador-de-euler 32) 22)
(probar "C: e con cinco términos" (e-por-fraccion-continua 5) 87/32)
(probar "C: e con un término" (e-por-fraccion-continua 1) 3)
(probar-aprox "C: e con quince términos"
              (exact->inexact (e-por-fraccion-continua 15)) 2.718281828459045 1e-9)
