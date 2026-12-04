; fuentes: L7-ej5, L7-ej3, L7-ej4
; firma: numero -> numero
; propósito: el cubo de x.
(define (cubo x)
  (* x x x))

; firma: numero -> numero
; propósito: el perímetro de un cuadrado de lado dado.
(define (perimetro lado)
  (* 4 lado))

; firma: (lista-de numero) -> numero
; propósito: la suma de los números de la lista.
; Tiene un error en el caso base: devuelve '() en lugar de 0.
(define (suma lista)
  (if (null? lista)
      '()
      (+ (car lista) (suma (cdr lista)))))

(cubo 3)                                       ; ⇒ 27
(perimetro 5)                                  ; ⇒ 20
(suma '())                                     ; ⇒ ()

; Cada línea que sigue da un error. Ejecutar se detiene en el primero: para
; ver el siguiente, se pone un ; delante de la línea que falló.
(cubo 2 3)                                     ; ⇒ error
(cubo "3")                                     ; ⇒ error
(car '())                                      ; ⇒ error
(* 2 lado)                                     ; ⇒ error
(suma '(1 2 3))                                ; ⇒ error
