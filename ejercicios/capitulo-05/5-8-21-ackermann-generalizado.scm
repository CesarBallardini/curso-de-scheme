; fuentes: C311-a2-13
;;; propuesto
; La suma repite el sucesor, el producto repite la suma y la potencia
; repite el producto. operacion-de-nivel recibe un natural k y devuelve
; la operación de dos naturales de ese nivel:
;   nivel 0: el sucesor de b (a no se usa)   nivel 2: a · b
;   nivel 1: a + b                           nivel 3: a elevado a b
;   nivel 4: la torre de b potencias de a: a^(a^(… ^a))
; Con b = 0 cada nivel da su valor en cero; si no, el nivel k aplica el
; nivel k - 1 a a y al resultado del nivel k con b - 1.
; A. Completar los huecos ... de valor-en-cero y de operacion-de-nivel.
;    ((operacion-de-nivel 3) 2 5)              ; ⇒ 32
;    ((operacion-de-nivel 4) 2 3)              ; ⇒ 16
; B. Definir suma, producto, potencia y torre como niveles, sin lambda.
; C. Escribir diagonal: n ↦ el nivel n aplicado a n y n.
;    (diagonal 2)                              ; ⇒ 4

; El valor del nivel k, para k ≥ 1, cuando b es 0: a + 0, a · 0, a⁰, y
; una torre de cero potencias, que también es 1.
; firma: natural natural -> natural
(define (valor-en-cero k a)
  (cond ((= k 1) ...)
        ((= k 2) ...)
        (else ...)))

; firma: natural -> (natural natural -> natural)
(define (operacion-de-nivel k)
  (define (operacion a b)
    (cond ((= k 0) (+ b 1))
          ((= b 0) (valor-en-cero k a))
          (else ...)))
  operacion)

; firma: natural natural -> natural
(define suma
  ...)

; firma: natural natural -> natural
(define producto
  ...)

; firma: natural natural -> natural
(define potencia
  ...)

; firma: natural natural -> natural
(define torre
  ...)

; firma: natural -> natural
(define (diagonal n)
  ...)
;;; solucion
; firma: natural natural -> natural
(define (valor-en-cero k a)
  (cond ((= k 1) a)
        ((= k 2) 0)
        (else 1)))

; El nivel k con b es el nivel k - 1 de a y el nivel k con b - 1:
; a · b = a + a · (b - 1), a^b = a · a^(b - 1).
; firma: natural -> (natural natural -> natural)
(define (operacion-de-nivel k)
  (define (operacion a b)
    (cond ((= k 0) (+ b 1))
          ((= b 0) (valor-en-cero k a))
          (else ((operacion-de-nivel (- k 1)) a (operacion a (- b 1))))))
  operacion)

; B. Cada una es la función que devuelve operacion-de-nivel.
; firma: natural natural -> natural
(define suma (operacion-de-nivel 1))

; firma: natural natural -> natural
(define producto (operacion-de-nivel 2))

; firma: natural natural -> natural
(define potencia (operacion-de-nivel 3))

; firma: natural natural -> natural
(define torre (operacion-de-nivel 4))

; C. El nivel también es n: crece más rápido que cualquier nivel fijo.
; firma: natural -> natural
(define (diagonal n)
  ((operacion-de-nivel n) n n))
;;; alternativa con-repetida
; El nivel k con b es repetir b veces «el nivel k - 1 con a fijo»,
; empezando por el valor en cero: repetida, del ejemplo
; 5-8-version-repetida, con el nivel anterior como paso.
; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x)
    (if (= n 0)
        x
        ((repetida f (- n 1)) (f x)))))

; firma: natural natural -> natural
(define (valor-en-cero k a)
  (cond ((= k 1) a)
        ((= k 2) 0)
        (else 1)))

; firma: natural -> (natural natural -> natural)
(define (operacion-de-nivel k)
  (if (= k 0)
      (lambda (a b) (+ b 1))
      (lambda (a b)
        ((repetida (lambda (y) ((operacion-de-nivel (- k 1)) a y)) b)
         (valor-en-cero k a)))))

; firma: natural natural -> natural
(define suma (operacion-de-nivel 1))

; firma: natural natural -> natural
(define producto (operacion-de-nivel 2))

; firma: natural natural -> natural
(define potencia (operacion-de-nivel 3))

; firma: natural natural -> natural
(define torre (operacion-de-nivel 4))

; firma: natural -> natural
(define (diagonal n)
  ((operacion-de-nivel n) n n))
;;; alternativa sin-define-interno
; La función devuelta vuelve a pedir su propio nivel a la fábrica.
; firma: natural natural -> natural
(define (valor-en-cero k a)
  (cond ((= k 1) a)
        ((= k 2) 0)
        (else 1)))

; firma: natural -> (natural natural -> natural)
(define (operacion-de-nivel k)
  (lambda (a b)
    (cond ((= k 0) (+ b 1))
          ((= b 0) (valor-en-cero k a))
          (else ((operacion-de-nivel (- k 1))
                 a
                 ((operacion-de-nivel k) a (- b 1)))))))

; firma: natural natural -> natural
(define suma (operacion-de-nivel 1))

; firma: natural natural -> natural
(define producto (operacion-de-nivel 2))

; firma: natural natural -> natural
(define potencia (operacion-de-nivel 3))

; firma: natural natural -> natural
(define torre (operacion-de-nivel 4))

; firma: natural -> natural
(define (diagonal n)
  ((operacion-de-nivel n) n n))
;;; pruebas
(probar "A: devuelve un procedimiento" (procedure? (operacion-de-nivel 2)) #t)
(probar "A: nivel 0, el sucesor de b" ((operacion-de-nivel 0) 9 4) 5)
(probar "A: nivel 1, la suma" ((operacion-de-nivel 1) 7 5) 12)
(probar "A: nivel 2, el producto" ((operacion-de-nivel 2) 6 7) 42)
(probar "A: nivel 3, la potencia" ((operacion-de-nivel 3) 2 5) 32)
(probar "A: nivel 3, otra base" ((operacion-de-nivel 3) 3 4) 81)
(probar "A: nivel 4, la torre" ((operacion-de-nivel 4) 2 3) 16)
(probar "A: con b = 0, el valor en cero"
        (map (lambda (k) ((operacion-de-nivel k) 5 0)) '(0 1 2 3 4))
        '(1 5 0 1 1))
(probar "A: con b = 1, a en todos los niveles desde el 1"
        (map (lambda (k) ((operacion-de-nivel k) 3 1)) '(1 2 3 4))
        '(4 3 3 3))
(probar "A: 2 y 2 dan 4 desde el nivel 1"
        (map (lambda (k) ((operacion-de-nivel k) 2 2)) '(1 2 3 4))
        '(4 4 4 4))
(probar "A: dos niveles a la vez"
        (let ((por (operacion-de-nivel 2))
              (mas (operacion-de-nivel 1)))
          (list (por 4 5) (mas 4 5) (por 3 3)))
        '(20 9 9))
(probar "B: suma" (suma 15 27) 42)
(probar "B: producto" (producto 12 0) 0)
(probar "B: potencia" (potencia 10 3) 1000)
(probar "B: torre de tres" (torre 3 2) 27)
(probar "C: diagonal de 0 a 3" (map diagonal '(0 1 2 3)) '(1 2 4 27))
(probar-error "A: un nivel que no es un número" ((operacion-de-nivel 'tres) 2 2))
