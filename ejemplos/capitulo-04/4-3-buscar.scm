; fuentes: CA-ej-bst-in, HtDP2e-ej-325, L13-ej8, PY-sp15-hw7.bst-sets, SICP-ej-conjuntos-en-arboles, MIC-ej-buscar-en-arbol, MIC-ej-ineficiencia-de-listas, MIC-ej-eficiencia-de-arboles
; Un árbol binario de búsqueda guarda sus valores en orden: los menores
; que la raíz a la izquierda, los mayores a la derecha. Buscar baja por
; un solo subárbol.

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

; Un árbol de búsqueda: en cada nodo, todo lo de la izquierda es menor
; que la raíz, y todo lo de la derecha, mayor.
(define abb
  (crea-arbol 8
              (crea-arbol 3
                          (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))

; pertenece-abb?: compara x con la raíz y, si no es ella, baja por el
; único lado donde puede estar.
; firma: numero (arbol-de numero) -> booleano
(define (pertenece-abb? x a)
  (cond ((arbol-vacio? a) #f)
        ((= x (arbol-raiz a)) #t)
        ((< x (arbol-raiz a)) (pertenece-abb? x (arbol-izq a)))
        (else (pertenece-abb? x (arbol-der a)))))

(pertenece-abb? 4 abb)                 ; ⇒ #t
(pertenece-abb? 15 abb)                ; ⇒ #t
(pertenece-abb? 5 abb)                 ; ⇒ #f
(pertenece-abb? 8 arbol-vacio)         ; ⇒ #f

; nodos-visitados: cuántas raíces compara (pertenece-abb? x a) antes de
; responder. La misma recursión, contando uno por nodo.
; firma: numero (arbol-de numero) -> natural
(define (nodos-visitados x a)
  (cond ((arbol-vacio? a) 0)
        ((= x (arbol-raiz a)) 1)
        ((< x (arbol-raiz a)) (+ 1 (nodos-visitados x (arbol-izq a))))
        (else (+ 1 (nodos-visitados x (arbol-der a))))))

(nodos-visitados 8 abb)                ; ⇒ 1
(nodos-visitados 4 abb)                ; ⇒ 4
(nodos-visitados 5 abb)                ; ⇒ 4
(nodos-visitados 11 abb)               ; ⇒ 3

; Dos árboles de búsqueda con los mismos siete valores: uno lleno, bajo
; y frondoso, y una cadena, alta y flaca.
(define lleno
  (crea-arbol 4
              (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
              (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))

(define cadena
  (crea-arbol 1 arbol-vacio
   (crea-arbol 2 arbol-vacio
    (crea-arbol 3 arbol-vacio
     (crea-arbol 4 arbol-vacio
      (crea-arbol 5 arbol-vacio
       (crea-arbol 6 arbol-vacio
        (crea-hoja 7))))))))

(nodos-visitados 7 lleno)              ; ⇒ 3
(nodos-visitados 7 cadena)             ; ⇒ 7
(nodos-visitados 9 lleno)              ; ⇒ 3
(nodos-visitados 9 cadena)             ; ⇒ 7

; El orden es una promesa: en un árbol que no la cumple, la búsqueda
; baja por el lado equivocado. El 7 está, a la izquierda del 2.
(define sin-orden
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))

(pertenece-abb? 7 sin-orden)           ; ⇒ #f

; Un conjunto guardado en un árbol de búsqueda: pertenece-abb? es su
; pregunta «¿pertenece?», y el inorden de 4.2 lista sus elementos
; ordenados de menor a mayor.
; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

(inorden abb)                          ; ⇒ (1 3 4 6 8 10 12 15)
(inorden lleno)                        ; ⇒ (1 2 3 4 5 6 7)
(equal? (inorden lleno) (inorden cadena)) ; ⇒ #t
