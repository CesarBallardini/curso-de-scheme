; fuentes: CS2500-S23-HW5-2b
;;; propuesto
; Un texto se revela de a una frase. El estado es una lista de dos listas
; de cadenas: (visibles pendientes).
; siguiente-estado: el estado con la primera pendiente pasada al final de
; las visibles; si no quedan pendientes, el mismo estado.
; estados: la lista de los estados de n pasos, empezando por e: n + 1
; estados.
; (siguiente-estado '(("a") ("b" "c"))) ; ⇒ (("a" "b") ("c"))

; firma: estado -> estado
(define (siguiente-estado e)
  ...)

; firma: estado numero -> (lista-de estado)
(define (estados e n)
  ...)
;;; solucion
; firma: estado -> (lista-de cadena)
(define (visibles e) (car e))

; firma: estado -> (lista-de cadena)
(define (pendientes e) (car (cdr e)))

; firma: estado -> estado
(define (siguiente-estado e)
  (if (null? (pendientes e))
      e
      (list (append (visibles e) (list (car (pendientes e))))
            (cdr (pendientes e)))))

; Recursión sobre n, como en la sección 2.5: el primer estado, y después
; los n - 1 pasos que siguen desde el estado siguiente.
; firma: estado numero -> (lista-de estado)
(define (estados e n)
  (if (= n 0)
      (list e)
      (cons e (estados (siguiente-estado e) (- n 1)))))
;;; pruebas
(probar "un paso" (siguiente-estado '(("a") ("b" "c"))) '(("a" "b") ("c")))
(probar "desde el principio" (siguiente-estado '(() ("hola"))) '(("hola") ()))
(probar "sin pendientes" (siguiente-estado '(("a") ())) '(("a") ()))
(probar "estados" (estados '(() ("a" "b")) 2) '((() ("a" "b")) (("a") ("b")) (("a" "b") ())))
(probar "cero pasos" (estados '(() ("a")) 0) '((() ("a"))))
(probar "más pasos que frases" (estados '(() ("a")) 2) '((() ("a")) (("a") ()) (("a") ())))
