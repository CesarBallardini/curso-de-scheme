; fuentes: L99-P82
;;; propuesto
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; Los caminos sin repetir nodos del ejercicio 4-7-01.
; firma: nodo nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-con-recorrido n destino g recorrido)
  (cond ((memq n recorrido) '())
        ((eq? n destino) (list (reverse (cons n recorrido))))
        (else (caminos-desde-lista (vecinos n g) destino g (cons n recorrido)))))

; firma: (lista-de nodo) nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-desde-lista ns destino g recorrido)
  (if (null? ns)
      '()
      (append (caminos-con-recorrido (car ns) destino g recorrido)
              (caminos-desde-lista (cdr ns) destino g recorrido))))

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-entre origen destino g)
  (caminos-con-recorrido origen destino g '()))

(define red '((a b) (b c d) (c e) (d a e) (e a)))

; ciclos: los ciclos que empiezan y terminan en n, sin repetir ningún
; otro nodo, primero los que salen por el primer vecino de n.
; firma: nodo grafo -> (lista-de (lista-de nodo))
(define (ciclos n g)
  ...)
;;; solucion
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: nodo nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-con-recorrido n destino g recorrido)
  (cond ((memq n recorrido) '())
        ((eq? n destino) (list (reverse (cons n recorrido))))
        (else (caminos-desde-lista (vecinos n g) destino g (cons n recorrido)))))

; firma: (lista-de nodo) nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (caminos-desde-lista ns destino g recorrido)
  (if (null? ns)
      '()
      (append (caminos-con-recorrido (car ns) destino g recorrido)
              (caminos-desde-lista (cdr ns) destino g recorrido))))

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-entre origen destino g)
  (caminos-con-recorrido origen destino g '()))

(define red '((a b) (b c d) (c e) (d a e) (e a)))

; con-adelante: cada camino de caminos, con n adelante.
; firma: nodo (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (con-adelante n caminos)
  (if (null? caminos)
      '()
      (cons (cons n (car caminos))
            (con-adelante n (cdr caminos)))))

; ciclos-por: los ciclos de n que salen por cada vecino de vs: n, y un
; camino de ese vecino de vuelta a n.
; firma: (lista-de nodo) nodo grafo -> (lista-de (lista-de nodo))
(define (ciclos-por vs n g)
  (if (null? vs)
      '()
      (append (con-adelante n (caminos-entre (car vs) n g))
              (ciclos-por (cdr vs) n g))))

; firma: nodo grafo -> (lista-de (lista-de nodo))
(define (ciclos n g)
  (ciclos-por (vecinos n g) n g))
;;; alternativa sin-caminos-entre
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))

; El recorrido empieza con n adentro, y llegar otra vez a n cierra el
; ciclo: por eso esa pregunta va antes que la de los repetidos.
; firma: nodo nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (ciclos-con-recorrido v n g recorrido)
  (cond ((eq? v n) (list (reverse (cons n recorrido))))
        ((memq v recorrido) '())
        (else (ciclos-desde-lista (vecinos v g) n g (cons v recorrido)))))

; firma: (lista-de nodo) nodo grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (ciclos-desde-lista vs n g recorrido)
  (if (null? vs)
      '()
      (append (ciclos-con-recorrido (car vs) n g recorrido)
              (ciclos-desde-lista (cdr vs) n g recorrido))))

; firma: nodo grafo -> (lista-de (lista-de nodo))
(define (ciclos n g)
  (ciclos-desde-lista (vecinos n g) n g (list n)))
;;; pruebas
(define red-de-prueba '((a b) (b c d) (c e) (d a e) (e a)))
(define rulo-de-prueba '((x x y) (y)))
(define amistades-de-prueba
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))
(probar "tres ciclos por a" (ciclos 'a red-de-prueba)
        '((a b c e a) (a b d a) (a b d e a)))
(probar "uno solo por c" (ciclos 'c red-de-prueba) '((c e a b c)))
(probar "dos por e" (ciclos 'e red-de-prueba) '((e a b c e) (e a b d e)))
(probar "un nodo con una arista a sí mismo" (ciclos 'x rulo-de-prueba) '((x x)))
(probar "un nodo sin salida" (ciclos 'y rulo-de-prueba) '())
(probar "un nodo sin fila" (ciclos 'z red-de-prueba) '())
(probar "no dirigido: también las idas y vueltas"
        (ciclos 'ana amistades-de-prueba)
        '((ana bruno dario carla ana) (ana bruno ana) (ana carla dario bruno ana) (ana carla ana)))
(probar "no dirigido: una componente de dos" (ciclos 'eva amistades-de-prueba) '((eva fabio eva)))
