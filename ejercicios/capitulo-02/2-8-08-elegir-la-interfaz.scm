; fuentes: CA-6.1
; En un juego, dos jugadores sacan por turno de una a tres fichas de una
; pila. Hay dos interfaces posibles para la jugada. Decidir de cuál de las
; dos es cierta cada afirmación.
;;; contexto
; Interfaz A: una sola operación, con un parámetro restringido.
; firma: numero numero -> numero
; precondición: 1 <= n <= 3, y n <= pila.
(define (pila-tras-jugada pila n)
  (- pila n))

; Interfaz B: tres operaciones, sin parámetro.
; firma: numero -> numero   (las tres)
; precondición: la pila tiene por lo menos 1, 2 o 3 fichas.
(define (sin-una pila) (- pila 1))
(define (sin-dos pila) (- pila 2))
(define (sin-tres pila) (- pila 3))
;;; predecir
(pila-tras-jugada 10 2)                        ; ⇒ 8
(sin-dos 10)                                   ; ⇒ 8
(pila-tras-jugada 10 5)                        ; ⇒ 5
; Nada impide la jugada de cinco fichas: solo la precondición la prohíbe.
(sin-tres 2)                                   ; ⇒ -1
; Con dos fichas no se pueden sacar tres; la operación existe igual, y la precondición es la que lo prohíbe.
;;; clasificar
; ¿De qué interfaz es cierta cada afirmación?
; opciones: A, B, las dos, ninguna
"El contrato tiene que decir que se sacan entre una y tres fichas."   ; ⇒ A
; En B el tope está en los nombres: no hay operación para sacar cuatro.
"Un cliente no tiene manera de pedir una jugada de cuatro fichas."   ; ⇒ B
; En A basta con pasar un 4; en B no existe la operación.
"Si el tope pasa a ser cinco fichas, hay que agregar operaciones."   ; ⇒ B
; En A cambia solo la precondición.
"Una estrategia que calcula cuántas fichas sacar la usa con una sola llamada."   ; ⇒ A
; Con B, la estrategia necesita un cond que elija entre las tres operaciones según el número calculado.
"Hace falta una precondición sobre la cantidad de fichas de la pila."   ; ⇒ las dos
; Las dos dejan la pila en un número negativo si tiene menos fichas que las que se sacan.
"La firma alcanza para describir todas las jugadas válidas."   ; ⇒ ninguna
; La firma habla de números; qué números son válidos lo dice la precondición.
