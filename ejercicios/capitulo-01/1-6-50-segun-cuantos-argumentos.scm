; fuentes: NAV-12.2, NAV-12.7
;;; propuesto
; Las raíces de la cuadrática del ejercicio 1-6-12:
(define (discriminante a b c)
  (- (* b b) (* 4 a c)))
(define (raices a b c)
  (if (< (discriminante a b c) 0)
      #f
      (cons (/ (+ (- b) (sqrt (discriminante a b c))) (* 2 a))
            (/ (- (- b) (sqrt (discriminante a b c))) (* 2 a)))))

; segun-cantidad recibe cualquier cantidad de números. Sin argumentos
; devuelve el símbolo nada; con uno, ese número; con dos, el mayor; con
; tres, las raíces de la cuadrática de esos coeficientes; con cuatro o
; más, la cantidad de argumentos.
(define (segun-cantidad . numeros)
  ...)
;;; solucion
(define (discriminante a b c)
  (- (* b b) (* 4 a c)))
(define (raices a b c)
  (if (< (discriminante a b c) 0)
      #f
      (cons (/ (+ (- b) (sqrt (discriminante a b c))) (* 2 a))
            (/ (- (- b) (sqrt (discriminante a b c))) (* 2 a)))))

(define (segun-cantidad . numeros)
  (case (length numeros)
    ((0) 'nada)
    ((1) (car numeros))
    ((2) (max (car numeros) (cadr numeros)))
    ((3) (apply raices numeros))
    (else (length numeros))))
;;; pruebas
(probar "sin argumentos" (segun-cantidad) 'nada)
(probar "uno" (segun-cantidad 7) 7)
(probar "dos" (segun-cantidad 3 9) 9)
(probar "dos, el mayor primero" (segun-cantidad 9 3) 9)
(probar-aprox "tres: x1" (car (segun-cantidad 1 -3 2)) 2 1e-9)
(probar-aprox "tres: x2" (cdr (segun-cantidad 1 -3 2)) 1 1e-9)
(probar "tres, sin raíces reales" (segun-cantidad 1 0 1) #f)
(probar "cuatro" (segun-cantidad 1 2 3 4) 4)
(probar "seis" (segun-cantidad 1 2 3 4 5 6) 6)
