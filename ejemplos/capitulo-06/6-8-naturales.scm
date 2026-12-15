; fuentes: L3-ej8, CA-2.2, CA-ej-cuadrado-por-induccion, PRE-4.2, TFP-ej-sin-bottom, PLLC-ej-induccion-estructural, MIC-ej-origenes
; Dos funciones sobre los naturales, y lo que se demuestra de ellas por
; inducción. Las formas comprueban cada paso de la demostración en un
; caso; la demostración vale para todos los naturales.

; factorial, de la sección 1.8.
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; Lo que se demuestra: (factorial n) es n!, el producto 1 · 2 · … · n,
; para todo natural n. El producto de ningún número, 0!, es 1.

; El caso base, n = 0: la primera rama del if.
(factorial 0)                                  ; ⇒ 1

; El paso, con n = 6. La segunda rama del if deja la llamada sobre n - 1:
(define n 6)
(factorial n)                                  ; ⇒ 720
(* n (factorial (- n 1)))                      ; ⇒ 720
; la hipótesis inductiva dice que esa llamada da (n - 1)! = 1 · 2 · 3 · 4 · 5:
(* n (* 1 2 3 4 5))                            ; ⇒ 720
; y la aritmética reúne el producto de 1 a n, que es n!.
(* 1 2 3 4 5 6)                                ; ⇒ 720

; cuadrado-por-sumas: el cuadrado de n, sumando el impar 2n - 1 al
; cuadrado de n - 1. Usa solo sumas, restas y el doble.
; firma: natural -> natural
(define (cuadrado-por-sumas n)
  (if (= n 0)
      0
      (+ (cuadrado-por-sumas (- n 1)) (- (* 2 n) 1))))

(cuadrado-por-sumas 7)                         ; ⇒ 49
(map cuadrado-por-sumas '(0 1 2 3 4 5 6))      ; ⇒ (0 1 4 9 16 25 36)

; El paso, con n = 7. La definición da el cuadrado de 6 más 2 · 7 - 1;
; la hipótesis inductiva dice que el cuadrado de 6 es 36:
(+ (* 6 6) (- (* 2 7) 1))                      ; ⇒ 49
; y el álgebra, (n - 1)² + 2n - 1 = n² - 2n + 1 + 2n - 1 = n², da 7².
(* 7 7)                                        ; ⇒ 49

; Probar en muchos casos. vale-hasta? comprueba una propiedad en cada
; natural de 0 a n.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))

(vale-hasta? (lambda (k) (= (cuadrado-por-sumas k) (* k k))) 200) ; ⇒ #t
(vale-hasta? (lambda (k) (= (factorial (+ k 1)) (* (+ k 1) (factorial k)))) 60) ; ⇒ #t

; Muchos casos no son una demostración. primo? es la del ejercicio 2-5-02.
; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; k² + k + 41 es primo para los cuarenta naturales de 0 a 39 ...
(vale-hasta? (lambda (k) (primo? (+ (* k k) k 41))) 39) ; ⇒ #t
; ... y no para 40: 40² + 40 + 41 = 1681, que es 41 · 41.
(primo? (+ (* 40 40) 40 41))                   ; ⇒ #f
(* 41 41)                                      ; ⇒ 1681
