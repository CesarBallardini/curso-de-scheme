; fuentes: L99-P11
;;; propuesto
; codificada-modificada: como codificada, de la sección, pero un elemento
; que no se repite queda solo, sin el (1 x). Los elementos de l son
; átomos.
; (codificada-modificada '(a a b c c c)) ; ⇒ ((2 a) b (3 c))

; largo y empaquetada, de la sección, ya escritas.
; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (empaquetada l)
  (if (null? l)
      '()
      (let ((del-resto (empaquetada (cdr l))))
        (cond ((null? del-resto) (list (list (car l))))
              ((equal? (car l) (car (car del-resto)))
               (cons (cons (car l) (car del-resto)) (cdr del-resto)))
              (else (cons (list (car l)) del-resto))))))

; firma: (lista-de atomo) -> (lista-de (corrida o atomo))
(define (codificada-modificada l)
  ...)
;;; solucion
; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (empaquetada l)
  (if (null? l)
      '()
      (let ((del-resto (empaquetada (cdr l))))
        (cond ((null? del-resto) (list (list (car l))))
              ((equal? (car l) (car (car del-resto)))
               (cons (cons (car l) (car del-resto)) (cdr del-resto)))
              (else (cons (list (car l)) del-resto))))))

; corrida-o-solo: un paquete de un solo elemento queda como ese elemento;
; uno más largo, como (cantidad elemento).
; firma: (lista-no-vacia-de atomo) -> corrida o atomo
(define (corrida-o-solo paquete)
  (if (null? (cdr paquete))
      (car paquete)
      (list (largo paquete) (car paquete))))

; firma: (lista-de (lista-no-vacia-de atomo)) -> (lista-de (corrida o atomo))
(define (paquetes-codificados paquetes)
  (if (null? paquetes)
      '()
      (cons (corrida-o-solo (car paquetes))
            (paquetes-codificados (cdr paquetes)))))

; firma: (lista-de atomo) -> (lista-de (corrida o atomo))
(define (codificada-modificada l)
  (paquetes-codificados (empaquetada l)))
;;; pruebas
(probar "tramos" (codificada-modificada '(a a b c c c)) '((2 a) b (3 c)))
(probar "la vacía" (codificada-modificada '()) '())
(probar "sin repetidos" (codificada-modificada '(x y z)) '(x y z))
(probar "todos iguales" (codificada-modificada '(1 1 1 1)) '((4 1)))
(probar "vuelve a aparecer" (codificada-modificada '(a a b a)) '((2 a) b a))
(probar "caracteres" (codificada-modificada (string->list "aab")) '((2 #\a) #\b))
