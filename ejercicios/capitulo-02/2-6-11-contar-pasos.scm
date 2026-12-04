; fuentes: MITP-ps4-1, HtDP2e-ej-439, HtDP2e-ej-440
;;; propuesto
; El factorial de la plantilla.
(define (factorial n)
  (cond ((zero? n) 1)
        (else (* n (factorial (- n 1))))))

; El mcd por búsqueda, del ejercicio 2-6-17: prueba los candidatos desde
; el menor de los dos números hacia abajo, hasta encontrar uno que divida
; a los dos.
(define (mcd-por-busqueda a b)
  (let buscar ((d (min a b)))
    (if (and (= (remainder a d) 0) (= (remainder b d) 0))
        d
        (buscar (- d 1)))))

; El mcd de Euclides, del ejemplo 2-6-mcd.
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; A. Cuántas multiplicaciones hace (factorial n).
; firma: numero -> numero
(define (multiplicaciones-del-factorial n)
  ...)
; B. Cuántas veces se llama a buscar en (mcd-por-busqueda a b), con a y
;    b positivos.
; firma: numero numero -> numero
(define (llamadas-de-busqueda a b)
  ...)
; C. Cuántas veces se llama a mcd en (mcd a b), la primera incluida.
; firma: numero numero -> numero
(define (llamadas-de-euclides a b)
  ...)
;;; solucion
(define (factorial n)
  (cond ((zero? n) 1)
        (else (* n (factorial (- n 1))))))
(define (mcd-por-busqueda a b)
  (let buscar ((d (min a b)))
    (if (and (= (remainder a d) 0) (= (remainder b d) 0))
        d
        (buscar (- d 1)))))
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero -> numero
(define (multiplicaciones-del-factorial n)
  (cond ((zero? n) 0)
        (else (+ 1 (multiplicaciones-del-factorial (- n 1))))))

; firma: numero numero -> numero
(define (llamadas-de-busqueda a b)
  (let contar ((d (min a b)))
    (if (and (= (remainder a d) 0) (= (remainder b d) 0))
        1
        (+ 1 (contar (- d 1))))))

; firma: numero numero -> numero
(define (llamadas-de-euclides a b)
  (if (= b 0)
      1
      (+ 1 (llamadas-de-euclides b (remainder a b)))))
;;; alternativa por-formula
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero -> numero
(define (multiplicaciones-del-factorial n)
  n)

; La búsqueda prueba min(a, b), min(a, b) - 1, ... hasta el mcd.
; firma: numero numero -> numero
(define (llamadas-de-busqueda a b)
  (+ 1 (- (min a b) (mcd a b))))

; firma: numero numero -> numero
(define (llamadas-de-euclides a b)
  (if (= b 0)
      1
      (+ 1 (llamadas-de-euclides b (remainder a b)))))
;;; pruebas
(probar "A: (multiplicaciones-del-factorial 5)" (multiplicaciones-del-factorial 5) 5)
(probar "A: (multiplicaciones-del-factorial 0)" (multiplicaciones-del-factorial 0) 0)
(probar "A: (multiplicaciones-del-factorial 20)" (multiplicaciones-del-factorial 20) 20)
(probar "B: (llamadas-de-busqueda 12 18)" (llamadas-de-busqueda 12 18) 7)
(probar "B: (llamadas-de-busqueda 18 12)" (llamadas-de-busqueda 18 12) 7)
(probar "B: (llamadas-de-busqueda 35 64)" (llamadas-de-busqueda 35 64) 35)
(probar "B: (llamadas-de-busqueda 1071 462)" (llamadas-de-busqueda 1071 462) 442)
(probar "B: (llamadas-de-busqueda 7 7)" (llamadas-de-busqueda 7 7) 1)
(probar "C: (llamadas-de-euclides 252 105)" (llamadas-de-euclides 252 105) 4)
(probar "C: (llamadas-de-euclides 1071 462)" (llamadas-de-euclides 1071 462) 4)
(probar "C: (llamadas-de-euclides 9 0)" (llamadas-de-euclides 9 0) 1)
(probar "C: (llamadas-de-euclides 89 55)" (llamadas-de-euclides 89 55) 10)
(probar "C: (llamadas-de-euclides 55 89), con el menor primero" (llamadas-de-euclides 55 89) 11)
