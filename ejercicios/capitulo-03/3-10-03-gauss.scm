; fuentes: CA-4.1
;;; propuesto
; suma-hasta, ya escrita: 1 + 2 + ... + n, sumando de a uno.
; suma-de-gauss: el mismo número, sin recorrer de 1 a n. Se junta el
; primero con el último, el segundo con el penúltimo, y así: cada par
; suma n + 1. Con n par hay n/2 pares; con n impar, (n - 1)/2 pares y el
; del medio, (n + 1)/2, que queda sin pareja. Escribirla con esos dos
; casos, con quotient y sin /.
; suma-entre: m + (m + 1) + ... + n, para enteros m <= n + 1 (con
; m = n + 1 no hay términos, y vale 0), con la misma idea: cada par, el
; primero con el último, suma m + n.
; (suma-de-gauss 10) ; ⇒ 55
; (suma-entre 10 20) ; ⇒ 165

; firma: natural -> natural
(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))

; firma: natural -> natural
(define (suma-de-gauss n)
  ...)

; firma: entero entero -> entero
(define (suma-entre m n)
  ...)
;;; solucion
; firma: natural -> natural
(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))

; Cada par, el primero con el último, suma n + 1. Con n impar, el del
; medio queda solo.
; firma: natural -> natural
(define (suma-de-gauss n)
  (if (even? n)
      (* (quotient n 2) (+ n 1))
      (+ (* (quotient (- n 1) 2) (+ n 1))
         (quotient (+ n 1) 2))))

; Hay n - m + 1 términos, y cada par suma m + n. El producto de los dos
; es siempre par: si la cantidad de términos es impar, m + n es par.
; firma: entero entero -> entero
(define (suma-entre m n)
  (quotient (* (+ (- n m) 1) (+ m n)) 2))
;;; alternativa con-triangular
; firma: natural -> natural
(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))

; La fórmula de la sección 3.10, que cuenta cada número dos veces: la
; suma al derecho más la suma al revés son n columnas de n + 1.
; firma: natural -> natural
(define (suma-de-gauss n)
  (/ (* n (+ n 1)) 2))

; De m a n es de 1 a n, menos de 1 a m - 1. La fórmula vale también con
; enteros negativos.
; firma: entero entero -> entero
(define (suma-entre m n)
  (- (suma-de-gauss n) (suma-de-gauss (- m 1))))
;;; pruebas
(define (de-cero-a n)
  (if (< n 0)
      '()
      (append (de-cero-a (- n 1)) (list n))))

(probar "de 0 a 20, como la suma recursiva"
        (map suma-de-gauss (de-cero-a 20))
        (map suma-hasta (de-cero-a 20)))
(probar "cero" (suma-de-gauss 0) 0)
(probar "uno" (suma-de-gauss 1) 1)
(probar "par" (suma-de-gauss 100) 5050)
(probar "impar" (suma-de-gauss 101) 5151)
(probar "da un entero exacto" (exact? (suma-de-gauss 7)) #t)
(probar "un millón" (suma-de-gauss 1000000) 500000500000)
(probar "de 1 a 100" (suma-entre 1 100) 5050)
(probar "de 10 a 20" (suma-entre 10 20) 165)
(probar "un solo término" (suma-entre 7 7) 7)
(probar "sin términos" (suma-entre 8 7) 0)
(probar "con negativos" (suma-entre -3 3) 0)
(probar "de -10 a -1" (suma-entre -10 -1) -55)
(probar "como la diferencia de dos sumas"
        (suma-entre 21 40)
        (- (suma-hasta 40) (suma-hasta 20)))
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las sumas de (suma-hasta n), según n." ; ⇒ lineal
; Una suma por cada número de 1 a n.
"Las operaciones de (suma-de-gauss n), según n." ; ⇒ constante
; Unas pocas sumas, una multiplicación y un quotient, sea cual sea n. (Con números enormes, cada operación cuesta más; con los de este capítulo, un paso.)
