; fuentes: UA-P06-E3b, HtDP2e-ej-504, COMP210-S03-Ex1-5, DP-4.1-6
;;; propuesto
; valor-en-base-desde: el número que forman las cifras de una lista en la
; base dada, desde la más significativa, detrás de un valor v ya leído:
; cada cifra multiplica lo leído por la base y le suma la cifra.
; Invariante: (valor-en-base-desde cifras base v) =
;             v · base^(largo de cifras) + el valor de cifras
; valor-en-base: el valor de una lista de cifras en una base.
; valor-de-bits: el valor de una lista de bits, el más significativo
; primero.
; valor-decimal: el valor de una lista de cifras decimales.
; (valor-de-bits '(1 1 0 1)) ; ⇒ 13
; (valor-decimal '(2 0 2 6)) ; ⇒ 2026

; firma: (lista-de natural) natural natural -> natural
(define (valor-en-base-desde cifras base v)
  ...)

; firma: (lista-de natural) natural -> natural
(define (valor-en-base cifras base)
  ...)

; firma: (lista-de bit) -> natural
(define (valor-de-bits bits)
  ...)

; firma: (lista-de natural) -> natural
(define (valor-decimal cifras)
  ...)
;;; solucion
; Invariante: (valor-en-base-desde cifras base v) =
;             v · base^(largo de cifras) + el valor de cifras
; firma: (lista-de natural) natural natural -> natural
(define (valor-en-base-desde cifras base v)
  (if (null? cifras)
      v
      (valor-en-base-desde (cdr cifras) base (+ (* v base) (car cifras)))))

; firma: (lista-de natural) natural -> natural
(define (valor-en-base cifras base)
  (valor-en-base-desde cifras base 0))

; firma: (lista-de bit) -> natural
(define (valor-de-bits bits)
  (valor-en-base bits 2))

; firma: (lista-de natural) -> natural
(define (valor-decimal cifras)
  (valor-en-base cifras 10))
;;; alternativa invirtiendo
; Dar vuelta la lista y leerla desde la menos significativa, como en
; 3-4-27, sin acumulador.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de natural) natural -> natural
(define (valor-desde-la-menor cifras base)
  (if (null? cifras)
      0
      (+ (car cifras) (* base (valor-desde-la-menor (cdr cifras) base)))))

; firma: (lista-de natural) natural natural -> natural
(define (valor-en-base-desde cifras base v)
  (+ (* v (expt base (length cifras)))
     (valor-en-base cifras base)))

; firma: (lista-de natural) natural -> natural
(define (valor-en-base cifras base)
  (valor-desde-la-menor (invertida-sobre cifras '()) base))

; firma: (lista-de bit) -> natural
(define (valor-de-bits bits)
  (valor-en-base bits 2))

; firma: (lista-de natural) -> natural
(define (valor-decimal cifras)
  (valor-en-base cifras 10))
;;; pruebas
(probar "trece" (valor-de-bits '(1 1 0 1)) 13)
(probar "sin bits" (valor-de-bits '()) 0)
(probar "con ceros adelante" (valor-de-bits '(0 0 1 0)) 2)
(probar "ocho unos" (valor-de-bits '(1 1 1 1 1 1 1 1)) 255)
(probar "decimal" (valor-decimal '(2 0 2 6)) 2026)
(probar "en base 16" (valor-en-base '(15 15) 16) 255)
(probar "desde un valor" (valor-en-base-desde '(3 4) 10 12) 1234)
(probar "un número grande" (valor-decimal '(9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9))
        99999999999999999999)
