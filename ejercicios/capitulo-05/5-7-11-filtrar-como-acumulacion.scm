; fuentes: ML-6.114
;;; propuesto
; Cada función pedida es un solo plegar-derecha, no se llama a sí misma,
; y no tiene ningún if ni cond fuera de condicional: lo que se hace con
; cada elemento lo elige una construcción condicional.
; A. filtrar: los elementos de l que cumplen p, en el orden de l.
; B. rechazados: los elementos de l que no cumplen p, en el orden de l.
; C. particion, del ejercicio 5-4-01: el par (menores . mayores-o-iguales)
;    con los números de l menores que x y los mayores o iguales, cada
;    lista en el orden de l.
; (filtrar even? '(3 8 5 2))               ; ⇒ (8 2)
; (rechazados even? '(3 8 5 2))            ; ⇒ (3 5)
; (particion 5 '(7 2 5 9 1))               ; ⇒ ((2 1) 7 5 9)

; Las piezas de la sección 5.7 y el plegado por la derecha de la 5.6.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  ...)

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  ...)
;;; solucion
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; El paso recibe el elemento x y lo filtrado del resto. La condicional
; se arma con ese resto y se aplica a x: si x cumple p, se lo antepone;
; si no, queda el resto, sea cual sea x.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (plegar-derecha (lambda (x resto)
                    ((condicional p
                                  (lambda (y) (cons y resto))
                                  (constante resto))
                     x))
                  '()
                  l))

; Las mismas dos ramas, cambiadas de lugar.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (plegar-derecha (lambda (x resto)
                    ((condicional p
                                  (constante resto)
                                  (lambda (y) (cons y resto)))
                     x))
                  '()
                  l))

; Lo plegado es el par de las dos listas del resto; cada elemento entra
; adelante en la de los menores o en la otra.
; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (plegar-derecha (lambda (y par)
                    ((condicional (lambda (z) (< z x))
                                  (lambda (z) (cons (cons z (car par)) (cdr par)))
                                  (lambda (z) (cons (car par) (cons z (cdr par)))))
                     y))
                  (cons '() '())
                  l))
;;; alternativa con-secciones
; «Anteponer al resto» es la sección derecha de cons (sección 5.3): la
; función que recibe y y da (cons y resto).
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (plegar-derecha (lambda (x resto)
                    ((condicional p (seccion-derecha cons resto) (constante resto)) x))
                  '()
                  l))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (plegar-derecha (lambda (x resto)
                    ((condicional p (constante resto) (seccion-derecha cons resto)) x))
                  '()
                  l))

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (plegar-derecha (lambda (y par)
                    ((condicional (seccion-derecha < x)
                                  (lambda (z) (cons (cons z (car par)) (cdr par)))
                                  (lambda (z) (cons (car par) (cons z (cdr par)))))
                     y))
                  (cons '() '())
                  l))
;;; alternativa sobre-el-par
; Como MacLennan: la condicional no recibe el elemento, sino el par
; (x . resto), que ya es la lista con x adelante. Si x cumple, el par
; queda como está (identidad); si no, se saca x (cdr).
; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (plegar-derecha (lambda (x resto)
                    ((condicional (componer p car) identidad cdr) (cons x resto)))
                  '()
                  l))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (plegar-derecha (lambda (x resto)
                    ((condicional (componer p car) cdr identidad) (cons x resto)))
                  '()
                  l))

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (plegar-derecha (lambda (y par)
                    ((condicional (lambda (z) (< z x))
                                  (lambda (z) (cons (cons z (car par)) (cdr par)))
                                  (lambda (z) (cons (car par) (cons z (cdr par)))))
                     y))
                  (cons '() '())
                  l))
;;; pruebas
(probar "A: los pares" (filtrar even? '(3 8 5 2)) '(8 2))
(probar "A: con una lambda" (filtrar (lambda (n) (> n 4)) '(3 8 5 2)) '(8 5))
(probar "A: ninguno cumple" (filtrar negative? '(3 8 5 2)) '())
(probar "A: todos cumplen" (filtrar positive? '(3 8 5 2)) '(3 8 5 2))
(probar "A: la lista vacía" (filtrar even? '()) '())
(probar "A: símbolos entre otras cosas" (filtrar symbol? '(1 a "b" c (d))) '(a c))
(probar "A: repetidos, en su orden" (filtrar odd? '(1 1 2 3 1)) '(1 1 3 1))
(probar "B: los impares" (rechazados even? '(3 8 5 2)) '(3 5))
(probar "B: con una lambda" (rechazados (lambda (n) (> n 4)) '(3 8 5 2)) '(3 2))
(probar "B: todos cumplen, no queda ninguno" (rechazados positive? '(3 8 5 2)) '())
(probar "B: la lista vacía" (rechazados even? '()) '())
(probar "C: el ejemplo del enunciado" (particion 5 '(7 2 5 9 1)) '((2 1) 7 5 9))
(probar "C: la lista vacía" (particion 5 '()) '(()))
(probar "C: todos menores" (particion 10 '(3 1 2)) '((3 1 2)))
(probar "C: ninguno menor" (particion 0 '(3 1 2)) '(() 3 1 2))
(probar "C: el pivote no está en la lista" (particion 4 '(6 3 4 1 8)) '((3 1) 6 4 8))
(probar "A y B: juntas tienen todos los elementos"
        (let ((l '(4 9 1 6 3)))
          (list (filtrar odd? l) (rechazados odd? l)))
        '((9 1 3) (4 6)))
(probar-error "A: p tiene que ser un procedimiento" (filtrar 3 '(1 2)))
