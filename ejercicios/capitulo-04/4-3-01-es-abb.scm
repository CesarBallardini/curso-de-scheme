; fuentes: 61A-MT2-1.P2a, 61A-MT2-1.P2b, UA-P08-E6
;;; propuesto
; A. todos-menores?: si todos los valores del árbol a son menores que v.
; B. todos-mayores?: si todos son mayores que v.
; C. abb?: si a es un árbol binario de búsqueda: en cada nodo, todos
;    los valores del izquierdo son menores que la raíz, y todos los del
;    derecho, mayores. Usar A y B.
; (abb? (crea-arbol 8 (crea-arbol 3 arbol-vacio (crea-hoja 9))
;                   arbol-vacio))                          ; ⇒ #f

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

; firma: (arbol-de numero) numero -> booleano
(define (todos-menores? a v)
  ...)

; firma: (arbol-de numero) numero -> booleano
(define (todos-mayores? a v)
  ...)

; firma: (arbol-de numero) -> booleano
(define (abb? a)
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

; firma: (arbol-de numero) numero -> booleano
(define (todos-menores? a v)
  (or (arbol-vacio? a)
      (and (< (arbol-raiz a) v)
           (todos-menores? (arbol-izq a) v)
           (todos-menores? (arbol-der a) v))))

; firma: (arbol-de numero) numero -> booleano
(define (todos-mayores? a v)
  (or (arbol-vacio? a)
      (and (> (arbol-raiz a) v)
           (todos-mayores? (arbol-izq a) v)
           (todos-mayores? (arbol-der a) v))))

; firma: (arbol-de numero) -> booleano
(define (abb? a)
  (or (arbol-vacio? a)
      (and (todos-menores? (arbol-izq a) (arbol-raiz a))
           (todos-mayores? (arbol-der a) (arbol-raiz a))
           (abb? (arbol-izq a))
           (abb? (arbol-der a)))))
;;; alternativa entre-cotas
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

; firma: (arbol-de numero) numero -> booleano
(define (todos-menores? a v)
  (or (arbol-vacio? a)
      (and (< (arbol-raiz a) v)
           (todos-menores? (arbol-izq a) v)
           (todos-menores? (arbol-der a) v))))

; firma: (arbol-de numero) numero -> booleano
(define (todos-mayores? a v)
  (or (arbol-vacio? a)
      (and (> (arbol-raiz a) v)
           (todos-mayores? (arbol-izq a) v)
           (todos-mayores? (arbol-der a) v))))

; Si x está estrictamente entre las dos cotas. Una cota #f quiere decir
; que de ese lado no hay límite.
; firma: numero (numero o #f) (numero o #f) -> booleano
(define (entre? x minimo maximo)
  (and (or (not minimo) (< minimo x))
       (or (not maximo) (< x maximo))))

; Si a es un árbol de búsqueda con todos sus valores entre las cotas.
; Al bajar a la izquierda, la raíz pasa a ser el máximo; a la derecha,
; el mínimo.
; firma: (arbol-de numero) (numero o #f) (numero o #f) -> booleano
(define (abb-entre? a minimo maximo)
  (or (arbol-vacio? a)
      (and (entre? (arbol-raiz a) minimo maximo)
           (abb-entre? (arbol-izq a) minimo (arbol-raiz a))
           (abb-entre? (arbol-der a) (arbol-raiz a) maximo))))

; firma: (arbol-de numero) -> booleano
(define (abb? a)
  (abb-entre? a #f #f))
;;; alternativa inorden-creciente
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

; firma: (arbol-de numero) numero -> booleano
(define (todos-menores? a v)
  (or (arbol-vacio? a)
      (and (< (arbol-raiz a) v)
           (todos-menores? (arbol-izq a) v)
           (todos-menores? (arbol-der a) v))))

; firma: (arbol-de numero) numero -> booleano
(define (todos-mayores? a v)
  (or (arbol-vacio? a)
      (and (> (arbol-raiz a) v)
           (todos-mayores? (arbol-izq a) v)
           (todos-mayores? (arbol-der a) v))))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; Si cada elemento de la lista es menor que el siguiente.
; firma: (lista-de numero) -> booleano
(define (creciente? lista)
  (or (null? lista)
      (null? (cdr lista))
      (and (< (car lista) (cadr lista))
           (creciente? (cdr lista)))))

; firma: (arbol-de numero) -> booleano
(define (abb? a)
  (creciente? (inorden a)))
;;; pruebas
(probar "A: todos menores que una cota mayor que el máximo"
        (todos-menores? (crea-arbol 8 (crea-hoja 3) (crea-hoja 12)) 13)
        #t)
(probar "A: el máximo no es menor que sí mismo"
        (todos-menores? (crea-arbol 8 (crea-hoja 3) (crea-hoja 12)) 12)
        #f)
(probar "A: el vacío cumple cualquier cota"
        (todos-menores? arbol-vacio 0)
        #t)
(probar "A: un valor grande escondido abajo a la izquierda"
        (todos-menores? (crea-arbol 2 (crea-arbol 1 (crea-hoja 50) arbol-vacio)
                                    arbol-vacio)
                        10)
        #f)
(probar "B: todos mayores que una cota menor que el mínimo"
        (todos-mayores? (crea-arbol 8 (crea-hoja 3) (crea-hoja 12)) 2)
        #t)
(probar "B: un valor chico escondido abajo a la derecha"
        (todos-mayores? (crea-arbol 8 arbol-vacio
                                    (crea-arbol 9 arbol-vacio (crea-hoja 1)))
                        5)
        #f)
(probar "C: el vacío es un árbol de búsqueda"
        (abb? arbol-vacio) #t)
(probar "C: una hoja"
        (abb? (crea-hoja 7)) #t)
(probar "C: el árbol del texto"
        (abb? (crea-arbol 8
                          (crea-arbol 3 (crea-hoja 1)
                                      (crea-arbol 6 (crea-hoja 4) arbol-vacio))
                          (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))
        #t)
(probar "C: los hijos al revés"
        (abb? (crea-arbol 2 (crea-hoja 3) (crea-hoja 1))) #f)
(probar "C: ordenado en cada nodo, pero el 9 está a la izquierda del 8"
        (abb? (crea-arbol 8 (crea-arbol 3 arbol-vacio (crea-hoja 9)) arbol-vacio))
        #f)
(probar "C: el 8 está en el derecho del 10, más abajo"
        (abb? (crea-arbol 10
                          (crea-hoja 5)
                          (crea-arbol 15 (crea-hoja 12)
                                      (crea-arbol 20 (crea-hoja 8) arbol-vacio))))
        #f)
(probar "C: un repetido no cumple el orden estricto"
        (abb? (crea-arbol 5 (crea-hoja 5) arbol-vacio)) #f)
(probar "C: una cadena hacia la derecha"
        (abb? (crea-arbol 1 arbol-vacio
                          (crea-arbol 2 arbol-vacio (crea-hoja 3))))
        #t)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol se escribe distinto"
        (crea-arbol 2 (crea-hoja 1) arbol-vacio)
        '(2 (1 nil nil) nil))
(probar "con nil: el árbol del texto"
        (abb? (crea-arbol 8
                          (crea-arbol 3 (crea-hoja 1)
                                      (crea-arbol 6 (crea-hoja 4) arbol-vacio))
                          (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))
        #t)
(probar "con nil: el 9 a la izquierda del 8"
        (abb? (crea-arbol 8 (crea-arbol 3 arbol-vacio (crea-hoja 9)) arbol-vacio))
        #f)
(probar "con nil: A y B sobre el vacío"
        (list (todos-menores? arbol-vacio 0) (todos-mayores? arbol-vacio 0))
        '(#t #t))
