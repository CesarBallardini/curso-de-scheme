; fuentes: L99-P61, DP-Q3.1-2, DP-Q3.1-4
;;; propuesto
; Una hoja es un nodo cuyos dos subárboles están vacíos. Escribir
; cantidad-hojas, que cuenta las hojas de un árbol binario, usando solo
; los constructores y selectores de la barrera, y hoja?.
; (cantidad-hojas (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                             (crea-hoja 9)))   ; ⇒ 3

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

; Si un árbol no vacío tiene sus dos subárboles vacíos.
; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; firma: (arbol-de a) -> natural
(define (cantidad-hojas a)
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

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; firma: (arbol-de a) -> natural
(define (cantidad-hojas a)
  (cond ((arbol-vacio? a) 0)
        ((hoja? a) 1)
        (else (+ (cantidad-hojas (arbol-izq a))
                 (cantidad-hojas (arbol-der a))))))
;;; alternativa nodos-menos-internos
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

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; Los nodos que no son hojas.
; firma: (arbol-de a) -> natural
(define (cantidad-internos a)
  (cond ((arbol-vacio? a) 0)
        ((hoja? a) 0)
        (else (+ 1
                 (cantidad-internos (arbol-izq a))
                 (cantidad-internos (arbol-der a))))))

; Cada nodo es una hoja o un nodo interno.
; firma: (arbol-de a) -> natural
(define (cantidad-hojas a)
  (- (cantidad-nodos a) (cantidad-internos a)))
;;; pruebas
(probar "el árbol vacío no tiene hojas"
        (cantidad-hojas arbol-vacio) 0)
(probar "una hoja sola"
        (cantidad-hojas (crea-hoja 7)) 1)
(probar "el árbol del texto"
        (cantidad-hojas (crea-arbol 6
                                    (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                    (crea-hoja 9)))
        3)
(probar "un nodo con un solo hijo no es hoja"
        (cantidad-hojas (crea-arbol 1 (crea-hoja 2) arbol-vacio))
        1)
(probar "una cadena tiene una sola hoja"
        (cantidad-hojas (crea-arbol 1 arbol-vacio
                                    (crea-arbol 2 (crea-hoja 3) arbol-vacio)))
        1)
(probar "un árbol lleno de siete nodos"
        (cantidad-hojas (crea-arbol 4
                                    (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
                                    (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))
        4)
(probar "las etiquetas no importan"
        (cantidad-hojas (crea-arbol 'a (crea-hoja 'b) (crea-hoja 'c)))
        2)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol se escribe distinto"
        (crea-arbol 1 (crea-hoja 2) arbol-vacio)
        '(1 (2 nil nil) nil))
(probar "con nil: el árbol del texto"
        (cantidad-hojas (crea-arbol 6
                                    (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                    (crea-hoja 9)))
        3)
(probar "con nil: el árbol vacío"
        (cantidad-hojas arbol-vacio) 0)
