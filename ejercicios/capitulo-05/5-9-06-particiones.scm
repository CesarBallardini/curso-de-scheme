; fuentes: PY-sp21-ep07.partition-options
;;; propuesto
; Una partición de n es una manera de escribirlo como suma de enteros
; positivos, sin importar el orden; se anota como la lista decreciente
; de sus partes.
; A. particiones: todas las particiones de n cuyas partes no pasan de
;    tope, primero las que tienen una parte igual al tope y después las
;    demás (dentro de cada grupo, en el mismo orden).
; B. particiones-de: todas las particiones de n.
; antepuesto-a-cada-una, del ejemplo 5-2-combinaciones, ya está escrita.
; (particiones 5 2) ; ⇒ ((2 2 1) (2 1 1 1) (1 1 1 1 1))
; (particiones-de 4) ; ⇒ ((4) (3 1) (2 2) (2 1 1) (1 1 1 1))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones n tope)
  ...)

; firma: natural -> (lista-de (lista-de natural-positivo))
(define (particiones-de n)
  ...)
;;; solucion
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; Los casos de maneras-de-sumar-hasta, del ejercicio 3-10-37: n = 0 es
; la suma vacía, una partición; un n negativo o un tope 0, ninguna. Si
; no, las que usan el tope (el tope delante de cada partición de lo que
; falta, con el mismo tope) y las que no lo usan (tope - 1).
; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones n tope)
  (cond ((= n 0) (list '()))
        ((or (< n 0) (= tope 0)) '())
        (else (append (antepuesto-a-cada-una tope (particiones (- n tope) tope))
                      (particiones n (- tope 1))))))

; firma: natural -> (lista-de (lista-de natural-positivo))
(define (particiones-de n)
  (particiones n n))
;;; alternativa con-seccion
; El map con una sección de cons, de la sección 5.3, en lugar de
; antepuesto-a-cada-una.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones n tope)
  (cond ((= n 0) (list '()))
        ((or (< n 0) (= tope 0)) '())
        (else (append (map (seccion-izquierda cons tope)
                           (particiones (- n tope) tope))
                      (particiones n (- tope 1))))))

; firma: natural -> (lista-de (lista-de natural-positivo))
(define (particiones-de n)
  (particiones n n))
;;; alternativa tope-ajustado
; Si el tope pasa de n, ninguna parte puede ser tan grande: se baja el
; tope a n antes de empezar, y la rama que usa el tope nunca queda con
; un n negativo.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones n tope)
  (cond ((= n 0) (list '()))
        ((= tope 0) '())
        ((> tope n) (particiones n n))
        (else (append (antepuesto-a-cada-una tope (particiones (- n tope) tope))
                      (particiones n (- tope 1))))))

; firma: natural -> (lista-de (lista-de natural-positivo))
(define (particiones-de n)
  (particiones n n))
;;; pruebas
(probar "A: cinco con partes hasta 2"
        (particiones 5 2)
        '((2 2 1) (2 1 1 1) (1 1 1 1 1)))
(probar "A: seis con partes hasta 3"
        (particiones 6 3)
        '((3 3) (3 2 1) (3 1 1 1) (2 2 2) (2 2 1 1) (2 1 1 1 1) (1 1 1 1 1 1)))
(probar "A: el tope mayor que n no agrega nada"
        (particiones 3 10)
        '((3) (2 1) (1 1 1)))
(probar "A: cero tiene una partición, la vacía" (particiones 0 4) '(()))
(probar "A: con tope 0, ninguna" (particiones 3 0) '())
(probar "A: cada una suma n, es decreciente y no pasa del tope"
        (map (lambda (p)
               (list (apply + p)
                     (<= (apply max p) 4)
                     (let decreciente? ((resto p))
                       (or (null? (cdr resto))
                           (and (>= (car resto) (cadr resto))
                                (decreciente? (cdr resto)))))))
             (particiones 9 4))
        '((9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t)
          (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t)
          (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t) (9 #t #t)))
(probar "B: las de 4" (particiones-de 4) '((4) (3 1) (2 2) (2 1 1) (1 1 1 1)))
(probar "B: las de 1" (particiones-de 1) '((1)))
(probar "B: cuántas: lo que cuenta maneras-de-sumar"
        (map (lambda (n) (length (particiones-de n))) '(5 8 10 12))
        '(7 22 42 77))
