; fuentes: COMP210-S03-Lab07
;;; contexto
(define tasa-de-crecimiento 11/10)
(define (crecido n) (* n tasa-de-crecimiento))
(define (crecido-local n)
  (let ((tasa-de-crecimiento 13/10))
    (* n tasa-de-crecimiento)))
(define w 1)
(define y 5)
(define (suma-con-locales w y)
  (let ((w 2) (z 6))
    (+ w y z)))
(define (dos-veces v)
  (define (sumado u) (+ u y))
  (define y 100)
  (sumado (sumado v)))
;;; predecir
(let ((tasa-de-crecimiento 13/10)) (crecido 10)) ; ⇒ 11
(crecido-local 10)                       ; ⇒ 13
(let ((w 2) (z 6)) (+ w y z))            ; ⇒ 13
(suma-con-locales 8 3)                   ; ⇒ 11
(suma-con-locales y w)                   ; ⇒ 9
(let ((w 2) (y w)) (+ w y))              ; ⇒ 3
(let* ((w 2) (y w)) (+ w y))             ; ⇒ 4
(dos-veces 20)                           ; ⇒ 220
(let ((u 30) (y 31))
  (define (sumado u) (* u y))
  (sumado 20))                           ; ⇒ 620
(sumado 20)                              ; ⇒ error
