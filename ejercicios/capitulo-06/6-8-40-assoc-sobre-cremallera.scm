; fuentes: ML-3.22
; La cremallera de dos listas del mismo largo, s y t, es una tabla: cada
; elemento de s con el de t de la misma posición. Si los elementos de s
; son distintos, buscar con assoc el elemento de la posición i de s da
; una respuesta fija. Primero escribirla; después demostrarla por
; inducción sobre s.
;;; contexto
; cremallera, del ejercicio 3-5-04. assoc es la primitiva de R5RS que usa
; la sección 3.9: busca el primer par cuyo car es igual a la clave.
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (list (car l1) (car l2))
            (cremallera (cdr l1) (cdr l2)))))

; Los testigos: s es (cons x r) y t es (cons v w), del mismo largo, y la
; posición i.
(define x 'pera)
(define r '(uva kiwi lima))
(define s (cons x r))
(define v 10)
(define w '(20 30 40))
(define t (cons v w))
(define i 2)

; listas-al-azar, del ejemplo 6-8-listas, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))
;;; escribir
; Primero, la respuesta. s es (pera uva kiwi lima), t es (10 20 30 40) e i
; es 2.
; ? (assoc (list-ref s i) (cremallera s t)), escrito con list y list-ref,
;   sin assoc ni cremallera.
(list (list-ref s i) (list-ref t i))
; assoc devuelve el par entero, la lista de la clave y su valor: (kiwi 30). Una respuesta que da solo el valor, (list-ref t i), da 30.
;;; clasificar
; La demostración: si los elementos de s son distintos, t tiene el mismo
; largo que s, e i es menor que ese largo,
; (assoc (list-ref s i) (cremallera s t)) = (list (list-ref s i) (list-ref t i)),
; por inducción sobre s, para todo t y todo i. El caso base, s vacía, no
; tiene ninguna posición: no hay nada que demostrar. En el paso, s es
; (cons x r) y t es (cons v w). La hipótesis inductiva es la propiedad
; para r y w, en cada posición menor que el largo de r. assoc cumple dos
; ecuaciones: (assoc k '()) es #f, y (assoc k (cons p q)) es p si k es
; igual al car de p, y (assoc k q) si no.
; opciones: definición de cremallera, definición de assoc, definición de list-ref, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cremallera (cons x r) (cons v w)) = (cons (list x v) (cremallera r w))"  ; ⇒ definición de cremallera
; Ninguna es vacía: el primer par, y la cremallera de los restos.
"Con i = 0: (assoc (list-ref s 0) (cons (list x v) (cremallera r w))) = (assoc x (cons (list x v) (cremallera r w)))" ; ⇒ definición de list-ref
; La posición 0 de (cons x r) es x.
"(assoc x (cons (list x v) (cremallera r w))) = (list x v)"                ; ⇒ definición de assoc
; El primer par tiene x en el car: assoc lo devuelve. Es (list (list-ref s 0) (list-ref t 0)).
"Con i > 0: (list-ref s i) = (list-ref r (- i 1))"                         ; ⇒ definición de list-ref
; La posición i de (cons x r) es la i − 1 de r.
"Con i > 0: (assoc (list-ref r (- i 1)) (cons (list x v) (cremallera r w))) = (assoc (list-ref r (- i 1)) (cremallera r w))" ; ⇒ definición de assoc
; La clave está en r, y x no, porque los elementos de s son distintos: la clave no es x, y assoc sigue buscando en el resto.
"(assoc 'b (cremallera '(a b b) '(1 2 3))) = '(b 3)"                       ; ⇒ no vale
; Con claves repetidas, assoc devuelve el primer par: (b 2), aunque se pregunte por la posición 2. Por eso hace falta que los elementos sean distintos.
"(assoc (list-ref r (- i 1)) (cremallera r w)) = (list (list-ref r (- i 1)) (list-ref w (- i 1)))" ; ⇒ hipótesis inductiva
; r tiene elementos distintos, w tiene su largo, e i − 1 es menor que el largo de r.
"(assoc (list-ref r (- i 1)) (cremallera r w)) = (list (list-ref r i) (list-ref w i))" ; ⇒ no vale
; La hipótesis no cambia la posición: con los testigos, (kiwi 30) y (lima 40).
"(list (list-ref r (- i 1)) (list-ref w (- i 1))) = (list (list-ref s i) (list-ref t i))" ; ⇒ definición de list-ref
; De derecha a izquierda, en los dos lugares.
;;; escribir
; Los pasos, con los testigos: x es pera, r es (uva kiwi lima), v es 10, w
; es (20 30 40) e i es 2.
; ? En el paso con i > 0, la clave (list-ref s i), escrita con list-ref
;   sobre r.
(list-ref r (- i 1))
; La posición 1 de r: kiwi. (list-ref r i) da lima, una posición más adelante.
; ? Lo que la hipótesis inductiva da para
;   (assoc (list-ref r (- i 1)) (cremallera r w)), escrito con list y
;   list-ref sobre r y w.
(list (list-ref r (- i 1)) (list-ref w (- i 1)))
; (kiwi 30), el mismo par que pedía la primera tabla.
;;; predecir
; La propiedad en 200 pares de listas al azar, en todas sus posiciones. s
; no tiene repetidos (conjunto-de los quita) y t tiene su largo.
(define (conjunto-de l)
  (if (null? l)
      '()
      (let ((resto (conjunto-de (cdr l))))
        (if (member (car l) resto)
            resto
            (cons (car l) resto)))))
(define claves (map conjunto-de (listas-al-azar 200 401)))
(define valores (map (lambda (l) (map (lambda (k) (+ (* 3 k) 1)) l)) claves))
(define (cumple? s t)
  (let desde ((i 0))
    (or (= i (length s))
        (and (equal? (assoc (list-ref s i) (cremallera s t))
                     (list (list-ref s i) (list-ref t i)))
             (desde (+ i 1))))))
(equal? (map cumple? claves valores) (map (lambda (s) #t) claves))         ; ⇒ #t
; Todas las posiciones de 200 tablas. La demostración vale para todas las tablas con claves distintas.
