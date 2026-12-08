; fuentes: TSPL-2.6.3, 61A-H4.X1
;;; propuesto
; componer, del ejemplo 5-5-componer, ya está escrita.
; A. Con componer, car y cdr, y sin nombrar la lista, las combinaciones
;    de car y cdr de R5RS: las cuatro de dos niveles (caar, cadr, cdar,
;    cddr); cuatro de tres (caddr, cdddr, caadr, cddar), y dos de cuatro
;    (cadddr, cddddr). Cada una se llama como la de R5RS, con -compuesta
;    al final, y puede usar las anteriores.
; B. selector-de: recibe el nombre de una de esas combinaciones como
;    símbolo (una c, una o más letras a y d, y una r, con cualquier
;    cantidad de letras) y devuelve la función que le corresponde. La
;    letra de más a la derecha es la que se aplica primero.
; (cadr-compuesta '(a b c))                        ; ⇒ b
; (cddar-compuesta '((a b c) d))                   ; ⇒ (c)
; ((selector-de 'caddr) '(a b c d))                ; ⇒ c
; ((selector-de 'cadadadr) '(0 (1 (2 (3)))))       ; ⇒ (3)

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (par-de (par-de a b) c) -> a
(define caar-compuesta
  ...)

; firma: (lista-de a) -> a
(define cadr-compuesta
  ...)

; firma: (par-de (par-de a b) c) -> b
(define cdar-compuesta
  ...)

; firma: (lista-de a) -> (lista-de a)
(define cddr-compuesta
  ...)

; firma: (lista-de a) -> a
(define caddr-compuesta
  ...)

; firma: (lista-de a) -> (lista-de a)
(define cdddr-compuesta
  ...)

; firma: (lista-de (lista-de a)) -> a
(define caadr-compuesta
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define cddar-compuesta
  ...)

; firma: (lista-de a) -> a
(define cadddr-compuesta
  ...)

; firma: (lista-de a) -> (lista-de a)
(define cddddr-compuesta
  ...)

; firma: simbolo -> (a -> b)
(define (selector-de nombre)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; A. Las letras se leen de izquierda a derecha, y las funciones se
; aplican de derecha a izquierda: cadr es car después de cdr.
; firma: (par-de (par-de a b) c) -> a
(define caar-compuesta (componer car car))

; firma: (lista-de a) -> a
(define cadr-compuesta (componer car cdr))

; firma: (par-de (par-de a b) c) -> b
(define cdar-compuesta (componer cdr car))

; firma: (lista-de a) -> (lista-de a)
(define cddr-compuesta (componer cdr cdr))

; Tres niveles: la primera letra, después de la de dos niveles que forman
; las otras dos.
; firma: (lista-de a) -> a
(define caddr-compuesta (componer car cddr-compuesta))

; firma: (lista-de a) -> (lista-de a)
(define cdddr-compuesta (componer cdr cddr-compuesta))

; firma: (lista-de (lista-de a)) -> a
(define caadr-compuesta (componer car cadr-compuesta))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define cddar-compuesta (componer cdr cdar-compuesta))

; firma: (lista-de a) -> a
(define cadddr-compuesta (componer car cdddr-compuesta))

; firma: (lista-de a) -> (lista-de a)
(define cddddr-compuesta (componer cdr cdddr-compuesta))

; B. Las letras que siguen a la c, hasta la r: cada a o d es car o cdr,
; después de la función de las letras que le siguen. Al llegar a la r no
; queda nada por aplicar: la identidad.
; firma: (lista-de caracter) -> (a -> b)
(define (selector-de-letras letras)
  (cond ((char=? (car letras) #\r) (lambda (x) x))
        ((char=? (car letras) #\a) (componer car (selector-de-letras (cdr letras))))
        (else (componer cdr (selector-de-letras (cdr letras))))))

; firma: simbolo -> (a -> b)
(define (selector-de nombre)
  (selector-de-letras (cdr (string->list (symbol->string nombre)))))
;;; alternativa por-la-derecha
; A: cada una es la última letra aplicada primero, y después la
; combinación de las demás letras.
; B: la composición se arma de izquierda a derecha, con un acumulador:
; empieza con la identidad, y cada letra nueva se compone a la derecha,
; porque se aplica antes que las ya leídas.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (par-de (par-de a b) c) -> a
(define caar-compuesta (componer car car))

; firma: (lista-de a) -> a
(define cadr-compuesta (componer car cdr))

; firma: (par-de (par-de a b) c) -> b
(define cdar-compuesta (componer cdr car))

; firma: (lista-de a) -> (lista-de a)
(define cddr-compuesta (componer cdr cdr))

; firma: (lista-de a) -> a
(define caddr-compuesta (componer cadr-compuesta cdr))

; firma: (lista-de a) -> (lista-de a)
(define cdddr-compuesta (componer cddr-compuesta cdr))

; firma: (lista-de (lista-de a)) -> a
(define caadr-compuesta (componer caar-compuesta cdr))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define cddar-compuesta (componer cddr-compuesta car))

; firma: (lista-de a) -> a
(define cadddr-compuesta (componer caddr-compuesta cdr))

; firma: (lista-de a) -> (lista-de a)
(define cddddr-compuesta (componer cdddr-compuesta cdr))

; firma: simbolo -> (a -> b)
(define (selector-de nombre)
  (let armada ((letras (cdr (string->list (symbol->string nombre))))
               (funcion (lambda (x) x)))
    (cond ((char=? (car letras) #\r) funcion)
          ((char=? (car letras) #\a) (armada (cdr letras) (componer funcion car)))
          (else (armada (cdr letras) (componer funcion cdr))))))
;;; alternativa nombrando-el-dato
; Sin componer: cada combinación recibe la lista con nombre, y la función
; de B recorre las letras al revés, aplicando cada una al dato.
; firma: (par-de (par-de a b) c) -> a
(define (caar-compuesta x) (car (car x)))

; firma: (lista-de a) -> a
(define (cadr-compuesta x) (car (cdr x)))

; firma: (par-de (par-de a b) c) -> b
(define (cdar-compuesta x) (cdr (car x)))

; firma: (lista-de a) -> (lista-de a)
(define (cddr-compuesta x) (cdr (cdr x)))

; firma: (lista-de a) -> a
(define (caddr-compuesta x) (car (cdr (cdr x))))

; firma: (lista-de a) -> (lista-de a)
(define (cdddr-compuesta x) (cdr (cdr (cdr x))))

; firma: (lista-de (lista-de a)) -> a
(define (caadr-compuesta x) (car (car (cdr x))))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (cddar-compuesta x) (cdr (cdr (car x))))

; firma: (lista-de a) -> a
(define (cadddr-compuesta x) (car (cdr (cdr (cdr x)))))

; firma: (lista-de a) -> (lista-de a)
(define (cddddr-compuesta x) (cdr (cdr (cdr (cdr x)))))

; Las letras entre la c y la r, de la última a la primera: cada una se
; aplica al resultado de las anteriores.
; firma: (lista-de caracter) a -> b
(define (aplicadas letras x)
  (cond ((null? letras) x)
        ((char=? (car letras) #\a) (aplicadas (cdr letras) (car x)))
        (else (aplicadas (cdr letras) (cdr x)))))

; firma: simbolo -> (a -> b)
(define (selector-de nombre)
  (lambda (x)
    (aplicadas (cdr (reverse (cdr (string->list (symbol->string nombre))))) x)))
;;; pruebas
; Un árbol de pares completo de cuatro niveles: todas las combinaciones
; de hasta cuatro letras están definidas.
(define pares-4
  '((((a . b) . (c . d)) . ((e . f) . (g . h)))
    . (((i . j) . (k . l)) . ((m . n) . (o . p)))))
(define lista-larga '((1 2 3) (4 5) 6 7 8 9))
(define dos-niveles (list caar-compuesta cadr-compuesta cdar-compuesta cddr-compuesta))
(define tres-y-cuatro
  (list caddr-compuesta cdddr-compuesta caadr-compuesta cddar-compuesta
        cadddr-compuesta cddddr-compuesta))
(probar "A: las de dos niveles, en un árbol de pares"
        (map (lambda (f) (f pares-4)) dos-niveles)
        (map (lambda (f) (f pares-4)) (list caar cadr cdar cddr)))
(probar "A: las de dos niveles, en una lista"
        (map (lambda (f) (f lista-larga)) dos-niveles)
        (list (caar lista-larga) (cadr lista-larga) (cdar lista-larga) (cddr lista-larga)))
(probar "A: las de tres y cuatro niveles, en un árbol de pares"
        (map (lambda (f) (f pares-4)) tres-y-cuatro)
        (map (lambda (f) (f pares-4)) (list caddr cdddr caadr cddar cadddr cddddr)))
(probar "A: cadr-compuesta" (cadr-compuesta '(a b c)) 'b)
(probar "A: cddar-compuesta" (cddar-compuesta '((a b c) d)) '(c))
(probar "A: caadr-compuesta" (caadr-compuesta '(x (y z))) 'y)
(probar "A: cadddr-compuesta, el cuarto" (cadddr-compuesta '(a b c d e)) 'd)
(probar "A: cddddr-compuesta" (cddddr-compuesta '(a b c d e)) '(e))
(probar-error "A: caddr-compuesta de una lista corta" (caddr-compuesta '(a b)))
(probar "B: las de dos niveles"
        (map (lambda (s) ((selector-de s) pares-4)) '(caar cadr cdar cddr))
        (map (lambda (f) (f pares-4)) (list caar cadr cdar cddr)))
(probar "B: las ocho de tres niveles"
        (map (lambda (s) ((selector-de s) pares-4))
             '(caaar caadr cadar caddr cdaar cdadr cddar cdddr))
        (map (lambda (f) (f pares-4))
             (list caaar caadr cadar caddr cdaar cdadr cddar cdddr)))
(probar "B: algunas de cuatro niveles"
        (map (lambda (s) ((selector-de s) pares-4))
             '(caaaar cadadr cdadar cddddr cdaddr caddar))
        (map (lambda (f) (f pares-4))
             (list caaaar cadadr cdadar cddddr cdaddr caddar)))
(probar "B: una letra" (list ((selector-de 'car) '(a b)) ((selector-de 'cdr) '(a b)))
        '(a (b)))
(probar "B: el ejemplo de caddr" ((selector-de 'caddr) '(a b c d)) 'c)
(probar "B: seis letras" ((selector-de 'cadadadr) '(0 (1 (2 (3))))) '(3))
(probar "B: cinco cdr" ((selector-de 'cdddddr) '(1 2 3 4 5 6)) '(6))
(probar "B: dos selectores a la vez"
        (let ((tercero (selector-de 'caddr)) (resto-del-primero (selector-de 'cdar)))
          (list (tercero lista-larga) (resto-del-primero lista-larga)))
        '(6 (2 3)))
(probar "B: da un procedimiento" (procedure? (selector-de 'cadr)) #t)
(probar-error "B: aplicada a una lista corta" ((selector-de 'cadddr) '(a b)))
