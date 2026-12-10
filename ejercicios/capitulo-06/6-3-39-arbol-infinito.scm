; fuentes: ML-7-ej7, ML-7.53, WFM-ej-arbol-de-juego
;;; propuesto
; Un árbol infinito es un nodo con una raíz y dos hijos, que son
; promesas de árboles infinitos. No hay árbol vacío: el árbol no tiene
; hojas.
; A. crea-arbol-infinito, arbol-infinito-raiz, arbol-infinito-izq y
;    arbol-infinito-der: el constructor recibe la raíz y las promesas de
;    los dos hijos; los selectores de los hijos dan el árbol, forzado.
; B. mapa-arbol-infinito: el árbol de los (f x) de los nodos x, sin
;    aplicar f a los nodos que nadie pide.
; C. cadenas-binarias: el árbol de todas las cadenas de ceros y unos,
;    como listas. La raíz es (); el hijo izquierdo es el mismo árbol con
;    un 0 adelante de cada cadena, y el derecho, con un 1. Definirlo a
;    partir de sí mismo, con mapa-arbol-infinito.
;    (arbol-infinito-raiz (arbol-infinito-der (arbol-infinito-izq cadenas-binarias)))
;                                                 ; ⇒ (0 1)
; D. arbol-de-iterados: el árbol cuya raíz es x, y cuyos hijos son los
;    árboles de iterados de (f x) y de (g x).
; firma: a (promesa-de (arbol-infinito-de a)) (promesa-de (arbol-infinito-de a))
;        -> (arbol-infinito-de a)
(define (crea-arbol-infinito r i d)
  ...)

; firma: (arbol-infinito-de a) -> a
(define (arbol-infinito-raiz a)
  ...)

; firma: (arbol-infinito-de a) -> (arbol-infinito-de a)
(define (arbol-infinito-izq a)
  ...)

; firma: (arbol-infinito-de a) -> (arbol-infinito-de a)
(define (arbol-infinito-der a)
  ...)

; firma: ...
(define (mapa-arbol-infinito f a)
  ...)

; firma: (arbol-infinito-de (lista-de natural))
(define cadenas-binarias
  ...)

; firma: (a -> a) (a -> a) a -> (arbol-infinito-de a)
(define (arbol-de-iterados f g x)
  ...)
;;; solucion
; Un árbol infinito es la lista de la raíz y las promesas de los hijos,
; como los árboles de la sección 4.2 con los hijos demorados.
; firma: a (promesa-de (arbol-infinito-de a)) (promesa-de (arbol-infinito-de a))
;        -> (arbol-infinito-de a)
(define (crea-arbol-infinito r i d)
  (list r i d))

; firma: (arbol-infinito-de a) -> a
(define (arbol-infinito-raiz a)
  (car a))

; firma: (arbol-infinito-de a) -> (arbol-infinito-de a)
(define (arbol-infinito-izq a)
  (force (cadr a)))

; firma: (arbol-infinito-de a) -> (arbol-infinito-de a)
(define (arbol-infinito-der a)
  (force (caddr a)))

; La raíz transformada, y las promesas de los hijos transformados. Sin
; caso base, como mapa-flujo: no hay árbol vacío.
; firma: (a -> b) (arbol-infinito-de a) -> (arbol-infinito-de b)
(define (mapa-arbol-infinito f a)
  (crea-arbol-infinito (f (arbol-infinito-raiz a))
                       (delay (mapa-arbol-infinito f (arbol-infinito-izq a)))
                       (delay (mapa-arbol-infinito f (arbol-infinito-der a)))))

; La ecuación de MacLennan: la cadena vacía, y el mismo árbol con un 0
; y con un 1 adelante.
; firma: (arbol-infinito-de (lista-de natural))
(define cadenas-binarias
  (crea-arbol-infinito '()
                       (delay (mapa-arbol-infinito (lambda (c) (cons 0 c)) cadenas-binarias))
                       (delay (mapa-arbol-infinito (lambda (c) (cons 1 c)) cadenas-binarias))))

; x, y las promesas de los árboles de (f x) y de (g x).
; firma: (a -> a) (a -> a) a -> (arbol-infinito-de a)
(define (arbol-de-iterados f g x)
  (crea-arbol-infinito x
                       (delay (arbol-de-iterados f g (f x)))
                       (delay (arbol-de-iterados f g (g x)))))
;;; alternativa como-generador
(define (crea-arbol-infinito r i d)
  (list r i d))

(define (arbol-infinito-raiz a)
  (car a))

(define (arbol-infinito-izq a)
  (force (cadr a)))

(define (arbol-infinito-der a)
  (force (caddr a)))

(define (mapa-arbol-infinito f a)
  (crea-arbol-infinito (f (arbol-infinito-raiz a))
                       (delay (mapa-arbol-infinito f (arbol-infinito-izq a)))
                       (delay (mapa-arbol-infinito f (arbol-infinito-der a)))))

(define (arbol-de-iterados f g x)
  (crea-arbol-infinito x
                       (delay (arbol-de-iterados f g (f x)))
                       (delay (arbol-de-iterados f g (g x)))))

; Cada nodo guarda la cadena del camino que lleva a él; sus hijos
; agregan un 0 o un 1 al final. Es un árbol de iterados.
(define cadenas-binarias
  (arbol-de-iterados (lambda (c) (append c '(0)))
                     (lambda (c) (append c '(1)))
                     '()))
;;; pruebas
(probar "la raíz no fuerza los hijos"
        (arbol-infinito-raiz (crea-arbol-infinito 'r (delay (car '())) (delay (car '()))))
        'r)
(probar "el hijo izquierdo no fuerza el derecho"
        (arbol-infinito-raiz (arbol-infinito-izq
                              (crea-arbol-infinito 'r
                                                   (delay (crea-arbol-infinito 'i
                                                                               (delay (car '()))
                                                                               (delay (car '()))))
                                                   (delay (car '())))))
        'i)
(probar "la raíz de las cadenas binarias es la cadena vacía"
        (arbol-infinito-raiz cadenas-binarias)
        '())
(probar "izquierda y después derecha: la cadena 01"
        (arbol-infinito-raiz (arbol-infinito-der (arbol-infinito-izq cadenas-binarias)))
        '(0 1))
(probar "los cuatro nodos del segundo nivel"
        (map (lambda (camino)
               (arbol-infinito-raiz (camino cadenas-binarias)))
             (list (lambda (a) (arbol-infinito-izq (arbol-infinito-izq a)))
                   (lambda (a) (arbol-infinito-der (arbol-infinito-izq a)))
                   (lambda (a) (arbol-infinito-izq (arbol-infinito-der a)))
                   (lambda (a) (arbol-infinito-der (arbol-infinito-der a)))))
        '((0 0) (0 1) (1 0) (1 1)))
(probar "un camino de seis pasos"
        (arbol-infinito-raiz
         (arbol-infinito-izq (arbol-infinito-der (arbol-infinito-der
          (arbol-infinito-izq (arbol-infinito-der (arbol-infinito-der cadenas-binarias)))))))
        '(1 1 0 1 1 0))
(probar "el mapa de los largos"
        (arbol-infinito-raiz (arbol-infinito-der (arbol-infinito-izq (arbol-infinito-der
         (mapa-arbol-infinito length cadenas-binarias)))))
        3)
(probar "el mapa con símbolos"
        (arbol-infinito-raiz (arbol-infinito-izq
                              (mapa-arbol-infinito (lambda (c) (cons 'cadena c)) cadenas-binarias)))
        '(cadena 0))
(probar "el mapa no fuerza los hijos para dar la raíz"
        (arbol-infinito-raiz (mapa-arbol-infinito car (crea-arbol-infinito '(a b)
                                                                          (delay (car '()))
                                                                          (delay (car '())))))
        'a)
(probar "el árbol de iterados numera los nodos por niveles"
        (map (lambda (camino)
               (arbol-infinito-raiz
                (camino (arbol-de-iterados (lambda (n) (* 2 n)) (lambda (n) (+ (* 2 n) 1)) 1))))
             (list (lambda (a) a)
                   (lambda (a) (arbol-infinito-der a))
                   (lambda (a) (arbol-infinito-der (arbol-infinito-izq a)))
                   (lambda (a) (arbol-infinito-izq (arbol-infinito-der (arbol-infinito-der a))))))
        '(1 3 5 14))
(probar "el árbol de iterados no aplica g si nadie va a la derecha"
        (arbol-infinito-raiz (arbol-infinito-izq (arbol-de-iterados (lambda (s) (list s s))
                                                                    (lambda (s) (car '()))
                                                                    'raiz)))
        '(raiz raiz))
;;; clasificar
; ¿Cuál es el tipo de cada expresión? Las firmas usan (arbol-infinito-de t)
; para un árbol infinito cuyos nodos son de tipo t.
; opciones: (arbol-infinito-de (lista-de natural)), (lista-de natural), (arbol-infinito-de a) -> a, (arbol-infinito-de a) -> (arbol-infinito-de a), (a -> b) (arbol-infinito-de a) -> (arbol-infinito-de b), (promesa-de (arbol-infinito-de (lista-de natural)))
"cadenas-binarias"                                       ; ⇒ (arbol-infinito-de (lista-de natural))
; Cada nodo es una cadena de ceros y unos, una lista de naturales.
"(arbol-infinito-izq cadenas-binarias)"                  ; ⇒ (arbol-infinito-de (lista-de natural))
; Un hijo de un árbol infinito es otro árbol infinito, del mismo tipo: no hay hojas ni árbol vacío.
"(arbol-infinito-raiz cadenas-binarias)"                 ; ⇒ (lista-de natural)
; La raíz es un nodo: la cadena vacía.
"(cadr cadenas-binarias)"                                ; ⇒ (promesa-de (arbol-infinito-de (lista-de natural)))
; Con la representación de la solución, el segundo de la lista es la promesa del hijo izquierdo, sin forzar. Por eso se usa arbol-infinito-izq.
"mapa-arbol-infinito"                                    ; ⇒ (a -> b) (arbol-infinito-de a) -> (arbol-infinito-de b)
; Recibe una función y un árbol, y devuelve el árbol de los resultados: la firma de mapeo, con árboles infinitos en lugar de listas.
"arbol-infinito-der"                                     ; ⇒ (arbol-infinito-de a) -> (arbol-infinito-de a)
; Recibe un árbol y devuelve un árbol del mismo tipo de nodos.
"arbol-infinito-raiz"                                    ; ⇒ (arbol-infinito-de a) -> a
; Recibe un árbol y devuelve un nodo.
