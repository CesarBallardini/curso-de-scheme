; fuentes: ML-6-ej3, DP-2.2-2, DP-ej-lambda
; Tres lambda que llaman a una función de dos argumentos con el primero
; fijo: sumar uno, duplicar, anteponer un cero.
(map (lambda (x) (+ 1 x)) '(4 0 9))            ; ⇒ (5 1 10)
(map (lambda (x) (* 2 x)) '(4 0 9))            ; ⇒ (8 0 18)
(map (lambda (l) (cons 0 l)) '((1 2) () (5)))  ; ⇒ ((0 1 2) (0) (0 5))

; Una sección fija uno de los dos argumentos de una función binaria y
; deja libre el otro. seccion-izquierda fija el primero.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; seccion-derecha fija el segundo.
; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

(map (seccion-izquierda + 1) '(4 0 9))         ; ⇒ (5 1 10)
(map (seccion-izquierda * 2) '(4 0 9))         ; ⇒ (8 0 18)
(map (seccion-izquierda cons 0) '((1 2) () (5))) ; ⇒ ((0 1 2) (0) (0 5))

; Si la operación no es conmutativa, el lado importa.
((seccion-izquierda - 10) 3)                   ; ⇒ 7
((seccion-derecha - 10) 3)                     ; ⇒ -7
((seccion-izquierda / 1) 4)                    ; ⇒ 1/4
((seccion-derecha / 2) 9)                      ; ⇒ 9/2

; sucesores, de la sección 3.5, sin lambda: map con una sección.
; firma: (lista-de numero) -> (lista-de numero)
(define (sucesores l)
  (map (seccion-izquierda + 1) l))

(sucesores '(1 5 -2))                          ; ⇒ (2 6 -1)

; Algunas secciones útiles, con lo que dan.
(map (seccion-izquierda - 0) '(3 -2 0))        ; ⇒ (-3 2 0)
(map (seccion-derecha - 1) '(3 -2 0))          ; ⇒ (2 -3 -1)
(map (seccion-derecha / 2) '(6 8 3))           ; ⇒ (3 4 3/2)
(map (seccion-izquierda = 0) '(3 0 -2))        ; ⇒ (#f #t #f)
(map (seccion-derecha < 0) '(3 0 -2))          ; ⇒ (#f #f #t)
(map (seccion-derecha cons '()) '(a b c))      ; ⇒ ((a) (b) (c))
(map (seccion-izquierda cons 'x) '(1 2))       ; ⇒ ((x . 1) (x . 2))
(map (seccion-derecha cons 'x) '(1 2))         ; ⇒ ((1 . x) (2 . x))

; pertenece?, de la sección 3.2: si x está en l.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Con el conjunto fijo a la derecha: ¿cada letra es una vocal?
(map (seccion-derecha pertenece? '(a e i o u)) '(c a s a))
                                               ; ⇒ (#f #t #f #t)
; Con el elemento fijo a la izquierda: ¿cada conjunto tiene una a?
(map (seccion-izquierda pertenece? 'a) '((a b) (c) () (b a)))
                                               ; ⇒ (#t #f #f #t)
