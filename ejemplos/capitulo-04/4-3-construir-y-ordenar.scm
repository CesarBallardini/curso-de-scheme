; fuentes: L99-P57, HtDP2e-ej-327, CA-8.7, CA-ej-bst-inorder, CA-8.14, MIC-ej-recorrer-arbol, MIC-7.2.iii, MIC-ej-ml-arboles, MIC-ej-lisp-arboles
; Un árbol de búsqueda se construye insertando los elementos de una
; lista uno por uno. Su forma depende del orden de la lista, y su
; inorden la devuelve ordenada.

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

; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (insertado x a)
  (cond ((arbol-vacio? a) (crea-hoja x))
        ((= x (arbol-raiz a)) a)
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (insertado x (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (insertado x (arbol-der a))))))

; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; firma: (arbol-de a) -> (lista-de a)
(define (preorden a)
  (if (arbol-vacio? a)
      '()
      (cons (arbol-raiz a)
            (append (preorden (arbol-izq a))
                    (preorden (arbol-der a))))))

; insertados: el árbol a con los elementos de lista insertados en el
; orden de la lista. El parámetro a junta el resultado, como el
; acumulador de la sección 3.7.
; firma: (lista-de numero) (arbol-de numero) -> (arbol-de numero)
(define (insertados lista a)
  (if (null? lista)
      a
      (insertados (cdr lista) (insertado (car lista) a))))

; lista->abb: el árbol de búsqueda de los elementos de lista. El primero
; queda en la raíz.
; firma: (lista-de numero) -> (arbol-de numero)
(define (lista->abb lista)
  (insertados lista arbol-vacio))

(lista->abb '(3 2 5 7 1))     ; ⇒ (3 (2 (1 () ()) ()) (5 () (7 () ())))
(lista->abb '())                       ; ⇒ ()

; Los mismos siete números, en dos órdenes: un árbol frondoso y una
; cadena.
(lista->abb '(4 2 6 1 3 5 7)) ; ⇒ (4 (2 (1 () ()) (3 () ())) (6 (5 () ()) (7 () ())))
(altura (lista->abb '(4 2 6 1 3 5 7))) ; ⇒ 2
(altura (lista->abb '(1 2 3 4 5 6 7))) ; ⇒ 6
(altura (lista->abb '(7 6 5 4 3 2 1))) ; ⇒ 6
(altura (lista->abb '(1 7 2 6 3 5 4))) ; ⇒ 6

; Ordenar con un árbol: insertar todo y recorrer en inorden. Como
; insertado no guarda repetidos, la lista sale además sin repetidos.
; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-sin-repetidos lista)
  (inorden (lista->abb lista)))

(ordenada-sin-repetidos '(9 2 7 4))    ; ⇒ (2 4 7 9)
(ordenada-sin-repetidos '(5 1 4 1 3))  ; ⇒ (1 3 4 5)
(ordenada-sin-repetidos '(1 2 3))      ; ⇒ (1 2 3)

; El preorden de un árbol de búsqueda alcanza para reconstruirlo: la
; raíz va primero, y cada valor llega a su lugar después de su padre.
; El inorden, en cambio, da una cadena.
(define abb (lista->abb '(8 3 12 1 6 10 15 4)))

(preorden abb)                         ; ⇒ (8 3 1 6 4 12 10 15)
(equal? (lista->abb (preorden abb)) abb) ; ⇒ #t
(altura abb)                           ; ⇒ 3
(altura (lista->abb (inorden abb)))    ; ⇒ 7
