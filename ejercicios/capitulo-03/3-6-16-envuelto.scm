; fuentes: CS3-sp92-f-P1a, CS3-sp92-f-P1b
;;; propuesto
; envuelto: x dentro de n pares de paréntesis.
; (envuelto 'k 2) ; ⇒ ((k))
; (envuelto 'k 0) ; ⇒ k

; firma: a natural -> (a o lista)
(define (envuelto x n)
  ...)
;;; solucion
; Para 0, x sin envolver; para n mayor que 0, la lista de un elemento que
; tiene adentro a x envuelto n - 1 veces.
; firma: a natural -> (a o lista)
(define (envuelto x n)
  (if (= n 0)
      x
      (list (envuelto x (- n 1)))))
;;; pruebas
(probar "dos veces" (envuelto 'k 2) '((k)))
(probar "ninguna" (envuelto 'k 0) 'k)
(probar "una" (envuelto 5 1) '(5))
(probar "cuatro" (envuelto 'a 4) '((((a)))))
(probar "la vacía envuelta" (envuelto '() 1) '(()))
;;; contexto
; Otra función que genera desde un número, para describir qué devuelve.
(define (misterio x n)
  (if (= n 0)
      x
      (list x (misterio x (- n 1)))))
;;; predecir
(misterio 'k 0)                                ; ⇒ k
; El caso base: x sin cambios.
(misterio 'k 1)                                ; ⇒ (k k)
; La lista de x y (misterio 'k 0), que es k.
(misterio 'k 2)                                ; ⇒ (k (k k))
; La lista de x y el valor de la fila anterior.
(misterio 'k 3)                                ; ⇒ (k (k (k k)))
; Cada nivel agrega una k y un par de paréntesis.
;;; clasificar
; opciones: n, n + 1, 2n, 2 elevado a n
"¿Cuántas k tiene (misterio 'k n)?" ; ⇒ n + 1
; Cada llamada con n mayor que 0 agrega una k, y el caso base agrega la última.
