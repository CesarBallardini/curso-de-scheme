; fuentes: TSPL-3.6-ej1
;;; propuesto
; Las notas de un curso son conceptos, escritos con una letra: s
; (sobresaliente) vale 10 puntos, d (distinguido) 8, b (bueno) 6, a
; (aprobado) 4 e i (insuficiente) 2. Una x marca una evaluación a la que
; el alumno faltó: no está en la tabla y no cuenta para el promedio.
; promedio-de-letras: el promedio de los puntos de las notas que están en
; la tabla puntos-por-letra. La lista tiene al menos una nota que no es x.
; letra-del-promedio: la letra de un promedio según la tabla
; letras-por-minimo, que va del mínimo más alto al más bajo: la de la
; primera fila cuyo mínimo no supera el promedio.
; valor-de, de la sección, ya está escrita.
; (promedio-de-letras '(s b x d)) ; ⇒ 8
; (letra-del-promedio 8) ; ⇒ d

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define puntos-por-letra '((s . 10) (d . 8) (b . 6) (a . 4) (i . 2)))

(define letras-por-minimo '((9 . s) (7 . d) (5 . b) (4 . a) (0 . i)))

; firma: (lista-de simbolo) -> numero
(define (promedio-de-letras notas)
  ...)

; firma: numero -> simbolo
(define (letra-del-promedio promedio)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define puntos-por-letra '((s . 10) (d . 8) (b . 6) (a . 4) (i . 2)))

(define letras-por-minimo '((9 . s) (7 . d) (5 . b) (4 . a) (0 . i)))

; notas-que-cuentan: las notas que son claves de la tabla de puntos; las
; x quedan afuera.
; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (notas-que-cuentan notas)
  (cond ((null? notas) '())
        ((assq (car notas) puntos-por-letra)
         (cons (car notas) (notas-que-cuentan (cdr notas))))
        (else (notas-que-cuentan (cdr notas)))))

; suma-de-puntos: la suma de los puntos de cada nota, según la tabla.
; firma: (lista-de simbolo) -> natural
(define (suma-de-puntos notas)
  (if (null? notas)
      0
      (+ (valor-de (car notas) puntos-por-letra 0)
         (suma-de-puntos (cdr notas)))))

; firma: (lista-de simbolo) -> numero
(define (promedio-de-letras notas)
  (let ((validas (notas-que-cuentan notas)))
    (/ (suma-de-puntos validas) (length validas))))

; letra-desde: la letra de la primera fila de la tabla cuyo mínimo no
; supera el promedio, o #f si no hay ninguna.
; firma: numero (tabla-de numero simbolo) -> simbolo
(define (letra-desde promedio tabla)
  (cond ((null? tabla) #f)
        ((>= promedio (car (car tabla))) (cdr (car tabla)))
        (else (letra-desde promedio (cdr tabla)))))

; firma: numero -> simbolo
(define (letra-del-promedio promedio)
  (letra-desde promedio letras-por-minimo))
;;; alternativa una-pasada
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define puntos-por-letra '((s . 10) (d . 8) (b . 6) (a . 4) (i . 2)))

(define letras-por-minimo '((9 . s) (7 . d) (5 . b) (4 . a) (0 . i)))

; Una sola recorrida, con dos acumuladores. Invariante: suma es la suma
; de los puntos de las notas ya recorridas que cuentan, y cantidad,
; cuántas son.
; firma: (lista-de simbolo) natural natural -> numero
(define (promedio-desde notas suma cantidad)
  (cond ((null? notas) (/ suma cantidad))
        ((assq (car notas) puntos-por-letra)
         (promedio-desde (cdr notas)
                         (+ suma (valor-de (car notas) puntos-por-letra 0))
                         (+ cantidad 1)))
        (else (promedio-desde (cdr notas) suma cantidad))))

; firma: (lista-de simbolo) -> numero
(define (promedio-de-letras notas)
  (promedio-desde notas 0 0))

; firma: numero (tabla-de numero simbolo) -> simbolo
(define (letra-desde promedio tabla)
  (cond ((null? tabla) #f)
        ((>= promedio (car (car tabla))) (cdr (car tabla)))
        (else (letra-desde promedio (cdr tabla)))))

; firma: numero -> simbolo
(define (letra-del-promedio promedio)
  (letra-desde promedio letras-por-minimo))
;;; pruebas
(probar "un promedio entero" (promedio-de-letras '(s b x d)) 8)
(probar "un promedio fraccionario" (promedio-de-letras '(s b a b)) 13/2)
(probar "las x no cuentan" (promedio-de-letras '(x a x)) 4)
(probar "una sola nota" (promedio-de-letras '(i)) 2)
(probar "la letra de un promedio" (letra-del-promedio 8) 'd)
(probar "justo en un mínimo" (letra-del-promedio 7) 'd)
(probar "la nota más alta" (letra-del-promedio 10) 's)
(probar "un promedio fraccionario" (letra-del-promedio 13/2) 'b)
(probar "apenas debajo de aprobado" (letra-del-promedio 39/10) 'i)
(probar "cero" (letra-del-promedio 0) 'i)
(probar "las dos juntas" (letra-del-promedio (promedio-de-letras '(s d d x))) 'd)
(probar "aprobado justo" (letra-del-promedio (promedio-de-letras '(b i d i))) 'a)
