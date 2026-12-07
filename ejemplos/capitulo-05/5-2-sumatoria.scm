; fuentes: L6-ej6, L6-ej7, CHI-RAM-3, UA-T2-5.4, 61A-N2, FRSF-fos-combina, TEC-EX-10, C211-24-Lec16, UCO-T4-EJ2, SICP-ej-sumatoria-general
; Tres sumas entre dos cotas, a y b. Si a es mayor que b, no hay
; términos y la suma vale 0.

; a + (a + 1) + ... + b
; firma: entero entero -> entero
(define (suma-de-enteros a b)
  (if (> a b)
      0
      (+ a
         (suma-de-enteros (+ a 1) b))))

; a² + (a + 1)² + ... + b²
; firma: entero entero -> entero
(define (suma-de-cuadrados a b)
  (if (> a b)
      0
      (+ (* a a)
         (suma-de-cuadrados (+ a 1) b))))

; 1/(1·3) + 1/(5·7) + 1/(9·11) + ..., de 4 en 4 desde a hasta b.
; firma: entero entero -> racional
(define (suma-de-la-serie a b)
  (if (> a b)
      0
      (+ (/ 1 (* a (+ a 2)))
         (suma-de-la-serie (+ a 4) b))))

(suma-de-enteros 1 10)                         ; ⇒ 55
(suma-de-cuadrados 1 4)                        ; ⇒ 30
(suma-de-la-serie 1 9)                         ; ⇒ 1289/3465
(suma-de-enteros 5 4)                          ; ⇒ 0

; Las tres difieren en dos lugares: el término que se suma (a, a·a,
; 1/(a(a+2))) y cómo se pasa al siguiente (a + 1 o a + 4). Los dos pasan
; a ser parámetros, termino y siguiente.
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; Las tres sumas, como casos particulares: cada una dice su término y su
; paso con una lambda sin nombre.
; firma: entero entero -> entero
(define (suma-de-enteros a b)
  (sumatoria (lambda (i) i) a (lambda (i) (+ i 1)) b))

; firma: entero entero -> entero
(define (suma-de-cuadrados a b)
  (sumatoria (lambda (i) (* i i)) a (lambda (i) (+ i 1)) b))

; firma: entero entero -> racional
(define (suma-de-la-serie a b)
  (sumatoria (lambda (i) (/ 1 (* i (+ i 2)))) a (lambda (i) (+ i 4)) b))

; Dan lo mismo que antes.
(suma-de-enteros 1 10)                         ; ⇒ 55
(suma-de-cuadrados 1 4)                        ; ⇒ 30
(suma-de-la-serie 1 9)                         ; ⇒ 1289/3465
(suma-de-enteros 5 4)                          ; ⇒ 0

; Otras sumas, sin escribir otra recursión: la de los cubos y la de los
; impares de 1 a 9.
(sumatoria (lambda (i) (* i i i)) 1 (lambda (i) (+ i 1)) 3) ; ⇒ 36
(sumatoria (lambda (i) i) 1 (lambda (i) (+ i 2)) 9) ; ⇒ 25

; Ocho veces la serie se acerca a π, despacio: con 250 términos todavía
; no llega a 3,14.
(< 3.13 (* 8 (suma-de-la-serie 1 1000)) 3.15)  ; ⇒ #t

; Con el paso fijo en 1, la función que se suma es lo único que cambia:
; f(a) + f(a + 1) + ... + f(b).
; firma: (entero -> numero) entero entero -> numero
(define (suma-de-valores f a b)
  (sumatoria f a (lambda (i) (+ i 1)) b))

(suma-de-valores abs -2 2)                     ; ⇒ 6
(suma-de-valores (lambda (i) (/ 1 i)) 1 4)     ; ⇒ 25/12

; Un paso más: también la operación y el valor de partida pueden ser
; parámetros. acumulado combina n, n − 1, ..., 1 con op, empezando por
; inicial: (op n (op (- n 1) ... (op 1 inicial))).
; firma: (natural a -> a) a natural -> a
(define (acumulado op inicial n)
  (if (= n 0)
      inicial
      (op n (acumulado op inicial (- n 1)))))

(acumulado + 0 10)                             ; ⇒ 55
(acumulado * 1 5)                              ; ⇒ 120
(acumulado cons '() 4)                         ; ⇒ (4 3 2 1)
(acumulado (lambda (i s) (+ (* i i) s)) 0 4)   ; ⇒ 30
