; fuentes: FRBA08-G3-1.14, TLS-cociente, CA-ej-cociente-por-restas
;;; propuesto
; Parte B. cociente-y-resto de dos naturales (n ≥ 0, d > 0) devuelve el par
; (cociente . resto), restando d hasta que no se pueda más. Sin quotient,
; remainder ni modulo.
; (cociente-y-resto 17 5) ; ⇒ (3 . 2)
(define (cociente-y-resto n d)
  ...)
; Parte C. La misma operación para enteros cualesquiera (d ≠ 0), con el
; criterio de quotient y remainder: el resto tiene el signo de n.
; (cociente-y-resto-entero -17 5) ; ⇒ (-3 . -2)
(define (cociente-y-resto-entero n d)
  ...)
;;; solucion
(define (cociente-y-resto n d)
  (if (< n d)
      (cons 0 n)
      (let ((resto-de-restar (cociente-y-resto (- n d) d)))
        (cons (+ 1 (car resto-de-restar)) (cdr resto-de-restar)))))
(define (cociente-y-resto-entero n d)
  (cond ((< n 0)
         (let ((par (cociente-y-resto-entero (- n) d)))
           (cons (- (car par)) (- (cdr par)))))
        ((< d 0)
         (let ((par (cociente-y-resto n (- d))))
           (cons (- (car par)) (cdr par))))
        (else (cociente-y-resto n d))))
;;; pruebas
(probar "B: (cociente-y-resto 17 5)" (cociente-y-resto 17 5) '(3 . 2))
(probar "B: (cociente-y-resto 20 5)" (cociente-y-resto 20 5) '(4 . 0))
(probar "B: (cociente-y-resto 3 5)" (cociente-y-resto 3 5) '(0 . 3))
(probar "B: (cociente-y-resto 0 7)" (cociente-y-resto 0 7) '(0 . 0))
(probar "C: (cociente-y-resto-entero -17 5)" (cociente-y-resto-entero -17 5) '(-3 . -2))
(probar "C: (cociente-y-resto-entero 17 -5)" (cociente-y-resto-entero 17 -5) '(-3 . 2))
(probar "C: (cociente-y-resto-entero -17 -5)" (cociente-y-resto-entero -17 -5) '(3 . -2))
(probar "C: (cociente-y-resto-entero 17 5)" (cociente-y-resto-entero 17 5) '(3 . 2))
;;; predecir
; Parte A. ¿Qué calcula esta función? Predecir el valor de cuatro llamadas
; y escribir después una expresión que dé lo mismo, sin misterio.
(define (misterio n d)
  (if (< n d)
      0
      (+ 1 (misterio (- n d) d))))
(misterio 17 5)                          ; ⇒ 3
(misterio 20 5)                          ; ⇒ 4
(misterio 3 5)                           ; ⇒ 0
(misterio 0 7)                           ; ⇒ 0
;;; escribir
; Una expresión que dé el mismo valor que (misterio 17 5), sin definir nada.
; ? El valor de (misterio 17 5), con una primitiva de R5RS.
(quotient 17 5)
