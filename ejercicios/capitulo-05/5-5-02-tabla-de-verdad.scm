; fuentes: L99-P48
;;; propuesto
; Una fórmula lógica de n variables se da como una función de n
; argumentos booleanos, escrita con y, o y no, de la sección 2.5. todos?,
; de la sección 5.4, ya está escrita.
; A. asignaciones: la lista de todas las listas de n booleanos, con #t
;    antes que #f en cada lugar, como las filas de la sección 2.5.
; B. tabla-de-verdad: la tabla de f, una fila (v1 ... vn valor) por cada
;    asignación, en el orden de asignaciones. Sin recursión: con map y
;    apply.
; C. tautologia?: si f es verdadera en todas las asignaciones.
; (asignaciones 2)              ; ⇒ ((#t #t) (#t #f) (#f #t) (#f #f))
; (tabla-de-verdad 1 no)        ; ⇒ ((#t #f) (#f #t))
; (tautologia? 1 (lambda (a) (o a (no a))))      ; ⇒ #t

; firma: booleano -> booleano
(define (no p)
  (not p))

; firma: booleano booleano -> booleano
(define (y p q)
  (and p q))

; firma: booleano booleano -> booleano
(define (o p q)
  (or p q))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: natural -> (lista-de (lista-de booleano))
(define (asignaciones n)
  ...)

; firma: natural (booleano ... -> booleano) -> (lista-de (lista-de booleano))
(define (tabla-de-verdad n f)
  ...)

; firma: natural (booleano ... -> booleano) -> booleano
(define (tautologia? n f)
  ...)
;;; solucion
; firma: booleano -> booleano
(define (no p)
  (not p))

; firma: booleano booleano -> booleano
(define (y p q)
  (and p q))

; firma: booleano booleano -> booleano
(define (o p q)
  (or p q))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; Con 0 variables hay una sola asignación, la vacía. Con n, cada
; asignación de n - 1 variables da dos: una con #t adelante y otra con #f.
; firma: natural -> (lista-de (lista-de booleano))
(define (asignaciones n)
  (if (= n 0)
      '(())
      (let ((del-resto (asignaciones (- n 1))))
        (append (map (lambda (fila) (cons #t fila)) del-resto)
                (map (lambda (fila) (cons #f fila)) del-resto)))))

; Cada fila es la asignación seguida del valor de f en ella: apply pasa
; la asignación como los n argumentos de f.
; firma: natural (booleano ... -> booleano) -> (lista-de (lista-de booleano))
(define (tabla-de-verdad n f)
  (map (lambda (fila) (append fila (list (apply f fila))))
       (asignaciones n)))

; Todas las asignaciones hacen verdadera a f.
; firma: natural (booleano ... -> booleano) -> booleano
(define (tautologia? n f)
  (todos? (lambda (fila) (apply f fila)) (asignaciones n)))
;;; alternativa fijando-la-primera
; La tabla de n variables es la de n - 1 con la primera fija en #t,
; seguida de la de n - 1 con la primera fija en #f. Fijar la primera es
; una sección de f con cualquier cantidad de argumentos.
; firma: booleano -> booleano
(define (no p)
  (not p))

; firma: booleano booleano -> booleano
(define (y p q)
  (and p q))

; firma: booleano booleano -> booleano
(define (o p q)
  (or p q))

; firma: natural -> (lista-de (lista-de booleano))
(define (asignaciones n)
  (map (lambda (fila) (reverse (cdr (reverse fila))))
       (tabla-de-verdad n (lambda resto #t))))

; firma: natural (booleano ... -> booleano) -> (lista-de (lista-de booleano))
(define (tabla-de-verdad n f)
  (if (= n 0)
      (list (list (f)))
      (let ((con (lambda (v)
                   (map (lambda (fila) (cons v fila))
                        (tabla-de-verdad (- n 1)
                                         (lambda resto (apply f v resto)))))))
        (append (con #t) (con #f)))))

; firma: natural (booleano ... -> booleano) -> booleano
(define (tautologia? n f)
  (let todas ((filas (tabla-de-verdad n f)))
    (or (null? filas)
        (and (car (reverse (car filas))) (todas (cdr filas))))))
;;; pruebas
(probar "A: ninguna variable" (asignaciones 0) '(()))
(probar "A: una variable" (asignaciones 1) '((#t) (#f)))
(probar "A: dos variables" (asignaciones 2) '((#t #t) (#t #f) (#f #t) (#f #f)))
(probar "A: tres variables, el orden"
        (asignaciones 3)
        '((#t #t #t) (#t #t #f) (#t #f #t) (#t #f #f)
          (#f #t #t) (#f #t #f) (#f #f #t) (#f #f #f)))
(probar "A: con cinco hay 32" (length (asignaciones 5)) 32)

(probar "B: la negación" (tabla-de-verdad 1 no) '((#t #f) (#f #t)))
(probar "B: el o de la sección 2.5" (tabla-de-verdad 2 o)
        '((#t #t #t) (#t #f #t) (#f #t #t) (#f #f #f)))
(probar "B: tres variables"
        (tabla-de-verdad 3 (lambda (a b c) (y a (o b c))))
        '((#t #t #t #t) (#t #t #f #t) (#t #f #t #t) (#t #f #f #f)
          (#f #t #t #f) (#f #t #f #f) (#f #f #t #f) (#f #f #f #f)))
(probar "B: sin variables, una fila" (tabla-de-verdad 0 (lambda () #f)) '((#f)))
(probar "B: la mayoría de tres, la columna del valor"
        (map (lambda (fila) (car (reverse fila)))
             (tabla-de-verdad 3 (lambda (a b c) (o (y a b) (o (y a c) (y b c))))))
        '(#t #t #t #f #t #f #f #f))
(probar "B: cuatro variables, 16 filas de 5"
        (map length (tabla-de-verdad 4 (lambda (a b c d) (y a d))))
        '(5 5 5 5 5 5 5 5 5 5 5 5 5 5 5 5))

(probar "C: tercero excluido" (tautologia? 1 (lambda (a) (o a (no a)))) #t)
(probar "C: el o no es tautología" (tautologia? 2 o) #f)
(probar "C: De Morgan"
        (tautologia? 2 (lambda (a b) (o (y (no (y a b)) (o (no a) (no b)))
                                        (y (y a b) (no (o (no a) (no b)))))))
        #t)
(probar "C: falla solo en la última fila"
        (tautologia? 3 (lambda (a b c) (o a (o b c))))
        #f)
(probar "C: sin variables" (tautologia? 0 (lambda () #t)) #t)
