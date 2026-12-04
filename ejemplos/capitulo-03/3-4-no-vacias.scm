; fuentes: HtDP2e-ej-143, HtDP2e-ej-144, HtDP2e-ej-146, HtDP2e-ej-148, PDR-RES-006
; El promedio no tiene valor para la lista vacía. Hay tres salidas: dejar
; que la vacía dé un error, devolver #f, o pedir en el contrato una lista
; no vacía, otra definición de datos con su propia plantilla.

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; promedio: la suma dividida por la cantidad. Con la vacía divide 0 por 0.
; firma: (lista-de numero) -> numero
(define (promedio l)
  (/ (suma l) (largo l)))

(promedio '(8 6 7))                            ; ⇒ 7
(promedio '(8 6 7 6))                          ; ⇒ 27/4
(promedio '(8.5 6 7))                          ; ⇒ 7.166666666666667
(promedio '())                                 ; ⇒ error

; Primera salida: un valor que no es un número avisa que no hay promedio.
; firma: (lista-de numero) -> numero o #f
(define (promedio-o-falso l)
  (if (null? l)
      #f
      (promedio l)))

(promedio-o-falso '(8 6 7))                    ; ⇒ 7
(promedio-o-falso '())                         ; ⇒ #f

; Una lista no vacía es (list x), o (cons x l) con l una lista no vacía.
; El caso base es la lista de un elemento, y la plantilla lo reconoce
; mirando el cdr:
;   (define (f l)
;     (if (null? (cdr l))
;         ... (car l) ...
;         ... (car l) ... (f (cdr l)) ...))
; cantidad: la cantidad de elementos de una lista no vacía.
; firma: (lista-no-vacia-de a) -> numero
(define (cantidad l)
  (if (null? (cdr l))
      1
      (+ 1 (cantidad (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (suma-de-no-vacia l)
  (if (null? (cdr l))
      (car l)
      (+ (car l) (suma-de-no-vacia (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (promedio-de-no-vacia l)
  (/ (suma-de-no-vacia l) (cantidad l)))

(cantidad '(8 6 7))                            ; ⇒ 3
(cantidad '(8))                                ; ⇒ 1
(promedio-de-no-vacia '(8 6 7 6))              ; ⇒ 27/4
(cantidad '())                                 ; ⇒ error

; suma y largo sirven sin cambios para listas no vacías: una lista no
; vacía también es una lista.
(= (suma '(8 6 7)) (suma-de-no-vacia '(8 6 7))) ; ⇒ #t
(= (largo '(8 6 7)) (cantidad '(8 6 7)))       ; ⇒ #t
