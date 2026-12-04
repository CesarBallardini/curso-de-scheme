; fuentes: HtDP2e-ej-300, HtDP2e-ej-301, HtDP2e-ej-303
;;; propuesto
; En el programa, cada lugar donde se liga x o y tiene una letra, de a
; a h, y cada aparición de x o de y que se usa tiene un número, de 1
; a 11. Las marcas van en los comentarios de la derecha.
(define x 5)                          ; a: x
(define (doble-mas x)                 ; b: el parámetro x
  (let ((y (* 2 x)))                  ; c: la y del let; 1: x
    (+ y x)))                         ; 2: y; 3: x
(define (suma-con y)                  ; d: el parámetro y
  (lambda (x)                         ; e: el parámetro x del lambda
    (+ x y)))                         ; 4: x; 5: y
(define (anidado x)                   ; f: el parámetro x
  ((lambda (x) (* x 10))              ; g: el parámetro x del lambda; 6: x
   (+ x 1)))                          ; 7: x
(define (cuenta-final)
  (+ x ((suma-con x) 1)))             ; 8: x; 9: x
(define (con-y)
  (let ((y x))                        ; h: la y del let; 10: x
    (doble-mas y)))                   ; 11: y

; Parte A. Para cada aparición, la letra de su ligadura: una lista de
; pares (aparición . letra), en cualquier orden, como '((1 . a) (2 . b)).
(define ligaduras
  '(...))
;;; solucion
(define x 5)
(define (doble-mas x)
  (let ((y (* 2 x)))
    (+ y x)))
(define (suma-con y)
  (lambda (x)
    (+ x y)))
(define (anidado x)
  ((lambda (x) (* x 10))
   (+ x 1)))
(define (cuenta-final)
  (+ x ((suma-con x) 1)))
(define (con-y)
  (let ((y x))
    (doble-mas y)))

(define ligaduras
  '((1 . b) (2 . c) (3 . b) (4 . e) (5 . d) (6 . g)
    (7 . f) (8 . a) (9 . a) (10 . a) (11 . h)))
;;; pruebas
(probar "A: aparición 1" (equal? (assv 1 ligaduras) '(1 . b)) #t)
(probar "A: aparición 2" (equal? (assv 2 ligaduras) '(2 . c)) #t)
(probar "A: aparición 3" (equal? (assv 3 ligaduras) '(3 . b)) #t)
(probar "A: aparición 4" (equal? (assv 4 ligaduras) '(4 . e)) #t)
(probar "A: aparición 5" (equal? (assv 5 ligaduras) '(5 . d)) #t)
(probar "A: aparición 6" (equal? (assv 6 ligaduras) '(6 . g)) #t)
(probar "A: aparición 7" (equal? (assv 7 ligaduras) '(7 . f)) #t)
(probar "A: aparición 8" (equal? (assv 8 ligaduras) '(8 . a)) #t)
(probar "A: aparición 9" (equal? (assv 9 ligaduras) '(9 . a)) #t)
(probar "A: aparición 10" (equal? (assv 10 ligaduras) '(10 . a)) #t)
(probar "A: aparición 11" (equal? (assv 11 ligaduras) '(11 . h)) #t)
;;; contexto
(define x 5)
(define (doble-mas x)
  (let ((y (* 2 x)))
    (+ y x)))
(define (suma-con y)
  (lambda (x)
    (+ x y)))
(define (anidado x)
  ((lambda (x) (* x 10))
   (+ x 1)))
(define (cuenta-final)
  (+ x ((suma-con x) 1)))
(define (con-y)
  (let ((y x))
    (doble-mas y)))
;;; predecir
; Parte B. El valor de cada expresión.
(anidado 4)    ; ⇒ 50
(cuenta-final) ; ⇒ 11
(con-y)        ; ⇒ 15
