; fuentes: FRSF-rkt01-molde6, FRSF-guia2-ej9, FRSF-guia2-ej16, PDR-RES-101.a, CA-8.2, UA-T4-3, ML-5.22, C211-24-Lec19, UA-P09-E5/E6, CS017-F17-HW11
; La barrera: el árbol se arma con constructores y se lee con
; selectores. Nadie más sabe si el vacío es '() o nil.

; El árbol vacío y la pregunta por el vacío: las dos únicas definiciones
; que dependen de la notación.
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; Un nodo con su valor y sus dos subárboles.
; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; Un nodo sin hijos.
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

; El árbol de la sección, armado sin escribir ningún paréntesis de la
; representación.
(define ejemplo
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))

ejemplo                                ; ⇒ (6 (2 (7 () ()) (4 () ())) (9 () ()))
(arbol-raiz (arbol-izq ejemplo))       ; ⇒ 2
(arbol-vacio? (arbol-der (arbol-der ejemplo))) ; ⇒ #t

; cantidad-nodos: el molde «árbol». El vacío no tiene nodos; un nodo
; es uno más que los de sus dos subárboles.
; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

(cantidad-nodos ejemplo)               ; ⇒ 5
(cantidad-nodos (crea-hoja 3))         ; ⇒ 1
(cantidad-nodos arbol-vacio)           ; ⇒ 0

; pertenece-arbol?, primera versión: un if por cada pregunta.
; firma: a (arbol-de a) -> booleano
(define (pertenece-arbol-con-if? x a)
  (if (arbol-vacio? a)
      #f
      (if (equal? x (arbol-raiz a))
          #t
          (if (pertenece-arbol-con-if? x (arbol-izq a))
              #t
              (pertenece-arbol-con-if? x (arbol-der a))))))

; La misma función con and y or: no está vacío, y está en la raíz, o
; en el izquierdo, o en el derecho.
; firma: a (arbol-de a) -> booleano
(define (pertenece-arbol? x a)
  (and (not (arbol-vacio? a))
       (or (equal? x (arbol-raiz a))
           (pertenece-arbol? x (arbol-izq a))
           (pertenece-arbol? x (arbol-der a)))))

(pertenece-arbol-con-if? 4 ejemplo)    ; ⇒ #t
(pertenece-arbol-con-if? 5 ejemplo)    ; ⇒ #f
(pertenece-arbol? 4 ejemplo)           ; ⇒ #t
(pertenece-arbol? 9 ejemplo)           ; ⇒ #t
(pertenece-arbol? 5 ejemplo)           ; ⇒ #f
(pertenece-arbol? 5 arbol-vacio)       ; ⇒ #f

; Otra notación: se cambian las dos definiciones del vacío, y nada más.
(define arbol-vacio 'nil)

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (eq? a 'nil))

; El árbol se vuelve a armar con los mismos constructores: crea-hoja
; toma el arbol-vacio vigente.
(define ejemplo
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))

ejemplo                                ; ⇒ (6 (2 (7 nil nil) (4 nil nil)) (9 nil nil))
(cantidad-nodos ejemplo)               ; ⇒ 5
(pertenece-arbol? 4 ejemplo)           ; ⇒ #t
(pertenece-arbol? 5 ejemplo)           ; ⇒ #f
(cantidad-nodos arbol-vacio)           ; ⇒ 0
