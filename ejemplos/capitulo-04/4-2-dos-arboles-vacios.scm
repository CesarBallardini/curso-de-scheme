; fuentes: L99-P54A, FRSF-clase2411-arbol, FRSF-parcial-1C2023-ej3
; Un árbol binario es el árbol vacío, o un nodo con un valor y dos
; subárboles, el izquierdo y el derecho. El nodo es la lista de tres
; elementos (valor izq der). El vacío se puede escribir de dos maneras.

; Primera notación: el árbol vacío es la lista vacía.
(define con-listas
  '(6 (2 (7 () ()) (4 () ())) (9 () ())))

; Segunda notación: el árbol vacío es el símbolo nil.
(define con-nil
  '(6 (2 (7 nil nil) (4 nil nil)) (9 nil nil)))

; El mismo árbol de cinco nodos: la raíz, sus dos hijos y dos nietos.
(car con-listas)                       ; ⇒ 6
(car con-nil)                          ; ⇒ 6
(cadr con-listas)                      ; ⇒ (2 (7 () ()) (4 () ()))
(caddr con-nil)                        ; ⇒ (9 nil nil)
(car (caddr (cadr con-listas)))        ; ⇒ 4
(car (caddr (cadr con-nil)))           ; ⇒ 4

; Lo único que cambia es cómo se escribe, y cómo se pregunta, el vacío.
(null? (cadr (caddr con-listas)))      ; ⇒ #t
(eq? (cadr (caddr con-nil)) 'nil)      ; ⇒ #t

; arbol?: si un dato cualquiera es un árbol binario, en la primera
; notación. Es el vacío, o una lista de tres elementos cuyos dos
; últimos son árboles. El valor del nodo puede ser cualquier cosa.
; firma: a -> booleano
(define (arbol? x)
  (or (null? x)
      (and (list? x)
           (= (length x) 3)
           (arbol? (cadr x))
           (arbol? (caddr x)))))

(arbol? con-listas)                    ; ⇒ #t
(arbol? '())                           ; ⇒ #t
(arbol? '(6 (2) ()))                   ; ⇒ #f
(arbol? '(6 () () ()))                 ; ⇒ #f
(arbol? con-nil)                       ; ⇒ #f

; La misma pregunta en la segunda notación. Solo cambia la pregunta por
; el vacío.
; firma: a -> booleano
(define (arbol? x)
  (or (eq? x 'nil)
      (and (list? x)
           (= (length x) 3)
           (arbol? (cadr x))
           (arbol? (caddr x)))))

(arbol? con-nil)                       ; ⇒ #t
(arbol? 'nil)                          ; ⇒ #t
(arbol? con-listas)                    ; ⇒ #f
(arbol? '(9 () ()))                    ; ⇒ #f
