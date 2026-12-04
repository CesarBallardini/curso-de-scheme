; fuentes: UCO-T3-EJ, C211-24-Lec6
; La nota de un examen, de 0 a 10, como concepto.
(define (concepto nota)
  (cond ((< nota 4) 'desaprobado)
        ((< nota 6) 'aprobado)
        ((< nota 8) 'bueno)
        ((< nota 10) 'muy-bueno)
        (else 'sobresaliente)))
(concepto 2)                     ; ⇒ desaprobado
(concepto 4)                     ; ⇒ aprobado
(concepto 7.5)                   ; ⇒ bueno
(concepto 9)                     ; ⇒ muy-bueno
(concepto 10)                    ; ⇒ sobresaliente

; El cuadrante de un punto (x . y); 0 si está sobre un eje.
(define (cuadrante p)
  (cond ((and (> (car p) 0) (> (cdr p) 0)) 1)
        ((and (< (car p) 0) (> (cdr p) 0)) 2)
        ((and (< (car p) 0) (< (cdr p) 0)) 3)
        ((and (> (car p) 0) (< (cdr p) 0)) 4)
        (else 0)))
(cuadrante '(3 . 4))             ; ⇒ 1
(cuadrante '(-3 . 4))            ; ⇒ 2
(cuadrante '(-3 . -4))           ; ⇒ 3
(cuadrante '(3 . -4))            ; ⇒ 4
(cuadrante '(0 . 4))             ; ⇒ 0

; La misma decisión con if, con cond y con case.
(define (dia-habil-1? n)
  (if (or (= n 6) (= n 7)) #f #t))
(define (dia-habil-2? n)
  (cond ((= n 6) #f)
        ((= n 7) #f)
        (else #t)))
(define (dia-habil-3? n)
  (case n
    ((6 7) #f)
    (else #t)))
(list (dia-habil-1? 3) (dia-habil-2? 3) (dia-habil-3? 3))   ; ⇒ (#t #t #t)
(list (dia-habil-1? 7) (dia-habil-2? 7) (dia-habil-3? 7))   ; ⇒ (#f #f #f)
