; fuentes: CS3-fa96-mt2-P7a, CS3-fa03-mt2-P1.5, CS3-fa96-mt2-P7b, CA-ej-cuadrado-que-no-termina
;;; predecir
; Parte A. Cada procedimiento recibe un número. Predecir el valor de cada
; llamada, o escribir no-termina si la evaluación no acaba nunca.
(define (hasta-diez n)
  (if (= n 10)
      'listo
      (hasta-diez (+ n 1))))
(hasta-diez 4)                           ; ⇒ listo
(hasta-diez 10)                          ; ⇒ listo
(hasta-diez 12)                          ; ⇒ no-termina
(define (hasta-diez-de-a-medios n)
  (if (= n 10)
      'listo
      (hasta-diez-de-a-medios (+ n 0.5))))
(hasta-diez-de-a-medios 4)               ; ⇒ listo
(hasta-diez-de-a-medios 4.2)             ; ⇒ no-termina
(define (cuenta-regresiva n)
  (if (= n 0)
      'despegue
      (cuenta-regresiva (- n 1))))
(cuenta-regresiva 3.0)                   ; ⇒ despegue
(cuenta-regresiva 3.5)                   ; ⇒ no-termina
(cuenta-regresiva -1)                    ; ⇒ no-termina
;;; predecir
; Parte B. Ahora la recursión es sobre una lista.
(define (hay-cero? l)
  (or (zero? (car l))
      (hay-cero? l)))
(hay-cero? '(0 5))                       ; ⇒ #t
(hay-cero? '(5 0))                       ; ⇒ no-termina
(define (cuantos l)
  (if (null? l)
      0
      (+ 1 (cuantos l))))
(cuantos '())                            ; ⇒ 0
(cuantos '(a b))                         ; ⇒ no-termina
(define (cuantos-bien l)
  (if (null? l)
      0
      (+ 1 (cuantos-bien (cdr l)))))
(cuantos-bien '(a b))                    ; ⇒ 2
(cuantos-bien '(a b . c))                ; ⇒ error
