; fuentes: MK-ED-1..9, PY-fa17-hw11.find, ML-7.39, ML-7.76, WFM-ej-raiz-newton
;;; propuesto
; A. iterado: el flujo x, (f x), (f (f x)), ... Sin aplicar f más veces
;    de las que hacen falta para los elementos que se piden.
;    (primeros 5 (iterado (lambda (n) (* 2 n)) 1))  ; ⇒ (1 2 4 8 16)
; B. primero-en-flujo: el primer elemento de un flujo infinito que
;    cumple p. Se supone que alguno cumple: si ninguno cumple, la
;    búsqueda no termina.
;    (primero-en-flujo (lambda (n) (> n 100)) (iterado (lambda (n) (* 2 n)) 1))
;                                                  ; ⇒ 128
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (a -> a) a -> (flujo-de a)
(define (iterado f x)
  ...)

; firma: (a -> booleano) (flujo-de a) -> a
(define (primero-en-flujo p s)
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

; x, y la promesa de los iterados que empiezan en (f x).
; firma: (a -> a) a -> (flujo-de a)
(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

; Si la cabeza cumple, es ella; si no, se busca en la cola. Sin caso
; base para el flujo vacío: el flujo no termina.
; firma: (a -> booleano) (flujo-de a) -> a
(define (primero-en-flujo p s)
  (if (p (cabeza s))
      (cabeza s)
      (primero-en-flujo p (cola s))))
;;; alternativa implicito
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; Los iterados son x seguido del mapa de f sobre los iterados: un flujo
; definido a partir de sí mismo, como los naturales de la sección 6.2.
(define (iterado f x)
  (letrec ((iterados (cons x (delay (mapa-flujo f iterados)))))
    iterados))

(define (primero-en-flujo p s)
  (if (p (cabeza s))
      (cabeza s)
      (primero-en-flujo p (cola s))))
;;; pruebas
(probar "los naturales de 1 a 10"
        (primeros 10 (iterado (lambda (n) (+ n 1)) 1))
        '(1 2 3 4 5 6 7 8 9 10))
(probar "las potencias de 2"
        (primeros 8 (iterado (lambda (n) (* 2 n)) 1))
        '(1 2 4 8 16 32 64 128))
(probar "el primer elemento es x, sin aplicar f"
        (cabeza (iterado (lambda (n) (/ n 0)) 7))
        7)
(probar "iterados que no son números"
        (primeros 4 (iterado (lambda (l) (cons 'a l)) '()))
        '(() (a) (a a) (a a a)))
(probar "la primera potencia de 2 mayor que 1000"
        (primero-en-flujo (lambda (n) (> n 1000)) (iterado (lambda (n) (* 2 n)) 1))
        1024)
(probar "el primer natural cuyo cuadrado pasa de 50"
        (primero-en-flujo (lambda (n) (> (* n n) 50)) (iterado (lambda (n) (+ n 1)) 0))
        8)
(probar "si la cabeza cumple, no se mira la cola"
        (primero-en-flujo even? (cons 4 (delay (/ 1 0))))
        4)
(probar "la raíz de 2 por Newton, con error del cuadrado menor que una millonésima"
        (primero-en-flujo (lambda (x) (< (abs (- (* x x) 2)) 1/1000000))
                          (iterado (lambda (x) (/ (+ x (/ 2 x)) 2)) 1))
        665857/470832)
(probar "la órbita de una función sobre símbolos"
        (primero-en-flujo (lambda (s) (eq? s 'rojo))
                          (iterado (lambda (s) (if (eq? s 'verde) 'amarillo 'rojo)) 'verde))
        'rojo)
