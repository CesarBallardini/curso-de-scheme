; fuentes: HtDP2e-ej-420
;;; propuesto
; serie-oscilante: los primeros n términos de 1, -99/100, (99/100)^2, ...:
; cada término es el anterior multiplicado por -99/100, en exactos.
; serie-inexacta: lo mismo con 1.0 y -0.99, en inexactos.
; suma ya está escrita.
; (serie-oscilante 3) ; ⇒ (1 -99/100 9801/10000)

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: natural -> (lista-de numero)
(define (serie-oscilante n)
  ...)

; firma: natural -> (lista-de numero)
(define (serie-inexacta n)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; serie-desde: k términos a partir de t, cada uno el anterior por r.
; firma: numero numero natural -> (lista-de numero)
(define (serie-desde t r k)
  (if (= k 0)
      '()
      (cons t (serie-desde (* t r) r (- k 1)))))

; firma: natural -> (lista-de numero)
(define (serie-oscilante n)
  (serie-desde 1 -99/100 n))

; firma: natural -> (lista-de numero)
(define (serie-inexacta n)
  (serie-desde 1.0 -0.99 n))
;;; pruebas
(probar "tres exactos" (serie-oscilante 3) '(1 -99/100 9801/10000))
(probar "ninguno" (serie-oscilante 0) '())
(probar "suma de dos" (suma (serie-oscilante 2)) 1/100)
(probar-aprox "tres inexactos" (suma (serie-inexacta 3)) 0.9901 1e-12)
(probar "inexactos" (inexact? (car (serie-inexacta 5))) #t)
(probar "largo" (length (serie-oscilante 50)) 50)
;;; contexto
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))
(define (serie-desde t r k)
  (if (= k 0)
      '()
      (cons t (serie-desde (* t r) r (- k 1)))))
(define (serie-oscilante n)
  (serie-desde 1 -99/100 n))
(define (serie-inexacta n)
  (serie-desde 1.0 -0.99 n))
;;; predecir
(serie-oscilante 4)                            ; ⇒ (1 -99/100 9801/10000 -970299/1000000)
; Exactos: cada término es un racional con su numerador y su denominador enteros.
(serie-inexacta 4)                             ; ⇒ (1.0 -0.99 0.9801 -0.9702989999999999)
; El cuarto término no es -0.970299: el producto inexacto ya perdió la última cifra.
(suma (serie-oscilante 2))                     ; ⇒ 1/100
; 1 - 99/100, exacto.
(suma (serie-inexacta 2))                      ; ⇒ 0.010000000000000009
; 1.0 - 0.99 no da exactamente 0.01: 0.99 no tiene una escritura exacta en base 2.
(suma (serie-inexacta 100))                    ; ⇒ 0.3185767129280255
; Cien sumas inexactas: cada una redondea.
(exact->inexact (suma (serie-oscilante 100)))  ; ⇒ 0.31857671292802536
; La suma exacta de los cien términos, convertida al final a inexacto: es el inexacto más cercano a la suma verdadera.
(= (suma (serie-inexacta 100)) (exact->inexact (suma (serie-oscilante 100)))) ; ⇒ #f
; Difieren en las últimas cifras: los redondeos de cada suma inexacta se acumulan.
