; fuentes: CA-ej-red-black-insert, CA-13.15, CA-13.35
;;; propuesto
; Un árbol rojinegro es un árbol de búsqueda con un color en cada nodo,
; escrito (color valor izq der), con color rojo o negro; el árbol vacío
; cuenta como negro. Es rojinegro si:
; 1. la raíz es negra;
; 2. ningún nodo rojo tiene un hijo rojo;
; 3. todos los caminos de la raíz a un árbol vacío pasan por la misma
;    cantidad de nodos negros.
; A. Escribir rojinegro?, que comprueba los tres invariantes de color
;    (el orden de los valores no se pide). Conviene escribir antes
;    sin-rojos-seguidos? y altura-negra, la cantidad de negros de cada
;    camino, o #f si no es la misma en todos.
; B. Insertar: insertado-en-rojo es la inserción de siempre, pero el
;    nodo nuevo es rojo, y cada nodo del camino se rearma con
;    balanceado en lugar de crea-rn. balanceado arregla un negro con un
;    hijo rojo que tiene un hijo rojo; hay cuatro casos, según de qué
;    lado están el hijo y el nieto, y el primero ya está escrito: los
;    otros tres dan la misma forma, un rojo con dos hijos negros.
;    insertado-rn pinta de negro la raíz al final.

(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; Si a es un nodo rojo. El árbol vacío cuenta como negro.
; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: (arbol-rn-de a) -> booleano
(define (negro? a)
  (not (rojo? a)))

; firma: (arbol-rn-de a) -> booleano
(define (rojinegro? a)
  ...)

; El nodo de color, valor e hijos dados, rebalanceado si es negro y
; tiene un hijo rojo con un hijo rojo.
; firma: color numero (arbol-rn-de numero) (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ; los otros tres casos
        ...
        (else (crea-rn color v i d))))

; firma: numero (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (insertado-en-rojo x a)
  ...)

; Al final, la raíz se pinta de negro.
; firma: numero (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (insertado-rn x a)
  (let ((t (insertado-en-rojo x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))
;;; solucion
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; Si a es un nodo rojo. El árbol vacío cuenta como negro.
; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: (arbol-rn-de a) -> booleano
(define (negro? a)
  (not (rojo? a)))

; Si ningún nodo rojo tiene un hijo rojo.
; firma: (arbol-rn-de a) -> booleano
(define (sin-rojos-seguidos? a)
  (or (rn-vacio? a)
      (and (not (and (rojo? a)
                     (or (rojo? (rn-izq a)) (rojo? (rn-der a)))))
           (sin-rojos-seguidos? (rn-izq a))
           (sin-rojos-seguidos? (rn-der a)))))

; Cuántos nodos negros hay en cada camino de la raíz a un vacío, o #f si
; no todos los caminos tienen los mismos.
; firma: (arbol-rn-de a) -> natural o #f
(define (altura-negra a)
  (if (rn-vacio? a)
      0
      (let ((izq (altura-negra (rn-izq a)))
            (der (altura-negra (rn-der a))))
        (and izq
             der
             (= izq der)
             (+ izq (if (negro? a) 1 0))))))

; firma: (arbol-rn-de a) -> booleano
(define (rojinegro? a)
  (and (negro? a)
       (sin-rojos-seguidos? a)
       (if (altura-negra a) #t #f)))

; El nodo de color, valor e hijos dados, rebalanceado si es negro y
; tiene un hijo rojo con un hijo rojo: esos tres nodos se reacomodan en
; un rojo con dos hijos negros.
; firma: color numero (arbol-rn-de numero) (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; La inserción de siempre, con el nodo nuevo rojo y cada nodo del camino
; rebalanceado al volver.
; firma: numero (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (insertado-en-rojo x a)
  (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
        ((< x (rn-valor a))
         (balanceado (rn-color a) (rn-valor a)
                     (insertado-en-rojo x (rn-izq a)) (rn-der a)))
        ((> x (rn-valor a))
         (balanceado (rn-color a) (rn-valor a)
                     (rn-izq a) (insertado-en-rojo x (rn-der a))))
        (else a)))

; Al final, la raíz se pinta de negro.
; firma: numero (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (insertado-rn x a)
  (let ((t (insertado-en-rojo x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))
;;; alternativa un-solo-resultado
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; Si a es un nodo rojo. El árbol vacío cuenta como negro.
; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: (arbol-rn-de a) -> booleano
(define (negro? a)
  (not (rojo? a)))

; Si ningún nodo rojo tiene un hijo rojo.
; firma: (arbol-rn-de a) -> booleano
(define (sin-rojos-seguidos? a)
  (or (rn-vacio? a)
      (and (not (and (rojo? a)
                     (or (rojo? (rn-izq a)) (rojo? (rn-der a)))))
           (sin-rojos-seguidos? (rn-izq a))
           (sin-rojos-seguidos? (rn-der a)))))

; Cuántos nodos negros hay en cada camino de la raíz a un vacío, o #f si
; no todos los caminos tienen los mismos.
; firma: (arbol-rn-de a) -> natural o #f
(define (altura-negra a)
  (if (rn-vacio? a)
      0
      (let ((izq (altura-negra (rn-izq a)))
            (der (altura-negra (rn-der a))))
        (and izq
             der
             (= izq der)
             (+ izq (if (negro? a) 1 0))))))

; firma: (arbol-rn-de a) -> booleano
(define (rojinegro? a)
  (and (negro? a)
       (sin-rojos-seguidos? a)
       (if (altura-negra a) #t #f)))

; Los tres nodos x < y < z y los cuatro subárboles a, b, c, d, de
; izquierda a derecha, rearmados como un rojo con dos hijos negros. Los
; cuatro casos dan este mismo resultado: solo cambia de dónde sale cada
; parte.
; firma: numero numero numero (arbol-rn-de numero) (arbol-rn-de numero) (arbol-rn-de numero) (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (reacomodado x y z a b c d)
  (crea-rn 'rojo y (crea-rn 'negro x a b) (crea-rn 'negro z c d)))

; firma: color numero (arbol-rn-de numero) (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (reacomodado (rn-valor (rn-izq i)) (rn-valor i) v
                      (rn-izq (rn-izq i)) (rn-der (rn-izq i)) (rn-der i) d))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (reacomodado (rn-valor i) (rn-valor (rn-der i)) v
                      (rn-izq i) (rn-izq (rn-der i)) (rn-der (rn-der i)) d))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (reacomodado v (rn-valor (rn-izq d)) (rn-valor d)
                      i (rn-izq (rn-izq d)) (rn-der (rn-izq d)) (rn-der d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (reacomodado v (rn-valor d) (rn-valor (rn-der d))
                      i (rn-izq d) (rn-izq (rn-der d)) (rn-der (rn-der d))))
        (else (crea-rn color v i d))))

; La inserción de siempre, con el nodo nuevo rojo y cada nodo del camino
; rebalanceado al volver.
; firma: numero (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (insertado-en-rojo x a)
  (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
        ((< x (rn-valor a))
         (balanceado (rn-color a) (rn-valor a)
                     (insertado-en-rojo x (rn-izq a)) (rn-der a)))
        ((> x (rn-valor a))
         (balanceado (rn-color a) (rn-valor a)
                     (rn-izq a) (insertado-en-rojo x (rn-der a))))
        (else a)))

; Al final, la raíz se pinta de negro.
; firma: numero (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (insertado-rn x a)
  (let ((t (insertado-en-rojo x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))
;;; pruebas
; firma: (lista-de numero) (arbol-rn-de numero) -> (arbol-rn-de numero)
(define (insertados-rn lista a)
  (if (null? lista)
      a
      (insertados-rn (cdr lista) (insertado-rn (car lista) a))))
; firma: (arbol-rn-de a) -> entero
(define (altura-rn a)
  (if (rn-vacio? a)
      -1
      (+ 1 (max (altura-rn (rn-izq a)) (altura-rn (rn-der a))))))
(define (hoja color v)
  (crea-rn color v rn-vacio rn-vacio))
(probar "A: el árbol vacío es rojinegro" (rojinegro? rn-vacio) #t)
(probar "A: una hoja negra" (rojinegro? (hoja 'negro 5)) #t)
(probar "A: la raíz no puede ser roja" (rojinegro? (hoja 'rojo 5)) #f)
(probar "A: un rojo con un hijo rojo"
        (rojinegro? (crea-rn 'negro 20 (crea-rn 'rojo 10 (hoja 'rojo 5) rn-vacio)
                             rn-vacio))
        #f)
(probar "A: un camino con un negro más que otro"
        (rojinegro? (crea-rn 'negro 20 (hoja 'negro 10) rn-vacio))
        #f)
(probar "A: la diferencia de negros está abajo"
        (rojinegro? (crea-rn 'negro 20
                             (crea-rn 'rojo 10 (hoja 'negro 5) rn-vacio)
                             (crea-rn 'rojo 30 (hoja 'negro 25) (hoja 'negro 35))))
        #f)
(probar "A: rojos y negros bien puestos"
        (rojinegro? (crea-rn 'negro 20 (hoja 'negro 10)
                             (crea-rn 'rojo 35 (hoja 'negro 30)
                                      (crea-rn 'negro 40 rn-vacio (hoja 'rojo 50)))))
        #t)
(probar "B: balanceado, nieto a la izquierda del hijo izquierdo"
        (balanceado 'negro 30 (crea-rn 'rojo 20 (hoja 'rojo 10) rn-vacio) rn-vacio)
        (crea-rn 'rojo 20 (hoja 'negro 10) (hoja 'negro 30)))
(probar "B: balanceado, nieto a la derecha del hijo izquierdo"
        (balanceado 'negro 30 (crea-rn 'rojo 10 rn-vacio (hoja 'rojo 20)) rn-vacio)
        (crea-rn 'rojo 20 (hoja 'negro 10) (hoja 'negro 30)))
(probar "B: balanceado, nieto a la izquierda del hijo derecho"
        (balanceado 'negro 10 rn-vacio (crea-rn 'rojo 30 (hoja 'rojo 20) rn-vacio))
        (crea-rn 'rojo 20 (hoja 'negro 10) (hoja 'negro 30)))
(probar "B: balanceado, nieto a la derecha del hijo derecho"
        (balanceado 'negro 10 rn-vacio (crea-rn 'rojo 20 rn-vacio (hoja 'rojo 30)))
        (crea-rn 'rojo 20 (hoja 'negro 10) (hoja 'negro 30)))
(probar "B: balanceado, con subárboles debajo"
        (balanceado 'negro 50
                    (crea-rn 'rojo 20 (hoja 'negro 10)
                             (crea-rn 'rojo 30 (hoja 'negro 25) (hoja 'negro 35)))
                    (hoja 'negro 60))
        (crea-rn 'rojo 30
                 (crea-rn 'negro 20 (hoja 'negro 10) (hoja 'negro 25))
                 (crea-rn 'negro 50 (hoja 'negro 35) (hoja 'negro 60))))
(probar "B: balanceado no toca un nodo rojo"
        (balanceado 'rojo 30 (crea-rn 'rojo 20 (hoja 'rojo 10) rn-vacio) rn-vacio)
        (crea-rn 'rojo 30 (crea-rn 'rojo 20 (hoja 'rojo 10) rn-vacio) rn-vacio))
(probar "B: tres inserciones"
        (insertados-rn '(40 20 10) rn-vacio)
        (crea-rn 'negro 20 (hoja 'negro 10) (hoja 'negro 40)))
(probar "B: seis inserciones"
        (insertados-rn '(40 20 10 30 35 50) rn-vacio)
        (crea-rn 'negro 20 (hoja 'negro 10)
                 (crea-rn 'rojo 35 (hoja 'negro 30)
                          (crea-rn 'negro 40 rn-vacio (hoja 'rojo 50)))))
(probar "B: un valor repetido no cambia el árbol"
        (insertado-rn 20 (insertados-rn '(40 20 10) rn-vacio))
        (insertados-rn '(40 20 10) rn-vacio))
(probar "B: 31 valores en orden: rojinegro y de altura 4"
        (let ((a (insertados-rn '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
                                  21 22 23 24 25 26 27 28 29 30 31)
                                rn-vacio)))
          (list (rojinegro? a) (altura-rn a)))
        '(#t 4))
(define rn-vacio 'nil)
(define (rn-vacio? a)
  (eq? a 'nil))
(probar "con nil: tres inserciones"
        (insertados-rn '(40 20 10) rn-vacio)
        '(negro 20 (negro 10 nil nil) (negro 40 nil nil)))
(probar "con nil: rojinegro?"
        (rojinegro? (insertados-rn '(5 4 3 2 1) rn-vacio))
        #t)
;;; escribir
; El árbol rojinegro después de cada inserción, empezando por el árbol
; vacío, como lista (color valor izq der) citada, con () como vacío.
; ? Después de insertar el 40.
'(negro 40 () ())
; El 40 entra como nodo rojo en el árbol vacío, y la raíz se pinta de negro.
; ? Después de insertar el 20.
'(negro 40 (rojo 20 () ()) ())
; El 20 baja a la izquierda del 40 y queda rojo: su padre es negro, y nada hay que arreglar.
; ? Después de insertar el 10.
'(negro 20 (negro 10 () ()) (negro 40 () ()))
; El 10 queda rojo a la izquierda del 20, que es rojo: el 40, negro, tiene un hijo rojo con un hijo rojo a la izquierda. Es el primer caso: el 20 sube como rojo con el 10 y el 40 de hijos negros, y al final la raíz se pinta de negro.
; ? Después de insertar el 30.
'(negro 20 (negro 10 () ()) (negro 40 (rojo 30 () ()) ()))
; El 30 baja a la derecha del 20 y a la izquierda del 40, que es negro: queda rojo sin más.
; ? Después de insertar el 35.
'(negro 20 (negro 10 () ()) (rojo 35 (negro 30 () ()) (negro 40 () ())))
; El 35 queda rojo a la derecha del 30, que es rojo: el 40 tiene un hijo rojo a la izquierda con un nieto rojo a la derecha. Es el segundo caso: el nieto, el 35, sube como rojo con el 30 y el 40 de hijos negros. El 20, negro, tiene ahora un hijo rojo sin nietos rojos, y no cambia.
; ? Después de insertar el 50.
'(negro 20 (negro 10 () ()) (rojo 35 (negro 30 () ()) (negro 40 () (rojo 50 () ()))))
; El 50 baja por la derecha hasta el 40, que es negro, y queda rojo a su derecha.
