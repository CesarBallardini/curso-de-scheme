; fuentes: WFM-ej-relativa, WFM-ej-derivada-numerica
;;; propuesto
; Un generador de aproximaciones (un flujo) y un selector que elige una
; (limite-con-tolerancia, del ejercicio 6-3-31) son dos piezas que se
; cambian por separado.
; A. limite-relativo: otro selector. El primer elemento b de s, desde el
;    segundo, tal que el cociente a/b con el anterior a difiere de 1 en
;    menos que la tolerancia. Se supone que ningún elemento es 0.
;    (limite-relativo 1/100 (cons 101 (delay (cons 100 (delay (cons 1001/10 (delay '())))))))
;                                         ; ⇒ 1001/10
; B. pendientes: otro generador. Las pendientes (f(x + h) - f(x)) / h,
;    con h = h0, h0/2, h0/4, ... Con iterado y mapa-flujo.
;    (primeros 3 (pendientes (lambda (x) (* x x)) 3 1))  ; ⇒ (7 13/2 25/4)
; C. pendiente-aproximada: la primera de las pendientes que difiere de
;    la anterior en menos que la tolerancia, con limite-con-tolerancia.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; iterado, del ejercicio 6-3-01.
(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

; limite-con-tolerancia, del ejercicio 6-3-31.
(define (limite-con-tolerancia tolerancia s)
  (let ((siguiente (cabeza (cola s))))
    (if (< (abs (- siguiente (cabeza s))) tolerancia)
        siguiente
        (limite-con-tolerancia tolerancia (cola s)))))

; firma: numero (flujo-de numero) -> numero
(define (limite-relativo tolerancia s)
  ...)

; firma: (numero -> numero) numero numero -> (flujo-de numero)
(define (pendientes f x h0)
  ...)

; firma: numero (numero -> numero) numero numero -> numero
(define (pendiente-aproximada tolerancia f x h0)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

(define (limite-con-tolerancia tolerancia s)
  (let ((siguiente (cabeza (cola s))))
    (if (< (abs (- siguiente (cabeza s))) tolerancia)
        siguiente
        (limite-con-tolerancia tolerancia (cola s)))))

; El mismo recorrido que limite-con-tolerancia: solo cambia la
; comparación.
(define (limite-relativo tolerancia s)
  (let ((siguiente (cabeza (cola s))))
    (if (< (abs (- (/ (cabeza s) siguiente) 1)) tolerancia)
        siguiente
        (limite-relativo tolerancia (cola s)))))

; Los incrementos, cada uno la mitad del anterior, y la pendiente de
; cada uno.
(define (pendientes f x h0)
  (mapa-flujo (lambda (h) (/ (- (f (+ x h)) (f x)) h))
              (iterado (lambda (h) (/ h 2)) h0)))

; El selector de siempre, sobre el generador nuevo.
(define (pendiente-aproximada tolerancia f x h0)
  (limite-con-tolerancia tolerancia (pendientes f x h0)))
;;; alternativa con-generador
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (limite-con-tolerancia tolerancia s)
  (let ((siguiente (cabeza (cola s))))
    (if (< (abs (- siguiente (cabeza s))) tolerancia)
        siguiente
        (limite-con-tolerancia tolerancia (cola s)))))

; Un recorrido que lleva el anterior. El cociente se compara sin
; dividir: |a - b| < tolerancia · |b| dice lo mismo que |a/b - 1| <
; tolerancia.
(define (limite-relativo tolerancia s)
  (let buscado ((anterior (cabeza s)) (resto (cola s)))
    (if (< (abs (- anterior (cabeza resto))) (* tolerancia (abs (cabeza resto))))
        (cabeza resto)
        (buscado (cabeza resto) (cola resto)))))

; Un generador que lleva el incremento como argumento. f(x) se calcula
; una sola vez.
(define (pendientes f x h0)
  (let ((en-x (f x)))
    (let desde ((h h0))
      (cons (/ (- (f (+ x h)) en-x) h)
            (delay (desde (/ h 2)))))))

(define (pendiente-aproximada tolerancia f x h0)
  (limite-con-tolerancia tolerancia (pendientes f x h0)))
;;; pruebas
(probar "A: un cociente que difiere de 1 justo en la tolerancia no alcanza"
        (limite-relativo 1/100 (cons 101 (delay (cons 100 (delay (cons 1001/10 (delay (/ 1 0))))))))
        1001/10)
(probar "A: no mira más allá del que devuelve"
        (limite-relativo 1/100 (cons 100 (delay (cons 110 (delay (cons 111 (delay (/ 1 0))))))))
        111)
(probar "A: la raíz de 2 por Newton"
        (limite-relativo 1/1000000 (let desde ((x 1)) (cons x (delay (desde (/ (+ x (/ 2 x)) 2))))))
        886731088897/627013566048)
(probar "A: aproximaciones de un número muy chico, 3/1000000"
        (limite-relativo 1/1000 (let desde ((y 1)) (cons y (delay (desde (/ (+ y 3/1000000) 2))))))
        1611612733/536870912000000)
(probar "A: aproximaciones de un número muy grande, 4000000000"
        (limite-relativo 1/1000 (let desde ((y 0)) (cons y (delay (desde (/ (+ y 4000000000) 2))))))
        3996093750)
(probar "B: las pendientes de x^2 en 3"
        (primeros 4 (pendientes (lambda (x) (* x x)) 3 1))
        '(7 13/2 25/4 49/8))
(probar "B: las pendientes de x^3 en 1"
        (primeros 4 (pendientes (lambda (x) (* x x x)) 1 1))
        '(7 19/4 61/16 217/64))
(probar "B: la primera pendiente no calcula las otras"
        (cabeza (pendientes (lambda (x) (if (and (> x 0) (< x 1)) (car '()) (* 2 x))) 0 1))
        2)
(probar "C: la pendiente de x^2 en 3"
        (pendiente-aproximada 1/100 (lambda (x) (* x x)) 3 1)
        769/128)
(probar "C: la pendiente de x^3 en 2"
        (pendiente-aproximada 1/1000 (lambda (x) (* x x x)) 2 1)
        805355521/67108864)
(probar "C: una recta tiene la misma pendiente con cualquier incremento"
        (pendiente-aproximada 1/1000 (lambda (x) (+ (* 5 x) 1)) 7 1/3)
        5)
