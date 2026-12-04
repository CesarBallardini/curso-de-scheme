; fuentes: HtDP2e-ej-387, FRSF-guia2-ej26
;;; propuesto
; producto-cartesiano: todas las listas (s n) con s de la primera lista y n
; de la segunda, en el orden de la primera y, para cada s, en el de la
; segunda.
; producto-de-listas: el producto de varias listas, como lista de listas:
; cada una toma un elemento de cada lista, en orden.
; distribuido-a-izquierda (3-5-16), antepuesto-a-cada-una (3-3-08) y
; concatenada ya están escritas.
; (producto-cartesiano '(a b) '(1 2)) ; ⇒ ((a 1) (a 2) (b 1) (b 2))
; (producto-de-listas '((a b) (1 2))) ; ⇒ ((a 1) (a 2) (b 1) (b 2))

; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (if (null? l)
      '()
      (cons (list x (car l))
            (distribuido-a-izquierda x (cdr l)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  ...)
;;; solucion
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (if (null? l)
      '()
      (cons (list x (car l))
            (distribuido-a-izquierda x (cdr l)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; Cada elemento de la primera lista se distribuye sobre la segunda, y los
; resultados se concatenan.
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  (if (null? l1)
      '()
      (concatenada (distribuido-a-izquierda (car l1) l2)
                   (producto-cartesiano (cdr l1) l2))))

; antepuestos-uno-por-uno: cada x de xs antepuesto a cada lista de ll, en
; una sola lista.
; firma: (lista-de a) (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuestos-uno-por-uno xs ll)
  (if (null? xs)
      '()
      (concatenada (antepuesto-a-cada-una (car xs) ll)
                   (antepuestos-uno-por-uno (cdr xs) ll))))

; El producto de ninguna lista tiene una sola combinación, la vacía: es
; el neutro, como el 1 de la multiplicación.
; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  (if (null? ll)
      (list '())
      (antepuestos-uno-por-uno (car ll) (producto-de-listas (cdr ll)))))
;;; pruebas
(probar "dos por dos" (producto-cartesiano '(a b) '(1 2)) '((a 1) (a 2) (b 1) (b 2)))
(probar "uno por tres" (producto-cartesiano '(x) '(1 2 3)) '((x 1) (x 2) (x 3)))
(probar "con la vacía" (producto-cartesiano '(a b) '()) '())
(probar "largo" (length (producto-cartesiano '(a b c) '(1 2 3 4))) 12)
(probar "dos listas" (producto-de-listas '((a b) (1 2))) '((a 1) (a 2) (b 1) (b 2)))
(probar "tres listas" (producto-de-listas '((a b) (1 2) (x)))
        '((a 1 x) (a 2 x) (b 1 x) (b 2 x)))
(probar "una lista" (producto-de-listas '((a b c))) '((a) (b) (c)))
(probar "ninguna lista" (producto-de-listas '()) '(()))
(probar "una lista vacía" (producto-de-listas '((a b) ())) '())
