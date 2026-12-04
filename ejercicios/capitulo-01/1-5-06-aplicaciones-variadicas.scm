; fuentes: TSPL-2.5.1, CA-10.14, CA-10.19
;;; propuesto
; Parte B. Este procedimiento recibe uno o más argumentos y devuelve la
; lista del primero y de la lista de los demás:
;   (define (primero-y-resto . todos)
;     (list (car todos) (cdr todos)))
; Reescribirlo con una lista de parámetros con punto, sin car ni cdr.
(define primero-y-resto
  ...)
;;; solucion
(define (primero-y-resto primero . resto)
  (list primero resto))
;;; pruebas
(probar "tres argumentos" (primero-y-resto 'sol 'luna 'mar) '(sol (luna mar)))
(probar "un argumento" (primero-y-resto 'sol) '(sol ()))
(probar "una lista como primer argumento" (primero-y-resto '(sol) 'luna) '((sol) (luna)))
(probar-error "sin argumentos da un error" (primero-y-resto))
;;; predecir
; Parte A.
((lambda (x) x) 'sol)                    ; ⇒ sol
((lambda x x) 'sol)                      ; ⇒ (sol)
((lambda (x . y) x) 'sol)                ; ⇒ sol
((lambda (x . y) y) 'sol)                ; ⇒ ()
((lambda x x) 'sol 'luna)                ; ⇒ (sol luna)
((lambda (x . y) y) 'sol 'luna 'mar)     ; ⇒ (luna mar)
((lambda (x y . z) z) 'sol)              ; ⇒ error
((lambda x (length x)))                  ; ⇒ 0
((lambda (x) x) 'sol 'luna)              ; ⇒ error
((lambda x (car x)) 'sol 'luna)          ; ⇒ sol
;;; clasificar
; Parte B, pregunta 11.
; opciones: cons, list, append, car
"¿Qué primitiva se comporta igual que (lambda x x)?" ; ⇒ list
; (lambda x x) devuelve la lista de todos sus argumentos, sean cuantos
; sean: es lo que hace list.
