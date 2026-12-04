; fuentes: ML-1.12
;;; propuesto
; Una función de dos booleanos se describe con su tabla: la lista de sus
; cuatro valores, en el orden de filas. Por ejemplo, la tabla de implica es
; (#t #f #t #t). Hay dieciséis tablas, y la pregunta es cuántas cumplen las
; dos ecuaciones de la implicación:
;   (y p (f p q)) = (y p q)    y    (y (no p) (f p q)) = (no p)
; Escribir:
;   (tablas n): la lista de todas las listas de n booleanos, en cualquier
;     orden; (tablas 4) tiene 16;
;   (cumple-las-ecuaciones? tabla): si la función de esa tabla cumple las
;     dos ecuaciones en las cuatro filas;
;   (que-cumplen lista-de-tablas): las tablas de la lista que las cumplen,
;     en el mismo orden.
(define filas '((#t #t) (#t #f) (#f #t) (#f #f)))

(define (no p) (if p #f #t))
(define (y p q) (if p q #f))
(define (o p q) (if p #t q))

; El valor de la función de una tabla en la fila de p y q.
(define (valor-en tabla p q)
  (let buscar ((resto-de-filas filas) (resto-de-tabla tabla))
    (if (equal? (car resto-de-filas) (list p q))
        (car resto-de-tabla)
        (buscar (cdr resto-de-filas) (cdr resto-de-tabla)))))

; firma: numero -> (lista-de (lista-de booleano))
(define (tablas n)
  ...)

; firma: (lista-de booleano) -> booleano
(define (cumple-las-ecuaciones? tabla)
  ...)

; firma: (lista-de (lista-de booleano)) -> (lista-de (lista-de booleano))
(define (que-cumplen lista-de-tablas)
  ...)
;;; solucion
(define filas '((#t #t) (#t #f) (#f #t) (#f #f)))

(define (no p) (if p #f #t))
(define (y p q) (if p q #f))
(define (o p q) (if p #t q))

(define (valor-en tabla p q)
  (let buscar ((resto-de-filas filas) (resto-de-tabla tabla))
    (if (equal? (car resto-de-filas) (list p q))
        (car resto-de-tabla)
        (buscar (cdr resto-de-filas) (cdr resto-de-tabla)))))

; Las tablas de n booleanos: las de n - 1, una vez con #t delante y otra
; con #f.
; firma: numero -> (lista-de (lista-de booleano))
(define (tablas n)
  (if (zero? n)
      '(())
      (let ((mas-cortas (tablas (- n 1))))
        (append (map (lambda (t) (cons #t t)) mas-cortas)
                (map (lambda (t) (cons #f t)) mas-cortas)))))

; Si la tabla cumple las dos ecuaciones en una fila.
; firma: (lista-de booleano) (lista-de booleano) -> booleano
(define (cumple-en-la-fila? tabla fila)
  (let ((p (car fila))
        (q (cadr fila)))
    (and (eq? (y p (valor-en tabla p q)) (y p q))
         (eq? (y (no p) (valor-en tabla p q)) (no p)))))

; firma: (lista-de booleano) -> booleano
(define (cumple-las-ecuaciones? tabla)
  (let revisar ((resto filas))
    (cond ((null? resto) #t)
          ((cumple-en-la-fila? tabla (car resto)) (revisar (cdr resto)))
          (else #f))))

; firma: (lista-de (lista-de booleano)) -> (lista-de (lista-de booleano))
(define (que-cumplen lista-de-tablas)
  (cond ((null? lista-de-tablas) '())
        ((cumple-las-ecuaciones? (car lista-de-tablas))
         (cons (car lista-de-tablas) (que-cumplen (cdr lista-de-tablas))))
        (else (que-cumplen (cdr lista-de-tablas)))))
;;; pruebas
(probar "(tablas 0): una sola, la vacía" (tablas 0) '(()))
(probar "(tablas 4) tiene 16" (length (tablas 4)) 16)
(probar "(tablas 2) tiene las cuatro filas"
        (map (lambda (fila) (if (member fila (tablas 2)) #t #f)) filas)
        '(#t #t #t #t))
(probar "(tablas 4) tiene la de implica y la de la conjunción"
        (list (if (member '(#t #f #t #t) (tablas 4)) #t #f)
              (if (member '(#t #f #f #f) (tablas 4)) #t #f))
        '(#t #t))
(probar "la tabla de implica cumple las ecuaciones"
        (cumple-las-ecuaciones? '(#t #f #t #t))
        #t)
(probar "la de la disyunción no las cumple"
        (cumple-las-ecuaciones? '(#t #t #t #f))
        #f)
(probar "la constante verdadera no las cumple"
        (cumple-las-ecuaciones? '(#t #t #t #t))
        #f)
(probar "que-cumplen sobre una lista corta"
        (que-cumplen '((#t #t #t #t) (#t #f #t #t) (#f #f #f #f)))
        '((#t #f #t #t)))
(probar "de las dieciséis, solo la de implica"
        (que-cumplen (tablas 4))
        '((#t #f #t #t)))
