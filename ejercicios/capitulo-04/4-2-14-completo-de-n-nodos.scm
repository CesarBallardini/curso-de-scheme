; fuentes: L99-P63
;;; propuesto
; La dirección de un nodo: la raíz tiene la 1, y los hijos del nodo de
; dirección k tienen las direcciones 2k (el izquierdo) y 2k + 1 (el
; derecho). Un árbol de n nodos es completo por direcciones si sus nodos
; ocupan justo las direcciones de 1 a n: todos los niveles están llenos
; salvo quizás el último, que se llena de izquierda a derecha.
; A. Escribir arbol-completo-de, el árbol completo de n nodos con la
; dirección de cada nodo como valor.
; (arbol-completo-de 3)   ; ⇒ (1 (2 () ()) (3 () ()))
; B. Escribir completo-por-direcciones?, si un árbol, con cualquier
; valor en sus nodos, es completo por direcciones.

(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; firma: natural -> (arbol-de natural)
(define (arbol-completo-de n)
  ...)

; firma: (arbol-de a) -> booleano
(define (completo-por-direcciones? a)
  ...)
;;; solucion
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; arbol-desde-direccion: el subárbol que empieza en la dirección k, en
; un árbol de n nodos. Si k pasa de n, ahí no hay nodo.
; firma: natural natural -> (arbol-de natural)
(define (arbol-desde-direccion k n)
  (if (> k n)
      arbol-vacio
      (crea-arbol k
                  (arbol-desde-direccion (* 2 k) n)
                  (arbol-desde-direccion (+ (* 2 k) 1) n))))

; firma: natural -> (arbol-de natural)
(define (arbol-completo-de n)
  (arbol-desde-direccion 1 n))

; direccion-maxima: la mayor dirección de los nodos de a, si su raíz
; tiene la dirección k; 0 para el árbol vacío.
; firma: (arbol-de a) natural -> natural
(define (direccion-maxima a k)
  (if (arbol-vacio? a)
      0
      (max k
           (direccion-maxima (arbol-izq a) (* 2 k))
           (direccion-maxima (arbol-der a) (+ (* 2 k) 1)))))

; Los n nodos tienen direcciones distintas: ocupan de 1 a n justo cuando
; la mayor es n.
; firma: (arbol-de a) -> booleano
(define (completo-por-direcciones? a)
  (= (direccion-maxima a 1) (cantidad-nodos a)))
;;; alternativa por-la-forma
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; arbol-desde-direccion: el subárbol que empieza en la dirección k, en
; un árbol de n nodos. Si k pasa de n, ahí no hay nodo.
; firma: natural natural -> (arbol-de natural)
(define (arbol-desde-direccion k n)
  (if (> k n)
      arbol-vacio
      (crea-arbol k
                  (arbol-desde-direccion (* 2 k) n)
                  (arbol-desde-direccion (+ (* 2 k) 1) n))))

; firma: natural -> (arbol-de natural)
(define (arbol-completo-de n)
  (arbol-desde-direccion 1 n))

; misma-forma?: si dos árboles tienen la misma forma, sin mirar valores.
; firma: (arbol-de a) (arbol-de b) -> booleano
(define (misma-forma? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (misma-forma? (arbol-izq a) (arbol-izq b))
                   (misma-forma? (arbol-der a) (arbol-der b))))))

; Hay un solo árbol completo de cada tamaño: el que arma arbol-completo-de.
; firma: (arbol-de a) -> booleano
(define (completo-por-direcciones? a)
  (misma-forma? a (arbol-completo-de (cantidad-nodos a))))
;;; pruebas
(probar "cero nodos: el árbol vacío"
        (arbol-completo-de 0) arbol-vacio)
(probar "un nodo"
        (arbol-completo-de 1) (crea-hoja 1))
(probar "seis nodos: el último nivel, por la izquierda"
        (arbol-completo-de 6)
        (crea-arbol 1
                    (crea-arbol 2 (crea-hoja 4) (crea-hoja 5))
                    (crea-arbol 3 (crea-hoja 6) arbol-vacio)))
(probar "siete nodos: lleno"
        (arbol-completo-de 7)
        (crea-arbol 1
                    (crea-arbol 2 (crea-hoja 4) (crea-hoja 5))
                    (crea-arbol 3 (crea-hoja 6) (crea-hoja 7))))
(probar "veinte nodos"
        (cantidad-nodos (arbol-completo-de 20)) 20)
(probar "los árboles de 0 a 15 nodos son completos"
        (let ciclo ((n 0))
          (cond ((> n 15) #t)
                ((completo-por-direcciones? (arbol-completo-de n)) (ciclo (+ n 1)))
                (else n)))
        #t)
(probar "el árbol vacío es completo"
        (completo-por-direcciones? arbol-vacio) #t)
(probar "los valores no importan"
        (completo-por-direcciones?
         (crea-arbol 'p (crea-arbol 'q (crea-hoja 'r) arbol-vacio) (crea-hoja 's)))
        #t)
(probar "un hueco en la dirección 4"
        (completo-por-direcciones?
         (crea-arbol 1 (crea-arbol 2 arbol-vacio (crea-hoja 5)) (crea-hoja 3)))
        #f)
(probar "un solo hijo, a la derecha"
        (completo-por-direcciones? (crea-arbol 'a arbol-vacio (crea-hoja 'b)))
        #f)
(probar "un solo hijo, a la izquierda"
        (completo-por-direcciones? (crea-arbol 'a (crea-hoja 'b) arbol-vacio))
        #t)
(probar "el último nivel lleno por la derecha"
        (completo-por-direcciones?
         (crea-arbol 1 (crea-hoja 2) (crea-arbol 3 (crea-hoja 6) (crea-hoja 7))))
        #f)
(probar "una cadena de tres no es completa"
        (completo-por-direcciones?
         (crea-arbol 1 (crea-arbol 2 (crea-hoja 4) arbol-vacio) arbol-vacio))
        #f)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: seis nodos"
        (arbol-completo-de 6)
        '(1 (2 (4 nil nil) (5 nil nil)) (3 (6 nil nil) nil)))
(probar "con nil: completo"
        (completo-por-direcciones? (arbol-completo-de 9)) #t)
(probar "con nil: un hueco en la dirección 4"
        (completo-por-direcciones?
         (crea-arbol 1 (crea-arbol 2 arbol-vacio (crea-hoja 5)) (crea-hoja 3)))
        #f)
