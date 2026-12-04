; fuentes: TEC-EX-05
;;; propuesto
; El procedimiento multiplo? del ejercicio 1-6-01:
(define (multiplo? a b)
  (= (remainder a b) 0))

; pim-pam recibe un entero positivo y devuelve el símbolo pim si es
; múltiplo de 3, pam si es múltiplo de 5, pimpam si es múltiplo de los
; dos, y el número mismo si no es múltiplo de ninguno.
(define (pim-pam n)
  ...)
;;; solucion
(define (multiplo? a b)
  (= (remainder a b) 0))

(define (pim-pam n)
  (cond ((and (multiplo? n 3) (multiplo? n 5)) 'pimpam)
        ((multiplo? n 3) 'pim)
        ((multiplo? n 5) 'pam)
        (else n)))
;;; pruebas
(probar "9" (pim-pam 9) 'pim)
(probar "10" (pim-pam 10) 'pam)
(probar "30" (pim-pam 30) 'pimpam)
(probar "15" (pim-pam 15) 'pimpam)
(probar "7" (pim-pam 7) 7)
(probar "1" (pim-pam 1) 1)
