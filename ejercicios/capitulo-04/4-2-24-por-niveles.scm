; fuentes: FRSF-guia2-ej35
;;; propuesto
; El recorrido por niveles visita la raíz, después los nodos del nivel 2
; de izquierda a derecha, después los del nivel 3, y así hasta el último.
; No sigue la forma recursiva del árbol, pero se puede escribir con una
; lista de árboles pendientes: se toma el primero, se anota su raíz, y
; sus dos subárboles se agregan al final de la lista, detrás de los que
; ya esperaban. Escribir por-niveles con un auxiliar que reciba la lista
; de árboles pendientes.
; (por-niveles (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                          (crea-hoja 9)))   ; ⇒ (6 2 9 7 4)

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

; firma: (arbol-de a) -> (lista-de a)
(define (por-niveles a)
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

; Los valores de los árboles pendientes, por niveles. Un vacío no tiene
; nada que anotar; de un nodo se anota la raíz, y sus dos subárboles
; esperan al final de la lista.
; firma: (lista-de (arbol-de a)) -> (lista-de a)
(define (por-niveles-de pendientes)
  (cond ((null? pendientes) '())
        ((arbol-vacio? (car pendientes))
         (por-niveles-de (cdr pendientes)))
        (else
         (let ((a (car pendientes)))
           (cons (arbol-raiz a)
                 (por-niveles-de (append (cdr pendientes)
                                         (list (arbol-izq a) (arbol-der a)))))))))

; firma: (arbol-de a) -> (lista-de a)
(define (por-niveles a)
  (por-niveles-de (list a)))
;;; alternativa con-dos-listas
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

; La cola de pendientes en dos listas: adelante, los que salen primero,
; en orden; atras, los que llegaron, del último al primero. Llegar es
; un cons sobre atras; cuando adelante se termina, atras se invierte y
; pasa adelante.
; firma: (lista-de (arbol-de a)) (lista-de (arbol-de a)) -> (lista-de a)
(define (por-niveles-con adelante atras)
  (cond ((and (null? adelante) (null? atras)) '())
        ((null? adelante)
         (por-niveles-con (reverse atras) '()))
        ((arbol-vacio? (car adelante))
         (por-niveles-con (cdr adelante) atras))
        (else
         (let ((a (car adelante)))
           (cons (arbol-raiz a)
                 (por-niveles-con (cdr adelante)
                                  (cons (arbol-der a)
                                        (cons (arbol-izq a) atras))))))))

; firma: (arbol-de a) -> (lista-de a)
(define (por-niveles a)
  (por-niveles-con (list a) '()))
;;; alternativa con-etiquetas-del-nivel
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

; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; firma: (arbol-de a) natural -> (lista-de a)
(define (etiquetas-del-nivel a n)
  (cond ((arbol-vacio? a) '())
        ((= n 1) (list (arbol-raiz a)))
        (else (append (etiquetas-del-nivel (arbol-izq a) (- n 1))
                      (etiquetas-del-nivel (arbol-der a) (- n 1))))))

; Las etiquetas de los niveles n, n + 1, ..., ultimo, en ese orden.
; firma: (arbol-de a) natural natural -> (lista-de a)
(define (etiquetas-de-los-niveles a n ultimo)
  (if (> n ultimo)
      '()
      (append (etiquetas-del-nivel a n)
              (etiquetas-de-los-niveles a (+ n 1) ultimo))))

; Un árbol de altura h tiene h + 1 niveles.
; firma: (arbol-de a) -> (lista-de a)
(define (por-niveles a)
  (etiquetas-de-los-niveles a 1 (+ (altura a) 1)))
;;; pruebas
(probar "el árbol del texto"
        (por-niveles (crea-arbol 6
                                 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                 (crea-hoja 9)))
        '(6 2 9 7 4))
(probar "el árbol vacío" (por-niveles arbol-vacio) '())
(probar "una hoja" (por-niveles (crea-hoja 'a)) '(a))
(probar "un árbol lleno de siete nodos"
        (por-niveles (crea-arbol 'd
                                 (crea-arbol 'b (crea-hoja 'a) (crea-hoja 'c))
                                 (crea-arbol 'f (crea-hoja 'e) (crea-hoja 'g))))
        '(d b f a c e g))
(probar "con huecos: el nivel 3 salta del izquierdo al derecho"
        (por-niveles (crea-arbol 1
                                 (crea-arbol 2 arbol-vacio (crea-hoja 5))
                                 (crea-arbol 3 (crea-hoja 6) arbol-vacio)))
        '(1 2 3 5 6))
(probar "una cadena: una etiqueta por nivel"
        (por-niveles (crea-arbol 1 arbol-vacio
                                 (crea-arbol 2 (crea-hoja 3) arbol-vacio)))
        '(1 2 3))
(probar "nueve nodos en cuatro niveles"
        (por-niveles (crea-arbol 'k
                                 (crea-arbol 'm
                                             (crea-arbol 'q (crea-hoja 'v) arbol-vacio)
                                             (crea-hoja 'r))
                                 (crea-arbol 'n
                                             arbol-vacio
                                             (crea-arbol 's (crea-hoja 'w) (crea-hoja 'x)))))
        '(k m n q r s v w x))
(probar "no es el preorden"
        (equal? (por-niveles (crea-arbol 6
                                         (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                         (crea-hoja 9)))
                '(6 2 7 4 9))
        #f)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol se escribe distinto"
        (crea-arbol 1 arbol-vacio (crea-hoja 2))
        '(1 nil (2 nil nil)))
(probar "con nil: con huecos"
        (por-niveles (crea-arbol 1
                                 (crea-arbol 2 arbol-vacio (crea-hoja 5))
                                 (crea-arbol 3 (crea-hoja 6) arbol-vacio)))
        '(1 2 3 5 6))
(probar "con nil: el árbol vacío" (por-niveles arbol-vacio) '())
