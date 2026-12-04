; fuentes: UCO-T2-EJ
; El área de un triángulo de lados a, b y c, con s, el semiperímetro:
; la raíz de s(s - a)(s - b)(s - c).

; 1. Sin nombres locales: el semiperímetro se escribe cuatro veces.
(define (area-1 a b c)
  (sqrt (* (/ (+ a b c) 2)
           (- (/ (+ a b c) 2) a)
           (- (/ (+ a b c) 2) b)
           (- (/ (+ a b c) 2) c))))
(area-1 3 4 5)                                ; ⇒ 6.0

; 2. Con let: el semiperímetro tiene nombre y se calcula una vez.
(define (area-2 a b c)
  (let ((s (/ (+ a b c) 2)))
    (sqrt (* s (- s a) (- s b) (- s c)))))
(area-2 3 4 5)                                ; ⇒ 6.0

; 3. Con let*: también el producto tiene nombre, y usa s.
(define (area-3 a b c)
  (let* ((s (/ (+ a b c) 2))
         (producto (* s (- s a) (- s b) (- s c))))
    (sqrt producto)))
(area-3 3 4 5)                                ; ⇒ 6.0

; 4. Con un define interno para el semiperímetro.
(define (area-4 a b c)
  (define s (/ (+ a b c) 2))
  (sqrt (* s (- s a) (- s b) (- s c))))
(area-4 3 4 5)                                ; ⇒ 6.0

; Las cuatro dan lo mismo con otros lados.
(list (area-1 5 5 6) (area-2 5 5 6) (area-3 5 5 6) (area-4 5 5 6))
                                              ; ⇒ (12.0 12.0 12.0 12.0)
(area-2 1 1 1)                                ; ⇒ 0.4330127018922193
