; fuentes: UCO-P1-E3, CHI-EJ-1.1, COMP210-S03-HW1-1, TSPL-2.2.1, FT96-PS1-E1
;;; propuesto
; Escribir cada fórmula en notación prefija, como una sola expresión.
; No se admite calcular a mano una parte y escribir el resultado: la
; expresión tiene que hacer todas las operaciones de la fórmula.

; 1.  (3 + 5) × (7 − 2)
(define valor-1 ...)
; 2.  (1/2 + 3/4) ÷ (2/3 − 1/6)
(define valor-2 ...)
; 3.  −2.5 × 4 + 1.5 × (−6)
(define valor-3 ...)
; 4.  1 + 1 ÷ (1 + 1 ÷ (1 + 1/2))
(define valor-4 ...)
; 5.  6 + 3 + (4 − (2 − (5 + 1/3)))
;     ─────────────────────────────
;        2 × (7 − 3) × (1 − 4)
(define valor-5 ...)

; 6. Las dos raíces de a·x² + b·x + c = 0, con la fórmula cuadrática:
;            −b + √(b² − 4·a·c)              −b − √(b² − 4·a·c)
;    mayor = ──────────────────      menor = ──────────────────
;                  2·a                              2·a
;    Las expresiones usan a, b y c: tienen que seguir valiendo si se
;    cambian sus valores.
(define a 2)
(define b -7)
(define c 3)
(define raiz-mayor ...)
(define raiz-menor ...)
;;; solucion
(define valor-1 (* (+ 3 5) (- 7 2)))
(define valor-2 (/ (+ 1/2 3/4) (- 2/3 1/6)))
(define valor-3 (+ (* -2.5 4) (* 1.5 -6)))
(define valor-4 (+ 1 (/ 1 (+ 1 (/ 1 (+ 1 1/2))))))
(define valor-5 (/ (+ 6 3 (- 4 (- 2 (+ 5 1/3))))
                   (* 2 (- 7 3) (- 1 4))))

(define a 2)
(define b -7)
(define c 3)
(define raiz-mayor (/ (+ (- b) (sqrt (- (* b b) (* 4 a c))))
                      (* 2 a)))
(define raiz-menor (/ (- (- b) (sqrt (- (* b b) (* 4 a c))))
                      (* 2 a)))
;;; alternativa con-discriminante
(define valor-1 (* (+ 3 5) (- 7 2)))
(define valor-2 (/ (+ 1/2 3/4) (- 2/3 1/6)))
(define valor-3 (+ (* -2.5 4) (* 1.5 -6)))
(define valor-4 (+ 1 (/ 1 (+ 1 (/ 1 (+ 1 1/2))))))
(define valor-5 (/ (+ 6 3 (- 4 (- 2 (+ 5 1/3))))
                   (* 2 (- 7 3) (- 1 4))))

(define a 2)
(define b -7)
(define c 3)
(define discriminante (- (* b b) (* 4 a c)))
(define raiz-mayor (/ (+ (- b) (sqrt discriminante)) (* 2 a)))
(define raiz-menor (/ (- (- b) (sqrt discriminante)) (* 2 a)))
;;; pruebas
(probar "1: (3 + 5) × (7 − 2)" valor-1 (* (+ 3 5) (- 7 2)))
(probar "2: (1/2 + 3/4) ÷ (2/3 − 1/6), exacto" valor-2 (/ (+ 1/2 3/4) (- 2/3 1/6)))
(probar-aprox "3: −2.5 × 4 + 1.5 × (−6)" valor-3 (+ (* -2.5 4) (* 1.5 -6)) 1e-9)
(probar "4: la fracción continua, exacta" valor-4 (+ 1 (/ 1 (+ 1 (/ 1 (+ 1 1/2))))))
(probar "5: la fracción grande, exacta" valor-5 (/ (+ 6 3 (- 4 (- 2 (+ 5 1/3)))) (* 2 (- 7 3) (- 1 4))))
(probar-aprox "6: raiz-mayor, con los a, b y c del bloque" raiz-mayor (/ (+ (- b) (sqrt (- (* b b) (* 4 a c)))) (* 2 a)) 1e-9)
(probar-aprox "6: raiz-menor, con los a, b y c del bloque" raiz-menor (/ (- (- b) (sqrt (- (* b b) (* 4 a c)))) (* 2 a)) 1e-9)
(probar-aprox "6: raiz-mayor es raíz: a·x² + b·x + c = 0" (+ (* a raiz-mayor raiz-mayor) (* b raiz-mayor) c) 0 1e-9)
(probar-aprox "6: raiz-menor es raíz: a·x² + b·x + c = 0" (+ (* a raiz-menor raiz-menor) (* b raiz-menor) c) 0 1e-9)
