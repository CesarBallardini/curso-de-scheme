; fuentes: L99-P12
;;; propuesto
; La codificación modificada de una lista de átomos escribe cada tramo de
; elementos iguales como (cantidad elemento), y un elemento sin repetir
; solo, sin el 1. Por ejemplo, (a a b c c c) se codifica (2 a) b (3 c),
; todo en una lista.
; copias: la lista de n copias de x.
; decodificada: la lista original, a partir de su codificación modificada.
; También acepta un (1 elemento), como los que escribe codificada.
; (copias 'a 3) ; ⇒ (a a a)
; (decodificada '((2 a) b (3 c))) ; ⇒ (a a b c c c)

; firma: a numero -> (lista-de a)
(define (copias x n)
  ...)

; firma: (lista-de (corrida o atomo)) -> (lista-de atomo)
(define (decodificada l)
  ...)

; codificada, de la sección, ya escrita, para las pruebas.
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

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de corrida)
(define (corridas-contadas paquetes)
  (if (null? paquetes)
      '()
      (cons (list (largo (car paquetes)) (car (car paquetes)))
            (corridas-contadas (cdr paquetes)))))

; firma: (lista-de a) -> (lista-de corrida)
(define (codificada l)
  (corridas-contadas (empaquetada l)))
;;; solucion
; firma: a numero -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: (lista-de (corrida o atomo)) -> (lista-de atomo)
(define (decodificada l)
  (cond ((null? l) '())
        ((pair? (car l))
         (append (copias (car (cdr (car l))) (car (car l)))
                 (decodificada (cdr l))))
        (else (cons (car l) (decodificada (cdr l))))))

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

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de corrida)
(define (corridas-contadas paquetes)
  (if (null? paquetes)
      '()
      (cons (list (largo (car paquetes)) (car (car paquetes)))
            (corridas-contadas (cdr paquetes)))))

; firma: (lista-de a) -> (lista-de corrida)
(define (codificada l)
  (corridas-contadas (empaquetada l)))
;;; alternativa de-a-una-copia
; Sin copias: una corrida (n x) con n mayor que 1 deja x adelante y
; vuelve a decodificar la lista con (n-1 x) en su lugar. La lista no se
; acorta, pero la cantidad baja hasta 1.
; firma: a numero -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: (lista-de (corrida o atomo)) -> (lista-de atomo)
(define (decodificada l)
  (cond ((null? l) '())
        ((not (pair? (car l))) (cons (car l) (decodificada (cdr l))))
        ((= (car (car l)) 1)
         (cons (car (cdr (car l))) (decodificada (cdr l))))
        (else (cons (car (cdr (car l)))
                    (decodificada (cons (list (- (car (car l)) 1) (car (cdr (car l))))
                                        (cdr l)))))))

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

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de corrida)
(define (corridas-contadas paquetes)
  (if (null? paquetes)
      '()
      (cons (list (largo (car paquetes)) (car (car paquetes)))
            (corridas-contadas (cdr paquetes)))))

; firma: (lista-de a) -> (lista-de corrida)
(define (codificada l)
  (corridas-contadas (empaquetada l)))
;;; pruebas
(probar "copias" (copias 'a 3) '(a a a))
(probar "cero copias" (copias 'a 0) '())
(probar "decodificar" (decodificada '((2 a) b (3 c))) '(a a b c c c))
(probar "la vacía" (decodificada '()) '())
(probar "sin corridas" (decodificada '(x y z)) '(x y z))
(probar "solo corridas" (decodificada '((4 1) (2 0))) '(1 1 1 1 0 0))
(probar "con un (1 x)" (decodificada '((1 a) (2 b))) '(a b b))
(probar "ida y vuelta" (decodificada (codificada '(p p q r r r r s))) '(p p q r r r r s))
(probar "ida y vuelta de la vacía" (decodificada (codificada '())) '())
