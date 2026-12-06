; fuentes: CA-ej-nim-estado, CA-ej-nim-guardian, CA-ej-cat-socks-model, CA-ej-nim-digitos, CA-ej-nim-potencias
; El estado de un juego de dos montones de fichas. Primero, lo que se le
; pregunta y lo que se le pide (la interfaz); después, tres maneras de
; guardarlo (las representaciones). El programa que usa la interfaz es
; el mismo con las tres.

; Primera representación: un número de dos cifras. La de las decenas es
; el montón 1 y la de las unidades, el montón 2 (hasta 9 fichas cada uno).
; firma: natural natural -> estado
(define (crea-estado a b)
  (+ (* 10 a) b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (quotient estado 10)
      (remainder estado 10)))

; Lo que sigue usa solo crea-estado y fichas-en: no sabe cómo se guarda
; el estado.

; estado-sin-fichas: el estado que queda al sacar cantidad fichas del
; montón. Es un estado nuevo; el que recibe no cambia.
; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; terminado?: si no queda ninguna ficha.
; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

(define inicio (crea-estado 3 5))

inicio                                         ; ⇒ 35
(fichas-en inicio 2)                           ; ⇒ 5
(total-de-fichas inicio)                       ; ⇒ 8
(estado-sin-fichas inicio 2 1)                 ; ⇒ 15
(fichas-en (estado-sin-fichas inicio 2 1) 1)   ; ⇒ 1
(terminado? (estado-sin-fichas (estado-sin-fichas inicio 3 1) 5 2)) ; ⇒ #t
inicio                                         ; ⇒ 35

; Segunda representación: el número 2^a * 3^b. Como 2 y 3 son primos,
; a es la cantidad de veces que 2 divide al número, y b, la de 3.
; multiplicidad: cuántas veces d divide a n (n positivo).
; firma: natural natural -> natural
(define (multiplicidad d n)
  (if (= (remainder n d) 0)
      (+ 1 (multiplicidad d (quotient n d)))
      0))

; firma: natural natural -> estado
(define (crea-estado a b)
  (* (expt 2 a) (expt 3 b)))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (multiplicidad 2 estado)
      (multiplicidad 3 estado)))

; estado-sin-fichas, total-de-fichas y terminado? no cambian: usan las
; definiciones nuevas de crea-estado y fichas-en.
(define inicio (crea-estado 3 5))

inicio                                         ; ⇒ 1944
(fichas-en inicio 2)                           ; ⇒ 5
(total-de-fichas inicio)                       ; ⇒ 8
(estado-sin-fichas inicio 2 1)                 ; ⇒ 486
(fichas-en (estado-sin-fichas inicio 2 1) 1)   ; ⇒ 1
(terminado? (estado-sin-fichas (estado-sin-fichas inicio 3 1) 5 2)) ; ⇒ #t

; El mismo número es otro estado en otra representación: 12 era un
; montón de 1 y otro de 2; ahora es 2 * 2 * 3, un montón de 2 y otro de 1.
(fichas-en 12 1)                               ; ⇒ 2
(fichas-en 12 2)                               ; ⇒ 1

; Tercera representación: un par, con el montón 1 en el car y el
; montón 2 en el cdr.
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

(define inicio (crea-estado 3 5))

inicio                                         ; ⇒ (3 . 5)
(fichas-en inicio 2)                           ; ⇒ 5
(total-de-fichas inicio)                       ; ⇒ 8
(estado-sin-fichas inicio 2 1)                 ; ⇒ (1 . 5)
(fichas-en (estado-sin-fichas inicio 2 1) 1)   ; ⇒ 1
(terminado? (estado-sin-fichas (estado-sin-fichas inicio 3 1) 5 2)) ; ⇒ #t

; Con el par no hay tope de 9 fichas.
(total-de-fichas (crea-estado 25 40))          ; ⇒ 65
