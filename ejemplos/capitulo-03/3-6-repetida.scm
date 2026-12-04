; fuentes: TSPL-2.8.3, HtDP2e-ej-149, CS2500-S23-Lab6-6, HtDP2e-ej-152, DP-ej-diferencia-de-listas
; copias: la lista de n copias de x, la misma función del ejercicio 3-5-03.
; Se genera desde el natural n: para 0, la vacía; para n mayor que 0, x
; delante de n - 1 copias.
; firma: a natural -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

(copias 'eco 3)                                ; ⇒ (eco eco eco)
(copias "ja" 2)                                ; ⇒ ("ja" "ja")
(copias '(1 2) 2)                              ; ⇒ ((1 2) (1 2))
(copias 7 0)                                   ; ⇒ ()

; Con un n que no es natural, como -1, la pregunta (= n 0) no se cumple
; nunca: n pasa por -2, -3, -4, ... y la llamada no termina. Con 2.5 pasa
; lo mismo: 1.5, 0.5, -0.5, ... saltea el 0.
; Preguntando (<= n 0), la función termina con cualquier número: un
; negativo da la vacía.
; firma: a numero -> (lista-de a)
(define (copias-o-vacia x n)
  (if (<= n 0)
      '()
      (cons x (copias-o-vacia x (- n 1)))))

(copias-o-vacia 'eco 3)                        ; ⇒ (eco eco eco)
(copias-o-vacia 'eco -1)                       ; ⇒ ()
(copias-o-vacia 'eco 2.5)                      ; ⇒ (eco eco eco)

; La misma recursión con otra combinación: una cadena repetida n veces,
; con string-append en lugar de cons y "" en lugar de '().
; firma: cadena natural -> cadena
(define (cadena-repetida s n)
  (if (= n 0)
      ""
      (string-append s (cadena-repetida s (- n 1)))))

(cadena-repetida "ja" 3)                       ; ⇒ "jajaja"
(cadena-repetida "-" 0)                        ; ⇒ ""

; Copias de copias: una cuadrícula de filas por columnas, como lista de
; filas.
; firma: natural natural a -> (lista-de (lista-de a))
(define (cuadricula filas columnas x)
  (copias (copias x columnas) filas))

(cuadricula 2 3 'o)                            ; ⇒ ((o o o) (o o o))
(cuadricula 0 3 'o)                            ; ⇒ ()
