; fuentes: 6090-HW4-2, COMP210-S03-HW4-3
;;; propuesto
; Dos maneras de sumar naturales con el sucesor y el predecesor.
(define (suma-recursiva a b)
  (if (= a 0)
      b
      (+ 1 (suma-recursiva (- a 1) b))))
(define (suma-iterativa a b)
  (if (= a 0)
      b
      (suma-iterativa (- a 1) (+ b 1))))

; El cociente de n por d, restando d y contando las restas en q.
(define (cociente-iterativo n d q)
  (if (< n d)
      q
      (cociente-iterativo (- n d) d (+ q 1))))

; El producto de los números de una lista.
(define (producto-de-la-lista l)
  (if (null? l)
      1
      (* (car l) (producto-de-la-lista (cdr l)))))

; Las trazas, como listas citadas: una línea por llamada, y una por cada
; operación pendiente que se resuelve. Las listas van citadas.
(define traza-recursiva
  '((suma-recursiva 3 4)
    ...))
(define traza-iterativa
  '((suma-iterativa 3 4)
    ...))
(define traza-cociente
  '((cociente-iterativo 17 5 0)
    ...))
(define traza-producto
  '((producto-de-la-lista '(3 7))
    ...))
;;; solucion
(define (suma-recursiva a b)
  (if (= a 0)
      b
      (+ 1 (suma-recursiva (- a 1) b))))
(define (suma-iterativa a b)
  (if (= a 0)
      b
      (suma-iterativa (- a 1) (+ b 1))))
(define (cociente-iterativo n d q)
  (if (< n d)
      q
      (cociente-iterativo (- n d) d (+ q 1))))
(define (producto-de-la-lista l)
  (if (null? l)
      1
      (* (car l) (producto-de-la-lista (cdr l)))))

(define traza-recursiva
  '((suma-recursiva 3 4)
    (+ 1 (suma-recursiva 2 4))
    (+ 1 (+ 1 (suma-recursiva 1 4)))
    (+ 1 (+ 1 (+ 1 (suma-recursiva 0 4))))
    (+ 1 (+ 1 (+ 1 4)))
    (+ 1 (+ 1 5))
    (+ 1 6)
    7))
(define traza-iterativa
  '((suma-iterativa 3 4)
    (suma-iterativa 2 5)
    (suma-iterativa 1 6)
    (suma-iterativa 0 7)
    7))
(define traza-cociente
  '((cociente-iterativo 17 5 0)
    (cociente-iterativo 12 5 1)
    (cociente-iterativo 7 5 2)
    (cociente-iterativo 2 5 3)
    3))
(define traza-producto
  '((producto-de-la-lista '(3 7))
    (* 3 (producto-de-la-lista '(7)))
    (* 3 (* 7 (producto-de-la-lista '())))
    (* 3 (* 7 1))
    (* 3 7)
    21))
;;; pruebas
(probar "recursiva: tres sumas pendientes"
        (and (member '(+ 1 (+ 1 (+ 1 (suma-recursiva 0 4)))) traza-recursiva) #t)
        #t)
(probar "recursiva: se resuelven de adentro hacia afuera"
        (and (member '(+ 1 (+ 1 5)) traza-recursiva) (member '(+ 1 6) traza-recursiva) #t)
        #t)
(probar "recursiva: termina en 7" (list-ref traza-recursiva (- (length traza-recursiva) 1)) 7)
(probar "iterativa: la traza entera"
        traza-iterativa
        '((suma-iterativa 3 4) (suma-iterativa 2 5) (suma-iterativa 1 6) (suma-iterativa 0 7) 7))
(probar "cociente: la traza entera"
        traza-cociente
        '((cociente-iterativo 17 5 0) (cociente-iterativo 12 5 1) (cociente-iterativo 7 5 2)
          (cociente-iterativo 2 5 3) 3))
(probar "producto: dos productos pendientes"
        (and (member '(* 3 (* 7 (producto-de-la-lista '()))) traza-producto) #t)
        #t)
(probar "producto: el caso base deja 1"
        (and (member '(* 3 (* 7 1)) traza-producto) #t)
        #t)
(probar "producto: termina en 21" (list-ref traza-producto (- (length traza-producto) 1)) 21)
