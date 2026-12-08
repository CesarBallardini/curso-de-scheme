; fuentes: CS3-sp94-f-P2, CS3-sp01-mt1-P5c, CS3-sp01-mt1-P5d, CS3-fa02-f-P1f
;;; propuesto
; repetida, como en el ejemplo 5-8-version-repetida, ya está escrita.
; Ninguna de estas funciones se llama a sí misma.
; A. uno-hasta: la lista de los enteros de 1 a b, aplicando b veces, a
;    la lista vacía, una función que agrega al final el número que sigue.
;    (uno-hasta 4)                    ; ⇒ (1 2 3 4)
; B. enteros-entre: la lista de los enteros de a a b, con 1 <= a <= b,
;    a partir de (uno-hasta b).
;    (enteros-entre 3 6)              ; ⇒ (3 4 5 6)
; C. tirada-anotada: recibe un par (semilla . cuenta), tira un dado con
;    (aleatorio semilla 6), que da (k . semilla-siguiente) con k entre 0
;    y 5 (la cara k + 1), y devuelve el par (semilla-siguiente . cuenta),
;    con la cuenta aumentada en 1 si salió un seis.
;    (tirada-anotada (cons 2026 0))   ; ⇒ (34067789 . 1)
;    cantidad-de-seises: cuántos seis salen en n tiradas, empezando por
;    la semilla dada, con repetida y tirada-anotada.
;    (cantidad-de-seises 12 2026)     ; ⇒ 3

; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta b)
  ...)

; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (enteros-entre a b)
  ...)

; firma: (par-de semilla natural) -> (par-de semilla natural)
(define (tirada-anotada par)
  ...)

; firma: natural semilla -> natural
(define (cantidad-de-seises n semilla)
  ...)
;;; solucion
; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

; El que sigue es el largo más uno: la lista tiene 1, 2, ..., largo.
; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta b)
  ((repetida (lambda (l) (append l (list (+ (length l) 1)))) b)
   '()))

; Los a - 1 primeros sobran: se sacan con cdr, a - 1 veces.
; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (enteros-entre a b)
  ((repetida cdr (- a 1)) (uno-hasta b)))

; firma: (par-de semilla natural) -> (par-de semilla natural)
(define (tirada-anotada par)
  (let ((sorteo (aleatorio (car par) 6)))
    (cons (cdr sorteo)
          (if (= (car sorteo) 5)
              (+ (cdr par) 1)
              (cdr par)))))

; La semilla viaja en el par de una tirada a la siguiente.
; firma: natural semilla -> natural
(define (cantidad-de-seises n semilla)
  (cdr ((repetida tirada-anotada n) (cons semilla 0))))
;;; alternativa adelante-y-reverse
; Agregar adelante es más barato que al final: la lista sale de b a 1 y
; se da vuelta una sola vez. El que sigue sigue siendo el largo más uno.
; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta b)
  (reverse ((repetida (lambda (l) (cons (+ (length l) 1) l)) b)
            '())))

; Cada número de 1 a b - a + 1, corrido a - 1 lugares.
; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (enteros-entre a b)
  (map (lambda (k) (+ k (- a 1))) (uno-hasta (+ (- b a) 1))))

; firma: (par-de semilla natural) -> (par-de semilla natural)
(define (tirada-anotada par)
  (let ((sorteo (aleatorio (car par) 6)))
    (cons (cdr sorteo)
          (+ (cdr par) (if (= (car sorteo) 5) 1 0)))))

; firma: natural semilla -> natural
(define (cantidad-de-seises n semilla)
  (cdr ((repetida tirada-anotada n) (cons semilla 0))))
;;; alternativa recursivas
; Las versiones de primer orden, con recursión, para comparar: cada una
; pasa a mano lo que repetida pasaba sola.
; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta b)
  (let desde ((i 1))
    (if (> i b)
        '()
        (cons i (desde (+ i 1))))))

; firma: natural-positivo natural -> (lista-de natural-positivo)
(define (enteros-entre a b)
  (if (> a b)
      '()
      (cons a (enteros-entre (+ a 1) b))))

; firma: (par-de semilla natural) -> (par-de semilla natural)
(define (tirada-anotada par)
  (let ((sorteo (aleatorio (car par) 6)))
    (cons (cdr sorteo)
          (if (= (car sorteo) 5)
              (+ (cdr par) 1)
              (cdr par)))))

; firma: natural semilla -> natural
(define (cantidad-de-seises n semilla)
  (if (= n 0)
      0
      (let ((sorteo (aleatorio semilla 6)))
        (+ (if (= (car sorteo) 5) 1 0)
           (cantidad-de-seises (- n 1) (cdr sorteo))))))
;;; pruebas
(probar "A: uno-hasta 4" (uno-hasta 4) '(1 2 3 4))
(probar "A: uno-hasta 1" (uno-hasta 1) '(1))
(probar "A: uno-hasta 0" (uno-hasta 0) '())
(probar "A: uno-hasta 10" (uno-hasta 10) '(1 2 3 4 5 6 7 8 9 10))
(probar "B: de 3 a 6" (enteros-entre 3 6) '(3 4 5 6))
(probar "B: de 1 a 4" (enteros-entre 1 4) '(1 2 3 4))
(probar "B: de 5 a 5" (enteros-entre 5 5) '(5))
(probar "B: de 7 a 12" (enteros-entre 7 12) '(7 8 9 10 11 12))
(probar "C: una tirada con seis" (tirada-anotada (cons 2026 0)) '(34067789 . 1))
(probar "C: la cuenta se suma a la que había" (tirada-anotada (cons 2026 3)) '(34067789 . 4))
(probar "C: una tirada sin seis" (tirada-anotada (cons 7 5)) '(134456 . 5))
(probar "C: dos tiradas"
        (tirada-anotada (tirada-anotada (cons 2026 0)))
        '(1346696428 . 1))
(probar "C: 12 tiradas desde 2026" (cantidad-de-seises 12 2026) 3)
(probar "C: 6 tiradas desde 2026" (cantidad-de-seises 6 2026) 2)
(probar "C: 10 tiradas desde 42" (cantidad-de-seises 10 42) 2)
(probar "C: 600 tiradas desde 1" (cantidad-de-seises 600 1) 101)
(probar "C: cero tiradas, cero seis" (cantidad-de-seises 0 2026) 0)
(probar "C: la misma semilla da la misma cuenta"
        (= (cantidad-de-seises 60 7) (cantidad-de-seises 60 7))
        #t)
(probar-error "C: el par tiene la semilla en el car" (tirada-anotada (cons 'dado 0)))
;;; contexto
; repetida, como en el ejemplo 5-8-version-repetida, y sucesor.
; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))
;;; clasificar
; ¿Tiene sentido (repetida f 4)? Tiene sentido si hay algún dato x
; para el que ((repetida f 4) x) no da un error.
; opciones: tiene sentido, no tiene sentido
cdr                                            ; ⇒ tiene sentido
; El cdr de una lista es una lista: con cuatro elementos o más, ((repetida cdr 4) '(a b c d e)) da (e).
car                                            ; ⇒ tiene sentido
; El car de una lista no siempre es una lista, pero puede serlo: ((repetida car 4) '((((sol))))) da sol.
sucesor                                        ; ⇒ tiene sentido
; Recibe un número y devuelve un número: ((repetida sucesor 4) 0) da 4.
list                                           ; ⇒ tiene sentido
; list recibe cualquier cosa, también una lista: ((repetida list 4) 'x) da ((((x)))).
length                                         ; ⇒ no tiene sentido
; length devuelve un número, y la segunda vez recibe ese número, que no es una lista.
(lambda (x) (* x x))                           ; ⇒ tiene sentido
; El cuadrado de un número es un número: ((repetida (lambda (x) (* x x)) 4) 2) da 65536.
even?                                          ; ⇒ no tiene sentido
; even? devuelve un booleano, y even? de un booleano es un error.
not                                            ; ⇒ tiene sentido
; not recibe cualquier valor y devuelve un booleano, que not también recibe: cuatro negaciones dejan #t como #t.
cons                                           ; ⇒ no tiene sentido
; repetida aplica su función a un solo argumento, y cons recibe dos.
reverse                                        ; ⇒ tiene sentido
; Dar vuelta una lista da una lista; cuatro vueltas la dejan como estaba.
(lambda (s) (aleatorio s 6))                   ; ⇒ no tiene sentido
; Recibe una semilla, un número, pero devuelve un par (k . semilla-siguiente): la segunda vez, aleatorio recibe un par como semilla. Tirar un dado cuatro veces necesita otro paso, como tirada-anotada.
(lambda (s) (cdr (aleatorio s 6)))             ; ⇒ tiene sentido
; De semilla a semilla: no da error, pero pierde las cuatro caras, que quedaban en el car.
symbol->string                                 ; ⇒ no tiene sentido
; Devuelve una cadena, y la segunda vez recibe una cadena en lugar de un símbolo.
(lambda (x) 'sol)                              ; ⇒ tiene sentido
; Una función constante acepta cualquier cosa, también su propio resultado: da sol.
;;; predecir
(map (lambda (n) ((repetida sucesor n) n)) '(1 2 3))
                                               ; ⇒ (2 4 6)
; Cada n se suma consigo mismo: n veces el sucesor de n es 2n.
(map (lambda (n) ((repetida sucesor 3) n)) '(1 2 3))
                                               ; ⇒ (4 5 6)
; Ahora la cantidad de veces es fija: a cada uno se le suma 3.
(map (repetida sucesor 2) '(0 10))             ; ⇒ (2 12)
; (repetida sucesor 2) ya es una función de un argumento, y map la recibe sin envolverla en una lambda.
(map (lambda (n) ((repetida (lambda (x) (* 2 x)) n) 1)) '(0 1 2 3 4))
                                               ; ⇒ (1 2 4 8 16)
; El doble de 1, n veces: 2 a la n. Con n = 0, 1 queda como está.
(map (lambda (f) ((repetida f 2) 3)) (list sucesor - (lambda (x) (* x x))))
                                               ; ⇒ (5 3 81)
; Ahora varía la función: 3 + 1 + 1, el opuesto del opuesto, y el cuadrado del cuadrado.
((repetida (lambda (s) (aleatorio s 6)) 1) 7)  ; ⇒ (2 . 134456)
; Una sola vez no hay problema: el par de la cara (2, el 3 del dado) y la semilla siguiente.
((repetida (lambda (s) (aleatorio s 6)) 2) 7)  ; ⇒ error
; La segunda vez, aleatorio recibe el par como semilla, y no es un número.
