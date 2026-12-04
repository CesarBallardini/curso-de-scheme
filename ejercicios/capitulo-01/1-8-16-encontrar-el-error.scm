; fuentes: MITP-ps1-1, MITP-ps1-2
;;; propuesto
; Cuatro procedimientos tienen un error. Para cada uno, completar dos cosas:
;   - una entrada, la lista de los argumentos, con la que el procedimiento
;     con error da un resultado distinto del correcto;
;   - el procedimiento corregido.
; Los argumentos de la entrada d son naturales.

; A. El promedio de tres números.
(define (promedio-con-error a b c)
  (/ (+ a b c) 2))
(define entrada-a '(...))
(define (promedio-de-tres a b c)
  ...)

; B. El mayor elemento de una lista no vacía.
(define (mayor-con-error l)
  (if (null? l)
      0
      (let ((mayor-del-resto (mayor-con-error (cdr l))))
        (if (> (car l) mayor-del-resto)
            (car l)
            mayor-del-resto))))
(define entrada-b '(...))
(define (mayor-de-lista l)
  ...)

; C. Cuántas veces aparece un elemento en una lista.
(define (apariciones-con-error x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (apariciones-con-error x (cdr l)))
        (else (apariciones-con-error x (cdr l)))))
(define entrada-c '(...))
(define (cuantas-veces x l)
  ...)

; D. El factorial.
(define (factorial-con-error n)
  (if (= n 0)
      0
      (* n (factorial-con-error (- n 1)))))
(define entrada-d '(...))
(define (factorial n)
  ...)
;;; solucion
(define (promedio-con-error a b c)
  (/ (+ a b c) 2))
(define entrada-a '(3 3 3))
(define (promedio-de-tres a b c)
  (/ (+ a b c) 3))
(define (mayor-con-error l)
  (if (null? l)
      0
      (let ((mayor-del-resto (mayor-con-error (cdr l))))
        (if (> (car l) mayor-del-resto)
            (car l)
            mayor-del-resto))))
(define entrada-b '((-3 -1 -2)))
(define (mayor-de-lista l)
  (if (null? (cdr l))
      (car l)
      (let ((mayor-del-resto (mayor-de-lista (cdr l))))
        (if (> (car l) mayor-del-resto)
            (car l)
            mayor-del-resto))))
(define (apariciones-con-error x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (apariciones-con-error x (cdr l)))
        (else (apariciones-con-error x (cdr l)))))
(define entrada-c '(a (a b a)))
(define (cuantas-veces x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (cuantas-veces x (cdr l))))
        (else (cuantas-veces x (cdr l)))))
(define (factorial-con-error n)
  (if (= n 0)
      0
      (* n (factorial-con-error (- n 1)))))
(define entrada-d '(4))
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
;;; pruebas
(probar "A: la entrada separa las dos versiones" (equal? (apply promedio-con-error entrada-a) (apply promedio-de-tres entrada-a)) #f)
(probar "A: (promedio-de-tres 3 3 3)" (promedio-de-tres 3 3 3) 3)
(probar "A: (promedio-de-tres 1 2 6)" (promedio-de-tres 1 2 6) 3)
(probar "A: (promedio-de-tres 0 0 1)" (promedio-de-tres 0 0 1) 1/3)
(probar "B: la entrada separa las dos versiones" (equal? (apply mayor-con-error entrada-b) (apply mayor-de-lista entrada-b)) #f)
(probar "B: (mayor-de-lista '(-5 -2 -9))" (mayor-de-lista '(-5 -2 -9)) -2)
(probar "B: (mayor-de-lista '(4))" (mayor-de-lista '(4)) 4)
(probar "B: (mayor-de-lista '(1 8 3))" (mayor-de-lista '(1 8 3)) 8)
(probar "C: la entrada separa las dos versiones" (equal? (apply apariciones-con-error entrada-c) (apply cuantas-veces entrada-c)) #f)
(probar "C: (cuantas-veces 'a '(a b a))" (cuantas-veces 'a '(a b a)) 2)
(probar "C: (cuantas-veces 'z '(a b))" (cuantas-veces 'z '(a b)) 0)
(probar "C: (cuantas-veces 1 '())" (cuantas-veces 1 '()) 0)
(probar "D: la entrada separa las dos versiones" (equal? (apply factorial-con-error entrada-d) (apply factorial entrada-d)) #f)
(probar "D: (factorial 5)" (factorial 5) 120)
(probar "D: (factorial 0)" (factorial 0) 1)
(probar "D: (factorial 1)" (factorial 1) 1)
