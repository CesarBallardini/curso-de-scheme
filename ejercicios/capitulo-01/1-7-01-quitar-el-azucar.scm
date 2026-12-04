; fuentes: 6090-HW4-1
;;; propuesto
; Cada procedimiento se escribió primero con un let, que se muestra en el
; comentario. Escribir su cuerpo sin let: como la aplicación de un lambda
; a los valores de las variables.

; 1. (define (cuadrado-del-siguiente n)
;      (let ((s (+ n 1)))
;        (* s s)))
(define (cuadrado-del-siguiente n)
  ...)

; 2. (define (perimetro-y-area largo ancho)
;      (let ((perimetro (* 2 (+ largo ancho)))
;            (area (* largo ancho)))
;        (list perimetro area)))
(define (perimetro-y-area largo ancho)
  ...)

; 3. Un let dentro de otro.
;    (define (precio-con-envio precio)
;      (let ((con-iva (* precio 121/100)))
;        (let ((envio (if (> con-iva 5000) 0 800)))
;          (+ con-iva envio))))
(define (precio-con-envio precio)
  ...)

; 4. La variable del let es un procedimiento.
;    (define (cuadruple x)
;      (let ((doble (lambda (n) (* 2 n))))
;        (doble (doble x))))
(define (cuadruple x)
  ...)
;;; solucion
(define (cuadrado-del-siguiente n)
  ((lambda (s) (* s s))
   (+ n 1)))

(define (perimetro-y-area largo ancho)
  ((lambda (perimetro area) (list perimetro area))
   (* 2 (+ largo ancho))
   (* largo ancho)))

(define (precio-con-envio precio)
  ((lambda (con-iva)
     ((lambda (envio) (+ con-iva envio))
      (if (> con-iva 5000) 0 800)))
   (* precio 121/100)))

(define (cuadruple x)
  ((lambda (doble) (doble (doble x)))
   (lambda (n) (* 2 n))))
;;; pruebas
(probar "1: (cuadrado-del-siguiente 4)" (cuadrado-del-siguiente 4) 25)
(probar "1: (cuadrado-del-siguiente 0)" (cuadrado-del-siguiente 0) 1)
(probar "1: (cuadrado-del-siguiente -3)" (cuadrado-del-siguiente -3) 4)
(probar "2: (perimetro-y-area 5 3)" (perimetro-y-area 5 3) '(16 15))
(probar "2: (perimetro-y-area 1/2 4)" (perimetro-y-area 1/2 4) '(9 2))
(probar "2: (perimetro-y-area 0 7)" (perimetro-y-area 0 7) '(14 0))
(probar "3: (precio-con-envio 1000), con envío" (precio-con-envio 1000) 2010)
(probar "3: (precio-con-envio 5000), sin envío" (precio-con-envio 5000) 6050)
(probar "3: con IVA justo 5000, paga envío" (precio-con-envio 500000/121) 5800)
(probar "3: (precio-con-envio 4000)" (precio-con-envio 4000) 5640)
(probar "4: (cuadruple 3)" (cuadruple 3) 12)
(probar "4: (cuadruple -1/2)" (cuadruple -1/2) -2)
(probar "4: (cuadruple 0)" (cuadruple 0) 0)
