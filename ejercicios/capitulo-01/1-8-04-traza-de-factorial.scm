; fuentes: FRSF-guia2-ej1, C311-F15-a1-10, TEC-T1-2.1..2.2
;;; propuesto
; Parte A. La traza de (factorial 4) por sustitución: la lista de las
; expresiones por las que pasa la evaluación. Cada paso reemplaza una sola
; cosa. Primero se expande, hasta llegar a (factorial 0); después se
; multiplica de adentro hacia afuera. Reemplazar cada ... por los pasos
; que faltan (no es un solo paso).
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
(define pasos
  '((factorial 4)
    (* 4 (factorial 3))
    ...
    (* 4 (* 3 (* 2 (* 1 1))))
    ...
    24))
; Parte B. Escribir factorial de nuevo, pero que devuelva 1 también para un
; número negativo (en lugar de no terminar).
(define (factorial-seguro n)
  ...)
;;; solucion
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
(define pasos
  '((factorial 4)
    (* 4 (factorial 3))
    (* 4 (* 3 (factorial 2)))
    (* 4 (* 3 (* 2 (factorial 1))))
    (* 4 (* 3 (* 2 (* 1 (factorial 0)))))
    (* 4 (* 3 (* 2 (* 1 1))))
    (* 4 (* 3 (* 2 1)))
    (* 4 (* 3 2))
    (* 4 6)
    24))
(define (factorial-seguro n)
  (if (<= n 0)
      1
      (* n (factorial-seguro (- n 1)))))
;;; pruebas
(probar "A: son diez expresiones" (length pasos) 10)
(probar "A: el paso 3" (list-ref pasos 2) '(* 4 (* 3 (factorial 2))))
(probar "A: el paso 5" (list-ref pasos 4) '(* 4 (* 3 (* 2 (* 1 (factorial 0))))))
(probar "A: el paso 7" (list-ref pasos 6) '(* 4 (* 3 (* 2 1))))
(probar "A: el paso 9" (list-ref pasos 8) '(* 4 6))
(probar "A: termina en el valor" (car (reverse pasos)) 24)
(probar "B: (factorial-seguro 5)" (factorial-seguro 5) 120)
(probar "B: (factorial-seguro 0)" (factorial-seguro 0) 1)
(probar "B: (factorial-seguro -3)" (factorial-seguro -3) 1)
