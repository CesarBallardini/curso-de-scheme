; fuentes: CA-4.12
;;; propuesto
; 24 se escribe como producto de dos o más factores, cada uno de por lo
; menos 2, de seis maneras sin importar el orden: 2 · 12, 2 · 2 · 6,
; 2 · 2 · 2 · 3, 2 · 3 · 4, 3 · 8 y 4 · 6.
; maneras-de-factorizar-desde: de cuántas maneras se escribe n como
; producto de dos o más factores, cada uno de por lo menos m.
; maneras-de-factorizar: lo mismo, con factores de por lo menos 2.
; (maneras-de-factorizar 24) ; ⇒ 6
; (maneras-de-factorizar-desde 24 3) ; ⇒ 2

; firma: natural natural -> natural
(define (maneras-de-factorizar-desde n m)
  ...)

; firma: natural -> natural
(define (maneras-de-factorizar n)
  ...)
;;; solucion
; Tres casos. Si m² > n, dos factores de por lo menos m ya dan más que
; n: ninguna manera. Si m no divide a n, m no puede ser un factor: las
; mismas maneras que desde m + 1. Si lo divide, las maneras que usan m
; (m por n/m, o m por una factorización de n/m desde m) más las que no.
; firma: natural natural -> natural
(define (maneras-de-factorizar-desde n m)
  (cond ((> (* m m) n) 0)
        ((not (= (remainder n m) 0)) (maneras-de-factorizar-desde n (+ m 1)))
        (else (+ 1
                 (maneras-de-factorizar-desde (quotient n m) m)
                 (maneras-de-factorizar-desde n (+ m 1))))))

; firma: natural -> natural
(define (maneras-de-factorizar n)
  (maneras-de-factorizar-desde n 2))
;;; alternativa listando
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; factorizaciones-desde: las factorizaciones mismas, cada una como la
; lista de sus factores de menor a mayor. Los mismos casos que la
; cuenta: el 1 de la cuenta es la lista (m n/m), y las que usan m más
; de una vez son m delante de las de n/m.
; firma: natural natural -> (lista-de (lista-de natural))
(define (factorizaciones-desde n m)
  (cond ((> (* m m) n) '())
        ((not (= (remainder n m) 0)) (factorizaciones-desde n (+ m 1)))
        (else (cons (list m (quotient n m))
                    (append (antepuesto-a-cada-una
                             m (factorizaciones-desde (quotient n m) m))
                            (factorizaciones-desde n (+ m 1)))))))

; firma: natural natural -> natural
(define (maneras-de-factorizar-desde n m)
  (length (factorizaciones-desde n m)))

; firma: natural -> natural
(define (maneras-de-factorizar n)
  (maneras-de-factorizar-desde n 2))
;;; pruebas
(probar "del ejemplo" (maneras-de-factorizar 24) 6)
(probar "desde 3" (maneras-de-factorizar-desde 24 3) 2)
(probar "doce" (maneras-de-factorizar 12) 3)
(probar "un primo no tiene ninguna" (maneras-de-factorizar 97) 0)
(probar "uno y dos" (list (maneras-de-factorizar 1) (maneras-de-factorizar 2)) '(0 0))
(probar "un cuadrado de primo" (maneras-de-factorizar 49) 1)
(probar "potencias de 2"
        (map maneras-de-factorizar '(4 8 16 32 64))
        '(1 2 4 6 10))
(probar "otros"
        (map maneras-de-factorizar '(30 36 60 100 120))
        '(4 8 10 8 20))
(probar "desde un m demasiado grande" (maneras-de-factorizar-desde 36 7) 0)
(probar "desde 6: solo 6 · 6" (maneras-de-factorizar-desde 36 6) 1)
(probar "trescientos sesenta" (maneras-de-factorizar 360) 51)
