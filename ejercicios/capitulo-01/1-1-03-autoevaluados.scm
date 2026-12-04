; fuentes: 6090-HW1-1
;;; propuesto
; Parte B. Una lista citada con tres datos que se evalúan a sí mismos,
; cada uno de una clase distinta (número, cadena, carácter o booleano).
; Por ejemplo, '(1 2 3) tiene la forma pedida, pero sus tres datos son
; números.
(define autoevaluados ...)

; Parte C. Una lista citada con los nombres de las cuatro formas
; especiales que presenta la sección 1.1, en cualquier orden.
(define formas-especiales ...)
;;; solucion
(define autoevaluados '(42 "hola" #t))

(define formas-especiales '(define lambda if quote))
;;; pruebas
(define lados 6)
(define clase-de-dato
  (lambda (dato)
    (cond ((number? dato) 'numero)
          ((string? dato) 'cadena)
          ((char? dato) 'caracter)
          ((boolean? dato) 'booleano)
          (else 'otra))))
(probar "B: son tres datos" (length autoevaluados) 3)
(probar "B: los tres se evalúan a sí mismos" (memq 'otra (map clase-de-dato autoevaluados)) #f)
(probar "B: son de tres clases distintas"
        (let ((clases (map clase-de-dato autoevaluados)))
          (and (= (length clases) 3)
               (not (eq? (car clases) (cadr clases)))
               (not (eq? (car clases) (caddr clases)))
               (not (eq? (cadr clases) (caddr clases)))))
        #t)
(probar "C: son cuatro nombres" (length formas-especiales) 4)
(probar "C: define está" (if (memq 'define formas-especiales) #t #f) #t)
(probar "C: lambda está" (if (memq 'lambda formas-especiales) #t #f) #t)
(probar "C: if está" (if (memq 'if formas-especiales) #t #f) #t)
(probar "C: quote está" (if (memq 'quote formas-especiales) #t #f) #t)
;;; contexto
(define lados 6)
;;; predecir
; Parte A. Predecir el valor de cada expresión de una sola palabra:
; datos que se evalúan a sí mismos y nombres, algunos ligados y otros no.
-12       ; ⇒ -12
2.50      ; ⇒ 2.5
"lados"   ; ⇒ "lados"
#f        ; ⇒ #f
#\Z       ; ⇒ #\Z
sqrt      ; ⇒ procedimiento
lados     ; ⇒ 6
ladrillos ; ⇒ error
pi        ; ⇒ error
if        ; ⇒ error
