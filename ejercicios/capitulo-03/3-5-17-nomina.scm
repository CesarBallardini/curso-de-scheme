; fuentes: HtDP2e-ej-161, HtDP2e-ej-162
;;; propuesto
; sueldos: el sueldo de cada empleado, a partir de la lista de las horas
; que trabajó cada uno, a tarifa-por-hora pesos la hora.
; sueldos-o-falso: lo mismo, pero si alguna cantidad de horas pasa de
; horas-maximas, devuelve #f en lugar de la lista.
; (sueldos '(10 0 40)) ; ⇒ (15000 0 60000)
; (sueldos-o-falso '(10 120)) ; ⇒ #f

(define tarifa-por-hora 1500)
(define horas-maximas 100)

; firma: (lista-de numero) -> (lista-de numero)
(define (sueldos horas)
  ...)

; firma: (lista-de numero) -> (lista-de numero) o #f
(define (sueldos-o-falso horas)
  ...)
;;; solucion
(define tarifa-por-hora 1500)
(define horas-maximas 100)

; firma: (lista-de numero) -> (lista-de numero)
(define (sueldos horas)
  (if (null? horas)
      '()
      (cons (* tarifa-por-hora (car horas))
            (sueldos (cdr horas)))))

; Si el resto ya dio #f, el resultado es #f; si no, se agrega el sueldo
; del primero.
; firma: (lista-de numero) -> (lista-de numero) o #f
(define (sueldos-o-falso horas)
  (cond ((null? horas) '())
        ((> (car horas) horas-maximas) #f)
        (else (let ((del-resto (sueldos-o-falso (cdr horas))))
                (if del-resto
                    (cons (* tarifa-por-hora (car horas)) del-resto)
                    #f)))))
;;; alternativa con-una-pregunta-previa
(define tarifa-por-hora 1500)
(define horas-maximas 100)

; firma: (lista-de numero) -> (lista-de numero)
(define (sueldos horas)
  (if (null? horas)
      '()
      (cons (* tarifa-por-hora (car horas))
            (sueldos (cdr horas)))))

; firma: (lista-de numero) -> booleano
(define (alguna-pasa? horas)
  (cond ((null? horas) #f)
        ((> (car horas) horas-maximas) #t)
        (else (alguna-pasa? (cdr horas)))))

; firma: (lista-de numero) -> (lista-de numero) o #f
(define (sueldos-o-falso horas)
  (if (alguna-pasa? horas)
      #f
      (sueldos horas)))
;;; pruebas
(probar "sueldos" (sueldos '(10 0 40)) '(15000 0 60000))
(probar "sin empleados" (sueldos '()) '())
(probar "media hora" (sueldos '(1/2)) '(750))
(probar "o falso, todas bien" (sueldos-o-falso '(10 100)) '(15000 150000))
(probar "o falso, una pasa" (sueldos-o-falso '(10 120)) #f)
(probar "o falso, la primera pasa" (sueldos-o-falso '(101 5)) #f)
(probar "o falso, sin empleados" (sueldos-o-falso '()) '())
