; fuentes: CA-8.32
;;; propuesto
; A. entre-cotas-sobre: los valores v de un árbol de búsqueda con
;    inf <= v <= sup, de menor a mayor, puestos delante de la lista
;    resto. Sin append, y sin bajar a un subárbol donde no puede haber
;    ninguno.
; B. entre-cotas: la lista ordenada de esos valores.
; En el árbol (8 (3 () (6 () ())) (12 () ())):
; (entre-cotas-sobre arbol 4 10 '(fin))   ; ⇒ (6 8 fin)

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

; firma: (arbol-de numero) numero numero (lista-de a) -> (lista-de a)
(define (entre-cotas-sobre a inf sup resto)
  ...)

; firma: (arbol-de numero) numero numero -> (lista-de numero)
(define (entre-cotas a inf sup)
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

; Como el inorden «sobre»: primero lo del derecho sobre resto, después
; la raíz delante, y lo del izquierdo delante de todo. Un lado que no
; puede aportar no se recorre.
; firma: (arbol-de numero) numero numero (lista-de a) -> (lista-de a)
(define (entre-cotas-sobre a inf sup resto)
  (cond ((arbol-vacio? a) resto)
        ((< (arbol-raiz a) inf)
         (entre-cotas-sobre (arbol-der a) inf sup resto))
        ((> (arbol-raiz a) sup)
         (entre-cotas-sobre (arbol-izq a) inf sup resto))
        (else
         (entre-cotas-sobre (arbol-izq a) inf sup
                            (cons (arbol-raiz a)
                                  (entre-cotas-sobre (arbol-der a) inf sup resto))))))

; firma: (arbol-de numero) numero numero -> (lista-de numero)
(define (entre-cotas a inf sup)
  (entre-cotas-sobre a inf sup '()))
;;; alternativa con-append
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

; B primero, con append y con la misma poda; A, a partir de B.
; firma: (arbol-de numero) numero numero -> (lista-de numero)
(define (entre-cotas a inf sup)
  (cond ((arbol-vacio? a) '())
        ((< (arbol-raiz a) inf) (entre-cotas (arbol-der a) inf sup))
        ((> (arbol-raiz a) sup) (entre-cotas (arbol-izq a) inf sup))
        (else (append (entre-cotas (arbol-izq a) inf sup)
                      (cons (arbol-raiz a)
                            (entre-cotas (arbol-der a) inf sup))))))

; firma: (arbol-de numero) numero numero (lista-de a) -> (lista-de a)
(define (entre-cotas-sobre a inf sup resto)
  (append (entre-cotas a inf sup) resto))
;;; pruebas
(define (abb)
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))
(probar "B: a los dos lados de la raíz" (entre-cotas (abb) 4 10) '(4 6 8 10))
(probar "B: las cotas no tienen que estar en el árbol" (entre-cotas (abb) 5 11) '(6 8 10))
(probar "B: solo a la izquierda" (entre-cotas (abb) 0 2) '(1))
(probar "B: todos" (entre-cotas (abb) 1 15) '(1 3 4 6 8 10 12 15))
(probar "B: ninguno" (entre-cotas (abb) 16 20) '())
(probar "B: el árbol vacío" (entre-cotas arbol-vacio 0 9) '())
(probar "A: delante de una lista" (entre-cotas-sobre (abb) 9 13 '(fin)) '(10 12 fin))
(probar "A: sin valores, queda resto" (entre-cotas-sobre (abb) 13 14 '(a b)) '(a b))
(probar "poda: con la raíz menor que inf, el izquierdo no se mira"
        (entre-cotas (crea-arbol 5 (crea-hoja 'no-mirar) (crea-hoja 7)) 6 9)
        '(7))
(probar "poda: con la raíz mayor que sup, el derecho no se mira"
        (entre-cotas (crea-arbol 5 (crea-hoja 2) (crea-hoja 'no-mirar)) 1 4)
        '(2))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: B" (entre-cotas (abb) 2 7) '(3 4 6))
(probar "con nil: A" (entre-cotas-sobre (abb) 14 99 '(z)) '(15 z))
