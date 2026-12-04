; fuentes: FRBA-G1-E8, CS2500-S23-HW1-6
;;; propuesto
; Dadas: celsius (ejercicio 1-5-02) y peso-del-primero y peso-de-los-otros
; (ejercicio 1-5-35): en una materia con n tareas, la primera vale p veces
; lo que vale cada una de las otras, y los pesos suman 100.
(define (celsius f)
  (* (- f 32) 5/9))

(define (peso-de-los-otros n p)
  (/ 100 (+ p (- n 1))))
(define (peso-del-primero n p)
  (* p (peso-de-los-otros n p)))

; hace-frio?: responde si una temperatura en grados Fahrenheit está por
; debajo de 10 °C.
; (hace-frio? 41) ; ⇒ #t
; firma: numero -> booleano
(define (hace-frio? f)
  ...)

; peso-de-la-tarea: el peso de la tarea k, de 1 a n.
; (peso-de-la-tarea 1 5 2) ; ⇒ 100/3
; firma: numero numero numero -> numero
(define (peso-de-la-tarea k n p)
  ...)
;;; solucion
(define (celsius f)
  (* (- f 32) 5/9))

(define (peso-de-los-otros n p)
  (/ 100 (+ p (- n 1))))
(define (peso-del-primero n p)
  (* p (peso-de-los-otros n p)))

; firma: numero -> booleano
(define (hace-frio? f)
  (< (celsius f) 10))

; firma: numero numero numero -> numero
(define (peso-de-la-tarea k n p)
  (if (= k 1)
      (peso-del-primero n p)
      (peso-de-los-otros n p)))
;;; pruebas
(probar "(hace-frio? 41), 5 °C" (hace-frio? 41) #t)
(probar "(hace-frio? 77), 25 °C" (hace-frio? 77) #f)
(probar "justo 10 °C, 50 °F, no es frío" (hace-frio? 50) #f)
(probar "bajo cero" (hace-frio? 14) #t)
(probar "(peso-de-la-tarea 1 5 2)" (peso-de-la-tarea 1 5 2) 100/3)
(probar "(peso-de-la-tarea 3 5 2)" (peso-de-la-tarea 3 5 2) 50/3)
(probar "la última tarea" (peso-de-la-tarea 4 4 1) 25)
(probar "los pesos suman 100"
        (+ (peso-de-la-tarea 1 3 4) (peso-de-la-tarea 2 3 4) (peso-de-la-tarea 3 3 4))
        100)
