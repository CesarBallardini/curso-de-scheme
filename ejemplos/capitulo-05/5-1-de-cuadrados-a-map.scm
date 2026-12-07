; fuentes: ML-6-ej1, L6-ej10, HtDP2e-mp-16.5, CS017-F07-HW5
; Tres transformaciones de la sección 3.5. Difieren en una sola cosa: la
; cuenta que se le hace al car.

; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l))
            (cuadrados (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (mitades l)
  (if (null? l)
      '()
      (cons (/ (car l) 2)
            (mitades (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sucesores l)
  (if (null? l)
      '()
      (cons (+ (car l) 1)
            (sucesores (cdr l)))))

(cuadrados '(2 5 3))                           ; ⇒ (4 25 9)
(mitades '(2 5 3))                             ; ⇒ (1 5/2 3/2)
(sucesores '(2 5 3))                           ; ⇒ (3 6 4)

; La cuenta pasa a ser un parámetro, f: mapeo es la plantilla
; «transformar» escrita una sola vez.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; Cada transformación es mapeo con su cuenta.
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (mitad x)
  (/ x 2))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

(mapeo cuadrado '(2 5 3))                      ; ⇒ (4 25 9)
(mapeo mitad '(2 5 3))                         ; ⇒ (1 5/2 3/2)
(mapeo sucesor '(2 5 3))                       ; ⇒ (3 6 4)
(mapeo sucesor '())                            ; ⇒ ()

; Y las tres se pueden escribir de nuevo en una línea.
; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (mapeo cuadrado l))

(cuadrados '(7 8))                             ; ⇒ (49 64)

; Otras cuentas, sin escribir otra recursión: el largo de cada lista, el
; valor absoluto, una lambda sin nombre.
(mapeo length '((a b) () (c d e)))             ; ⇒ (2 0 3)
(mapeo abs '(-3 4 -5))                         ; ⇒ (3 4 5)
(mapeo (lambda (x) (* 10 x)) '(1 2 3))         ; ⇒ (10 20 30)

; El elemento nuevo puede ser de otro tipo: de números a booleanos.
(mapeo even? '(1 2 3 4))                       ; ⇒ (#f #t #f #t)

; Puntos del plano como pares (x . y): cada uno, corrido 3 a la derecha.
; firma: (par-de numero numero) -> (par-de numero numero)
(define (corrido-a-la-derecha p)
  (cons (+ (car p) 3) (cdr p)))

(mapeo corrido-a-la-derecha '((0 . 0) (1 . 5) (-3 . 2)))
                                               ; ⇒ ((3 . 0) (4 . 5) (0 . 2))

; Las dos leyes de la sección 3.5 valen para cualquier f: el largo no
; cambia, y mapear una concatenación es concatenar los mapeos.
(length (mapeo mitad '(4 8 15 16)))            ; ⇒ 4
(mapeo cuadrado (append '(1 2) '(3)))          ; ⇒ (1 4 9)
(append (mapeo cuadrado '(1 2)) (mapeo cuadrado '(3)))
                                               ; ⇒ (1 4 9)

; mapeo es map de R5RS con una sola lista (sección 1.8).
(map cuadrado '(2 5 3))                        ; ⇒ (4 25 9)
