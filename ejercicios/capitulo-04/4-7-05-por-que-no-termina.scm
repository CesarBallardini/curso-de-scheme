; fuentes: P3-W2, HtDP2e-ej-473, HtDP2e-ej-520, HtDP2e-ej-492, DP-Q7.1-7
;;; propuesto
; Un grafo de una salida: cada nodo tiene exactamente un siguiente, y el
; grafo es la tabla de los pares (nodo . siguiente).
; firma: nodo (tabla-de nodo nodo) -> nodo
(define (siguiente n g)
  (cdr (assq n g)))

(define vueltas '((a . b) (b . c) (c . a) (d . c)))

; La versión ingenua: sigue las flechas hasta llegar. Si destino no está
; en el ciclo al que se entra, no termina.
; firma: nodo nodo (tabla-de nodo nodo) -> booleano
(define (llega-ingenuo? origen destino g)
  (or (eq? origen destino)
      (llega-ingenuo? (siguiente origen g) destino g)))

; llega?: ¿se llega de origen a destino siguiendo las flechas? #f en
; cuanto se vuelve a un nodo por el que ya se pasó.
; firma: nodo nodo (tabla-de nodo nodo) -> booleano
(define (llega? origen destino g)
  ...)
;;; solucion
; firma: nodo (tabla-de nodo nodo) -> nodo
(define (siguiente n g)
  (cdr (assq n g)))

(define vueltas '((a . b) (b . c) (c . a) (d . c)))

; firma: nodo nodo (tabla-de nodo nodo) -> booleano
(define (llega-ingenuo? origen destino g)
  (or (eq? origen destino)
      (llega-ingenuo? (siguiente origen g) destino g)))

; llega-sin-repetir?: vistos son los nodos por los que ya se pasó. Volver
; a uno quiere decir que se entró en un ciclo que no pasa por destino.
; firma: nodo nodo (tabla-de nodo nodo) (lista-de nodo) -> booleano
(define (llega-sin-repetir? n destino g vistos)
  (cond ((eq? n destino) #t)
        ((memq n vistos) #f)
        (else (llega-sin-repetir? (siguiente n g) destino g (cons n vistos)))))

; firma: nodo nodo (tabla-de nodo nodo) -> booleano
(define (llega? origen destino g)
  (llega-sin-repetir? origen destino g '()))
;;; alternativa contando-pasos
; firma: nodo (tabla-de nodo nodo) -> nodo
(define (siguiente n g)
  (cdr (assq n g)))

(define vueltas '((a . b) (b . c) (c . a) (d . c)))

; firma: nodo nodo (tabla-de nodo nodo) -> booleano
(define (llega-ingenuo? origen destino g)
  (or (eq? origen destino)
      (llega-ingenuo? (siguiente origen g) destino g)))

; Sin la lista de vistos: con n nodos, si destino no aparece en los
; primeros n pasos, ya se repitió algún nodo y no va a aparecer nunca.
; firma: nodo nodo (tabla-de nodo nodo) natural -> booleano
(define (llega-en-pasos? n destino g pasos)
  (cond ((eq? n destino) #t)
        ((= pasos 0) #f)
        (else (llega-en-pasos? (siguiente n g) destino g (- pasos 1)))))

; firma: nodo nodo (tabla-de nodo nodo) -> booleano
(define (llega? origen destino g)
  (llega-en-pasos? origen destino g (length g)))
;;; pruebas
(define vueltas-de-prueba '((a . b) (b . c) (c . a) (d . c)))
(define rulo-de-prueba '((x . x) (y . x) (z . y)))
(define fila-de-prueba '((p1 . p2) (p2 . p3) (p3 . p4) (p4 . p5) (p5 . p5)))
(probar "de a hasta c, dentro del ciclo" (llega? 'a 'c vueltas-de-prueba) #t)
(probar "de d se entra al ciclo" (llega? 'd 'a vueltas-de-prueba) #t)
(probar "d no está en el ciclo" (llega? 'a 'd vueltas-de-prueba) #f)
(probar "el origen es el destino" (llega? 'b 'b vueltas-de-prueba) #t)
(probar "un nodo que vuelve a sí mismo" (llega? 'x 'y rulo-de-prueba) #f)
(probar "dos pasos hasta el rulo" (llega? 'z 'x rulo-de-prueba) #t)
(probar "una fila larga" (llega? 'p1 'p5 fila-de-prueba) #t)
(probar "para atrás no se llega" (llega? 'p4 'p2 fila-de-prueba) #f)
;;; contexto
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; La búsqueda ingenua, sin visitados ni evitados.
; firma: nodo nodo grafo -> booleano
(define (hay-camino-ingenuo? origen destino g)
  (or (eq? origen destino)
      (alguno-lleva? (vecinos origen g) destino g)))

; firma: (lista-de nodo) nodo grafo -> booleano
(define (alguno-lleva? ns destino g)
  (and (pair? ns)
       (or (hay-camino-ingenuo? (car ns) destino g)
           (alguno-lleva? (cdr ns) destino g))))

(define arbol '((a b c) (b d e) (c) (d) (e)))
(define red '((a b) (b c d) (c e) (d a e) (e a)))
;;; predecir
(hay-camino-ingenuo? 'a 'e arbol) ; ⇒ #t
; En un árbol, cada llamada baja a un subárbol más chico: termina siempre.
; De a se baja a b, y de b a d, que no tiene vecinos, y después a e.
(hay-camino-ingenuo? 'b 'c arbol) ; ⇒ #f
; Desde b se prueban d y e, que no tienen vecinos: no hay más nada que
; probar, y la respuesta es #f.
(hay-camino-ingenuo? 'd 'c red) ; ⇒ #t
; En un grafo con ciclos también puede terminar: de d se va a a, de a a b
; y de b a c, antes de entrar en ningún ciclo.
(hay-camino-ingenuo? 'a 'e red) ; ⇒ #t
; a, b, c, e: llega a e por el primer vecino de cada nodo.
(hay-camino-ingenuo? 'c 'd red) ; ⇒ no-termina
; Hay un camino, (c e a b d), pero la búsqueda no lo encuentra: de b
; prueba primero c, y entra en el ciclo c, e, a, b, c, … sin llegar nunca
; al segundo vecino de b, que es d.
(hay-camino-ingenuo? 'a 'z red) ; ⇒ no-termina
; z no está en la red. La búsqueda da vueltas por el ciclo a, b, c, e.
;;; clasificar
; opciones: verdadera, falsa
"La búsqueda ingenua no termina en la red porque la red tiene infinitos nodos." ; ⇒ falsa
; La red tiene cinco nodos. Lo infinito es la cantidad de caminos con
; repetidos: a, b, c, e, a, b, … se puede alargar sin fin.
"La búsqueda ingenua puede no terminar aunque haya un camino, si entra en un ciclo antes de encontrarlo." ; ⇒ verdadera
; Es la fila de c a d de la tabla anterior.
"En un grafo finito sin ciclos, la búsqueda ingenua termina siempre, aunque puede repetir trabajo." ; ⇒ verdadera
; Sin ciclos, cada camino es más corto que la cantidad de nodos, y hay una
; cantidad finita de caminos. En el diamante de la sección, d se recorre dos
; veces.
"Una búsqueda por niveles que extiende todos los caminos un paso a la vez encuentra el destino, si hay un camino, aunque no mire si un nodo ya está en el camino." ; ⇒ verdadera
; Es la pregunta de los misioneros y los caníbales de How to Design
; Programs: los caminos de largo 1, 2, 3, … se prueban todos, en orden, y
; en un grafo finito cada nivel tiene una cantidad finita de caminos. El
; camino que llega aparece en algún nivel.
"Esa misma búsqueda por niveles, sin mirar el camino, termina también cuando no hay ningún camino." ; ⇒ falsa
; Con un ciclo, siempre hay caminos para extender, y la cola no se vacía
; nunca. Por eso camino-mas-corto, en la sección, evita los nodos que ya
; están en cada camino.
"Una búsqueda en un grafo finito que no vuelve a explorar un nodo ya explorado, y que antes de responder #f prueba todos los vecinos, encuentra un camino siempre que lo haya." ; ⇒ verdadera
; Es la pregunta de Drawing Programs: no repetir asegura que termina, y
; probar todos los vecinos asegura que no se saltea el camino. Una búsqueda
; con las dos cosas se llama completa.
"Para que la búsqueda ingenua termine en un grafo con ciclos, alcanza con cambiar el orden de los vecinos." ; ⇒ falsa
; Cambiar el orden puede hacer que encuentre un camino antes de entrar en
; un ciclo: de c a d lo encuentra si los vecinos de b son (d c); pero si
; no hay camino, da vueltas igual.
