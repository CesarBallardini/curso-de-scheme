; fuentes: —
; El resultado de aleatorio es un par (k . siguiente-semilla), con k
; entre 0 y n - 1. Un dado da entre 1 y 6: es 1 + k, con n igual a 6.
;;; propuesto
; Tira dos dados. Devuelve la lista (primero segundo semilla-final),
; donde el segundo dado usa la semilla que dejó el primero.
(define (dos-dados semilla)
  ...)
;;; solucion
(define (dos-dados semilla)
  (let* ((uno (aleatorio semilla 6))
         (otro (aleatorio (cdr uno) 6)))
    (list (+ 1 (car uno)) (+ 1 (car otro)) (cdr otro))))
;;; alternativa con-lambda
(define (dos-dados semilla)
  ((lambda (uno)
     ((lambda (otro)
        (list (+ 1 (car uno)) (+ 1 (car otro)) (cdr otro)))
      (aleatorio (cdr uno) 6)))
   (aleatorio semilla 6)))
;;; pruebas
(probar "semilla 1" (dos-dados 1) '(3 4 564967305))
(probar "la misma semilla da lo mismo" (equal? (dos-dados 7) (dos-dados 7)) #t)
(probar "el primer dado" (car (dos-dados 1)) (+ 1 (car (aleatorio 1 6))))
(probar "el segundo dado" (cadr (dos-dados 1)) (+ 1 (car (aleatorio (cdr (aleatorio 1 6)) 6))))
(probar "la semilla final" (caddr (dos-dados 2)) (cdr (aleatorio (cdr (aleatorio 2 6)) 6)))
(probar "dados entre 1 y 6"
        (let ((d (dos-dados 12345)))
          (and (<= 1 (car d) 6) (<= 1 (cadr d) 6)))
        #t)
