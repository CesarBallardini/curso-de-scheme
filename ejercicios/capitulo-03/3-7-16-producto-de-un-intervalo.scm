; fuentes: CA-3.20, CA-3.17
;;; propuesto
; La potencia factorial descendente de n con k factores es el producto de
; k enteros consecutivos desde n hacia abajo: n · (n - 1) · ... · (n - k + 1).
; Con k = 3 y n = 6, 6 · 5 · 4 = 120. Es la cantidad de maneras de llenar
; k puestos en orden con n candidatos.
; producto-por-descendente: a por los k factores desde n hacia abajo, con
; un proceso iterativo.
; Invariante: (producto-por-descendente a n k) = a · n · (n - 1) · ... · (n - k + 1)
; factorial-descendente: los k factores desde n hacia abajo.
; (factorial-descendente 6 3) ; ⇒ 120

; firma: entero entero natural -> entero
(define (producto-por-descendente a n k)
  ...)

; firma: entero natural -> entero
(define (factorial-descendente n k)
  ...)
;;; solucion
; Invariante: (producto-por-descendente a n k) = a · n · (n - 1) · ... · (n - k + 1)
; firma: entero entero natural -> entero
(define (producto-por-descendente a n k)
  (if (= k 0)
      a
      (producto-por-descendente (* a n) (- n 1) (- k 1))))

; firma: entero natural -> entero
(define (factorial-descendente n k)
  (producto-por-descendente 1 n k))
;;; pruebas
(probar "seis, tres factores" (factorial-descendente 6 3) 120)
(probar "cinco, dos factores" (factorial-descendente 5 2) 20)
(probar "sin factores" (factorial-descendente 9 0) 1)
(probar "n factores es el factorial" (factorial-descendente 5 5) 120)
(probar "pasa por el cero" (factorial-descendente 3 5) 0)
(probar "con a" (producto-por-descendente 10 4 2) 120)
(probar "veinte, diez factores" (factorial-descendente 20 10) 670442572800)
;;; contexto
; El factorial como producto de un intervalo.
(define (producto-de-intervalo desde hasta)
  (if (> desde hasta)
      1
      (* desde (producto-de-intervalo (+ desde 1) hasta))))

(define (factorial n)
  (producto-de-intervalo 1 n))
;;; predecir
(factorial 4)                                  ; ⇒ 24
; El valor de toda la sustitución.
(producto-de-intervalo 1 4)                    ; ⇒ 24
; factorial pasa el trabajo al producto de 1 a 4.
(* 1 (producto-de-intervalo 2 4))              ; ⇒ 24
; 1 no es mayor que 4: queda una multiplicación pendiente.
(* 1 (* 2 (* 3 (* 4 (producto-de-intervalo 5 4))))) ; ⇒ 24
; Tres pasos más, cada uno con su multiplicación pendiente.
(* 1 (* 2 (* 3 (* 4 1))))                      ; ⇒ 24
; 5 es mayor que 4: el intervalo vacío da 1, el neutro de la multiplicación.
(producto-de-intervalo 3 5)                    ; ⇒ 60
; 3 · 4 · 5: los enteros de desde a hasta, los dos incluidos.
(producto-de-intervalo 5 5)                    ; ⇒ 5
; Un intervalo de un solo número.
(producto-de-intervalo 6 2)                    ; ⇒ 1
; Si desde es mayor que hasta, el intervalo es vacío y el producto es 1.
(producto-de-intervalo -3 -1)                  ; ⇒ -6
; (-3) · (-2) · (-1): los enteros negativos también sirven.
(producto-de-intervalo -2 3)                   ; ⇒ 0
; El intervalo incluye el 0.
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera producto-de-intervalo?"   ; ⇒ recursivo
; La llamada es el segundo argumento de *: cada capa espera para multiplicar.
"¿Qué proceso genera producto-por-descendente?" ; ⇒ iterativo
; La multiplicación se hace en el argumento a, antes de llamar.
;;; clasificar
; ¿Qué calcula (producto-de-intervalo desde hasta) si desde <= hasta?
; opciones: hasta! / (desde - 1)!, hasta! - desde!, hasta! / desde!, (hasta - desde)!
"Con 1 <= desde <= hasta, el producto es..."   ; ⇒ hasta! / (desde - 1)!
; Al factorial de hasta le faltan los factores de 1 a desde - 1, que son el factorial de desde - 1. Con 3 y 5: 5! / 2! = 120 / 2 = 60.
