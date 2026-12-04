; fuentes: FRSF-guia2-ej17, FRBA08-G3-1.1, TEC-EX-11..12, TEC-T1-2.1..2.2, CHI-EJ-1.4..1.10, UCO-T4-EJ1, CA-12.3
;;; propuesto
; Parte A. fibonacci de n: 0 para n = 0, 1 para n = 1, y desde ahí la suma
; de los dos anteriores. Sucesión: 0 1 1 2 3 5 8 13 ...
; (fibonacci 6) ; ⇒ 8
(define (fibonacci n)
  ...)
;;; solucion
(define (fibonacci n)
  (if (< n 2)
      n
      (+ (fibonacci (- n 1)) (fibonacci (- n 2)))))
;;; alternativa con-acumulador
(define (fibonacci n)
  (let paso ((actual 0) (siguiente 1) (faltan n))
    (if (= faltan 0)
        actual
        (paso siguiente (+ actual siguiente) (- faltan 1)))))
;;; pruebas
(probar "(fibonacci 0)" (fibonacci 0) 0)
(probar "(fibonacci 1)" (fibonacci 1) 1)
(probar "(fibonacci 2)" (fibonacci 2) 1)
(probar "(fibonacci 7)" (fibonacci 7) 13)
(probar "(fibonacci 10)" (fibonacci 10) 55)
(probar "(fibonacci 15)" (fibonacci 15) 610)
;;; predecir
; Parte B. Un sendero tiene n baldosas en fila, y se recorre dando pasos de
; una o de dos baldosas. caminos cuenta las maneras de recorrerlo. Predecir
; el valor de cada llamada; sirve dibujar los senderos chicos.
(define (caminos n)
  (if (<= n 1)
      1
      (+ (caminos (- n 1)) (caminos (- n 2)))))
(caminos 1)                              ; ⇒ 1
(caminos 2)                              ; ⇒ 2
(caminos 3)                              ; ⇒ 3
(caminos 5)                              ; ⇒ 8
(caminos 7)                              ; ⇒ 21
