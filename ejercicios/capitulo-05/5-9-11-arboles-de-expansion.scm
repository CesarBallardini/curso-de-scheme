; fuentes: L99-P83
;;; propuesto
; Un grafo no dirigido se escribe como en la guía de la cátedra (sección
; 4.7): la lista (nodos aristas), con cada arista (a b) una sola vez.
; Un árbol de expansión de un grafo de n nodos es una lista de n - 1 de
; sus aristas que une todos los nodos. El bloque pasa de la lista de
; aristas a la lista de adyacencia de 4.7, donde conexo? ya está escrito.
;
; A. arbol-de-expansion?: ¿la lista de aristas as tiene n - 1 aristas y
;    une los n nodos de la lista ns?
;    (arbol-de-expansion? '(a b c) '((a b) (b c))) ; ⇒ #t
; B. arboles-de-expansion: todos los árboles de expansión del grafo g,
;    generando las combinaciones de n - 1 aristas y filtrando. Su orden
;    no importa.
; C. grafo-arbol?: ¿el grafo es un árbol, es decir, tiene exactamente un
;    árbol de expansión? conexo-por-busqueda?: ¿tiene alguno? Las dos
;    con arboles-de-expansion.
; D. arbol-de-expansion-mas-liviano: en un grafo con pesos, cuyas
;    aristas son (a b peso), el árbol de expansión de menor peso, con
;    argumento-minimo y peso-del-arbol. Si hay varios, cualquiera.

; Del ejemplo 4-7-listas-de-adyacencia: vecinos, nodos, destinos,
; filas, invertidas y lista-de-adyacencia-no-dirigida.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

; firma: nodo (lista-de (lista-de nodo)) -> (lista-de nodo)
(define (destinos n aristas)
  (cond ((null? aristas) '())
        ((eq? (car (car aristas)) n)
         (cons (cadr (car aristas)) (destinos n (cdr aristas))))
        (else (destinos n (cdr aristas)))))

; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> grafo
(define (filas ns aristas)
  (if (null? ns)
      '()
      (cons (cons (car ns) (destinos (car ns) aristas))
            (filas (cdr ns) aristas))))

; firma: (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (invertidas aristas)
  (if (null? aristas)
      '()
      (cons (list (cadr (car aristas)) (car (car aristas)))
            (invertidas (cdr aristas)))))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> grafo
(define (lista-de-adyacencia-no-dirigida g)
  (filas (car g) (append (cadr g) (invertidas (cadr g)))))

; Del ejemplo 4-7-profundidad: el recorrido en profundidad.
; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-profundidad n g)
  (reverse (visitados-desde n g '())))

; Del ejercicio 4-7-02: ¿el recorrido desde el primer nodo los visita a
; todos?
; firma: grafo -> booleano
(define (conexo? g)
  (or (null? (nodos g))
      (= (length (recorrido-en-profundidad (car (nodos g)) g))
         (length (nodos g)))))

; Del ejemplo 5-2-combinaciones.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejercicio 5-2-08: el elemento de menor (f x); en un empate, el
; primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; Del ejercicio 5-8-17: una arista con peso es (desde hasta peso).
; firma: arista -> numero
(define (arista-peso a)
  (caddr a))

; firma: (lista-de arista) -> numero
(define (peso-del-arbol arbol)
  (apply + (map arista-peso arbol)))

; A.
; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> booleano
(define (arbol-de-expansion? ns as)
  ...)

; B.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (lista-de (lista-de (lista-de nodo)))
(define (arboles-de-expansion g)
  ...)

; C.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (grafo-arbol? g)
  ...)

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (conexo-por-busqueda? g)
  ...)

; D.
; firma: (lista (lista-de nodo) (lista-de arista)) -> (lista-de arista)
(define (arbol-de-expansion-mas-liviano g)
  ...)
;;; solucion
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

; firma: nodo (lista-de (lista-de nodo)) -> (lista-de nodo)
(define (destinos n aristas)
  (cond ((null? aristas) '())
        ((eq? (car (car aristas)) n)
         (cons (cadr (car aristas)) (destinos n (cdr aristas))))
        (else (destinos n (cdr aristas)))))

; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> grafo
(define (filas ns aristas)
  (if (null? ns)
      '()
      (cons (cons (car ns) (destinos (car ns) aristas))
            (filas (cdr ns) aristas))))

; firma: (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (invertidas aristas)
  (if (null? aristas)
      '()
      (cons (list (cadr (car aristas)) (car (car aristas)))
            (invertidas (cdr aristas)))))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> grafo
(define (lista-de-adyacencia-no-dirigida g)
  (filas (car g) (append (cadr g) (invertidas (cadr g)))))

; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-profundidad n g)
  (reverse (visitados-desde n g '())))

; firma: grafo -> booleano
(define (conexo? g)
  (or (null? (nodos g))
      (= (length (recorrido-en-profundidad (car (nodos g)) g))
         (length (nodos g)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; firma: arista -> numero
(define (arista-peso a)
  (caddr a))

; firma: (lista-de arista) -> numero
(define (peso-del-arbol arbol)
  (apply + (map arista-peso arbol)))

; Con n - 1 aristas, unir los n nodos es lo mismo que no tener ciclos:
; se pregunta por lo primero, que ya está escrito.
; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> booleano
(define (arbol-de-expansion? ns as)
  (and (= (length as) (- (length ns) 1))
       (conexo? (lista-de-adyacencia-no-dirigida (list ns as)))))

; Generar: las combinaciones de n - 1 aristas. Probar: que unan todo.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (lista-de (lista-de (lista-de nodo)))
(define (arboles-de-expansion g)
  (filtrar (lambda (as) (arbol-de-expansion? (car g) as))
           (combinaciones (- (length (car g)) 1) (cadr g))))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (grafo-arbol? g)
  (= (length (arboles-de-expansion g)) 1))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (conexo-por-busqueda? g)
  (not (null? (arboles-de-expansion g))))

; La lista de éxitos, y de ella la de menor peso.
; firma: (lista (lista-de nodo) (lista-de arista)) -> (lista-de arista)
(define (arbol-de-expansion-mas-liviano g)
  (argumento-minimo peso-del-arbol (arboles-de-expansion g)))
;;; alternativa sin-ciclos
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

; firma: nodo (lista-de (lista-de nodo)) -> (lista-de nodo)
(define (destinos n aristas)
  (cond ((null? aristas) '())
        ((eq? (car (car aristas)) n)
         (cons (cadr (car aristas)) (destinos n (cdr aristas))))
        (else (destinos n (cdr aristas)))))

; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> grafo
(define (filas ns aristas)
  (if (null? ns)
      '()
      (cons (cons (car ns) (destinos (car ns) aristas))
            (filas (cdr ns) aristas))))

; firma: (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (invertidas aristas)
  (if (null? aristas)
      '()
      (cons (list (cadr (car aristas)) (car (car aristas)))
            (invertidas (cdr aristas)))))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> grafo
(define (lista-de-adyacencia-no-dirigida g)
  (filas (car g) (append (cadr g) (invertidas (cadr g)))))

; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-profundidad n g)
  (reverse (visitados-desde n g '())))

; firma: grafo -> booleano
(define (conexo? g)
  (or (null? (nodos g))
      (= (length (recorrido-en-profundidad (car (nodos g)) g))
         (length (nodos g)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; firma: arista -> numero
(define (arista-peso a)
  (caddr a))

; firma: (lista-de arista) -> numero
(define (peso-del-arbol arbol)
  (apply + (map arista-peso arbol)))

; Con n - 1 aristas, no tener ciclos es lo mismo que unir los n nodos.
; Las aristas se agregan de a una: la que une dos nodos que las
; anteriores ya conectaban cierra un ciclo.
; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> booleano
(define (sin-ciclos? ns as)
  (let agregadas ((puestas '()) (resto as))
    (cond ((null? resto) #t)
          ((memq (cadr (car resto))
                 (recorrido-en-profundidad
                  (car (car resto))
                  (lista-de-adyacencia-no-dirigida (list ns puestas))))
           #f)
          (else (agregadas (cons (car resto) puestas) (cdr resto))))))

; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> booleano
(define (arbol-de-expansion? ns as)
  (and (= (length as) (- (length ns) 1))
       (sin-ciclos? ns as)))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (lista-de (lista-de (lista-de nodo)))
(define (arboles-de-expansion g)
  (filtrar (lambda (as) (arbol-de-expansion? (car g) as))
           (combinaciones (- (length (car g)) 1) (cadr g))))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (grafo-arbol? g)
  (= (length (arboles-de-expansion g)) 1))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (conexo-por-busqueda? g)
  (not (null? (arboles-de-expansion g))))

; firma: (lista (lista-de nodo) (lista-de arista)) -> (lista-de arista)
(define (arbol-de-expansion-mas-liviano g)
  (argumento-minimo peso-del-arbol (arboles-de-expansion g)))
;;; pruebas
(probar "A. un camino que une los cuatro"
        (arbol-de-expansion? '(a b c d) '((a b) (b c) (c d))) #t)
(probar "A. un triángulo deja afuera a d"
        (arbol-de-expansion? '(a b c d) '((a b) (b c) (a c))) #f)
(probar "A. dos aristas no alcanzan para cuatro nodos"
        (arbol-de-expansion? '(a b c d) '((a b) (b c))) #f)
(probar "A. un nodo solo, sin aristas" (arbol-de-expansion? '(a) '()) #t)
(probar "B. el cuadrado con una diagonal tiene 8"
        (let ((ts (arboles-de-expansion '((a b c d) ((a b) (b c) (c d) (d a) (a c))))))
          (list (length ts)
                (if (member '((a b) (b c) (c d)) ts) #t #f)
                (if (member '((a b) (d a) (a c)) ts) #t #f)
                (if (member '((a b) (b c) (a c)) ts) #t #f)))
        '(8 #t #t #f))
(probar "B. la casa: 11 árboles, de 4 aristas cada uno"
        (map length
             (arboles-de-expansion '((a b c d e) ((a b) (b c) (c d) (d a) (a e) (b e)))))
        '(4 4 4 4 4 4 4 4 4 4 4))
(probar "B. el grafo de L-99 tiene 112"
        (length (arboles-de-expansion
                 '((a b c d e f g h)
                   ((a b) (a d) (b c) (b e) (c e) (d e) (d f) (d g) (e h) (f g) (g h)))))
        112)
(probar "B. un grafo que no es conexo no tiene ninguno"
        (arboles-de-expansion '((a b c d) ((a b) (b c) (c a)))) '())
(probar "B. un nodo solo tiene uno, sin aristas"
        (arboles-de-expansion '((a) ())) '(()))
(probar "C. una estrella es un árbol"
        (grafo-arbol? '((a b c d) ((a b) (b c) (b d)))) #t)
(probar "C. el cuadrado no es un árbol"
        (grafo-arbol? '((a b c d) ((a b) (b c) (c d) (d a)))) #f)
(probar "C. dos partes sueltas no son un árbol"
        (grafo-arbol? '((a b c d) ((a b) (c d)))) #f)
(probar "C. el cuadrado es conexo"
        (conexo-por-busqueda? '((a b c d) ((a b) (b c) (c d) (d a)))) #t)
(probar "C. un triángulo y un nodo suelto no son conexos"
        (conexo-por-busqueda? '((a b c d) ((a b) (b c) (c a)))) #f)
(probar "C. una estrella es conexa"
        (conexo-por-busqueda? '((a b c d) ((a b) (b c) (b d)))) #t)
(probar "D. la red de fibra del ejercicio 5-8-17 pesa 273"
        (let ((t (arbol-de-expansion-mas-liviano
                  '((santa-fe esperanza rafaela san-justo coronda parana)
                    ((santa-fe esperanza 35) (santa-fe coronda 48) (santa-fe parana 30)
                     (santa-fe san-justo 100) (esperanza rafaela 60)
                     (esperanza coronda 70) (rafaela san-justo 110))))))
          (list (length t)
                (apply + (map caddr t))
                (if (member '(esperanza rafaela 60) t) #t #f)
                (if (member '(esperanza coronda 70) t) #t #f)))
        '(5 273 #t #f))
(probar "D. el cuadrado con la diagonal liviana"
        (let ((t (arbol-de-expansion-mas-liviano
                  '((a b c d) ((a b 1) (b c 2) (c d 3) (d a 4) (a c 1))))))
          (list (apply + (map caddr t))
                (apply + (map (lambda (a) (if (member a t) 1 0))
                              '((a b 1) (c d 3) (a c 1))))))
        '(5 3))
(probar "D. con pesos iguales, cualquiera de tres aristas"
        (let ((t (arbol-de-expansion-mas-liviano
                  '((a b c d) ((a b 2) (b c 2) (c d 2) (d a 2))))))
          (list (length t) (apply + (map caddr t))))
        '(3 6))
