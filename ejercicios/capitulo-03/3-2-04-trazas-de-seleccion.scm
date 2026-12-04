; fuentes: ML-3.1, ML-3.2, ML-3.3, ML-3.6
; n-esimo, de la sección, sobre tres listas: una de cadenas, una de pares
; con punto y una armada con cons.
;;; contexto
(define (n-esimo l n)
  (cond ((= n 0) (car l))
        (else (n-esimo (cdr l) (- n 1)))))
(define provincias '("Salta" "Jujuy" "Chaco" "Formosa" "Misiones"))
(define puntos '((0 . 0) (3 . 4) (6 . 8)))
;;; predecir
(n-esimo provincias 3)                         ; ⇒ "Formosa"
; La llamada original. Las tres filas siguientes son las llamadas que hace, una por paso.
(n-esimo '("Jujuy" "Chaco" "Formosa" "Misiones") 2) ; ⇒ "Formosa"
; Primer paso: la lista pierde "Salta" y el número baja de 3 a 2. El valor no cambia.
(n-esimo '("Chaco" "Formosa" "Misiones") 1)    ; ⇒ "Formosa"
; Segundo paso: sin "Jujuy", el número baja a 1.
(n-esimo '("Formosa" "Misiones") 0)            ; ⇒ "Formosa"
; Tercer paso: con 0, la respuesta es el car. Cada paso de la traza vale lo mismo que la llamada original.
(n-esimo puntos 1)                             ; ⇒ (3 . 4)
; El elemento de la posición 1 es un par con punto, y se devuelve entero.
(car (n-esimo puntos 2))                       ; ⇒ 6
; El elemento de la posición 2 es (6 . 8), y su car es 6.
(cdr (n-esimo puntos 0))                       ; ⇒ 0
; El primer punto es (0 . 0); su cdr es 0, un número, no una lista.
(n-esimo (cons 'a (cons 'b (cons 'c '()))) 2)  ; ⇒ c
; La lista armada con cons es (a b c): da igual cómo se escribió.
(n-esimo puntos 3)                             ; ⇒ error
; puntos tiene tres elementos, en las posiciones 0, 1 y 2: la cuarta llamada recibe la vacía con n en 0, y pide su car.
;;; clasificar
; ¿Cuántas llamadas a n-esimo hace cada expresión, contando la primera?
; opciones: 1, 2, 3, 4, 5
"(n-esimo provincias 3)"                       ; ⇒ 4
; Una por cada valor de n: 3, 2, 1 y 0.
"(n-esimo provincias 0)"                       ; ⇒ 1
; Con 0, la primera llamada responde.
"(n-esimo puntos 2)"                           ; ⇒ 3
; n pasa por 2, 1 y 0: la cantidad de llamadas es n + 1, sin importar el largo de la lista.
