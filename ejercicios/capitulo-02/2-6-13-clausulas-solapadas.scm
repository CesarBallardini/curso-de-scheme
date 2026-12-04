; fuentes: HtDP2e-ej-25
;;; propuesto
; forma-con-error quiere clasificar un rectángulo por su ancho y su alto:
; apaisado si es más ancho que alto, vertical si es más alto que ancho, y
; cuadrado si los dos son iguales. Esta prueba falla:
;   (forma-con-error 4 4) ; da apaisado, y se esperaba cuadrado
(define (forma-con-error ancho alto)
  (cond ((>= ancho alto) 'apaisado)
        ((= ancho alto) 'cuadrado)
        (else 'vertical)))

; A. La traza de (forma-con-error 4 4), como lista citada: muestra qué
;    cláusula gana. El símbolo del final va citado.
(define traza
  '((forma-con-error 4 4)
    ...))

; B. forma, corregida.
; firma: numero numero -> simbolo
(define (forma ancho alto)
  ...)
;;; solucion
(define (forma-con-error ancho alto)
  (cond ((>= ancho alto) 'apaisado)
        ((= ancho alto) 'cuadrado)
        (else 'vertical)))

(define traza
  '((forma-con-error 4 4)
    (cond ((>= 4 4) 'apaisado) ((= 4 4) 'cuadrado) (else 'vertical))
    (cond (#t 'apaisado) ((= 4 4) 'cuadrado) (else 'vertical))
    'apaisado))

; firma: numero numero -> simbolo
(define (forma ancho alto)
  (cond ((> ancho alto) 'apaisado)
        ((= ancho alto) 'cuadrado)
        (else 'vertical)))
;;; alternativa igualdad-primero
(define (forma-con-error ancho alto)
  (cond ((>= ancho alto) 'apaisado)
        ((= ancho alto) 'cuadrado)
        (else 'vertical)))

(define traza
  '((forma-con-error 4 4)
    (cond ((>= 4 4) 'apaisado) ((= 4 4) 'cuadrado) (else 'vertical))
    (cond (#t 'apaisado) ((= 4 4) 'cuadrado) (else 'vertical))
    'apaisado))

; La pregunta más estricta va primero, y el >= queda como estaba.
; firma: numero numero -> simbolo
(define (forma ancho alto)
  (cond ((= ancho alto) 'cuadrado)
        ((>= ancho alto) 'apaisado)
        (else 'vertical)))
;;; pruebas
(probar "A: la primera condición, con 4 y 4"
        (and (member '(cond (#t 'apaisado) ((= 4 4) 'cuadrado) (else 'vertical)) traza) #t)
        #t)
(probar "A: gana la primera cláusula" (list-ref traza (- (length traza) 1)) ''apaisado)
(probar "A: la segunda cláusula no se llega a mirar"
        (and (member '(cond ((= 4 4) 'cuadrado) (else 'vertical)) traza) #t)
        #f)
(probar "B: (forma 4 4)" (forma 4 4) 'cuadrado)
(probar "B: (forma 16 9)" (forma 16 9) 'apaisado)
(probar "B: (forma 9 16)" (forma 9 16) 'vertical)
(probar "B: (forma 5/2 2.5), iguales aunque uno es exacto" (forma 5/2 2.5) 'cuadrado)
(probar "B: (forma 0 0)" (forma 0 0) 'cuadrado)
