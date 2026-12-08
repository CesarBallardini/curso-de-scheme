; fuentes: 61A-H5.9, CS2500-S23-Lab11-1, CS2500-S23-Lab11-2, HtDP2e-ej-491
;;; contexto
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

; Distancias relativas a absolutas: cada número de la lista es la
; distancia desde el punto anterior, y el resultado, la distancia desde
; el principio. (5 3 4) da (5 8 12). Tres versiones, para listas no
; vacías.

; Cada distancia, delante de las siguientes corridas en ella.
; firma: (lista-no-vacia-de numero) -> (lista-de numero)
(define (absolutas-con-map l)
  (plegar-derecha (lambda (d resto) (cons d (map (lambda (x) (+ x d)) resto)))
                  '()
                  l))

; Dar vuelta el resto, plegarlo por la derecha desde el primero, y dar
; vuelta el resultado.
; firma: (lista-no-vacia-de numero) -> (lista-de numero)
(define (absolutas-con-reversa l)
  (reverse (plegar-derecha (lambda (d hechas) (cons (+ d (car hechas)) hechas))
                           (list (car l))
                           (reverse (cdr l)))))

; Por la izquierda, desde el primero, y dar vuelta el resultado.
; firma: (lista-no-vacia-de numero) -> (lista-de numero)
(define (absolutas l)
  (reverse (plegar-izquierda (lambda (hechas d) (cons (+ d (car hechas)) hechas))
                             (list (car l))
                             (cdr l))))
;;; predecir
(plegar-derecha / 1 '(4 2 6))                  ; ⇒ 12
; 4 / (2 / (6 / 1)) = 4 / (1/3).
(plegar-izquierda / 1 '(4 2 6))                ; ⇒ 1/48
; ((1 / 4) / 2) / 6: el 1 de partida queda adelante y se divide por todos.
(plegar-derecha list '() '(a b c))             ; ⇒ (a (b (c ())))
; list muestra la forma de las cuentas: anidadas hacia la derecha, con el valor inicial al fondo.
(plegar-izquierda list '() '(a b c))           ; ⇒ (((() a) b) c)
; Anidadas hacia la izquierda, con el valor inicial adentro de todo.
(plegar-derecha + 0 '(0.3 0.6 0.1))            ; ⇒ 1.0
; Primero 0.1 + 0, después 0.6 + 0.1, después 0.3 + 0.7.
(plegar-izquierda + 0 '(0.3 0.6 0.1))          ; ⇒ 0.9999999999999999
; Primero 0 + 0.3, después 0.3 + 0.6, que da 0.8999999999999999, y después + 0.1. Cada suma inexacta redondea, y el orden de las sumas cambia los redondeos.
(plegar-izquierda + 0 '(3/10 6/10 1/10))       ; ⇒ 1
; Con exactos no hay redondeo: las dos direcciones dan 1.
(absolutas-con-map '(5 3 4))                   ; ⇒ (5 8 12)
(absolutas-con-reversa '(5 3 4))               ; ⇒ (5 8 12)
(absolutas '(5 3 4))                           ; ⇒ (5 8 12)
; Las tres versiones dan lo mismo: cambia cuánto trabajo hacen.
;;; clasificar
; ¿Dan lo mismo (plegar-derecha f inicial l) y
; (plegar-izquierda f inicial l), con la misma f y el mismo inicial, para
; cualquier lista l?
; opciones: dan lo mismo, pueden dar distinto
"f es +, inicial es 0, con números exactos"    ; ⇒ dan lo mismo
; + es asociativa y 0 es neutro de los dos lados.
"f es *, inicial es 1, con números exactos"    ; ⇒ dan lo mismo
"f es -, inicial es 0"                         ; ⇒ pueden dar distinto
; La resta no es asociativa: (10 4 3) da 9 por la derecha y -17 por la izquierda.
"f es /, inicial es 1"                         ; ⇒ pueden dar distinto
"f es +, inicial es 0, con números inexactos"  ; ⇒ pueden dar distinto
; Con inexactos, + no es del todo asociativa: cada suma redondea.
"f es append, inicial es la lista vacía"       ; ⇒ dan lo mismo
; append es asociativa, y la lista vacía es neutra de los dos lados.
"f es append, inicial es (z)"                  ; ⇒ pueden dar distinto
; append es asociativa, pero (z) no es neutro: por la derecha queda al final, y por la izquierda, al principio. Con ((a) (b)), (a b z) y (z a b).
"f es string-append, inicial es la cadena vacía" ; ⇒ dan lo mismo
"f es +, inicial es 5, con números exactos"    ; ⇒ dan lo mismo
; 5 no es neutro de la suma, pero + además es conmutativa: el 5 se suma una vez, al principio o al final, y da lo mismo.
"f es max, inicial es 0, con listas de naturales" ; ⇒ dan lo mismo
; max es asociativa y conmutativa, y con naturales 0 no cambia el mayor.
"f es (lambda (a b) a), inicial es 0"          ; ⇒ pueden dar distinto
; Quedarse con el primero es asociativo, pero no tiene neutro: por la derecha da el primer elemento, y por la izquierda, el 0 inicial.
"f es (lambda (a b) (/ (+ a b) 2)), el promedio de dos, inicial es 0" ; ⇒ pueden dar distinto
; El promedio de dos es conmutativo, pero no asociativo: (2 4) da 2 por la derecha y 5/2 por la izquierda, con el 0 en lugares distintos.
;;; escribir
; Para una lista de 1000 distancias. Una respuesta es un número, o una
; cuenta que lo da.
; ? Cuántas sumas de distancias hace absolutas-con-map.
(/ (* 1000 999) 2)
; El map de cada paso suma la distancia a todas las siguientes: 0 + 1 + … + 999 sumas, que es 1000 · 999 / 2 = 499500. El trabajo crece con el cuadrado del largo.
; ? Cuántas sumas de distancias hace absolutas-con-reversa.
999
; Una por cada llamada a la lambda, que se aplica a cada distancia salvo la primera.
; ? Cuántas sumas de distancias hace absolutas.
999
; Las mismas: cada distancia salvo la primera se suma una vez a la anterior absoluta.
; ? Cuántos pares nuevos arma absolutas-con-reversa: los de las dos
;   reverse, los de la lambda y el de list.
(+ 999 1 999 1000)
; reverse del resto arma 999, list uno, la lambda un cons por llamada, y la reverse final, uno por cada elemento del resultado: 2999.
; ? Cuántos pares nuevos arma absolutas.
(+ 1 999 1000)
; Una reverse menos: 2000. Las dos versiones crecen en proporción al largo.
; ? Cuántas aplicaciones de la lambda quedan pendientes a la vez, como
;   máximo, en absolutas-con-reversa.
999
; plegar-derecha deja pendiente la cuenta con cada elemento hasta llegar a la vacía: 999 cuentas esperan a la vez.
; ? Lo mismo en absolutas.
0
; plegar-izquierda hace la cuenta antes de la llamada siguiente: nada queda pendiente.
