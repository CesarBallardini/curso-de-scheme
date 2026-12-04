; fuentes: TSPL-2.7.1, TLS-atom?, TLS-1.52-1.60
;;; propuesto
; atomo? responde #t si el argumento no es un par, y #f si lo es.
(define (atomo? x)
  ...)
;;; solucion
(define (atomo? x)
  (not (pair? x)))
;;; pruebas
(probar "un símbolo" (atomo? 'a) #t)
(probar "un número" (atomo? 42) #t)
(probar "una cadena" (atomo? "ab") #t)
(probar "la lista vacía" (atomo? '()) #t)
(probar "una lista" (atomo? '(a b)) #f)
(probar "un par con punto" (atomo? '(a . b)) #f)
;;; clasificar
; Parte B. Con atomo? ya escrito: el valor de cada expresión, ¿es un
; átomo, para el que atomo? responde #t, o un par, para el que responde #f?
; opciones: átomo, par
(car '(ceibo tala))                      ; ⇒ átomo
(cdr '(ceibo tala))                      ; ⇒ par
(cdr '(ceibo))                           ; ⇒ átomo
(car (cdr '(ceibo (tala ombu))))         ; ⇒ par
(car '((ceibo) tala))                    ; ⇒ par
(car (car '((ceibo) tala)))              ; ⇒ átomo
