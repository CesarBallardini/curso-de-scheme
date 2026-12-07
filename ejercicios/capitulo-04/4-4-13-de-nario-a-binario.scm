; fuentes: 61A-F3.P14
;;; propuesto
; Escribir binario-equivalente, que recibe un árbol n-ario y devuelve el
; árbol binario de la sección 4.2 con los mismos valores y la misma
; forma, si ningún nodo tiene más de dos hijos, y #f si alguno tiene
; más. Un hijo único va a la izquierda, con el derecho vacío. Usar las
; dos barreras: la n-aria para leer y la binaria para armar.
; (binario-equivalente
;   (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '())))
;                      (crea-nodo 4 '()))))   ; ⇒ (1 (2 (3 () ()) ()) (4 () ()))

; El árbol n-ario.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; El árbol binario.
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

; firma: (arbol-nario-de a) -> (arbol-de a) o #f
(define (binario-equivalente a)
  ...)
;;; solucion
; El árbol n-ario.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; El árbol binario.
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

; El nodo binario, o #f si alguno de los dos subárboles es #f. Un árbol
; vacío no es #f: and solo se detiene en #f.
; firma: a ((arbol-de a) o #f) ((arbol-de a) o #f) -> (arbol-de a) o #f
(define (arbol-o-falso v i d)
  (and i d (crea-arbol v i d)))

; El bosque de un nodo que se puede convertir tiene cero, uno o dos
; árboles: se mira su forma, sin recorrerlo.
; firma: (arbol-nario-de a) -> (arbol-de a) o #f
(define (binario-equivalente a)
  (let ((hijos (nodo-hijos a)))
    (cond ((null? hijos)
           (crea-hoja (nodo-valor a)))
          ((null? (cdr hijos))
           (arbol-o-falso (nodo-valor a)
                          (binario-equivalente (car hijos))
                          arbol-vacio))
          ((null? (cddr hijos))
           (arbol-o-falso (nodo-valor a)
                          (binario-equivalente (car hijos))
                          (binario-equivalente (cadr hijos))))
          (else #f))))
;;; alternativa con-mayor-ramificacion
; El árbol n-ario.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; El árbol binario.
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

; De 4-4-05: la mayor cantidad de hijos de un nodo.
; firma: (arbol-nario-de a) -> natural
(define (mayor-ramificacion a)
  (max (length (nodo-hijos a))
       (mayor-ramificacion-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> natural
(define (mayor-ramificacion-bosque b)
  (if (null? b)
      0
      (max (mayor-ramificacion (car b))
           (mayor-ramificacion-bosque (cdr b)))))

; Primero se pregunta; después se convierte, sabiendo que todo nodo
; tiene a lo sumo dos hijos.
; firma: (arbol-nario-de a) -> (arbol-de a)
(define (convertido a)
  (crea-arbol (nodo-valor a)
              (convertido-primero (nodo-hijos a))
              (if (null? (nodo-hijos a))
                  arbol-vacio
                  (convertido-primero (cdr (nodo-hijos a))))))

; El primer árbol del bosque, convertido, o el árbol vacío si no hay.
; firma: (bosque-de a) -> (arbol-de a)
(define (convertido-primero b)
  (if (null? b)
      arbol-vacio
      (convertido (car b))))

; firma: (arbol-nario-de a) -> (arbol-de a) o #f
(define (binario-equivalente a)
  (if (> (mayor-ramificacion a) 2)
      #f
      (convertido a)))
;;; pruebas
(probar "una hoja es una hoja binaria"
        (binario-equivalente (crea-nodo 7 '()))
        (crea-hoja 7))
(probar "un hijo único va a la izquierda"
        (binario-equivalente (crea-nodo 1 (list (crea-nodo 2 '()))))
        '(1 (2 () ()) ()))
(probar "dos hijos, en orden"
        (binario-equivalente (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '()))))
        (crea-arbol 1 (crea-hoja 2) (crea-hoja 3)))
(probar "la raíz de L-99 tiene tres hijos"
        (binario-equivalente
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        #f)
(probar "sin la c, el árbol de L-99 se convierte"
        (binario-equivalente
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        (crea-arbol 'a
                    (crea-arbol 'f (crea-hoja 'g) arbol-vacio)
                    (crea-arbol 'b (crea-hoja 'd) (crea-hoja 'e))))
(probar "un nodo de abajo, a la izquierda, tiene tres hijos"
        (binario-equivalente
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()) (crea-nodo 4 '())
                                               (crea-nodo 5 '()))))))
        #f)
(probar "un nodo de abajo, a la derecha, tiene tres hijos"
        (binario-equivalente
         (crea-nodo 1 (list (crea-nodo 2 '())
                            (crea-nodo 3 (list (crea-nodo 4 '()) (crea-nodo 5 '())
                                               (crea-nodo 6 '()))))))
        #f)
(probar "una cadena baja siempre por la izquierda"
        (binario-equivalente
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()))))))
        (crea-arbol 1 (crea-arbol 2 (crea-hoja 3) arbol-vacio) arbol-vacio))
(probar "la raíz del resultado"
        (arbol-raiz (binario-equivalente (crea-nodo 'x (list (crea-nodo 'y '())))))
        'x)
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: dos hijos"
        (binario-equivalente (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '()))))
        '(1 (2 () ()) (3 () ())))
(probar "con otra representación: un hijo único"
        (binario-equivalente
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()))))))
        '(1 (2 (3 () ()) ()) ()))
(probar "con otra representación: tres hijos"
        (binario-equivalente
         (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '()) (crea-nodo 4 '()))))
        #f)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: un hijo único"
        (binario-equivalente (crea-nodo 1 (list (crea-nodo 2 '()))))
        '(1 (2 nil nil) nil))
(probar "con nil: el árbol de L-99 sin la c"
        (binario-equivalente
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        '(a (f (g nil nil) nil) (b (d nil nil) (e nil nil))))
(probar "con nil: tres hijos abajo"
        (binario-equivalente
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()) (crea-nodo 4 '())
                                               (crea-nodo 5 '()))))))
        #f)
