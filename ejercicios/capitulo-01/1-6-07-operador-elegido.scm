; fuentes: ST98-PS1-T3, CA-1.7
;;; propuesto
; Con este procedimiento, que suma a a el valor absoluto de b:
(define (a-mas-abs-b a b)
  ((if (> b 0) + -) a b))

; Parte B. Con la misma idea, a-menos-abs-b devuelve a - |b|.
(define (a-menos-abs-b a b)
  ...)
;;; solucion
(define (a-mas-abs-b a b)
  ((if (> b 0) + -) a b))

(define (a-menos-abs-b a b)
  ((if (> b 0) - +) a b))
;;; pruebas
(probar "B: 10 - |4|" (a-menos-abs-b 10 4) 6)
(probar "B: 10 - |-4|" (a-menos-abs-b 10 -4) 6)
(probar "B: 1 - |-1/2|" (a-menos-abs-b 1 -1/2) 1/2)
(probar "B: 5 - |0|" (a-menos-abs-b 5 0) 5)
;;; contexto
(define (a-mas-abs-b a b)
  ((if (> b 0) + -) a b))
(define (misterio-1 a b c)
  (* c (if (< a b) a b)))
(define (misterio-2 x)
  ((if (< x 0) - +) x))
;;; predecir
; Parte A. El valor de cuatro llamadas a a-mas-abs-b y del if que elige
; el operador.
(a-mas-abs-b 3 4)                        ; ⇒ 7
(a-mas-abs-b 3 -4)                       ; ⇒ 7
(a-mas-abs-b -3 0)                       ; ⇒ -3
(a-mas-abs-b 10 -1/2)                    ; ⇒ 21/2
(if (> -4 0) + -)                        ; ⇒ procedimiento
;;; clasificar
; Parte C. Elegir la frase que dice qué calcula cada procedimiento (qué,
; no cómo).
; opciones: el menor de a y b por c, el mayor de a y b por c, el producto de los tres números, el valor absoluto de x, el opuesto de x
misterio-1                               ; ⇒ el menor de a y b por c
misterio-2                               ; ⇒ el valor absoluto de x
