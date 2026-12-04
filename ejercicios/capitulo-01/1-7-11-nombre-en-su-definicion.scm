; fuentes: HtDP2e-ej-302
;;; predecir
; En cada fila, un nombre aparece dentro de la expresión que le da valor
; a ese mismo nombre.
(let ((total (+ total 1))) total)        ; ⇒ error
(define precio 100)
(let ((precio (* precio 2))) precio)     ; ⇒ 200
(let* ((precio (* precio 2)) (precio (+ precio 1))) precio) ; ⇒ 201
(define (siguiente-de n)
  (let ((n (+ n 1)))
    n))
(siguiente-de 4)                         ; ⇒ 5
(define (mismo) mismo)
(mismo)                                  ; ⇒ procedimiento
(procedure? ((mismo)))                   ; ⇒ #t
(define (con-propio-nombre)
  (define y (+ y 1))
  y)
(con-propio-nombre)                      ; ⇒ error
(define lista (cons 1 lista))            ; ⇒ error
