; fuentes: CS3-fa91-f-P1, CS3-sp92-f-P7a, FT98-PS2-C4, FT98-PS2-T3
;;; propuesto
; plegar-derecha, plegar-izquierda, acumula y filtrar ya están
; escritas. Ninguna función se llama a sí misma: se usan map, filtrar y
; plegados.
; A. promedio-ponderado: cada materia es un par (nota . horas); el
;    promedio de las notas, donde cada una pesa sus horas. La lista no
;    es vacía.
; B. prioridad-maxima: la mayor prioridad de una lista de reglas; 0 si
;    no hay reglas (las prioridades son naturales positivos).
; C. precio-maximo: el mayor precio de una lista de productos
;    (nombre . precio), 0 si es vacía, con acumula. mas-caro: el
;    producto entero de mayor precio, de una lista no vacía; con un
;    empate, el primero.
; D. suma-de-cubos-de-impares: la suma de los cubos de los impares de
;    una lista de enteros.
; (promedio-ponderado '((4 . 2) (9 . 3)))     ; ⇒ 7
; (mas-caro '((te . 900) (cafe . 4200)))      ; ⇒ (cafe . 4200)
; (suma-de-cubos-de-impares '(1 2 3))         ; ⇒ 28

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (acumula f inicial)
  (lambda (l) (plegar-derecha f inicial l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Una regla de un sistema experto: su nombre, la condición y la acción
; (símbolos que aquí no se usan) y su prioridad.
; firma: simbolo simbolo simbolo natural-positivo -> regla
(define (crea-regla nombre condicion accion prioridad)
  (list 'regla nombre condicion accion prioridad))

; firma: regla -> natural-positivo
(define (regla-prioridad r)
  (car (cddddr r)))

; firma: (lista-no-vacia-de (par-de numero numero)) -> numero
(define (promedio-ponderado materias)
  ...)

; firma: (lista-de regla) -> natural
(define (prioridad-maxima reglas)
  ...)

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (precio-maximo productos)
  ...)

; firma: (lista-no-vacia-de (par-de simbolo numero)) -> (par-de simbolo numero)
(define (mas-caro productos)
  ...)

; firma: (lista-de entero) -> entero
(define (suma-de-cubos-de-impares l)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (acumula f inicial)
  (lambda (l) (plegar-derecha f inicial l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo simbolo simbolo natural-positivo -> regla
(define (crea-regla nombre condicion accion prioridad)
  (list 'regla nombre condicion accion prioridad))

; firma: regla -> natural-positivo
(define (regla-prioridad r)
  (car (cddddr r)))

; A. Dos sumas: la de cada nota por sus horas, y la de las horas.
; firma: (lista-no-vacia-de (par-de numero numero)) -> numero
(define (promedio-ponderado materias)
  (/ (plegar-derecha + 0 (map (lambda (m) (* (car m) (cdr m))) materias))
     (plegar-derecha + 0 (map cdr materias))))

; B. Las prioridades, y la mayor; 0 no le gana a ninguna.
; firma: (lista-de regla) -> natural
(define (prioridad-maxima reglas)
  (plegar-derecha max 0 (map regla-prioridad reglas)))

; C. acumula da la función que pliega: se la aplica a los precios.
; firma: (lista-de (par-de simbolo numero)) -> numero
(define (precio-maximo productos)
  ((acumula max 0) (map cdr productos)))

; El primero es el valor de partida; uno nuevo lo reemplaza solo si es
; más caro, así que en un empate se queda el anterior.
; firma: (lista-no-vacia-de (par-de simbolo numero)) -> (par-de simbolo numero)
(define (mas-caro productos)
  (plegar-izquierda (lambda (mejor p) (if (> (cdr p) (cdr mejor)) p mejor))
                    (car productos)
                    (cdr productos)))

; D. Tres etapas: los impares, sus cubos, la suma.
; firma: (lista-de entero) -> entero
(define (suma-de-cubos-de-impares l)
  (plegar-derecha + 0 (map (lambda (x) (* x x x)) (filtrar odd? l))))
;;; alternativa un-solo-plegado
; Cada una con un solo recorrido: la lambda del plegado hace también el
; trabajo de map y de filtrar.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (acumula f inicial)
  (lambda (l) (plegar-derecha f inicial l)))

; firma: simbolo simbolo simbolo natural-positivo -> regla
(define (crea-regla nombre condicion accion prioridad)
  (list 'regla nombre condicion accion prioridad))

; firma: regla -> natural-positivo
(define (regla-prioridad r)
  (car (cddddr r)))

; Lo acumulado es el par (puntos . horas).
; firma: (lista-no-vacia-de (par-de numero numero)) -> numero
(define (promedio-ponderado materias)
  (let ((par (plegar-izquierda (lambda (par m)
                                 (cons (+ (car par) (* (car m) (cdr m)))
                                       (+ (cdr par) (cdr m))))
                               (cons 0 0)
                               materias)))
    (/ (car par) (cdr par))))

; firma: (lista-de regla) -> natural
(define (prioridad-maxima reglas)
  (plegar-derecha (lambda (r mayor) (max (regla-prioridad r) mayor)) 0 reglas))

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (precio-maximo productos)
  ((acumula (lambda (p mayor) (max (cdr p) mayor)) 0) productos))

; Por la derecha, con el último como valor de partida: en un empate gana
; el de más adelante, por eso la comparación es >=.
; firma: (lista-no-vacia-de (par-de simbolo numero)) -> (par-de simbolo numero)
(define (mas-caro productos)
  (plegar-derecha (lambda (p mejor) (if (>= (cdr p) (cdr mejor)) p mejor))
                  (car (reverse productos))
                  productos))

; firma: (lista-de entero) -> entero
(define (suma-de-cubos-de-impares l)
  (plegar-derecha (lambda (x suma) (if (odd? x) (+ (* x x x) suma) suma)) 0 l))
;;; pruebas
(define reglas
  (list (crea-regla 'helada 'bajo-cero 'cubrir 3)
        (crea-regla 'sequia 'sin-lluvia 'regar 7)
        (crea-regla 'plaga 'hojas-comidas 'fumigar 5)))
(define almacen '((yerba . 3500) (aceite . 4800) (harina . 1100) (queso . 4800)))
(probar "A: tres materias" (promedio-ponderado '((8 . 6) (6 . 4) (10 . 2))) 23/3)
(probar "A: dos materias" (promedio-ponderado '((4 . 2) (9 . 3))) 7)
(probar "A: una sola" (promedio-ponderado '((7 . 3))) 7)
(probar "A: horas iguales, el promedio simple" (promedio-ponderado '((6 . 4) (9 . 4))) 15/2)
(probar-error "A: sin materias, se divide por 0" (promedio-ponderado '()))
(probar "B: tres reglas" (prioridad-maxima reglas) 7)
(probar "B: sin reglas" (prioridad-maxima '()) 0)
(probar "B: la mayor al final"
        (prioridad-maxima (list (crea-regla 'a 'c 'x 1) (crea-regla 'b 'c 'y 9)))
        9)
(probar "C: el precio máximo" (precio-maximo almacen) 4800)
(probar "C: sin productos" (precio-maximo '()) 0)
(probar "C: el más caro" (mas-caro '((te . 900) (cafe . 4200) (mate . 2000))) '(cafe . 4200))
(probar "C: con un empate, el primero" (mas-caro almacen) '(aceite . 4800))
(probar "C: uno solo" (mas-caro '((sal . 600))) '(sal . 600))
(probar "C: el primero es el más caro" (mas-caro '((vino . 9000) (pan . 1200))) '(vino . 9000))
(probar "D: del 1 al 5" (suma-de-cubos-de-impares '(1 2 3 4 5)) 153)
(probar "D: sin impares" (suma-de-cubos-de-impares '(2 4 6)) 0)
(probar "D: la vacía" (suma-de-cubos-de-impares '()) 0)
(probar "D: con negativos" (suma-de-cubos-de-impares '(-3 3 -1)) -1)
