; fuentes: UCO-T1-EJ, TYS-5.2-ej2, TSPL-2.5-ej3, UA-T5b-6
; En el cuerpo de nivel-visto, nivel es una variable libre: la global.
(define nivel 'global)
(define (nivel-visto) nivel)
(define (visto-desde nivel) (nivel-visto))
(nivel-visto)                                 ; ⇒ global
(visto-desde 'parametro)                      ; ⇒ global
(let ((nivel 'let))
  (nivel-visto))                              ; ⇒ global

; con-iva lee la tasa global; un let con otra tasa no la cambia.
(define tasa 21)
(define (con-iva precio)
  (+ precio (/ (* precio tasa) 100)))
(con-iva 100)                                 ; ⇒ 121
(let ((tasa 10))
  (con-iva 100))                              ; ⇒ 121

; Una expresión escrita dentro del let sí ve la tasa del let.
(let ((tasa 10))
  (+ 100 (/ (* 100 tasa) 100)))               ; ⇒ 110

; Un lambda armado dentro de un let conserva la tasa de ese let,
; aunque se aplique dentro de otro.
(define con-recargo
  (let ((tasa 5))
    (lambda (precio) (+ precio (/ (* precio tasa) 100)))))
(con-recargo 100)                             ; ⇒ 105
(let ((tasa 50))
  (con-recargo 100))                          ; ⇒ 105
tasa                                          ; ⇒ 21
