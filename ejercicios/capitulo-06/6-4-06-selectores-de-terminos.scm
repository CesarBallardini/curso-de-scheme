; fuentes: HtDP2e-ej-512, C311-a2-5
;;; propuesto
; Un término es una variable (un símbolo distinto de λ), una abstracción
; (λ x m) o una aplicación (m n). Escribir la interfaz de los términos:
; - predicados: variable?, aplicacion? (lista de dos elementos cuyo
;   primero no es λ); abstraccion? ya está escrita;
; - selectores: nombre-de-variable (el símbolo de una variable),
;   cuerpo-de, operador-de y operando-de; parametro-de ya está escrita;
; - constructores: crea-variable, crea-abstraccion y crea-aplicacion;
; - termino?, que reconoce un término bien formado a cualquier
;   profundidad.
;    (crea-aplicacion 'f (crea-abstraccion 'x 'x))  ; ⇒ (f (λ x x))
;    (termino? '(λ x (x y)))                      ; ⇒ #t
;    (termino? '(λ x (x y z)))                    ; ⇒ #f

; firma: valor -> booleano
(define (variable? t)
  ...)

; abstraccion? y parametro-de, del ejercicio 1-9-05.
; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: valor -> booleano
(define (aplicacion? t)
  ...)

; firma: termino -> simbolo
(define (nombre-de-variable t)
  ...)

; firma: termino -> simbolo
(define (parametro-de abstraccion)
  (cadr abstraccion))

; firma: termino -> termino
(define (cuerpo-de t)
  ...)

; firma: termino -> termino
(define (operador-de t)
  ...)

; firma: termino -> termino
(define (operando-de t)
  ...)

; firma: simbolo -> termino
(define (crea-variable x)
  ...)

; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  ...)

; firma: termino termino -> termino
(define (crea-aplicacion m n)
  ...)

; firma: valor -> booleano
(define (termino? t)
  ...)
;;; solucion
; Una variable es un símbolo cualquiera salvo λ, que marca las
; abstracciones.
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))

; Una variable es su propio nombre.
; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> simbolo
(define (parametro-de abstraccion)
  (cadr abstraccion))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; firma: simbolo -> termino
(define (crea-variable x)
  x)

; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))

; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; Un caso por tipo de término, y en cada uno se miran las partes.
; firma: valor -> booleano
(define (termino? t)
  (cond ((variable? t) #t)
        ((abstraccion? t)
         (and (variable? (parametro-de t))
              (termino? (cuerpo-de t))))
        ((aplicacion? t)
         (and (termino? (operador-de t))
              (termino? (operando-de t))))
        (else #f)))
;;; alternativa una-expresion
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> simbolo
(define (parametro-de abstraccion)
  (cadr abstraccion))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; firma: simbolo -> termino
(define (crea-variable x)
  x)

; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))

; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; La misma definición por casos, como una sola expresión lógica: un
; término es una variable, o una abstracción bien formada, o una
; aplicación bien formada.
; firma: valor -> booleano
(define (termino? t)
  (or (variable? t)
      (and (abstraccion? t)
           (variable? (parametro-de t))
           (termino? (cuerpo-de t)))
      (and (aplicacion? t)
           (termino? (operador-de t))
           (termino? (operando-de t)))))
;;; pruebas
; Por la interfaz: valen para cualquier representación (6-4-07).
(probar "una variable construida" (variable? (crea-variable 'x)) #t)
(probar "una aplicación no es una variable"
        (variable? (crea-aplicacion (crea-variable 'f) (crea-variable 'a))) #f)
(probar "una abstracción construida"
        (abstraccion? (crea-abstraccion 'x (crea-variable 'x))) #t)
(probar "una variable no es una abstracción" (abstraccion? (crea-variable 'x)) #f)
(probar "una aplicación construida"
        (aplicacion? (crea-aplicacion (crea-variable 'f) (crea-variable 'a))) #t)
(probar "una abstracción no es una aplicación"
        (aplicacion? (crea-abstraccion 'x (crea-variable 'x))) #f)
(probar "el nombre de una variable" (nombre-de-variable (crea-variable 'w)) 'w)
(probar "el parámetro" (parametro-de (crea-abstraccion 'y (crea-variable 'z))) 'y)
(probar "el cuerpo"
        (cuerpo-de (crea-abstraccion 'y (crea-aplicacion (crea-variable 'y) (crea-variable 'y))))
        (crea-aplicacion (crea-variable 'y) (crea-variable 'y)))
(probar "el operador"
        (operador-de (crea-aplicacion (crea-abstraccion 'x (crea-variable 'x)) (crea-variable 'a)))
        (crea-abstraccion 'x (crea-variable 'x)))
(probar "el operando"
        (operando-de (crea-aplicacion (crea-variable 'f) (crea-abstraccion 'x (crea-variable 'x))))
        (crea-abstraccion 'x (crea-variable 'x)))
(probar "dos variables con el mismo nombre son iguales"
        (equal? (crea-variable 'x) (crea-variable 'x)) #t)
(probar "termino? de dos veces, construido"
        (termino? (crea-abstraccion 'f
                   (crea-abstraccion 'x
                    (crea-aplicacion (crea-variable 'f)
                                     (crea-aplicacion (crea-variable 'f) (crea-variable 'x))))))
        #t)
(probar "termino? de una aplicación construida"
        (termino? (crea-aplicacion (crea-abstraccion 'x (crea-variable 'x)) (crea-variable 'y)))
        #t)
(probar "termino?: el parámetro no es una variable"
        (termino? (crea-abstraccion "x" (crea-variable 'x))) #f)
(probar "termino?: un número en el cuerpo"
        (termino? (crea-abstraccion 'x (crea-aplicacion (crea-variable 'f) 3))) #f)
(probar "termino?: una cadena como operando"
        (termino? (crea-aplicacion (crea-variable 'f) "a")) #f)
(probar "termino? de un número" (termino? 42) #f)
(probar "termino? de una cadena" (termino? "x") #f)
(probar "termino? de la lista vacía" (termino? '()) #f)
; En esta representación: los términos del ★ 6-4-01, como listas.
(probar "una variable es un símbolo" (crea-variable 'x) 'x)
(probar "la abstracción como lista" (crea-abstraccion 'x (crea-aplicacion 'x 'y)) '(λ x (x y)))
(probar "la aplicación como lista" (crea-aplicacion 'f '(λ x x)) '(f (λ x x)))
(probar "λ no es una variable" (variable? 'λ) #f)
(probar "(λ x) no es una aplicación" (aplicacion? '(λ x)) #f)
(probar "una lista de tres no es una aplicación" (aplicacion? '(x y z)) #f)
(probar "x es un término" (termino? 'x) #t)
(probar "λx.(x y) es un término" (termino? '(λ x (x y))) #t)
(probar "(λx.x λy.y) es un término" (termino? '((λ x x) (λ y y))) #t)
(probar "((a b) (c d)) es un término" (termino? '((a b) (c d))) #t)
(probar "λf.λx.(f (f x)) es un término" (termino? '(λ f (λ x (f (f x))))) #t)
(probar "(x y z) no es un término" (termino? '(x y z)) #f)
(probar "dos parámetros en una lista" (termino? '(λ (x y) x)) #f)
(probar "una abstracción sin cuerpo" (termino? '(λ x)) #f)
(probar "una abstracción con dos cuerpos" (termino? '(λ x x x)) #f)
(probar "un cuerpo que no es un término" (termino? '(λ x (x y z))) #f)
(probar "un operando mal formado, adentro" (termino? '((λ x x) (λ 5 x))) #f)
(probar "λ sola no es un término" (termino? 'λ) #f)
