; fuentes: CA-5.21
;;; propuesto
; multiplicador, del ejemplo 5-3-fabricas, y elevador-a, del ejercicio
; 5-3-07, tienen la misma forma: reciben un número k y devuelven la
; función que opera su argumento x con k.
;   (define (multiplicador k) (lambda (x) (* k x)))
;   (define (elevador-a n) (lambda (x) (expt x n)))
; A. fabricante: recibe una operación op de dos argumentos y devuelve
;    una fábrica: la que recibe k y devuelve la función que lleva x a
;    (op x k). El k fijo va segundo, como el exponente de expt.
; B. Redefinir con fabricante, en una línea cada uno: multiplicador,
;    elevador-a, sumador (del ejemplo 1-7-sumador: (sumador n) suma n),
;    restador ((restador k) le resta k a su argumento) y antepuesto-a
;    ((antepuesto-a l) antepone su argumento a la lista l).
; (((fabricante *) 3) 7)                           ; ⇒ 21
; (((fabricante expt) 3) 2)                        ; ⇒ 8
; ((restador 1) 10)                                ; ⇒ 9
; ((antepuesto-a '(b c)) 'a)                       ; ⇒ (a b c)

; firma: (a b -> c) -> (b -> (a -> c))
(define (fabricante op)
  ...)

; firma: numero -> (numero -> numero)
(define multiplicador
  ...)

; firma: numero -> (numero -> numero)
(define elevador-a
  ...)

; firma: numero -> (numero -> numero)
(define sumador
  ...)

; firma: numero -> (numero -> numero)
(define restador
  ...)

; firma: (lista-de a) -> (a -> (lista-de a))
(define antepuesto-a
  ...)
;;; solucion
; Dos lambda, una dentro de la otra: la de afuera es la fábrica que se
; devuelve y recibe k; la de adentro es lo que esa fábrica fabrica, y
; recibe x.
; firma: (a b -> c) -> (b -> (a -> c))
(define (fabricante op)
  (lambda (k)
    (lambda (x) (op x k))))

; firma: numero -> (numero -> numero)
(define multiplicador (fabricante *))

; firma: numero -> (numero -> numero)
(define elevador-a (fabricante expt))

; firma: numero -> (numero -> numero)
(define sumador (fabricante +))

; firma: numero -> (numero -> numero)
(define restador (fabricante -))

; firma: (lista-de a) -> (a -> (lista-de a))
(define antepuesto-a (fabricante cons))
;;; alternativa con-seccion
; Lo que fabrica la fábrica fija el segundo argumento de op: es una
; sección derecha, del ejemplo 5-3-secciones.
; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a b -> c) -> (b -> (a -> c))
(define (fabricante op)
  (lambda (k) (seccion-derecha op k)))

; firma: numero -> (numero -> numero)
(define multiplicador (fabricante *))

; firma: numero -> (numero -> numero)
(define elevador-a (fabricante expt))

; firma: numero -> (numero -> numero)
(define sumador (fabricante +))

; firma: numero -> (numero -> numero)
(define restador (fabricante -))

; firma: (lista-de a) -> (a -> (lista-de a))
(define antepuesto-a (fabricante cons))
;;; alternativa volteada
; currificar recibe primero el primer argumento de op; la fábrica
; recibe primero el segundo. Con los argumentos de op volteados, son lo
; mismo.
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; firma: (a b -> c) -> (b -> (a -> c))
(define (fabricante op)
  (currificar (voltear op)))

; firma: numero -> (numero -> numero)
(define multiplicador (fabricante *))

; firma: numero -> (numero -> numero)
(define elevador-a (fabricante expt))

; firma: numero -> (numero -> numero)
(define sumador (fabricante +))

; firma: numero -> (numero -> numero)
(define restador (fabricante -))

; firma: (lista-de a) -> (a -> (lista-de a))
(define antepuesto-a (fabricante cons))
;;; alternativa en-una-linea
; (fabricante op) es (lambda (k) (seccion-derecha op k)): seccion-derecha
; con sus argumentos de a uno. Es seccion-derecha currificada.
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a b -> c) -> (b -> (a -> c))
(define fabricante (currificar seccion-derecha))

; firma: numero -> (numero -> numero)
(define multiplicador (fabricante *))

; firma: numero -> (numero -> numero)
(define elevador-a (fabricante expt))

; firma: numero -> (numero -> numero)
(define sumador (fabricante +))

; firma: numero -> (numero -> numero)
(define restador (fabricante -))

; firma: (lista-de a) -> (a -> (lista-de a))
(define antepuesto-a (fabricante cons))
;;; pruebas
(probar "A: con *" (((fabricante *) 3) 7) 21)
(probar "A: con expt, k es el exponente" (((fabricante expt) 3) 2) 8)
(probar "A: con -, k es el sustraendo" (((fabricante -) 1) 10) 9)
(probar "A: con /, k es el divisor" (((fabricante /) 4) 2) 1/2)
(probar "A: con cons, k es la lista" (((fabricante cons) '(b c)) 'a) '(a b c))
(probar "A: con list" (((fabricante list) 'z) 'a) '(a z))
(probar "A: dos fabricados de la misma fábrica"
        (let* ((potencias (fabricante expt)) (al-cuadrado (potencias 2)) (al-cubo (potencias 3)))
          (list (al-cuadrado 4) (al-cubo 4)))
        '(16 64))
(probar "A: dos fábricas a la vez"
        (let ((productos (fabricante *)) (potencias (fabricante expt)))
          (list ((productos 2) 5) ((potencias 2) 5)))
        '(10 25))
(probar-error "A: la fábrica recibe un solo argumento" ((fabricante *) 3 7))
(probar "B: multiplicador" ((multiplicador 3) 7) 21)
(probar "B: elevador-a" (map (elevador-a 3) '(1 2 3)) '(1 8 27))
(probar "B: sumador" ((sumador 2) 3) 5)
(probar "B: restador" (map (restador 1) '(10 0 -5)) '(9 -1 -6))
(probar "B: antepuesto-a" ((antepuesto-a '(b c)) 'a) '(a b c))
(probar "B: antepuesto-a la vacía" (map (antepuesto-a '()) '(a b)) '((a) (b)))
