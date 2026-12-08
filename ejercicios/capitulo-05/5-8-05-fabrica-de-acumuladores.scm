; fuentes: CA-5.8, CA-5.9
;;; propuesto
; A. acumulacion-hasta: recibe una operación op de dos argumentos y el
;    valor para 0, inicial, y devuelve la función que lleva n a
;    (op n (op (- n 1) ... (op 1 inicial))).
;    ((acumulacion-hasta cons '()) 3)                 ; ⇒ (3 2 1)
;    Con ella, sin recursión: factorial, y suma-hasta, la suma de 1 a n.
;    (factorial 5)                                    ; ⇒ 120
;    (suma-hasta 4)                                   ; ⇒ 10
; B. acumulacion-de-terminos-hasta: como acumulacion-hasta, pero recibe
;    además una función termino y acumula (termino n), ...,
;    (termino 1): (op (termino n) (op ... (op (termino 1) inicial))).
;    ((acumulacion-de-terminos-hasta cons '() (lambda (k) (* 10 k))) 3)
;                                                     ; ⇒ (30 20 10)
;    Con ella, sin recursión: la suma de los cuadrados y la de los cubos
;    de 1 a n.
;    (suma-de-cuadrados-hasta 3)                      ; ⇒ 14
;    (suma-de-cubos-hasta 3)                          ; ⇒ 36

; firma: (natural-positivo a -> a) a -> (natural -> a)
(define (acumulacion-hasta op inicial)
  ...)

; firma: natural -> natural-positivo
(define factorial
  ...)

; firma: natural -> natural
(define suma-hasta
  ...)

; firma: (b a -> a) a (natural-positivo -> b) -> (natural -> a)
(define (acumulacion-de-terminos-hasta op inicial termino)
  ...)

; firma: natural -> natural
(define suma-de-cuadrados-hasta
  ...)

; firma: natural -> natural
(define suma-de-cubos-hasta
  ...)
;;; solucion
; El define interno nombra la función que se devuelve, para que pueda
; llamarse a sí misma, como aplicada dentro de version-repetida.
; firma: (natural-positivo a -> a) a -> (natural -> a)
(define (acumulacion-hasta op inicial)
  (define (acumulada n)
    (if (= n 0)
        inicial
        (op n (acumulada (- n 1)))))
  acumulada)

; firma: natural -> natural-positivo
(define factorial
  (acumulacion-hasta * 1))

; firma: natural -> natural
(define suma-hasta
  (acumulacion-hasta + 0))

; firma: (b a -> a) a (natural-positivo -> b) -> (natural -> a)
(define (acumulacion-de-terminos-hasta op inicial termino)
  (define (acumulada n)
    (if (= n 0)
        inicial
        (op (termino n) (acumulada (- n 1)))))
  acumulada)

; firma: natural -> natural
(define suma-de-cuadrados-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k))))

; firma: natural -> natural
(define suma-de-cubos-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k k))))
;;; alternativa una-con-la-otra
; La de A es la de B con la identidad como término: se escribe primero
; la general y la particular sale de ella.
; firma: (b a -> a) a (natural-positivo -> b) -> (natural -> a)
(define (acumulacion-de-terminos-hasta op inicial termino)
  (define (acumulada n)
    (if (= n 0)
        inicial
        (op (termino n) (acumulada (- n 1)))))
  acumulada)

; firma: (natural-positivo a -> a) a -> (natural -> a)
(define (acumulacion-hasta op inicial)
  (acumulacion-de-terminos-hasta op inicial (lambda (k) k)))

; firma: natural -> natural-positivo
(define factorial
  (acumulacion-hasta * 1))

; firma: natural -> natural
(define suma-hasta
  (acumulacion-hasta + 0))

; firma: natural -> natural
(define suma-de-cuadrados-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k))))

; firma: natural -> natural
(define suma-de-cubos-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k k))))
;;; alternativa con-lambda
; Sin define interno: la lambda que se devuelve recibe n, y un let con
; nombre hace la recursión adentro.
; firma: (natural-positivo a -> a) a -> (natural -> a)
(define (acumulacion-hasta op inicial)
  (lambda (n)
    (let acumulada ((k n))
      (if (= k 0)
          inicial
          (op k (acumulada (- k 1)))))))

; firma: natural -> natural-positivo
(define factorial
  (acumulacion-hasta * 1))

; firma: natural -> natural
(define suma-hasta
  (acumulacion-hasta + 0))

; firma: (b a -> a) a (natural-positivo -> b) -> (natural -> a)
(define (acumulacion-de-terminos-hasta op inicial termino)
  (lambda (n)
    (let acumulada ((k n))
      (if (= k 0)
          inicial
          (op (termino k) (acumulada (- k 1)))))))

; firma: natural -> natural
(define suma-de-cuadrados-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k))))

; firma: natural -> natural
(define suma-de-cubos-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k k))))
;;; alternativa con-acumulacion
; Con acumulacion, del ejercicio 5-6-13, que recorre de a hasta b y deja
; el término de a afuera de todo. Para que el de n quede afuera, el
; índice i, de 1 a n, pide el término de n + 1 - i.
; firma: (b c -> c) c (entero -> b) entero (entero -> entero) entero -> c
(define (acumulacion op inicial termino a siguiente b)
  (if (> a b)
      inicial
      (op (termino a)
          (acumulacion op inicial termino (siguiente a) siguiente b))))

; firma: (b a -> a) a (natural-positivo -> b) -> (natural -> a)
(define (acumulacion-de-terminos-hasta op inicial termino)
  (lambda (n)
    (acumulacion op
                 inicial
                 (lambda (i) (termino (- (+ n 1) i)))
                 1
                 (lambda (i) (+ i 1))
                 n)))

; firma: (natural-positivo a -> a) a -> (natural -> a)
(define (acumulacion-hasta op inicial)
  (acumulacion-de-terminos-hasta op inicial (lambda (k) k)))

; firma: natural -> natural-positivo
(define factorial
  (acumulacion-hasta * 1))

; firma: natural -> natural
(define suma-hasta
  (acumulacion-hasta + 0))

; firma: natural -> natural
(define suma-de-cuadrados-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k))))

; firma: natural -> natural
(define suma-de-cubos-hasta
  (acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k k))))
;;; pruebas
(probar "A: devuelve un procedimiento" (procedure? (acumulacion-hasta * 1)) #t)
(probar "A: con cons, de n a 1" ((acumulacion-hasta cons '()) 3) '(3 2 1))
(probar "A: con list, el anidamiento" ((acumulacion-hasta list 'fin) 2) '(2 (1 fin)))
(probar "A: con la resta" ((acumulacion-hasta - 0) 4) 2)
(probar "A: n = 0 da inicial" ((acumulacion-hasta * 'nada) 0) 'nada)
(probar "A: dos a la vez"
        (let ((f (acumulacion-hasta * 1))
              (g (acumulacion-hasta + 100)))
          (list (f 4) (g 4) (f 0) (g 0)))
        '(24 110 1 100))
(probar "A: factorial de 5" (factorial 5) 120)
(probar "A: factorial de 0" (factorial 0) 1)
(probar "A: factorial de 20" (factorial 20) 2432902008176640000)
(probar "A: suma-hasta 4" (suma-hasta 4) 10)
(probar "A: suma-hasta 100" (suma-hasta 100) 5050)
(probar "A: suma-hasta 0" (suma-hasta 0) 0)
(probar "B: devuelve un procedimiento"
        (procedure? (acumulacion-de-terminos-hasta + 0 abs))
        #t)
(probar "B: con cons, los términos de n a 1"
        ((acumulacion-de-terminos-hasta cons '() (lambda (k) (* 10 k))) 3)
        '(30 20 10))
(probar "B: con list"
        ((acumulacion-de-terminos-hasta list 'fin (lambda (k) (- k))) 2)
        '(-2 (-1 fin)))
(probar "B: los recíprocos sumados"
        ((acumulacion-de-terminos-hasta + 0 (lambda (k) (/ 1 k))) 4)
        25/12)
(probar "B: n = 0 da inicial"
        ((acumulacion-de-terminos-hasta + 'cero (lambda (k) k)) 0)
        'cero)
(probar "B: dos a la vez"
        (let ((f (acumulacion-de-terminos-hasta + 0 (lambda (k) 1)))
              (g (acumulacion-de-terminos-hasta * 1 (lambda (k) 2))))
          (list (f 5) (g 5) (f 3)))
        '(5 32 3))
(probar "B: suma de cuadrados hasta 3" (suma-de-cuadrados-hasta 3) 14)
(probar "B: suma de cuadrados hasta 10" (suma-de-cuadrados-hasta 10) 385)
(probar "B: suma de cubos hasta 3" (suma-de-cubos-hasta 3) 36)
(probar "B: suma de cubos hasta 10" (suma-de-cubos-hasta 10) 3025)
(probar "B: suma de cubos hasta 0" (suma-de-cubos-hasta 0) 0)
(probar-error "A: op tiene que ser una función" ((acumulacion-hasta 5 0) 2))
