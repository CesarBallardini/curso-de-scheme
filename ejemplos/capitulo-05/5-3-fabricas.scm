; fuentes: CA-ej-fabrica-de-multiplicadores, TSPL-2.6-ej4, PY-sp23-lab11.make-adder, PRE-3.3a, UA-T2-5.5, TLS-eq?-c
; Una fábrica de procedimientos recibe datos y devuelve un procedimiento
; armado con ellos. multiplicador, del ejemplo 1-7-sumador, recibe k y
; devuelve el procedimiento que multiplica por k.
; firma: numero -> (numero -> numero)
(define (multiplicador k)
  (lambda (x) (* k x)))

(define doble (multiplicador 2))
(define triple (multiplicador 3))
(doble 7)                                      ; ⇒ 14
(triple 7)                                     ; ⇒ 21

; La sustitución de ((multiplicador 3) 7), paso a paso. El operador es
; una llamada: da un procedimiento con k reemplazada por 3. Después, ese
; procedimiento se aplica a 7. Cada renglón vale lo mismo.
((multiplicador 3) 7)                          ; ⇒ 21
((lambda (x) (* 3 x)) 7)                       ; ⇒ 21
(* 3 7)                                        ; ⇒ 21

; Lo fabricado no necesita nombre: se pasa directamente.
(map (multiplicador 10) '(1 2 3))              ; ⇒ (10 20 30)

; doblador recibe una función de dos argumentos y devuelve la de uno
; que le pasa el mismo valor dos veces.
; firma: (a a -> b) -> (a -> b)
(define (doblador f)
  (lambda (x) (f x x)))

(define par-doble (doblador cons))
(define lista-doble (doblador list))
(par-doble 'a)                                 ; ⇒ (a . a)
(lista-doble 'a)                               ; ⇒ (a a)
((doblador +) 21)                              ; ⇒ 42
((doblador *) 9)                               ; ⇒ 81

; mayor-que: el predicado «es mayor que n». El nombre no lleva ?
; porque mayor-que no es un predicado: devuelve uno.
; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

((mayor-que 5) 8)                              ; ⇒ #t
((mayor-que 5) 5)                              ; ⇒ #f
(map (mayor-que 0) '(3 -1 0 7))                ; ⇒ (#t #f #f #t)

; igual-a: recibe un valor y devuelve el predicado «es igual a ese
; valor».
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

(map (igual-a 'sal) '(pimienta sal ajo sal))   ; ⇒ (#f #t #f #t)
((igual-a "té") "té")                          ; ⇒ #t
((igual-a '(1 2)) (list 1 2))                  ; ⇒ #t

; igual-a hace lo mismo que equal?, con los argumentos de a uno: es
; equal? currificado.
(equal? 'sal 'ajo)                             ; ⇒ #f
((igual-a 'sal) 'ajo)                          ; ⇒ #f
