; fuentes: CA-6.9, CA-6.10
;;; propuesto
; El estado de un juego de tres pilas de fichas tiene este contrato:
;   firma de estado: numero numero numero -> estado
;   firma de fichas: estado numero -> numero   (la pila 1, 2 o 3)
; Las ecuaciones que relacionan estado y fichas se escriben en la tabla de
; abajo. Elegir una representación y escribir estado y fichas, de modo que
; las cumplan. El cliente total-de-fichas usa solo el contrato.

(define (estado a b c)
  ...)

(define (fichas e i)
  ...)

; firma: estado -> numero
(define (total-de-fichas e)
  (+ (fichas e 1) (fichas e 2) (fichas e 3)))
;;; solucion
; Representación: una lista de tres números.
(define (estado a b c)
  (list a b c))

(define (fichas e i)
  (list-ref e (- i 1)))

; firma: estado -> numero
(define (total-de-fichas e)
  (+ (fichas e 1) (fichas e 2) (fichas e 3)))
;;; alternativa con-cond
; Representación: la misma lista, leída con cond.
(define (estado a b c)
  (list a b c))

(define (fichas e i)
  (cond ((= i 1) (car e))
        ((= i 2) (cadr e))
        (else (caddr e))))

; firma: estado -> numero
(define (total-de-fichas e)
  (+ (fichas e 1) (fichas e 2) (fichas e 3)))
;;; pruebas
(define (cumple-las-ecuaciones? hacer leer)
  (and (= (leer (hacer 4 0 7) 1) 4)
       (= (leer (hacer 4 0 7) 2) 0)
       (= (leer (hacer 4 0 7) 3) 7)
       (= (leer (hacer 2 2 9) 3) 9)
       (= (leer (hacer 5 1 5) 1) 5)))
(define (estado-como-procedimiento a b c)
  (lambda (i) (cond ((= i 1) a) ((= i 2) b) (else c))))
(define (fichas-de-procedimiento e i)
  (e i))
(probar "(fichas (estado 4 0 7) 1)" (fichas (estado 4 0 7) 1) 4)
(probar "(fichas (estado 4 0 7) 2)" (fichas (estado 4 0 7) 2) 0)
(probar "(fichas (estado 4 0 7) 3)" (fichas (estado 4 0 7) 3) 7)
(probar "dos pilas con la misma cantidad" (fichas (estado 3 3 8) 3) 8)
(probar "el cliente: (total-de-fichas (estado 4 0 7))" (total-de-fichas (estado 4 0 7)) 11)
(probar "la representación propia cumple las ecuaciones"
        (cumple-las-ecuaciones? estado fichas)
        #t)
(probar "otra representación, con procedimientos, cumple las mismas ecuaciones"
        (cumple-las-ecuaciones? estado-como-procedimiento fichas-de-procedimiento)
        #t)
;;; escribir
; ? El lado derecho de la ecuación de la pila 2, (fichas (estado a b c) 2) =
;   ..., con a = 4, b = 0 y c = 7: el valor que da la ecuación, sin usar
;   estado ni fichas.
0
; La ecuación es (fichas (estado a b c) 2) = b: la pila 2 es el segundo argumento del constructor.
; ? El lado derecho de (fichas (estado a b c) 3) con a = 4, b = 0 y c = 7.
7
; (fichas (estado a b c) 3) = c.
; ? El valor de (total-de-fichas (estado a b c)) con a = 2, b = 5 y c = 1,
;   calculado con las tres ecuaciones.
8
; Con las ecuaciones, (total-de-fichas (estado a b c)) = (+ a b c), sin importar la representación.
