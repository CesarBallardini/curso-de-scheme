; fuentes: PY-fa19-lab11.expand, CS2500-S23-Lab10-6, C211-24-ps11b
;;; propuesto
; Una tabla de reglas lleva un símbolo a la lista que lo reemplaza; un
; símbolo sin regla queda como está. Una tortuga lee una lista de pasos:
; avanzar traza un segmento, izquierda y derecha giran un ángulo fijo,
; guardar recuerda dónde está y volver regresa a lo último guardado.
; A. reescrita: la lista l con cada símbolo cambiado por su reemplazo.
; B. reescrita-n-veces: l reescrita n veces.
; C. curva-del-dragon: los pasos del dragón de orden n: (x) reescrita n
;    veces con reglas-del-dragon, y al final x e y cambiados por avanzar.
; D. giros-del-dragon: sus giros, sin reescribir: los de orden n - 1,
;    derecha, y los de orden n - 1 al revés y cada uno cambiado por el
;    otro. Los de orden 0: ninguno.
; E. copo-de-koch: el copo de orden n, giros de 60 grados: el triángulo
;    (avanzar derecha derecha avanzar derecha derecha avanzar) con cada
;    avanzar cambiado n veces por
;    (avanzar izquierda avanzar derecha derecha avanzar izquierda avanzar).
; F. arbol-fractal: (rama) reescrita n veces con
;    rama -> (avanzar guardar izquierda rama volver guardar derecha rama volver),
;    y al final cada rama cambiada por avanzar.
; (reescrita '((a . (a b)) (b . (a))) '(a b a))  ; ⇒ (a b a a b)
; (reescrita-n-veces '((a . (a b)) (b . (a))) 3 '(a))
;                                               ; ⇒ (a b a a b)
; (curva-del-dragon 2)   ; ⇒ (avanzar derecha avanzar derecha avanzar izquierda avanzar)
; (giros-del-dragon 2)   ; ⇒ (derecha derecha izquierda)

; Del ejemplo 5-2-combinaciones.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; De la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; Del ejemplo 5-8-version-repetida.
; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

; Las reglas del dragón: x e y son dos clases de segmento.
(define reglas-del-dragon
  '((x . (x derecha y))
    (y . (x izquierda y))))

; firma: (tabla-de simbolo (lista-de simbolo)) (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita reglas l)
  ...)

; firma: (tabla-de simbolo (lista-de simbolo)) natural (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita-n-veces reglas n l)
  ...)

; firma: natural -> (lista-de simbolo)
(define (curva-del-dragon n)
  ...)

; firma: natural -> (lista-de simbolo)
(define (giros-del-dragon n)
  ...)

; firma: natural -> (lista-de simbolo)
(define (copo-de-koch n)
  ...)

; firma: natural -> (lista-de simbolo)
(define (arbol-fractal n)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

(define reglas-del-dragon
  '((x . (x derecha y))
    (y . (x izquierda y))))

; Cada símbolo da una lista, su reemplazo o él solo, y mapeo-aplanado
; las pega.
; firma: (tabla-de simbolo (lista-de simbolo)) (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita reglas l)
  (mapeo-aplanado (lambda (s) (valor-de s reglas (list s))) l))

; Un paso de reescritura, repetido n veces.
; firma: (tabla-de simbolo (lista-de simbolo)) natural (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita-n-veces reglas n l)
  ((repetida (lambda (pasos) (reescrita reglas pasos)) n) l))

; La última reescritura usa otras reglas: las que cambian cada segmento
; por un paso de la tortuga.
; firma: natural -> (lista-de simbolo)
(define (curva-del-dragon n)
  (reescrita '((x . (avanzar)) (y . (avanzar)))
             (reescrita-n-veces reglas-del-dragon n '(x))))

; firma: natural -> (lista-de simbolo)
(define (giros-del-dragon n)
  (if (= n 0)
      '()
      (let ((anteriores (giros-del-dragon (- n 1))))
        (append anteriores
                '(derecha)
                (reverse (map (lambda (giro)
                                (if (eq? giro 'derecha) 'izquierda 'derecha))
                              anteriores))))))

(define reglas-de-koch
  '((avanzar . (avanzar izquierda avanzar derecha derecha avanzar izquierda avanzar))))

; firma: natural -> (lista-de simbolo)
(define (copo-de-koch n)
  (reescrita-n-veces reglas-de-koch
                     n
                     '(avanzar derecha derecha avanzar derecha derecha avanzar)))

(define reglas-del-arbol
  '((rama . (avanzar guardar izquierda rama volver guardar derecha rama volver))))

; firma: natural -> (lista-de simbolo)
(define (arbol-fractal n)
  (reescrita '((rama . (avanzar)))
             (reescrita-n-veces reglas-del-arbol n '(rama))))
;;; alternativa recursivas
; De primer orden: la reescritura recorre la lista, y las n veces bajan
; por n, sin mapeo-aplanado ni repetida.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define reglas-del-dragon
  '((x . (x derecha y))
    (y . (x izquierda y))))

; firma: (tabla-de simbolo (lista-de simbolo)) (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita reglas l)
  (if (null? l)
      '()
      (append (valor-de (car l) reglas (list (car l)))
              (reescrita reglas (cdr l)))))

; firma: (tabla-de simbolo (lista-de simbolo)) natural (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita-n-veces reglas n l)
  (if (= n 0)
      l
      (reescrita-n-veces reglas (- n 1) (reescrita reglas l))))

; firma: natural -> (lista-de simbolo)
(define (curva-del-dragon n)
  (reescrita '((x . (avanzar)) (y . (avanzar)))
             (reescrita-n-veces reglas-del-dragon n '(x))))

; firma: simbolo -> simbolo
(define (giro-opuesto giro)
  (if (eq? giro 'derecha) 'izquierda 'derecha))

; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (opuestos-al-reves giros)
  (if (null? giros)
      '()
      (append (opuestos-al-reves (cdr giros))
              (list (giro-opuesto (car giros))))))

; firma: natural -> (lista-de simbolo)
(define (giros-del-dragon n)
  (if (= n 0)
      '()
      (let ((anteriores (giros-del-dragon (- n 1))))
        (append anteriores '(derecha) (opuestos-al-reves anteriores)))))

(define reglas-de-koch
  '((avanzar . (avanzar izquierda avanzar derecha derecha avanzar izquierda avanzar))))

; firma: natural -> (lista-de simbolo)
(define (copo-de-koch n)
  (reescrita-n-veces reglas-de-koch
                     n
                     '(avanzar derecha derecha avanzar derecha derecha avanzar)))

(define reglas-del-arbol
  '((rama . (avanzar guardar izquierda rama volver guardar derecha rama volver))))

; firma: natural -> (lista-de simbolo)
(define (arbol-fractal n)
  (reescrita '((rama . (avanzar)))
             (reescrita-n-veces reglas-del-arbol n '(rama))))
;;; alternativa giros-con-repetida
; Los giros también se arman repitiendo un paso n veces desde la lista
; vacía: el paso es el plegado del papel.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

(define reglas-del-dragon
  '((x . (x derecha y))
    (y . (x izquierda y))))

; firma: (tabla-de simbolo (lista-de simbolo)) (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita reglas l)
  (mapeo-aplanado (lambda (s) (valor-de s reglas (list s))) l))

; firma: (tabla-de simbolo (lista-de simbolo)) natural (lista-de simbolo) -> (lista-de simbolo)
(define (reescrita-n-veces reglas n l)
  ((repetida (lambda (pasos) (reescrita reglas pasos)) n) l))

; firma: natural -> (lista-de simbolo)
(define (curva-del-dragon n)
  (reescrita '((x . (avanzar)) (y . (avanzar)))
             (reescrita-n-veces reglas-del-dragon n '(x))))

; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (plegado-una-vez giros)
  (append giros
          '(derecha)
          (reverse (map (lambda (giro) (if (eq? giro 'derecha) 'izquierda 'derecha))
                        giros))))

; firma: natural -> (lista-de simbolo)
(define (giros-del-dragon n)
  ((repetida plegado-una-vez n) '()))

(define reglas-de-koch
  '((avanzar . (avanzar izquierda avanzar derecha derecha avanzar izquierda avanzar))))

; firma: natural -> (lista-de simbolo)
(define (copo-de-koch n)
  (reescrita-n-veces reglas-de-koch
                     n
                     '(avanzar derecha derecha avanzar derecha derecha avanzar)))

(define reglas-del-arbol
  '((rama . (avanzar guardar izquierda rama volver guardar derecha rama volver))))

; firma: natural -> (lista-de simbolo)
(define (arbol-fractal n)
  (reescrita '((rama . (avanzar)))
             (reescrita-n-veces reglas-del-arbol n '(rama))))
;;; pruebas
(probar "reescrita una vez"
        (reescrita '((a . (a b)) (b . (a))) '(a b a))
        '(a b a a b))
(probar "reescrita deja lo que no tiene regla"
        (reescrita '((x . (y y))) '(p x q))
        '(p y y q))
(probar "reescrita con una regla que borra"
        (reescrita '((x . ())) '(x a x b))
        '(a b))
(probar "reescrita de la vacía" (reescrita '((a . (b))) '()) '())
(probar "reescrita-n-veces: Fibonacci en el largo"
        (map (lambda (n) (length (reescrita-n-veces '((a . (a b)) (b . (a))) n '(a))))
             '(0 1 2 3 4 5))
        '(1 2 3 5 8 13))
(probar "reescrita-n-veces cero veces"
        (reescrita-n-veces '((a . (b))) 0 '(a a))
        '(a a))
(probar "reescrita-n-veces tres veces"
        (reescrita-n-veces '((a . (a b)) (b . (a))) 3 '(a))
        '(a b a a b))
(probar "dragón de orden 0" (curva-del-dragon 0) '(avanzar))
(probar "dragón de orden 2"
        (curva-del-dragon 2)
        '(avanzar derecha avanzar derecha avanzar izquierda avanzar))
(probar "dragón de orden 4: 16 segmentos"
        (let cuenta ((pasos (curva-del-dragon 4)) (k 0))
          (cond ((null? pasos) k)
                ((eq? (car pasos) 'avanzar) (cuenta (cdr pasos) (+ k 1)))
                (else (cuenta (cdr pasos) k))))
        16)
(probar "giros del dragón de orden 0" (giros-del-dragon 0) '())
(probar "giros del dragón de orden 3"
        (giros-del-dragon 3)
        '(derecha derecha izquierda derecha derecha izquierda izquierda))
(probar "giros del dragón de orden 4: 15 giros" (length (giros-del-dragon 4)) 15)
(probar "los giros del dragón reescrito son los del plegado"
        (equal? (let giros ((pasos (curva-del-dragon 5)))
                  (cond ((null? pasos) '())
                        ((eq? (car pasos) 'avanzar) (giros (cdr pasos)))
                        (else (cons (car pasos) (giros (cdr pasos))))))
                (giros-del-dragon 5))
        #t)
(probar "copo de orden 0" (copo-de-koch 0)
        '(avanzar derecha derecha avanzar derecha derecha avanzar))
(probar "copo de orden 1: el último lado"
        (list-tail (copo-de-koch 1) 20)
        '(avanzar izquierda avanzar derecha derecha avanzar izquierda avanzar))
(probar "copo de orden 2: largo" (length (copo-de-koch 2)) 112)
(probar "árbol de orden 0" (arbol-fractal 0) '(avanzar))
(probar "árbol de orden 1"
        (arbol-fractal 1)
        '(avanzar guardar izquierda avanzar volver guardar derecha avanzar volver))
(probar "árbol de orden 3: largo" (length (arbol-fractal 3)) 57)
(probar-error "reescrita con reglas que no son una tabla" (reescrita 5 '(a)))
