; fuentes: CS3-fa03-mt2-P2a, CS3-fa03-mt2-P2b
;;; propuesto
; combinaciones-con: las listas (n 1), (n 2), ..., (n n).
; Esta versión tiene dos errores: con n = 3 no termina, y cuando se
; corrige eso, todavía le falta una lista. Corregirla.
; (combinaciones-con 3) ; ⇒ ((3 1) (3 2) (3 3))

; firma: natural natural -> (lista-de (lista natural natural))
(define (combinaciones-desde n i)
  (if (= i n)
      '()
      (cons (list n i) (combinaciones-desde n i))))

; firma: natural -> (lista-de (lista natural natural))
(define (combinaciones-con n)
  (combinaciones-desde n 1))
;;; solucion
; i tiene que avanzar en la llamada recursiva, y el intervalo incluye a n:
; se termina cuando i pasa a n, no cuando lo alcanza.
; firma: natural natural -> (lista-de (lista natural natural))
(define (combinaciones-desde n i)
  (if (> i n)
      '()
      (cons (list n i) (combinaciones-desde n (+ i 1)))))

; firma: natural -> (lista-de (lista natural natural))
(define (combinaciones-con n)
  (combinaciones-desde n 1))
;;; pruebas
(probar "tres" (combinaciones-con 3) '((3 1) (3 2) (3 3)))
(probar "uno" (combinaciones-con 1) '((1 1)))
(probar "cero" (combinaciones-con 0) '())
(probar "cuántas" (length (combinaciones-con 20)) 20)
;;; contexto
; La versión del enunciado, y la misma con el primer error corregido.
(define (intento n i)
  (if (= i n)
      '()
      (cons (list n i) (intento n i))))
(define (a-medias n i)
  (if (= i n)
      '()
      (cons (list n i) (a-medias n (+ i 1)))))
;;; predecir
(intento 3 1)                                  ; ⇒ no-termina
; i vale 1 en todas las llamadas: nunca llega a 3, y cada vuelta deja un cons pendiente.
(intento 1 1)                                  ; ⇒ ()
; i ya es igual a n en la primera llamada: el error de i no se llega a ver.
(a-medias 3 1)                                 ; ⇒ ((3 1) (3 2))
; Termina, pero al llegar a i = 3 devuelve la vacía sin agregar (3 3).
(a-medias 1 1)                                 ; ⇒ ()
; El caso que muestra el segundo error con menos cuenta: falta (1 1).
(a-medias 0 1)                                 ; ⇒ no-termina
; Con n = 0, i empieza en 1, ya pasado: i = n no se cumple nunca. La versión corregida pregunta (> i n) y devuelve la vacía.
