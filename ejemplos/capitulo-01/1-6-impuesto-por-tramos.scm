; fuentes: HtDP2e-mp-4.6, TSPL-2.7-ej10, CA-1.5
; Por debajo de $10000 no se paga impuesto; desde $10000 y por debajo de
; $100000, el 10 %; desde $100000, el 21 %.
(define (impuesto precio)
  (cond ((< precio 10000) 0)
        ((< precio 100000) (* 1/10 precio))
        (else (* 21/100 precio))))
(impuesto 5000)                  ; ⇒ 0
(impuesto 10000)                 ; ⇒ 1000
(impuesto 45000)                 ; ⇒ 4500
(impuesto 100000)                ; ⇒ 21000
(impuesto 250000)                ; ⇒ 52500
(impuesto 12500.0)               ; ⇒ 1250.0

; Con las dos primeras cláusulas en el otro orden, la segunda no se
; elige nunca.
(define (impuesto-mal-ordenado precio)
  (cond ((< precio 100000) (* 1/10 precio))
        ((< precio 10000) 0)
        (else (* 21/100 precio))))
(impuesto-mal-ordenado 5000)     ; ⇒ 500

; Con cada intervalo escrito entero, el orden de las cláusulas no importa.
(define (impuesto-por-intervalos precio)
  (cond ((>= precio 100000) (* 21/100 precio))
        ((and (>= precio 10000) (< precio 100000)) (* 1/10 precio))
        ((< precio 10000) 0)))
(impuesto-por-intervalos 5000)   ; ⇒ 0
(impuesto-por-intervalos 45000)  ; ⇒ 4500
(impuesto-por-intervalos 250000) ; ⇒ 52500

; El salto en el borde: un peso más de precio, mil más de impuesto.
(- 9999 (impuesto 9999))         ; ⇒ 9999
(- 10000 (impuesto 10000))       ; ⇒ 9000

; Con tasa marginal, cada tasa grava solo la parte del precio que cae
; en su tramo: 9000 es el 10 % de todo el tramo del medio.
(define (impuesto-marginal precio)
  (cond ((< precio 10000) 0)
        ((< precio 100000) (* 1/10 (- precio 10000)))
        (else (+ 9000 (* 21/100 (- precio 100000))))))
(impuesto-marginal 9999)         ; ⇒ 0
(impuesto-marginal 10000)        ; ⇒ 0
(impuesto-marginal 12500)        ; ⇒ 250
(impuesto-marginal 100000)       ; ⇒ 9000
(impuesto-marginal 250000)       ; ⇒ 40500
