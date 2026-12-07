; fuentes: 61A-H5.1, UA-P07-E1, CS3-sp01-f-P6a, CS3-sp01-f-P6b
; Predecir el valor de listas armadas con list, cons y append, y de una
; recursión doble que arma listas de vacíos; después, escribir la lista
; de un dibujo por niveles y la lista de niveles de dos listas anidadas.
;;; contexto
(define frutas '(pera uva))

(define numeros '(1 2 3))

; arbol-de-vacios: una recursión doble. Para 0, la lista vacía; para n
; mayor que 0, un par con dos árboles de vacíos de n - 1.
; firma: natural -> s-expresion
(define (arbol-de-vacios n)
  (if (= n 0)
      '()
      (cons (arbol-de-vacios (- n 1))
            (arbol-de-vacios (- n 1)))))
;;; predecir
(list 'a (list 'b (list 'c 'd)))           ; ⇒ (a (b (c d)))
; Cada list arma una lista con sus argumentos: la de afuera tiene dos elementos, a y la lista (b (c d)), que a su vez tiene dos, b y (c d).
(length (list 'a (list 'b (list 'c 'd))))  ; ⇒ 2
; length cuenta los elementos del primer nivel: a y (b (c d)). En el árbol, la raíz tiene dos hijos.
(car (cdr (list 'a (list 'b (list 'c 'd))))) ; ⇒ (b (c d))
; El segundo elemento: el hijo de la derecha de la raíz, que es una lista.
(append frutas numeros)                    ; ⇒ (pera uva 1 2 3)
; append pega los elementos de las dos listas en una sola, plana: cinco elementos.
(cons frutas numeros)                      ; ⇒ ((pera uva) 1 2 3)
; cons pone la lista frutas entera como primer elemento, delante de los de numeros: cuatro elementos, el primero una lista.
(list frutas numeros)                      ; ⇒ ((pera uva) (1 2 3))
; list arma una lista de dos elementos, y cada uno es una de las listas.
(length (cons frutas numeros))             ; ⇒ 4
; La lista (pera uva) cuenta como un elemento, y numeros aporta tres.
(length (list frutas numeros))             ; ⇒ 2
; Dos elementos, uno por argumento de list.
(arbol-de-vacios 0)                        ; ⇒ ()
; El caso base.
(arbol-de-vacios 1)                        ; ⇒ (())
; Un par cuyo car y cuyo cdr son la lista vacía: (cons '() '()), una lista de un elemento, que es la lista vacía.
(length (arbol-de-vacios 1))               ; ⇒ 1
; Un solo elemento, la lista vacía de adentro.
;;; escribir
; La lista de niveles de una lista anidada tiene, para cada nivel del
; dibujo, empezando por el 1, la lista de las hojas de ese nivel, de
; izquierda a derecha. Un nivel sin hojas aporta una lista vacía.
; ? La lista del dibujo, citada.
'(a ((b c) d) (e (f)) g)
; La raíz tiene cuatro hijos: a, un punto, otro punto y g. El primer punto tiene dos hijos, otro punto con b y c, y la d: ((b c) d). El segundo tiene la e y un punto con un solo hijo, la f: (e (f)).
; ? La lista de niveles de ((1 (2)) (3 4) ((5) 6)).
'(() (1 3 4 6) (2 5))
; En el primer nivel hay tres listas y ninguna hoja. En el segundo están el 1, el 3, el 4 y el 6; en el tercero, el 2 y el 5, cada uno adentro de una lista de un elemento.
; ? La lista de niveles de (a (b (c)) d (e)).
'((a d) (b e) (c))
; a y d son hijos de la raíz; b y e están adentro de una sublista; c, adentro de dos.
