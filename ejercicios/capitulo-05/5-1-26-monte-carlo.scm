; fuentes: TYS-6.3-ej3
;;; propuesto
; Un experimento recibe una semilla y devuelve el par
; (exito . semilla-nueva), con exito un booleano. El azar sale de
; (aleatorio semilla n), que da el par (k . semilla-siguiente), con k
; entre 0 y n - 1.

; A. monte-carlo: repite el experimento n veces (n mayor que 0), pasando
;    cada semilla nueva a la repetición siguiente, y devuelve la
;    proporción de éxitos, un racional exacto.
; (monte-carlo 6 (lambda (s) (cons (= 0 (modulo s 3)) (+ s 1))) 1) ; ⇒ 1/3
; firma: natural (natural -> (par-de booleano natural)) natural -> numero
(define (monte-carlo n experimento semilla)
  ...)

; B. siete-con-dos-dados: tira dos dados, uno después del otro; el éxito
;    es que sumen 7.
; firma: natural -> (par-de booleano natural)
(define (siete-con-dos-dados semilla)
  ...)

; C. coprimos-al-azar: elige dos enteros al azar entre 1 y 1000; el
;    éxito es que sean coprimos (que su máximo común divisor sea 1).
; firma: natural -> (par-de booleano natural)
(define (coprimos-al-azar semilla)
  ...)

;    estimacion-de-pi: la proporción p de pares coprimos se acerca a
;    6/pi^2, así que pi se acerca a la raíz de 6/p. Con n pares.
; firma: natural natural -> numero
(define (estimacion-de-pi n semilla)
  ...)
;;; solucion
; firma: natural (natural -> (par-de booleano natural)) natural -> numero
(define (monte-carlo n experimento semilla)
  (let repetir ((faltan n) (exitos 0) (semilla semilla))
    (if (= faltan 0)
        (/ exitos n)
        (let ((resultado (experimento semilla)))
          (repetir (- faltan 1)
                   (if (car resultado) (+ exitos 1) exitos)
                   (cdr resultado))))))

; firma: natural -> (par-de booleano natural)
(define (siete-con-dos-dados semilla)
  (let* ((primero (aleatorio semilla 6))
         (segundo (aleatorio (cdr primero) 6)))
    (cons (= (+ (+ 1 (car primero)) (+ 1 (car segundo))) 7)
          (cdr segundo))))

; firma: natural -> (par-de booleano natural)
(define (coprimos-al-azar semilla)
  (let* ((primero (aleatorio semilla 1000))
         (segundo (aleatorio (cdr primero) 1000)))
    (cons (= (gcd (+ 1 (car primero)) (+ 1 (car segundo))) 1)
          (cdr segundo))))

; exact->inexact antes de la raíz: la proporción es un racional exacto.
; firma: natural natural -> numero
(define (estimacion-de-pi n semilla)
  (sqrt (exact->inexact (/ 6 (monte-carlo n coprimos-al-azar semilla)))))
;;; alternativa contando-exitos
; Primero la cantidad de éxitos, con una recursión que no es de cola: la
; semilla de cada repetición es la que devolvió la anterior.
; firma: natural (natural -> (par-de booleano natural)) natural -> natural
(define (cantidad-de-exitos n experimento semilla)
  (if (= n 0)
      0
      (let ((resultado (experimento semilla)))
        (+ (if (car resultado) 1 0)
           (cantidad-de-exitos (- n 1) experimento (cdr resultado))))))

; firma: natural (natural -> (par-de booleano natural)) natural -> numero
(define (monte-carlo n experimento semilla)
  (/ (cantidad-de-exitos n experimento semilla) n))

; Un dado como función: de la semilla al par (valor . semilla-nueva).
; firma: natural -> (par-de natural natural)
(define (tirada-de-dado semilla)
  (let ((tirada (aleatorio semilla 6)))
    (cons (+ 1 (car tirada)) (cdr tirada))))

; firma: natural -> (par-de booleano natural)
(define (siete-con-dos-dados semilla)
  (let* ((primero (tirada-de-dado semilla))
         (segundo (tirada-de-dado (cdr primero))))
    (cons (= (+ (car primero) (car segundo)) 7)
          (cdr segundo))))

; firma: natural -> (par-de booleano natural)
(define (coprimos-al-azar semilla)
  (let* ((primero (aleatorio semilla 1000))
         (segundo (aleatorio (cdr primero) 1000)))
    (cons (= (gcd (+ 1 (car primero)) (+ 1 (car segundo))) 1)
          (cdr segundo))))

; firma: natural natural -> numero
(define (estimacion-de-pi n semilla)
  (let ((p (exact->inexact (monte-carlo n coprimos-al-azar semilla))))
    (sqrt (/ 6 p))))
;;; pruebas
; Experimentos de prueba: los dos primeros no usan aleatorio, y así la
; proporción se puede calcular a mano.
(define (multiplo-de-tres-de-prueba s)
  (cons (= 0 (modulo s 3)) (+ s 1)))
(define (par-y-doble-de-prueba s)
  (cons (even? s) (* s 2)))
(define (moneda-de-prueba s)
  (let ((r (aleatorio s 2)))
    (cons (= (car r) 0) (cdr r))))

(probar "A: uno de cada tres" (monte-carlo 6 multiplo-de-tres-de-prueba 1) 1/3)
(probar "A: la semilla pasa a la repetición siguiente" (monte-carlo 5 par-y-doble-de-prueba 3) 4/5)
(probar "A: siempre éxito" (monte-carlo 4 (lambda (s) (cons #t s)) 99) 1)
(probar "A: nunca" (monte-carlo 7 (lambda (s) (cons #f (+ s 5))) 2) 0)
(probar "A: una sola repetición" (monte-carlo 1 multiplo-de-tres-de-prueba 9) 1)
(probar "A: una moneda, diez veces" (monte-carlo 10 moneda-de-prueba 7) 7/10)
(probar "A: el resultado es exacto" (exact? (monte-carlo 100 moneda-de-prueba 21)) #t)
(probar "A: una moneda, cerca de la mitad"
        (let ((p (monte-carlo 1000 moneda-de-prueba 5))) (and (> p 45/100) (< p 55/100)))
        #t)

(probar "B: un par con un booleano y una semilla"
        (let ((r (siete-con-dos-dados 8))) (and (boolean? (car r)) (integer? (cdr r)) (exact? (cdr r))))
        #t)
(probar "B: la semilla cambia" (= (cdr (siete-con-dos-dados 8)) 8) #f)
(probar "B: cerca de 1/6"
        (let ((p (monte-carlo 1500 siete-con-dos-dados 31))) (and (> p 13/100) (< p 20/100)))
        #t)
(probar "B: con otra semilla, también"
        (let ((p (monte-carlo 1500 siete-con-dos-dados 4242))) (and (> p 13/100) (< p 20/100)))
        #t)

(probar "C: un par con un booleano y una semilla"
        (let ((r (coprimos-al-azar 8))) (and (boolean? (car r)) (integer? (cdr r)) (exact? (cdr r))))
        #t)
(probar "C: cerca de 6/pi^2"
        (let ((p (monte-carlo 1000 coprimos-al-azar 77))) (and (> p 55/100) (< p 66/100)))
        #t)
(probar-aprox "C: pi, con 1000 pares" (estimacion-de-pi 1000 1234) 3.141592653589793 0.15)
(probar-aprox "C: pi, con otra semilla" (estimacion-de-pi 1000 98765) 3.141592653589793 0.15)
(probar "C: la estimación es inexacta" (inexact? (estimacion-de-pi 100 5)) #t)
