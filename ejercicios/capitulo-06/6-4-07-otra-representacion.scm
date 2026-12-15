; fuentes: HtDP2e-ej-513
;;; propuesto
; Los términos como variantes etiquetadas, como en la sección 4.1: una
; variable es (var x), una abstracción (abs x m), con x un símbolo, y una
; aplicación (apl m n). Escribir para esta representación la misma
; interfaz del ejercicio 6-4-06, con el mismo significado.
;    (crea-variable 'x)                         ; ⇒ (var x)
;    (crea-abstraccion 'x (crea-variable 'x))   ; ⇒ (abs x (var x))
;    (termino? '(abs x (apl (var x) (var y))))  ; ⇒ #t
;    (termino? '(λ x x))                        ; ⇒ #f

; firma: valor -> booleano
(define (variable? t)
  ...)

; firma: valor -> booleano
(define (abstraccion? t)
  ...)

; firma: valor -> booleano
(define (aplicacion? t)
  ...)

; firma: termino -> simbolo
(define (nombre-de-variable t)
  ...)

; firma: termino -> simbolo
(define (parametro-de t)
  ...)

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
; Cada predicado mira la etiqueta y el largo. Una variable lleva además
; un símbolo: así variable? reconoce una variable bien formada, como en
; 6-4-06.
; firma: valor -> booleano
(define (variable? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'var)
       (symbol? (cadr t))))

; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'abs)))

; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'apl)))

; Detrás de la etiqueta, los campos: cadr y caddr.
; firma: termino -> simbolo
(define (nombre-de-variable t)
  (cadr t))

; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (cadr t))

; firma: termino -> termino
(define (operando-de t)
  (caddr t))

; firma: simbolo -> termino
(define (crea-variable x)
  (list 'var x))

; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'abs x m))

; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list 'apl m n))

; La de 6-4-06, salvo una línea: el parámetro ya no es un término
; variable sino un símbolo suelto.
; firma: valor -> booleano
(define (termino? t)
  (cond ((variable? t) #t)
        ((abstraccion? t)
         (and (symbol? (parametro-de t))
              (termino? (cuerpo-de t))))
        ((aplicacion? t)
         (and (termino? (operador-de t))
              (termino? (operando-de t))))
        (else #f)))
;;; alternativa la-misma-termino
; firma: valor -> booleano
(define (variable? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'var)
       (symbol? (cadr t))))

; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'abs)))

; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'apl)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  (cadr t))

; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (cadr t))

; firma: termino -> termino
(define (operando-de t)
  (caddr t))

; firma: simbolo -> termino
(define (crea-variable x)
  (list 'var x))

; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'abs x m))

; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list 'apl m n))

; El parámetro es un buen nombre si, convertido en variable, da una
; variable. Escrita así, termino? no mira la representación y sirve,
; letra por letra, en las dos: en la de 6-4-06, crea-variable devuelve
; el mismo símbolo.
; firma: valor -> booleano
(define (termino? t)
  (cond ((variable? t) #t)
        ((abstraccion? t)
         (and (variable? (crea-variable (parametro-de t)))
              (termino? (cuerpo-de t))))
        ((aplicacion? t)
         (and (termino? (operador-de t))
              (termino? (operando-de t))))
        (else #f)))
;;; alternativa con-case
; firma: valor -> booleano
(define (variable? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'var)
       (symbol? (cadr t))))

; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'abs)))

; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'apl)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  (cadr t))

; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (cadr t))

; firma: termino -> termino
(define (operando-de t)
  (caddr t))

; firma: simbolo -> termino
(define (crea-variable x)
  (list 'var x))

; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'abs x m))

; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list 'apl m n))

; El despacho por etiqueta de la sección 4.1: una cláusula de case por
; variante. El and de afuera descarta lo que no tiene etiqueta.
; firma: valor -> booleano
(define (termino? t)
  (and (pair? t)
       (case (car t)
         ((var) (variable? t))
         ((abs) (and (abstraccion? t)
                     (symbol? (parametro-de t))
                     (termino? (cuerpo-de t))))
         ((apl) (and (aplicacion? t)
                     (termino? (operador-de t))
                     (termino? (operando-de t))))
         (else #f))))
;;; pruebas
; Por la interfaz: las mismas pruebas del ejercicio 6-4-06, sin cambios.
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
; En esta representación: las listas etiquetadas.
(probar "una variable lleva su etiqueta" (crea-variable 'x) '(var x))
(probar "la abstracción como lista"
        (crea-abstraccion 'x (crea-aplicacion (crea-variable 'x) (crea-variable 'y)))
        '(abs x (apl (var x) (var y))))
(probar "la aplicación como lista"
        (crea-aplicacion (crea-variable 'f) (crea-abstraccion 'x (crea-variable 'x)))
        '(apl (var f) (abs x (var x))))
(probar "dos veces es un término"
        (termino? '(abs f (abs x (apl (var f) (apl (var f) (var x)))))) #t)
(probar "un símbolo suelto no es un término" (termino? 'x) #f)
(probar "la representación de 6-4-06 no sirve aquí" (termino? '(λ x x)) #f)
(probar "una variable sin nombre" (variable? '(var)) #f)
(probar "el nombre de una variable es un símbolo" (variable? '(var 5)) #f)
(probar "una variable con dos nombres" (termino? '(var x y)) #f)
(probar "el parámetro es un símbolo, no una variable"
        (termino? '(abs (var x) (var x))) #f)
(probar "una aplicación sin operando" (termino? '(apl (var f))) #f)
(probar "un cuerpo mal formado, adentro"
        (termino? '(apl (abs x (var x)) (abs y (y y)))) #f)
