; fuentes: FRBA08-G3-1.12
;;; propuesto
; sin-extremos: la lista sin una aparición de su máximo y una de su mínimo
; (tiene al menos dos elementos).
; recortada: la lista sin sus primeros k elementos ni sus últimos k.
; todos-iguales?: si todos los números de una lista no vacía son iguales,
; comparando el máximo con el mínimo.
; maximo, minimo, sin-primero, sin-los-primeros y reversa ya están
; escritas.
; (sin-extremos '(4 9 1 7)) ; ⇒ (4 7)
; (recortada '(a b c d e f) 2) ; ⇒ (c d)
; (todos-iguales? '(3 3 3)) ; ⇒ #t

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-extremos l)
  ...)

; firma: (lista-de a) natural -> (lista-de a)
(define (recortada l k)
  ...)

; firma: (lista-no-vacia-de numero) -> booleano
(define (todos-iguales? l)
  ...)
;;; solucion
; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; El máximo se busca en la lista entera, antes de quitar el mínimo: si
; todos son iguales, quedan los dos que sobran después de quitar dos.
; firma: (lista-de numero) -> (lista-de numero)
(define (sin-extremos l)
  (sin-primero (maximo l) (sin-primero (minimo l) l)))

; Los últimos k de l son los primeros k de l dada vuelta.
; firma: (lista-de a) natural -> (lista-de a)
(define (recortada l k)
  (reversa (sin-los-primeros k (reversa (sin-los-primeros k l)))))

; firma: (lista-no-vacia-de numero) -> booleano
(define (todos-iguales? l)
  (= (maximo l) (minimo l)))
;;; alternativa vecinos
; todos-iguales? como en el ejercicio 3-6-13, comparando cada uno con el
; siguiente; lo demás, como en la solución.
; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-extremos l)
  (sin-primero (maximo l) (sin-primero (minimo l) l)))

; firma: (lista-de a) natural -> (lista-de a)
(define (recortada l k)
  (reversa (sin-los-primeros k (reversa (sin-los-primeros k l)))))

; firma: (lista-no-vacia-de numero) -> booleano
(define (todos-iguales? l)
  (cond ((null? (cdr l)) #t)
        (else (and (= (car l) (car (cdr l)))
                   (todos-iguales? (cdr l))))))
;;; alternativa con-sin-todos
; todos-iguales? con sin-todos de la sección 3.5: si se quitan todas las
; apariciones del primero, no queda nada.
; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (maximo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-extremos l)
  (sin-primero (maximo l) (sin-primero (minimo l) l)))

; firma: (lista-de a) natural -> (lista-de a)
(define (recortada l k)
  (reversa (sin-los-primeros k (reversa (sin-los-primeros k l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-no-vacia-de numero) -> booleano
(define (todos-iguales? l)
  (null? (sin-todos (car l) l)))
;;; pruebas
(probar "sin extremos" (sin-extremos '(4 9 1 7)) '(4 7))
(probar "extremos repetidos" (sin-extremos '(5 1 5 1 3)) '(5 1 3))
(probar "dos elementos" (sin-extremos '(2 8)) '())
(probar "todos iguales" (sin-extremos '(6 6 6)) '(6))
(probar "recortada" (recortada '(a b c d e f) 2) '(c d))
(probar "recortada en 0" (recortada '(a b c) 0) '(a b c))
(probar "recortada de más" (recortada '(a b c) 2) '())
(probar "iguales" (todos-iguales? '(3 3 3)) #t)
(probar "uno distinto" (todos-iguales? '(3 4 3)) #f)
(probar "uno solo" (todos-iguales? '(8)) #t)
