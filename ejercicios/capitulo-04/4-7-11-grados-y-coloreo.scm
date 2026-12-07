; fuentes: L99-P86
;;; propuesto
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

; Las regiones de un mapa: dos son vecinas si tienen frontera.
(define regiones
  '((norte oeste centro este)
    (oeste norte centro sur)
    (centro norte oeste este sur)
    (este norte centro sur)
    (sur oeste centro este)
    (isla)))

; Parte A. El grado: la cantidad de vecinos.
; firma: nodo grafo -> natural
(define (grado n g)
  ...)

; Parte B. Los nodos de mayor a menor grado; a igual grado, en el orden
; de (nodos g).
; firma: grafo -> (lista-de nodo)
(define (nodos-por-grado g)
  ...)

; Parte C. El coloreo de Welsh y Powell: una tabla que da a cada nodo un
; color, 1, 2, 3, …
; firma: grafo -> (tabla-de nodo natural)
(define (coloreo g)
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

(define regiones
  '((norte oeste centro este)
    (oeste norte centro sur)
    (centro norte oeste este sur)
    (este norte centro sur)
    (sur oeste centro este)
    (isla)))

; firma: nodo grafo -> natural
(define (grado n g)
  (length (vecinos n g)))

; insertado-por-grado: la inserción ordenada de la sección 3.6, con el
; grado como clave y de mayor a menor. Con >=, n queda delante de los
; de igual grado: como n venía antes que ellos, el orden se conserva.
; firma: nodo (lista-de nodo) grafo -> (lista-de nodo)
(define (insertado-por-grado n ns g)
  (cond ((null? ns) (list n))
        ((>= (grado n g) (grado (car ns) g)) (cons n ns))
        (else (cons (car ns) (insertado-por-grado n (cdr ns) g)))))

; firma: (lista-de nodo) grafo -> (lista-de nodo)
(define (ordenados-por-grado ns g)
  (if (null? ns)
      '()
      (insertado-por-grado (car ns) (ordenados-por-grado (cdr ns) g) g)))

; firma: grafo -> (lista-de nodo)
(define (nodos-por-grado g)
  (ordenados-por-grado (nodos g) g))

; algun-vecino-con?: ¿tiene alguno de vs el color en la tabla?
; firma: (lista-de nodo) natural (tabla-de nodo natural) -> booleano
(define (algun-vecino-con? vs color colores)
  (and (pair? vs)
       (or (let ((par (assq (car vs) colores)))
             (and par (= (cdr par) color)))
           (algun-vecino-con? (cdr vs) color colores))))

; ronda: recorre ns en orden y pinta con color cada nodo que no tiene
; color y no tiene ningún vecino con ese color.
; firma: (lista-de nodo) natural grafo (tabla-de nodo natural) -> (tabla-de nodo natural)
(define (ronda ns color g colores)
  (cond ((null? ns) colores)
        ((or (assq (car ns) colores)
             (algun-vecino-con? (vecinos (car ns) g) color colores))
         (ronda (cdr ns) color g colores))
        (else (ronda (cdr ns) color g (cons (cons (car ns) color) colores)))))

; firma: (lista-de nodo) (tabla-de nodo natural) -> booleano
(define (todos-pintados? ns colores)
  (or (null? ns)
      (and (if (assq (car ns) colores) #t #f)
           (todos-pintados? (cdr ns) colores))))

; Una ronda por color, hasta que no quede ninguno sin pintar. Cada ronda
; pinta al menos el primer nodo sin color: termina.
; firma: (lista-de nodo) natural grafo (tabla-de nodo natural) -> (tabla-de nodo natural)
(define (rondas ns color g colores)
  (if (todos-pintados? ns colores)
      colores
      (rondas ns (+ color 1) g (ronda ns color g colores))))

; firma: grafo -> (tabla-de nodo natural)
(define (coloreo g)
  (rondas (nodos-por-grado g) 1 g '()))
;;; alternativa quitando-los-pintados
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

(define regiones
  '((norte oeste centro este)
    (oeste norte centro sur)
    (centro norte oeste este sur)
    (este norte centro sur)
    (sur oeste centro este)
    (isla)))

; firma: nodo grafo -> natural
(define (grado n g)
  (length (vecinos n g)))

; Ordenar por grado sacando cada vez el de mayor grado (el primero, si
; hay empate): una selección en lugar de una inserción.
; firma: (lista-de nodo) grafo -> nodo
(define (de-mayor-grado ns g)
  (if (null? (cdr ns))
      (car ns)
      (let ((otro (de-mayor-grado (cdr ns) g)))
        (if (>= (grado (car ns) g) (grado otro g))
            (car ns)
            otro))))

; firma: nodo (lista-de nodo) -> (lista-de nodo)
(define (sin-el x l)
  (cond ((null? l) '())
        ((eq? (car l) x) (cdr l))
        (else (cons (car l) (sin-el x (cdr l))))))

; firma: (lista-de nodo) grafo -> (lista-de nodo)
(define (ordenados-por-grado ns g)
  (if (null? ns)
      '()
      (let ((mayor (de-mayor-grado ns g)))
        (cons mayor (ordenados-por-grado (sin-el mayor ns) g)))))

; firma: grafo -> (lista-de nodo)
(define (nodos-por-grado g)
  (ordenados-por-grado (nodos g) g))

; Cada ronda recorre solo los que faltan pintar, y lleva aparte los que
; pintó en esta ronda: un nodo se pinta si no es vecino de ninguno.
; firma: (lista-de nodo) (lista-de nodo) grafo -> (lista-de nodo)
(define (pintados-en-la-ronda faltan pintados g)
  (cond ((null? faltan) (reverse pintados))
        ((vecino-de-alguno? (car faltan) pintados g)
         (pintados-en-la-ronda (cdr faltan) pintados g))
        (else (pintados-en-la-ronda (cdr faltan) (cons (car faltan) pintados) g))))

; firma: nodo (lista-de nodo) grafo -> booleano
(define (vecino-de-alguno? n ns g)
  (and (pair? ns)
       (or (if (memq (car ns) (vecinos n g)) #t #f)
           (vecino-de-alguno? n (cdr ns) g))))

; firma: (lista-de nodo) (lista-de nodo) -> (lista-de nodo)
(define (sin-todos-los quitar l)
  (cond ((null? l) '())
        ((memq (car l) quitar) (sin-todos-los quitar (cdr l)))
        (else (cons (car l) (sin-todos-los quitar (cdr l))))))

; firma: (lista-de nodo) natural -> (tabla-de nodo natural)
(define (con-el-color ns color)
  (if (null? ns)
      '()
      (cons (cons (car ns) color) (con-el-color (cdr ns) color))))

; firma: (lista-de nodo) natural grafo -> (tabla-de nodo natural)
(define (coloreo-desde faltan color g)
  (if (null? faltan)
      '()
      (let ((pintados (pintados-en-la-ronda faltan '() g)))
        (append (con-el-color pintados color)
                (coloreo-desde (sin-todos-los pintados faltan) (+ color 1) g)))))

; firma: grafo -> (tabla-de nodo natural)
(define (coloreo g)
  (coloreo-desde (nodos-por-grado g) 1 g))
;;; pruebas
(define regiones-de-prueba
  '((norte oeste centro este)
    (oeste norte centro sur)
    (centro norte oeste este sur)
    (este norte centro sur)
    (sur oeste centro este)
    (isla)))
(define amistades-de-prueba
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))
(define triangulo-de-prueba '((a b c) (b a c) (c a b)))
(define (color-de n tabla)
  (let ((par (assq n tabla)))
    (if par (cdr par) 'sin-color)))
(define (colores-de ns tabla)
  (if (null? ns)
      '()
      (cons (color-de (car ns) tabla) (colores-de (cdr ns) tabla))))
(probar "A: el grado de centro" (grado 'centro regiones-de-prueba) 4)
(probar "A: el grado de norte" (grado 'norte regiones-de-prueba) 3)
(probar "A: una isla no tiene vecinos" (grado 'isla regiones-de-prueba) 0)
(probar "B: las regiones por grado" (nodos-por-grado regiones-de-prueba)
        '(centro norte oeste este sur isla))
(probar "B: todos con el mismo grado quedan en su orden"
        (nodos-por-grado triangulo-de-prueba)
        '(a b c))
(probar "B: las amistades" (nodos-por-grado amistades-de-prueba)
        '(ana bruno carla dario eva fabio))
(probar "B: grados mezclados"
        (nodos-por-grado '((u v) (v u w x) (w v) (x v)))
        '(v u w x))
(probar "B: sin nodos" (nodos-por-grado '()) '())
(probar "C: los colores de las regiones"
        (colores-de '(centro norte oeste este sur isla) (coloreo regiones-de-prueba))
        '(1 2 3 3 2 1))
(probar "C: seis regiones, seis pares" (length (coloreo regiones-de-prueba)) 6)
(probar "C: las amistades, con dos colores"
        (colores-de '(ana bruno carla dario eva fabio) (coloreo amistades-de-prueba))
        '(1 2 2 1 1 2))
(probar "C: un triángulo necesita tres"
        (colores-de '(a b c) (coloreo triangulo-de-prueba))
        '(1 2 3))
(probar "C: una estrella"
        (colores-de '(v u w x) (coloreo '((u v) (v u w x) (w v) (x v))))
        '(1 2 2 2))
(probar "C: sin nodos" (coloreo '()) '())
