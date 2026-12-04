; fuentes: CS3-sp93-mt2-P3
;;; propuesto
; En el calendario romano, los idus caen el día 15 en marzo, mayo, julio y
; octubre, y el día 13 en los demás meses. Una fecha es una lista de dos
; elementos, el mes (un símbolo en minúsculas) y el día: (marzo 15).
; idus? recibe un dato cualquiera y responde #t si es una fecha de idus, y
; #f si no lo es o si no es una fecha.
(define meses '(enero febrero marzo abril mayo junio julio agosto
                septiembre octubre noviembre diciembre))

(define (idus? dato)
  ...)
;;; solucion
(define meses '(enero febrero marzo abril mayo junio julio agosto
                septiembre octubre noviembre diciembre))

(define (dia-de-idus mes)
  (if (memq mes '(marzo mayo julio octubre)) 15 13))

(define (idus? dato)
  (and (pair? dato)
       (pair? (cdr dato))
       (null? (cddr dato))
       (memq (car dato) meses)
       (number? (cadr dato))
       (= (cadr dato) (dia-de-idus (car dato)))))
;;; pruebas
(probar "15 de marzo" (idus? '(marzo 15)) #t)
(probar "13 de enero" (idus? '(enero 13)) #t)
(probar "13 de marzo" (idus? '(marzo 13)) #f)
(probar "15 de enero" (idus? '(enero 15)) #f)
(probar "un mes que no existe" (idus? '(brumario 13)) #f)
(probar "un símbolo solo" (idus? 'marzo) #f)
(probar "falta el día" (idus? '(enero)) #f)
(probar "sobra un elemento" (idus? '(enero 13 2026)) #f)
(probar "el día es una cadena" (idus? '(enero "13")) #f)
