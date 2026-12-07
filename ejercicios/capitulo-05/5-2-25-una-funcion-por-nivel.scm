; fuentes: FRSF-parcial-1C2015-ej4
;;; propuesto
; La raíz está en el nivel 1, sus hijos en el 2, sus nietos en el 3.
; fs es una lista de funciones: la primera es para el nivel 1, la
; segunda para el nivel 2, y así. Si el árbol tiene más niveles que
; funciones fs, los niveles de más abajo quedan como están.
; A. mapeado-por-niveles: el árbol n-ario a, de la misma forma, con la
;    función de su nivel aplicada al valor de cada nodo. Con map sobre
;    los hijos.
; B. mapeado-por-niveles-binario: lo mismo con un árbol binario de la
;    sección 4.2, que puede ser vacío.
; (mapeado-por-niveles (list - abs) '(1 (-2 (-3)) (4))) ; ⇒ (-1 (2 (-3)) (4))

; Los árboles n-arios de la sección 4.4.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; Los árboles binarios de la sección 4.2.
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

; firma: (lista-de (a -> a)) (arbol-nario-de a) -> (arbol-nario-de a)
(define (mapeado-por-niveles fs a)
  ...)

; firma: (lista-de (a -> a)) (arbol-de a) -> (arbol-de a)
(define (mapeado-por-niveles-binario fs a)
  ...)
;;; solucion
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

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

; La raíz usa la primera función; cada hijo es la raíz de un árbol cuyo
; primer nivel es el segundo de a, así que recibe el resto de fs. Sin
; funciones, el árbol queda como está.
; firma: (lista-de (a -> a)) (arbol-nario-de a) -> (arbol-nario-de a)
(define (mapeado-por-niveles fs a)
  (if (null? fs)
      a
      (crea-nodo ((car fs) (nodo-valor a))
                 (map (lambda (hijo) (mapeado-por-niveles (cdr fs) hijo))
                      (nodo-hijos a)))))

; Lo mismo con dos subárboles, que pueden ser vacíos.
; firma: (lista-de (a -> a)) (arbol-de a) -> (arbol-de a)
(define (mapeado-por-niveles-binario fs a)
  (cond ((arbol-vacio? a) arbol-vacio)
        ((null? fs) a)
        (else (crea-arbol ((car fs) (arbol-raiz a))
                          (mapeado-por-niveles-binario (cdr fs) (arbol-izq a))
                          (mapeado-por-niveles-binario (cdr fs) (arbol-der a))))))
;;; alternativa con-numero-de-nivel
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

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

; La versión que sigue al enunciado al pie de la letra: lleva el número
; del nivel y busca su función con list-ref, si la hay.
; firma: (lista-de (a -> a)) natural a -> a
(define (aplicada-en-nivel fs n v)
  (if (<= n (length fs))
      ((list-ref fs (- n 1)) v)
      v))

; firma: (lista-de (a -> a)) (arbol-nario-de a) -> (arbol-nario-de a)
(define (mapeado-por-niveles fs a)
  (define (desde-nivel n t)
    (crea-nodo (aplicada-en-nivel fs n (nodo-valor t))
               (map (lambda (hijo) (desde-nivel (+ n 1) hijo))
                    (nodo-hijos t))))
  (desde-nivel 1 a))

; firma: (lista-de (a -> a)) (arbol-de a) -> (arbol-de a)
(define (mapeado-por-niveles-binario fs a)
  (define (desde-nivel n t)
    (if (arbol-vacio? t)
        arbol-vacio
        (crea-arbol (aplicada-en-nivel fs n (arbol-raiz t))
                    (desde-nivel (+ n 1) (arbol-izq t))
                    (desde-nivel (+ n 1) (arbol-der t)))))
  (desde-nivel 1 a))
;;; pruebas
(define (cuadrado x) (* x x))
(define (cubo x) (* x x x))
(define (sucesor x) (+ x 1))

(define nario
  (crea-nodo 10
             (list (crea-nodo 4 (list (crea-nodo 1 '()) (crea-nodo 7 '())))
                   (crea-nodo 6 '())
                   (crea-nodo 3 (list (crea-nodo 2 (list (crea-nodo 5 '()))))))))

(define binario
  (crea-arbol 3
              (crea-arbol 5 (crea-hoja 2) arbol-vacio)
              (crea-arbol 1 (crea-hoja 4) (crea-hoja 6))))

(probar "A: el ejemplo" (mapeado-por-niveles (list - abs) '(1 (-2 (-3)) (4)))
        '(-1 (2 (-3)) (4)))
(probar "A: tres funciones, cuatro niveles"
        (mapeado-por-niveles (list - (lambda (x) (* 10 x)) sucesor) nario)
        '(-10 (40 (2) (8)) (60) (30 (3 (5)))))
(probar "A: tantas funciones como niveles"
        (mapeado-por-niveles (list sucesor sucesor sucesor cuadrado) nario)
        '(11 (5 (2) (8)) (7) (4 (3 (25)))))
(probar "A: más funciones que niveles"
        (mapeado-por-niveles (list cuadrado cubo - - - -) '(2 (3) (4)))
        '(4 (27) (64)))
(probar "A: sin funciones" (mapeado-por-niveles '() nario) nario)
(probar "A: una hoja" (mapeado-por-niveles (list cubo -) (crea-nodo 3 '())) '(27))
(probar "A: solo la raíz" (mapeado-por-niveles (list (lambda (x) 0)) nario)
        '(0 (4 (1) (7)) (6) (3 (2 (5)))))
(probar "A: el árbol original no cambia"
        (let ((nuevo (mapeado-por-niveles (list - -) nario))) nario)
        '(10 (4 (1) (7)) (6) (3 (2 (5)))))
(probar "B: tres funciones, tres niveles"
        (mapeado-por-niveles-binario (list sucesor cubo cuadrado) binario)
        '(4 (125 (4 () ()) ()) (1 (16 () ()) (36 () ()))))
(probar "B: dos funciones"
        (mapeado-por-niveles-binario (list - cuadrado) binario)
        '(-3 (25 (2 () ()) ()) (1 (4 () ()) (6 () ()))))
(probar "B: el árbol vacío" (mapeado-por-niveles-binario (list -) arbol-vacio) '())
(probar "B: sin funciones" (mapeado-por-niveles-binario '() binario) binario)
(probar "B: una hoja" (mapeado-por-niveles-binario (list abs) (crea-hoja -8)) '(8 () ()))
(probar "B: más funciones que niveles"
        (mapeado-por-niveles-binario (list - - - - -) (crea-arbol 1 arbol-vacio (crea-hoja 2)))
        '(-1 () (-2 () ())))
