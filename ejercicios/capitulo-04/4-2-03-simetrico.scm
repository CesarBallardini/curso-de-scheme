; fuentes: L99-P56
;;; propuesto
; Un árbol es simétrico si, al trazar una línea vertical por la raíz, su
; subárbol izquierdo tiene la forma del espejo del derecho. Solo cuenta
; la forma: los valores de los nodos no importan. Escribir simetrico?.
; (simetrico? (crea-arbol 1 (crea-hoja 2) (crea-hoja 3)))   ; ⇒ #t
; (simetrico? (crea-arbol 1 (crea-hoja 2) arbol-vacio))     ; ⇒ #f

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
(define (simetrico? a)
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

; espejos?: si la forma de b es la del espejo de a. Los dos vacíos, o
; los dos no vacíos, con el izquierdo de cada uno espejo del derecho
; del otro.
; firma: (arbol-de a) (arbol-de b) -> booleano
(define (espejos? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (espejos? (arbol-izq a) (arbol-der b))
                   (espejos? (arbol-der a) (arbol-izq b))))))

; firma: (arbol-de a) -> booleano
(define (simetrico? a)
  (or (arbol-vacio? a)
      (espejos? (arbol-izq a) (arbol-der a))))
;;; alternativa con-espejo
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

; El espejo de 4-2-espejo.
; firma: (arbol-de a) -> (arbol-de a)
(define (espejo a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (arbol-raiz a)
                  (espejo (arbol-der a))
                  (espejo (arbol-izq a)))))

; misma-forma?: si dos árboles tienen la misma forma, sin mirar valores.
; firma: (arbol-de a) (arbol-de b) -> booleano
(define (misma-forma? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (misma-forma? (arbol-izq a) (arbol-izq b))
                   (misma-forma? (arbol-der a) (arbol-der b))))))

; Simétrico: el izquierdo tiene la forma del espejo del derecho.
; firma: (arbol-de a) -> booleano
(define (simetrico? a)
  (or (arbol-vacio? a)
      (misma-forma? (arbol-izq a) (espejo (arbol-der a)))))
;;; pruebas
(probar "el árbol vacío es simétrico"
        (simetrico? arbol-vacio) #t)
(probar "una hoja es simétrica"
        (simetrico? (crea-hoja 5)) #t)
(probar "dos hijos hoja, con valores distintos"
        (simetrico? (crea-arbol 1 (crea-hoja 2) (crea-hoja 3))) #t)
(probar "un solo hijo"
        (simetrico? (crea-arbol 1 (crea-hoja 2) arbol-vacio)) #f)
(probar "el árbol del texto no es simétrico"
        (simetrico? (crea-arbol 6
                                (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                (crea-hoja 9)))
        #f)
(probar "dos ramas que se reflejan"
        (simetrico? (crea-arbol 'x
                                (crea-arbol 'y (crea-hoja 'z) arbol-vacio)
                                (crea-arbol 'y arbol-vacio (crea-hoja 'z))))
        #t)
(probar "dos ramas iguales no se reflejan"
        (simetrico? (crea-arbol 'x
                                (crea-arbol 'y (crea-hoja 'z) arbol-vacio)
                                (crea-arbol 'y (crea-hoja 'z) arbol-vacio)))
        #f)
(probar "simétrico arriba, no más abajo"
        (simetrico? (crea-arbol 1
                                (crea-arbol 2 (crea-hoja 3) (crea-hoja 4))
                                (crea-arbol 5 (crea-hoja 6) arbol-vacio)))
        #f)
(probar "un árbol lleno de siete nodos"
        (simetrico? (crea-arbol 4
                                (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
                                (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))
        #t)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: dos ramas que se reflejan"
        (simetrico? (crea-arbol 'x
                                (crea-arbol 'y (crea-hoja 'z) arbol-vacio)
                                (crea-arbol 'y arbol-vacio (crea-hoja 'z))))
        #t)
(probar "con nil: un solo hijo"
        (simetrico? (crea-arbol 1 (crea-hoja 2) arbol-vacio)) #f)
