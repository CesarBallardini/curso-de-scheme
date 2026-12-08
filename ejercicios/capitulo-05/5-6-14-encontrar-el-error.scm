; fuentes: CS3-fa91-mt2-P3a, CS3-fa91-mt2-P3b, CS3-sp01-mt1-P4a, CS3-sp01-mt1-P4b
;;; propuesto
; Las dos funciones de abajo tienen errores. Encontrarlos y corregirlos.
; A. minimo: el menor número de una lista no vacía. Con algunas listas
;    da bien y con otras no.
;    (minimo '(4 9 2))                         ; ⇒ 2
;    (minimo '(2 9 4))                         ; ⇒ 2
; B. suma-de-cuadrados: la suma de los cuadrados de una lista; la de la
;    vacía es 0. Con (1 2 3) da 122, en lugar de 14.
;    (suma-de-cuadrados '(1 2 3))              ; ⇒ 14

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

; reduccion-derecha, del ejercicio 5-6-03.
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-derecha f) (cdr l))))))

; firma: numero numero -> numero
(define (menor-de-dos x y)
  (if (< x x) x y))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (plegar-izquierda menor-de-dos (car l) (cdr l)))

; firma: (lista-de numero) -> numero
(define (suma-de-cuadrados l)
  ((reduccion-derecha (lambda (total nuevo)
                        (+ total (* nuevo nuevo))))
   l))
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

; A. La comparación era (< x x), siempre falsa: menor-de-dos devolvía
; siempre y, y minimo, el último elemento.
; firma: numero numero -> numero
(define (menor-de-dos x y)
  (if (< x y) x y))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (plegar-izquierda menor-de-dos (car l) (cdr l)))

; B. Dos errores: plegar-derecha le pasa a f el elemento primero, y la
; reducción toma el último elemento como resultado parcial sin elevarlo
; al cuadrado. Con los parámetros en el orden del plegado y 0 como valor
; de la vacía, la suma sale bien, también con la vacía.
; firma: (lista-de numero) -> numero
(define (suma-de-cuadrados l)
  (plegar-derecha (lambda (nuevo total)
                    (+ total (* nuevo nuevo)))
                  0
                  l))
;;; alternativa por-la-izquierda
; La lambda original, con lo acumulado primero, es la que pide
; plegar-izquierda. Y el menor de dos es min, que ya existe.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (plegar-izquierda min (car l) (cdr l)))

; firma: (lista-de numero) -> numero
(define (suma-de-cuadrados l)
  (plegar-izquierda (lambda (total nuevo)
                      (+ total (* nuevo nuevo)))
                    0
                    l))
;;; alternativa con-map
; Primero los cuadrados, después la suma: una tubería.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (plegar-derecha min (car l) (cdr l)))

; firma: (lista-de numero) -> numero
(define (suma-de-cuadrados l)
  (plegar-derecha + 0 (map (lambda (x) (* x x)) l)))
;;; pruebas
(probar "A: el menor al final" (minimo '(4 9 2)) 2)
(probar "A: el menor al principio" (minimo '(2 9 4)) 2)
(probar "A: el menor en el medio" (minimo '(7 -3 5 6)) -3)
(probar "A: un solo elemento" (minimo '(8)) 8)
(probar "A: racionales" (minimo '(1/2 1/3 3/4)) 1/3)
(probar "B: la del enunciado" (suma-de-cuadrados '(1 2 3)) 14)
(probar "B: sin el 1, que esconde un error" (suma-de-cuadrados '(2 3)) 13)
(probar "B: un solo elemento también se eleva" (suma-de-cuadrados '(5)) 25)
(probar "B: la lista vacía" (suma-de-cuadrados '()) 0)
(probar "B: con negativos" (suma-de-cuadrados '(-4 3)) 25)
;;; contexto
; Las versiones con error, para las tablas.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: numero numero -> numero
(define (menor-de-dos-con-error x y)
  (if (< x x) x y))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo-con-error l)
  (plegar-izquierda menor-de-dos-con-error (car l) (cdr l)))
;;; predecir
(minimo-con-error '(4 9 2))                    ; ⇒ 2
; Da bien, pero por casualidad: el menor está al final.
(minimo-con-error '(2 9 4))                    ; ⇒ 4
; (< x x) siempre es falso, y menor-de-dos-con-error devuelve siempre su segundo argumento. El plegado termina con el último elemento.
;;; clasificar
; ¿Con cuáles listas minimo-con-error da el menor, aunque tenga el
; error?
; opciones: lo revela, no lo revela
"(5 3 1)"                                      ; ⇒ no lo revela
; El menor, 1, está al final.
"(1 3 5)"                                      ; ⇒ lo revela
; Da 5, el último.
"(6 2 6)"                                      ; ⇒ lo revela
"(3 8 3)"                                      ; ⇒ no lo revela
; El último, 3, es igual al menor: el resultado es correcto aunque la cuenta no lo sea.
"(7)"                                          ; ⇒ no lo revela
; Con un solo elemento, el plegado no llama a menor-de-dos-con-error.
"(9 4 4 2)"                                    ; ⇒ no lo revela
;;; clasificar
; opciones: las que tienen el menor al final, las ordenadas de menor a mayor, las de un solo elemento, las que tienen el menor al principio
"Las listas que no revelan el error de minimo-con-error" ; ⇒ las que tienen el menor al final
; Una lista de un elemento tiene el menor al final, y es solo un caso. Las ordenadas de menor a mayor lo revelan siempre que tengan dos elementos distintos.
;;; clasificar
; suma-de-cuadrados, la del bloque, da 122 con (1 2 3). ¿Qué da con
; (1 2 3) después de cada cambio, hecho solo?
; opciones: da 122, da 8, da 14, da un error
"Cambiar (total nuevo) por (nuevo total)"      ; ⇒ da 8
; Ahora el elemento se eleva al cuadrado, pero el último, 3, es el valor de partida y nunca se eleva: 3 + 4 + 1.
"Cambiar reduccion-derecha por plegar-derecha, con 0 como valor inicial" ; ⇒ da 122
; El 3 ya no es el valor de partida, pero los parámetros siguen al revés: (f 3 0) es 3, (f 2 3) es 2 + 9 y (f 1 11) es 1 + 121.
"Cambiar (total nuevo) por (nuevo total), y reduccion-derecha por plegar-derecha con 0" ; ⇒ da 14
; Los dos errores corregidos: 0 + 9, después + 4, después + 1.
"Cambiar reduccion-derecha por reduccion-izquierda" ; ⇒ da 14
; Da 14 por casualidad. Por la izquierda, el orden (total nuevo) es el bueno, pero el primer elemento es el valor de partida y no se eleva: (1 + 4) + 9. Como 1 al cuadrado es 1, no se nota; con (2 3) da 11 en lugar de 13.
