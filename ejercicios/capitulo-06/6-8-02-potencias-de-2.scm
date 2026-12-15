; fuentes: L3-ej7, TAPL-2.4-induccion, TAPL-3.3-induccion
; Demostrar, por inducción sobre n, que para todo natural n
;   (suma-de-potencias-de-2 n) = (- (expt 2 (+ n 1)) 1),
; es decir, 2⁰ + 2¹ + … + 2ⁿ = 2ⁿ⁺¹ − 1.
;;; contexto
; suma-de-potencias-de-2: la suma de las potencias de 2, de 2⁰ a 2ⁿ.
; firma: natural -> natural
(define (suma-de-potencias-de-2 n)
  (if (= n 0)
      1
      (+ (suma-de-potencias-de-2 (- n 1)) (expt 2 n))))

; El testigo de las filas «escribir»: el paso, con n = 5.
(define n 5)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; El caso base, n = 0. Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-de-potencias-de-2, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-potencias-de-2 0) = 1"                                          ; ⇒ definición de suma-de-potencias-de-2
; La primera rama del if: la suma de la única potencia, 2⁰.
"1 = (- (expt 2 (+ 0 1)) 1)"                                              ; ⇒ aritmética
; 2¹ − 1 es 1.
;;; clasificar
; El paso: n mayor que 0, y la hipótesis inductiva para n − 1,
;   (suma-de-potencias-de-2 (- n 1)) = (- (expt 2 n) 1).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-de-potencias-de-2, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-potencias-de-2 n) = (+ (suma-de-potencias-de-2 (- n 1)) (expt 2 n))" ; ⇒ definición de suma-de-potencias-de-2
; La segunda rama del if, porque n no es 0.
"(+ (suma-de-potencias-de-2 (- n 1)) (expt 2 n)) = (+ (- (expt 2 n) 1) (expt 2 n))" ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por lo que la hipótesis dice que vale.
"(+ (- (expt 2 n) 1) (expt 2 n)) = (- (expt 2 (* 2 n)) 1)"                 ; ⇒ no vale
; 2ⁿ + 2ⁿ es dos veces 2ⁿ, no 2 elevado a 2n: con n = 3, 8 + 8 es 16, no 64.
"(+ (- (expt 2 n) 1) (expt 2 n)) = (- (* 2 (expt 2 n)) 1)"                 ; ⇒ aritmética
; Juntar los dos 2ⁿ.
"(- (* 2 (expt 2 n)) 1) = (- (expt 2 (+ n 1)) 1)"                          ; ⇒ aritmética
; 2 · 2ⁿ es 2ⁿ⁺¹.
"(suma-de-potencias-de-2 n) = (- (expt 2 (+ n 1)) 1)"                      ; ⇒ no vale
; Como primer paso, no vale: es lo que se quiere demostrar para n, y la hipótesis inductiva solo lo da para n − 1. Usarlo como justificación es un razonamiento circular.
;;; escribir
; Con el testigo del contexto, n = 5.
; ? Lo que queda de (suma-de-potencias-de-2 n) después de aplicar la
;   definición, con la llamada recursiva todavía sin reemplazar.
(+ (suma-de-potencias-de-2 (- n 1)) (expt 2 n))
; La segunda rama del if: con n = 5, la suma de 2⁰ a 2⁴ más 2⁵, 31 + 32 = 63.
; ? Lo que la hipótesis inductiva dice que vale (suma-de-potencias-de-2 (- n 1)),
;   escrito con expt.
(- (expt 2 n) 1)
; La fórmula para n − 1: 2 elevado a (n − 1) + 1, que es 2ⁿ, menos 1. Con n = 5, 31. Una respuesta con (expt 2 (+ n 1)) usa la fórmula de n, no la de n − 1, y da 63.
;;; predecir
; La propiedad, comprobada en los naturales de 0 a 100.
(vale-hasta? (lambda (k) (= (suma-de-potencias-de-2 k) (- (expt 2 (+ k 1)) 1))) 100) ; ⇒ #t
; Ciento un casos, y ninguno falla; la demostración de las tablas vale para todos.
