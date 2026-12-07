; fuentes: L99-P81
;;; propuesto
; La barrera del grafo: usar vecinos, sin assq ni car sobre el grafo.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define rutas '((p q r) (q r s) (r s) (s p t) (t)))

; caminos-entre: todos los caminos de origen hasta destino que no pasan
; dos veces por el mismo nodo, en el orden en que los encuentra la
; profundidad: primero los que siguen al primer vecino.
; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-entre origen destino g)
  ...)

;;; solucion
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define rutas '((p q r) (q r s) (r s) (s p t) (t)))

; caminos-con-recorrido: los caminos que siguen al recorrido (al revés,
; el último nodo adelante) pasando por n, hasta destino, sin repetir.
; firma: nodo nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-con-recorrido n destino g recorrido)
  (cond ((memq n recorrido) '())
        ((eq? n destino) (list (reverse (cons n recorrido))))
        (else (caminos-desde-lista (vecinos n g) destino g (cons n recorrido)))))

; caminos-desde-lista: los de cada nodo de ns, uno después del otro.
; firma: (lista-de nodo) nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-desde-lista ns destino g recorrido)
  (if (null? ns)
      '()
      (append (caminos-con-recorrido (car ns) destino g recorrido)
              (caminos-desde-lista (cdr ns) destino g recorrido))))

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-entre origen destino g)
  (caminos-con-recorrido origen destino g '()))

;;; alternativa armados-a-la-vuelta
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define rutas '((p q r) (q r s) (r s) (s p t) (t)))

; con-adelante: cada camino de caminos, con n adelante (con-raiz-adelante
; de la sección 4.4).
; firma: nodo (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (con-adelante n caminos)
  (if (null? caminos)
      '()
      (cons (cons n (car caminos))
            (con-adelante n (cdr caminos)))))

; Los caminos se arman a la vuelta de la recursión: cada nodo se pone
; adelante de los caminos que encontraron sus vecinos. La lista de los
; nodos ya usados sigue haciendo falta, para no repetir.
; firma: nodo nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-evitando n destino g usados)
  (cond ((memq n usados) '())
        ((eq? n destino) (list (list n)))
        (else (con-adelante n (caminos-desde-cada (vecinos n g) destino g (cons n usados))))))

; firma: (lista-de nodo) nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-desde-cada ns destino g usados)
  (if (null? ns)
      '()
      (append (caminos-evitando (car ns) destino g usados)
              (caminos-desde-cada (cdr ns) destino g usados))))

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-entre origen destino g)
  (caminos-evitando origen destino g '()))

;;; pruebas
(define rutas-de-prueba '((p q r) (q r s) (r s) (s p t) (t)))
(define red-de-prueba '((a b) (b c d) (c e) (d a e) (e a)))
(define amistades-de-prueba
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))
(probar "tres caminos de p a t" (caminos-entre 'p 't rutas-de-prueba)
        '((p q r s t) (p q s t) (p r s t)))
(probar "de t no sale nada" (caminos-entre 't 'p rutas-de-prueba) '())
(probar "el ciclo s, p no se recorre dos veces" (caminos-entre 's 'r rutas-de-prueba)
        '((s p q r) (s p r)))
(probar "origen y destino iguales" (caminos-entre 'q 'q rutas-de-prueba) '((q)))
(probar "la red de la guía" (caminos-entre 'a 'e red-de-prueba) '((a b c e) (a b d e)))
(probar "la red, de d a c" (caminos-entre 'd 'c red-de-prueba) '((d a b c) (d e a b c)))
(probar "un grafo no dirigido" (caminos-entre 'ana 'dario amistades-de-prueba)
        '((ana bruno dario) (ana carla dario)))
(probar "de una componente a la otra no hay caminos"
        (caminos-entre 'eva 'ana amistades-de-prueba)
        '())
(probar "un nodo sin fila" (caminos-entre 'z 'a red-de-prueba) '())
; Otra representación: el grafo como (nodos aristas). Cambia solo
; vecinos; caminos-entre tiene que seguir andando.
(define (destinos-de-prueba n aristas)
  (cond ((null? aristas) '())
        ((eq? (car (car aristas)) n)
         (cons (cadr (car aristas)) (destinos-de-prueba n (cdr aristas))))
        (else (destinos-de-prueba n (cdr aristas)))))
(define (vecinos n g)
  (destinos-de-prueba n (cadr g)))
(define rutas-en-aristas
  '((p q r s t) ((p q) (p r) (q r) (q s) (r s) (s p) (s t))))
(probar "con la lista de aristas: de p a t" (caminos-entre 'p 't rutas-en-aristas)
        '((p q r s t) (p q s t) (p r s t)))
(probar "con la lista de aristas: de s a r" (caminos-entre 's 'r rutas-en-aristas)
        '((s p q r) (s p r)))
(probar "con la lista de aristas: de t a p" (caminos-entre 't 'p rutas-en-aristas) '())
