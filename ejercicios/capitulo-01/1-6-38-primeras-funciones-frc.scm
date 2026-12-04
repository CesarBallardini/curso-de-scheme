; fuentes: FRC-U4-d
;;; propuesto
; 1. menor-del-par recibe un par de números (a . b) y devuelve el menor.
(define (menor-del-par par)
  ...)
; 2. maximo-de-dos y maximo-de-tres devuelven el mayor de sus argumentos,
;    sin usar max. maximo-de-tres usa maximo-de-dos.
(define (maximo-de-dos a b)
  ...)
(define (maximo-de-tres a b c)
  ...)
; 3. paridad recibe un entero y devuelve la cadena "par" o "impar".
(define (paridad n)
  ...)
; 4. cuadrado-mayor? recibe dos números y responde si el cuadrado del
;    primero es mayor que el cuadrado del segundo.
(define (cuadrado-mayor? a b)
  ...)
; 5. vecinos recibe un entero y devuelve el par de su anterior y su
;    posterior: (vecinos 5) ⇒ (4 . 6).
(define (vecinos n)
  ...)
;;; solucion
(define (menor-del-par par)
  (if (< (car par) (cdr par))
      (car par)
      (cdr par)))

(define (maximo-de-dos a b)
  (if (> a b) a b))

(define (maximo-de-tres a b c)
  (maximo-de-dos a (maximo-de-dos b c)))

(define (paridad n)
  (if (even? n) "par" "impar"))

(define (cuadrado-mayor? a b)
  (> (* a a) (* b b)))

(define (vecinos n)
  (cons (- n 1) (+ n 1)))
;;; pruebas
(probar "menor de (3 . 8)" (menor-del-par '(3 . 8)) 3)
(probar "menor de (8 . 3)" (menor-del-par '(8 . 3)) 3)
(probar "máximo de 4 y 9" (maximo-de-dos 4 9) 9)
(probar "máximo de 9 y 4" (maximo-de-dos 9 4) 9)
(probar "máximo de 2, 7 y 5" (maximo-de-tres 2 7 5) 7)
(probar "máximo de 7, 2 y 5" (maximo-de-tres 7 2 5) 7)
(probar "máximo de 2, 5 y 7" (maximo-de-tres 2 5 7) 7)
(probar "paridad de 10" (paridad 10) "par")
(probar "paridad de -3" (paridad -3) "impar")
(probar "(-5)² > 4²" (cuadrado-mayor? -5 4) #t)
(probar "3² > (-4)²" (cuadrado-mayor? 3 -4) #f)
(probar "3² > 3²" (cuadrado-mayor? 3 3) #f)
(probar "vecinos de 5" (vecinos 5) '(4 . 6))
(probar "vecinos de 0" (vecinos 0) '(-1 . 1))
