; fuentes: P1-3
;;; propuesto
; Una piedra se lanza hacia arriba desde una altura h0, en metros, con una
; velocidad v0, en metros por segundo. A los t segundos está a la altura
;   h0 + v0·t - 4.9·t²
; Las raíces de la cuadrática del ejercicio 1-6-12:
(define (discriminante a b c)
  (- (* b b) (* 4 a c)))
(define (raices a b c)
  (if (< (discriminante a b c) 0)
      #f
      (cons (/ (+ (- b) (sqrt (discriminante a b c))) (* 2 a))
            (/ (- (- b) (sqrt (discriminante a b c))) (* 2 a)))))

; 1. primera-no-negativa recibe un par de números y devuelve el menor de
;    los dos que no es negativo, o #f si los dos son negativos.
(define (primera-no-negativa par)
  ...)
; 2. tiempo-hasta-altura recibe h0, v0 y una altura h, y devuelve el
;    primer instante t ≥ 0 en que la piedra está a la altura h, o #f si no
;    llega nunca.
(define (tiempo-hasta-altura h0 v0 h)
  ...)
; 3. tiempo-hasta-el-suelo devuelve el instante en que la piedra cae al
;    suelo (altura 0), con h0 ≥ 0: la mayor de las dos raíces.
(define (tiempo-hasta-el-suelo h0 v0)
  ...)
;;; solucion
(define (discriminante a b c)
  (- (* b b) (* 4 a c)))
(define (raices a b c)
  (if (< (discriminante a b c) 0)
      #f
      (cons (/ (+ (- b) (sqrt (discriminante a b c))) (* 2 a))
            (/ (- (- b) (sqrt (discriminante a b c))) (* 2 a)))))

(define (primera-no-negativa par)
  (cond ((>= (min (car par) (cdr par)) 0) (min (car par) (cdr par)))
        ((>= (max (car par) (cdr par)) 0) (max (car par) (cdr par)))
        (else #f)))

(define (tiempo-hasta-altura h0 v0 h)
  (if (raices -4.9 v0 (- h0 h))
      (primera-no-negativa (raices -4.9 v0 (- h0 h)))
      #f))

(define (tiempo-hasta-el-suelo h0 v0)
  (max (car (raices -4.9 v0 h0)) (cdr (raices -4.9 v0 h0))))
;;; pruebas
(probar "primera no negativa de (3 . 1)" (primera-no-negativa '(3 . 1)) 1)
(probar "primera no negativa de (-2 . 5)" (primera-no-negativa '(-2 . 5)) 5)
(probar "primera no negativa de (-2 . -1)" (primera-no-negativa '(-2 . -1)) #f)
(probar-aprox "desde el suelo a 9.8 m/s" (tiempo-hasta-el-suelo 0 9.8) 2 1e-9)
(probar-aprox "se deja caer desde 19.6 m" (tiempo-hasta-el-suelo 19.6 0) 2 1e-9)
(probar-aprox "desde 14.7 m a 9.8 m/s" (tiempo-hasta-el-suelo 14.7 9.8) 3 1e-9)
(probar-aprox "sale del suelo: el instante 0" (tiempo-hasta-altura 0 9.8 0) 0 1e-9)
(probar-aprox "llega justo a 4.9 m" (tiempo-hasta-altura 0 9.8 4.9) 1 1e-6)
(probar-aprox "pasa por 3.675 m al subir" (tiempo-hasta-altura 0 9.8 3.675) 0.5 1e-9)
(probar-aprox "cae desde 10 m hasta 5.1 m" (tiempo-hasta-altura 10 0 5.1) 1 1e-9)
(probar "no llega a 10 m" (tiempo-hasta-altura 0 9.8 10) #f)
