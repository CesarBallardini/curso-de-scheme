; fuentes: C311-a2-6, C311-a2-7, C311-a2-8, C311-a2
;;; propuesto
; Una aparición de una variable es cada lugar donde está escrita, salvo
; el sitio de ligadura: el parámetro que sigue a una λ no cuenta.
; Escribir:
; - aparece?: si la variable x aparece en el término t;
; - variables-de: todas las apariciones de variables de t, de izquierda
;   a derecha, con repetidos;
; - variables-distintas: las mismas, sin repetidos, en el orden de su
;   primera aparición.
;    (aparece? 'x '(λ x y))                       ; ⇒ #f
;    (variables-de '((λ y (f f)) (f y)))          ; ⇒ (f f f y)
;    (variables-distintas '((λ y (f f)) (f y)))   ; ⇒ (f y)
; La interfaz de los términos, del ejercicio 6-4-06 (la parte que hace
; falta).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; sin-todos y sin-repetidos, del ejercicio 3-8-01.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: simbolo termino -> booleano
(define (aparece? x t)
  ...)

; firma: termino -> (lista-de simbolo)
(define (variables-de t)
  ...)

; firma: termino -> (conjunto-de simbolo)
(define (variables-distintas t)
  ...)
;;; solucion
; La interfaz de los términos, del ejercicio 6-4-06 (la parte que hace
; falta).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; sin-todos y sin-repetidos, del ejercicio 3-8-01.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; Un caso por tipo de término. El parámetro de una abstracción no se
; mira: solo su cuerpo.
; firma: simbolo termino -> booleano
(define (aparece? x t)
  (cond ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t) (aparece? x (cuerpo-de t)))
        (else (or (aparece? x (operador-de t))
                  (aparece? x (operando-de t))))))

; Las del operador, y después las del operando: de izquierda a derecha.
; firma: termino -> (lista-de simbolo)
(define (variables-de t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t) (variables-de (cuerpo-de t)))
        (else (append (variables-de (operador-de t))
                      (variables-de (operando-de t))))))

; firma: termino -> (conjunto-de simbolo)
(define (variables-distintas t)
  (sin-repetidos (variables-de t)))
;;; alternativa con-union
; La interfaz de los términos, del ejercicio 6-4-06 (la parte que hace
; falta).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; sin-todos y sin-repetidos, del ejercicio 3-8-01.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; Un caso por tipo de término. El parámetro de una abstracción no se
; mira: solo su cuerpo.
; firma: simbolo termino -> booleano
(define (aparece? x t)
  (cond ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t) (aparece? x (cuerpo-de t)))
        (else (or (aparece? x (operador-de t))
                  (aparece? x (operando-de t))))))

; Las del operador, y después las del operando: de izquierda a derecha.
; firma: termino -> (lista-de simbolo)
(define (variables-de t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t) (variables-de (cuerpo-de t)))
        (else (append (variables-de (operador-de t))
                      (variables-de (operando-de t))))))

; Una unión de conjuntos (sección 3.8), escrita con sin-repetidos: los
; dos juntos, cada elemento una vez, en el lugar de su primera aparición.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (sin-repetidos (append a b)))

; La misma recursión que variables-de, con union en lugar de append.
; firma: termino -> (conjunto-de simbolo)
(define (variables-distintas t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t) (variables-distintas (cuerpo-de t)))
        (else (union (variables-distintas (operador-de t))
                     (variables-distintas (operando-de t))))))
;;; alternativa desde-variables-de
; La interfaz de los términos, del ejercicio 6-4-06 (la parte que hace
; falta).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; sin-todos y sin-repetidos, del ejercicio 3-8-01.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; Las del operador, y después las del operando: de izquierda a derecha.
; firma: termino -> (lista-de simbolo)
(define (variables-de t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t) (variables-de (cuerpo-de t)))
        (else (append (variables-de (operador-de t))
                      (variables-de (operando-de t))))))

; x aparece en t si está en la lista de sus apariciones.
; firma: simbolo termino -> booleano
(define (aparece? x t)
  (if (memq x (variables-de t)) #t #f))

; firma: termino -> (conjunto-de simbolo)
(define (variables-distintas t)
  (sin-repetidos (variables-de t)))
;;; pruebas
(probar "una variable sola" (aparece? 'x 'x) #t)
(probar "otra variable" (aparece? 'x 'y) #f)
(probar "el sitio de ligadura no cuenta" (aparece? 'x '(λ x y)) #f)
(probar "en el cuerpo" (aparece? 'x '(λ y x)) #t)
(probar "en el operando del operando" (aparece? 'z '((f y) (g z))) #t)
(probar "en ninguna parte" (aparece? 'w '(λ f (λ x (f (f x))))) #f)
(probar "las de una variable" (variables-de 'x) '(x))
(probar "el parámetro no está" (variables-de '(λ x x)) '(x))
(probar "con repetidos, en orden" (variables-de '((λ y (f f)) (f y))) '(f f f y))
(probar "en un término más grande"
        (variables-de '(λ a ((λ b (c a)) (d (λ e (d c)))))) '(c a d d c))
(probar "una abstracción dentro de otra" (variables-de '(λ x (λ y (y y)))) '(y y))
(probar "distintas de una variable" (variables-distintas 'x) '(x))
(probar "distintas, sin repetidos" (variables-distintas '((λ y (f f)) (f y))) '(f y))
(probar "distintas, por primera aparición"
        (variables-distintas '(λ a ((λ b (c a)) (d (λ e (d c)))))) '(c a d))
(probar "distintas, de izquierda a derecha"
        (variables-distintas '((λ p (λ q (p q))) r)) '(p q r))
(probar "distintas, sin los parámetros" (variables-distintas '(λ x (λ y (y y)))) '(y))
