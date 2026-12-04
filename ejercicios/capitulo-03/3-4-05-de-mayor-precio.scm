; fuentes: CA-15.19, CA-7.8, NAV-9.6, FRBA08-G3-1.5..1.7
;;; propuesto
; Un artículo es una lista (nombre precio).
; de-mayor-precio: el artículo de mayor precio de una lista no vacía; si
; varios empatan, el primero de ellos.
; posicion-del-maximo: la posición, contando desde 0, del mayor número de
; una lista no vacía; si se repite, la de su primera aparición.
; (de-mayor-precio '((pan 900) (queso 4500) (yerba 3200))) ; ⇒ (queso 4500)
; (posicion-del-maximo '(4 9 2 9)) ; ⇒ 1

; firma: articulo -> numero
(define (precio a)
  (car (cdr a)))

; firma: (lista-no-vacia-de articulo) -> articulo
(define (de-mayor-precio l)
  ...)

; firma: (lista-no-vacia-de numero) -> numero
(define (posicion-del-maximo l)
  ...)
;;; solucion
; firma: articulo -> numero
(define (precio a)
  (car (cdr a)))

; firma: (lista-no-vacia-de articulo) -> articulo
(define (de-mayor-precio l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (de-mayor-precio (cdr l))))
        (if (>= (precio (car l)) (precio del-resto))
            (car l)
            del-resto))))

; maximo: el mayor número de una lista no vacía, como maximo-de-lista de la
; sección 1.8.
; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (let ((maximo-del-resto (maximo (cdr l))))
        (if (> (car l) maximo-del-resto)
            (car l)
            maximo-del-resto))))

; posicion: la posición de la primera aparición de x en l, desde 0. x está
; en l.
; firma: numero (lista-de numero) -> numero
(define (posicion x l)
  (if (= x (car l))
      0
      (+ 1 (posicion x (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (posicion-del-maximo l)
  (posicion (maximo l) l))
;;; alternativa en-una-pasada
; firma: articulo -> numero
(define (precio a)
  (car (cdr a)))

; firma: (lista-no-vacia-de articulo) -> articulo
(define (de-mayor-precio l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (de-mayor-precio (cdr l))))
        (if (>= (precio (car l)) (precio del-resto))
            (car l)
            del-resto))))

; maximo-y-posicion: el par (máximo . posición) de una lista no vacía.
; La posición del resto se corre en uno, porque el resto empieza un lugar
; más adelante.
; firma: (lista-no-vacia-de numero) -> (par-de numero numero)
(define (maximo-y-posicion l)
  (if (null? (cdr l))
      (cons (car l) 0)
      (let ((del-resto (maximo-y-posicion (cdr l))))
        (if (>= (car l) (car del-resto))
            (cons (car l) 0)
            (cons (car del-resto) (+ 1 (cdr del-resto)))))))

; firma: (lista-no-vacia-de numero) -> numero
(define (posicion-del-maximo l)
  (cdr (maximo-y-posicion l)))
;;; pruebas
(probar "el más caro en el medio"
        (de-mayor-precio '((pan 900) (queso 4500) (yerba 3200)))
        '(queso 4500))
(probar "un solo artículo" (de-mayor-precio '((sal 600))) '(sal 600))
(probar "empate: el primero"
        (de-mayor-precio '((te 1500) (cafe 2800) (mate 2800)))
        '(cafe 2800))
(probar "el último" (de-mayor-precio '((te 1500) (miel 5200))) '(miel 5200))
(probar "posición en el medio" (posicion-del-maximo '(3 8 5)) 1)
(probar "posición: repetido, la primera" (posicion-del-maximo '(4 9 2 9)) 1)
(probar "posición: el primero" (posicion-del-maximo '(7 2 7)) 0)
(probar "posición: el último" (posicion-del-maximo '(1 2 3)) 2)
(probar "posición de un solo elemento" (posicion-del-maximo '(5)) 0)
