; fuentes: CS3-sp01-mt2-P1a, CS3-sp01-mt2-P1b, CS3-sp01-mt2-P1c, CS3-sp01-mt2-P1d, CS3-sp01-f-P6c
;;; propuesto
; La rutina del día d de un taller de baile: d palmas, la rutina del día
; anterior, d giros, otra vez la rutina del día anterior, y d saltos. El
; día 0 no se baila. Cada indicación, como (giro 3), es un paso.
; pasos-de-rutina: cuántos pasos tiene la rutina del día d, sin armarla.
; paso-de-rutina: el paso número i (desde 1) de la rutina del día d, sin
; armarla.
; cons-de-pares-anidados: cuántos cons hace (pares-anidados n).
; (pasos-de-rutina 2)    ; ⇒ 9
; (paso-de-rutina 2 5)   ; ⇒ (giro 2)

; Ya están escritas.
; firma: natural -> (lista-de paso)
(define (rutina dia)
  (if (= dia 0)
      '()
      (append (list (list 'palmas dia))
              (rutina (- dia 1))
              (list (list 'giro dia))
              (rutina (- dia 1))
              (list (list 'salto dia)))))

; firma: natural -> arbol-de-pares
(define (pares-anidados n)
  (if (= n 0)
      '()
      (cons (pares-anidados (- n 1)) (pares-anidados (- n 1)))))

; firma: natural -> natural
(define (pasos-de-rutina dia)
  ...)

; firma: natural natural -> paso
(define (paso-de-rutina dia i)
  ...)

; firma: natural -> natural
(define (cons-de-pares-anidados n)
  ...)
;;; solucion
; firma: natural -> (lista-de paso)
(define (rutina dia)
  (if (= dia 0)
      '()
      (append (list (list 'palmas dia))
              (rutina (- dia 1))
              (list (list 'giro dia))
              (rutina (- dia 1))
              (list (list 'salto dia)))))

; firma: natural -> arbol-de-pares
(define (pares-anidados n)
  (if (= n 0)
      '()
      (cons (pares-anidados (- n 1)) (pares-anidados (- n 1)))))

; La gemela de rutina: tres pasos propios y dos rutinas del día anterior.
; firma: natural -> natural
(define (pasos-de-rutina dia)
  (if (= dia 0)
      0
      (+ 3 (* 2 (pasos-de-rutina (- dia 1))))))

; La rutina del día d tiene cinco tramos: (palmas d), la de ayer, (giro d),
; la de ayer otra vez, y (salto d). Se busca en qué tramo cae i y, si cae
; en una rutina de ayer, se sigue en ella con la posición corrida.
; firma: natural natural -> paso
(define (paso-de-rutina dia i)
  (let ((ayer (pasos-de-rutina (- dia 1))))
    (cond ((= i 1) (list 'palmas dia))
          ((<= i (+ ayer 1)) (paso-de-rutina (- dia 1) (- i 1)))
          ((= i (+ ayer 2)) (list 'giro dia))
          ((<= i (+ (* 2 ayer) 2)) (paso-de-rutina (- dia 1) (- i (+ ayer 2))))
          (else (list 'salto dia)))))

; Un cons en cada llamada que no es el caso base.
; firma: natural -> natural
(define (cons-de-pares-anidados n)
  (if (= n 0)
      0
      (+ 1 (* 2 (cons-de-pares-anidados (- n 1))))))
;;; alternativa con-la-formula
; Con la forma cerrada: la rutina del día d tiene 3 (2^d - 1) pasos.
; firma: natural -> (lista-de paso)
(define (rutina dia)
  (if (= dia 0)
      '()
      (append (list (list 'palmas dia))
              (rutina (- dia 1))
              (list (list 'giro dia))
              (rutina (- dia 1))
              (list (list 'salto dia)))))

; firma: natural -> arbol-de-pares
(define (pares-anidados n)
  (if (= n 0)
      '()
      (cons (pares-anidados (- n 1)) (pares-anidados (- n 1)))))

; firma: natural -> natural
(define (pasos-de-rutina dia)
  (* 3 (- (expt 2 dia) 1)))

; firma: natural natural -> paso
(define (paso-de-rutina dia i)
  (let ((ayer (pasos-de-rutina (- dia 1))))
    (cond ((= i 1) (list 'palmas dia))
          ((<= i (+ ayer 1)) (paso-de-rutina (- dia 1) (- i 1)))
          ((= i (+ ayer 2)) (list 'giro dia))
          ((<= i (+ (* 2 ayer) 2)) (paso-de-rutina (- dia 1) (- i (+ ayer 2))))
          (else (list 'salto dia)))))

; firma: natural -> natural
(define (cons-de-pares-anidados n)
  (- (expt 2 n) 1))
;;; pruebas
; coinciden-desde?: si paso-de-rutina da, desde el paso i, los mismos
; pasos que la lista armada.
(define (coinciden-desde? dia i pasos)
  (or (null? pasos)
      (and (equal? (paso-de-rutina dia i) (car pasos))
           (coinciden-desde? dia (+ i 1) (cdr pasos)))))
(probar "pasos del día 0" (pasos-de-rutina 0) 0)
(probar "pasos del día 1" (pasos-de-rutina 1) 3)
(probar "pasos del día 3" (pasos-de-rutina 3) 21)
(probar "pasos del día 6, como la lista" (pasos-de-rutina 6) (length (rutina 6)))
(probar "pasos del día 40" (pasos-de-rutina 40) 3298534883325)
(probar "el primer paso" (paso-de-rutina 4 1) '(palmas 4))
(probar "el del medio" (paso-de-rutina 3 11) '(giro 3))
(probar "el último" (paso-de-rutina 3 21) '(salto 3))
(probar "todos los del día 5" (coinciden-desde? 5 1 (rutina 5)) #t)
(probar "el paso 90 del día 100" (paso-de-rutina 100 90) '(palmas 11))
(probar "el paso 103 del día 100" (paso-de-rutina 100 103) '(giro 2))
(probar "el último del día 100"
        (paso-de-rutina 100 (pasos-de-rutina 100))
        '(salto 100))
(probar "cons de (pares-anidados 0)" (cons-de-pares-anidados 0) 0)
(probar "cons de (pares-anidados 5)" (cons-de-pares-anidados 5) 31)
(probar "cons de (pares-anidados 10)" (cons-de-pares-anidados 10) 1023)
;;; contexto
(define (rutina dia)
  (if (= dia 0)
      '()
      (append (list (list 'palmas dia))
              (rutina (- dia 1))
              (list (list 'giro dia))
              (rutina (- dia 1))
              (list (list 'salto dia)))))

(define (pares-anidados n)
  (if (= n 0)
      '()
      (cons (pares-anidados (- n 1)) (pares-anidados (- n 1)))))
;;; predecir
(rutina 1)                                     ; ⇒ ((palmas 1) (giro 1) (salto 1))
; La rutina del día 0 es la vacía: quedan los tres pasos propios del día 1.
(rutina 2)                                     ; ⇒ ((palmas 2) (palmas 1) (giro 1) (salto 1) (giro 2) (palmas 1) (giro 1) (salto 1) (salto 2))
; Los tres pasos del día 2, con la rutina del día 1 entre el primero y el segundo, y otra vez entre el segundo y el tercero.
(length (rutina 3))                            ; ⇒ 21
; Tres pasos propios y dos rutinas de 9: 3 + 2 · 9.
(pares-anidados 1)                             ; ⇒ (())
; El par de dos vacías: su car es (), y su cdr también, así que es una lista de un elemento, la vacía.
(pares-anidados 2)                             ; ⇒ ((()) ())
; El par de dos (()): el car se escribe (()), y el cdr, (()), es una lista cuyo único elemento es ().
;;; clasificar
; ¿Cómo crece cada cantidad, según el día d o según n?
; opciones: constante, lineal, cuadrático, exponencial
"Los pasos de la rutina del día d." ; ⇒ exponencial
; 3 (2^d - 1): cada día, el doble y tres más.
"Las llamadas a paso-de-rutina para buscar un paso del día d." ; ⇒ lineal
; Cada llamada baja un día, y sigue en una sola de las dos rutinas de ayer: a lo sumo d + 1 llamadas.
"Los cons de (pares-anidados n)." ; ⇒ exponencial
; 2^n - 1: la misma recurrencia que los pasos, con 1 en lugar de 3.
