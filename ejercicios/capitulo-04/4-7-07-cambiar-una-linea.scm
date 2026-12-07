; fuentes: P3-1, FT98-PS6-C1, TEC-EX-26, TEC-T1-2.8, FT98-PS6-T2
;;; propuesto
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define rutas '((p q r) (q r s) (r s) (s p t) (t)))

; La anchura de la sección, con la agenda escrita con car, cdr y append.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-en-anchura (cdr pendientes) g visitados))
        (else
         (visitados-en-anchura (append (cdr pendientes) (vecinos (car pendientes) g))
                               g
                               (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (list n) g '()))

; Parte A. La profundidad con una agenda que funciona como pila.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-con-pila pendientes g visitados)
  ...)

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-con-pila n g)
  (visitados-con-pila (list n) g '()))

; Parte B. Todos los caminos con una agenda de caminos, cada camino al
; revés (el último nodo adelante).
; firma: (lista-de nodo) (lista-de nodo) -> (lista-de (lista-de nodo))
(define (extendidos ns camino)
  (cond ((null? ns) '())
        ((memq (car ns) camino) (extendidos (cdr ns) camino))
        (else (cons (cons (car ns) camino)
                    (extendidos (cdr ns) camino)))))

; firma: (lista-de nodo) grafo -> (lista-de (lista-de nodo))
(define (caminos-extendidos camino g)
  (extendidos (vecinos (car camino) g) camino))

; firma: (lista-de (lista-de nodo)) nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-con-pila agenda destino g)
  (cond ((null? agenda) '())
        ((eq? (car (car agenda)) destino)
         (cons (reverse (car agenda))
               (caminos-con-pila (cdr agenda) destino g)))
        (else
         (caminos-con-pila (append (caminos-extendidos (car agenda) g) (cdr agenda))
                           destino
                           g))))

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-en-profundidad origen destino g)
  (caminos-con-pila (list (list origen)) destino g))

; firma: (lista-de (lista-de nodo)) nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-con-cola agenda destino g)
  ...)

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-en-anchura origen destino g)
  (caminos-con-cola (list (list origen)) destino g))

; Parte C. Una profundidad con un error: deja afuera de la pila los
; vecinos ya visitados, pero no mira si el nodo que saca ya se visitó.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (sin-visitados ns visitados)
  (cond ((null? ns) '())
        ((memq (car ns) visitados) (sin-visitados (cdr ns) visitados))
        (else (cons (car ns) (sin-visitados (cdr ns) visitados)))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-con-error pendientes g visitados)
  (if (null? pendientes)
      (reverse visitados)
      (visitados-con-error
       (append (sin-visitados (vecinos (car pendientes) g)
                              (cons (car pendientes) visitados))
               (cdr pendientes))
       g
       (cons (car pendientes) visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (profundidad-con-error n g)
  (visitados-con-error (list n) g '()))

; Un grafo, escrito como lista de adyacencia, y un nodo de partida con
; los que profundidad-con-error no da el recorrido en profundidad.
(define grafo-que-falla
  '((... ...) ...))

(define nodo-de-partida
  '...)
;;; solucion
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define rutas '((p q r) (q r s) (r s) (s p t) (t)))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-en-anchura (cdr pendientes) g visitados))
        (else
         (visitados-en-anchura (append (cdr pendientes) (vecinos (car pendientes) g))
                               g
                               (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (list n) g '()))

; La línea que cambia: los vecinos van adelante de los que esperaban.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-con-pila pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-con-pila (cdr pendientes) g visitados))
        (else
         (visitados-con-pila (append (vecinos (car pendientes) g) (cdr pendientes))
                             g
                             (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-con-pila n g)
  (visitados-con-pila (list n) g '()))

; firma: (lista-de nodo) (lista-de nodo) -> (lista-de (lista-de nodo))
(define (extendidos ns camino)
  (cond ((null? ns) '())
        ((memq (car ns) camino) (extendidos (cdr ns) camino))
        (else (cons (cons (car ns) camino)
                    (extendidos (cdr ns) camino)))))

; firma: (lista-de nodo) grafo -> (lista-de (lista-de nodo))
(define (caminos-extendidos camino g)
  (extendidos (vecinos (car camino) g) camino))

; firma: (lista-de (lista-de nodo)) nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-con-pila agenda destino g)
  (cond ((null? agenda) '())
        ((eq? (car (car agenda)) destino)
         (cons (reverse (car agenda))
               (caminos-con-pila (cdr agenda) destino g)))
        (else
         (caminos-con-pila (append (caminos-extendidos (car agenda) g) (cdr agenda))
                           destino
                           g))))

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-en-profundidad origen destino g)
  (caminos-con-pila (list (list origen)) destino g))

; La misma, con los caminos extendidos al final de la agenda.
; firma: (lista-de (lista-de nodo)) nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-con-cola agenda destino g)
  (cond ((null? agenda) '())
        ((eq? (car (car agenda)) destino)
         (cons (reverse (car agenda))
               (caminos-con-cola (cdr agenda) destino g)))
        (else
         (caminos-con-cola (append (cdr agenda) (caminos-extendidos (car agenda) g))
                           destino
                           g))))

; firma: nodo nodo grafo -> (lista-de (lista-de nodo))
(define (caminos-en-anchura origen destino g)
  (caminos-con-cola (list (list origen)) destino g))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (sin-visitados ns visitados)
  (cond ((null? ns) '())
        ((memq (car ns) visitados) (sin-visitados (cdr ns) visitados))
        (else (cons (car ns) (sin-visitados (cdr ns) visitados)))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-con-error pendientes g visitados)
  (if (null? pendientes)
      (reverse visitados)
      (visitados-con-error
       (append (sin-visitados (vecinos (car pendientes) g)
                              (cons (car pendientes) visitados))
               (cdr pendientes))
       g
       (cons (car pendientes) visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (profundidad-con-error n g)
  (visitados-con-error (list n) g '()))

; a apila b y c. b apila c otra vez, porque c todavía no se visitó: la
; pila queda (c c), y c sale dos veces. El resultado es (a b c c).
(define grafo-que-falla '((a b c) (b c) (c)))

(define nodo-de-partida 'a)
;;; pruebas
(define (ref-vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))
(define (ref-visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (ref-visitados-desde-lista (ref-vecinos n g) g (cons n visitados))))
(define (ref-visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (ref-visitados-desde-lista (cdr ns) g (ref-visitados-desde (car ns) g visitados))))
(define (ref-profundidad n g)
  (reverse (ref-visitados-desde n g '())))
(define (ref-sin-visitados ns visitados)
  (cond ((null? ns) '())
        ((memq (car ns) visitados) (ref-sin-visitados (cdr ns) visitados))
        (else (cons (car ns) (ref-sin-visitados (cdr ns) visitados)))))
(define (ref-con-error pendientes g visitados)
  (if (null? pendientes)
      (reverse visitados)
      (ref-con-error (append (ref-sin-visitados (ref-vecinos (car pendientes) g)
                                                (cons (car pendientes) visitados))
                             (cdr pendientes))
                     g
                     (cons (car pendientes) visitados))))
; Para no colgar Verificar con un dato mal escrito: una lista de filas
; no vacías de símbolos.
(define (simbolos? l)
  (or (null? l)
      (and (pair? l) (symbol? (car l)) (simbolos? (cdr l)))))
(define (filas? g)
  (or (null? g)
      (and (pair? g) (pair? (car g)) (simbolos? (car g)) (filas? (cdr g)))))
(define paginas-de-prueba
  '((inicio cursos noticias) (cursos scheme prolog) (scheme ejercicios inicio)
    (prolog inicio) (ejercicios scheme) (noticias)))
(define dibujado-de-prueba '((s t u) (t v) (u v w) (v x) (w x) (x s)))
(define red-de-prueba '((a b) (b c d) (c e) (d a e) (e a)))
(define rutas-de-prueba '((p q r) (q r s) (r s) (s p t) (t)))
(probar "A: la red desde a" (recorrido-con-pila 'a red-de-prueba)
        (ref-profundidad 'a red-de-prueba))
(probar "A: la red desde e" (recorrido-con-pila 'e red-de-prueba)
        (ref-profundidad 'e red-de-prueba))
(probar "A: las páginas desde inicio" (recorrido-con-pila 'inicio paginas-de-prueba)
        '(inicio cursos scheme ejercicios prolog noticias))
(probar "A: las páginas desde cursos" (recorrido-con-pila 'cursos paginas-de-prueba)
        (ref-profundidad 'cursos paginas-de-prueba))
(probar "A: el grafo dibujado" (recorrido-con-pila 's dibujado-de-prueba)
        '(s t v x u w))
(probar "A: un diamante" (recorrido-con-pila 'a '((a b c) (b d) (c d) (d))) '(a b d c))
(probar "B: por anchura, de p a t" (caminos-en-anchura 'p 't rutas-de-prueba)
        '((p q s t) (p r s t) (p q r s t)))
(probar "B: por profundidad, de p a t" (caminos-en-profundidad 'p 't rutas-de-prueba)
        '((p q r s t) (p q s t) (p r s t)))
(probar "B: por anchura, en la red" (caminos-en-anchura 'd 'c red-de-prueba)
        '((d a b c) (d e a b c)))
(probar "B: por anchura, sin caminos" (caminos-en-anchura 't 'p rutas-de-prueba) '())
(probar "B: por anchura, origen y destino iguales" (caminos-en-anchura 'q 'q rutas-de-prueba)
        '((q)))
(probar "C: el grafo es una lista de filas de símbolos" (filas? grafo-que-falla) #t)
(probar "C: el nodo de partida es un símbolo" (symbol? nodo-de-partida) #t)
(probar "C: con ese grafo, la versión con error se equivoca"
        (and (filas? grafo-que-falla)
             (symbol? nodo-de-partida)
             (not (equal? (ref-con-error (list nodo-de-partida) grafo-que-falla '())
                          (ref-profundidad nodo-de-partida grafo-que-falla))))
        #t)
