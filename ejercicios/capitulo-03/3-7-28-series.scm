; fuentes: UCO-P3-E5, UCO13-P3-E3, USM-T4-5
;;; propuesto
; Todas devuelven números inexactos: se trabaja con 1.0 en lugar de 1.
; e-aproximado: los términos (1 + 1/n)ⁿ, para n = 1, 2, 3, …, se acercan
; al número e. El primer término que difiere del anterior en menos que
; cota. Cada término se calcula con producto-por-potencia, que ya está
; escrita.
; pi-por-leibniz: π/4 = 1 - 1/3 + 1/5 - 1/7 + …. Cuatro veces la suma de
; los términos, hasta el primero cuyo valor absoluto es menor que cota,
; que ya no se suma. El signo de cada término es el opuesto del anterior.
; pi-por-wallis: π/2 = (2/1 · 2/3) · (4/3 · 4/5) · (6/5 · 6/7) · …, donde
; el factor k es 4k² / (4k² - 1). Dos veces el producto de los factores,
; hasta el primero que difiere de 1 en menos que cota, que ya no se
; multiplica.
; coseno-recursivo y coseno: cos x = 1 - x²/2! + x⁴/4! - …. Cada término
; sale del anterior: el término k + 1 es el término k por
; -x² / ((2k + 1)(2k + 2)). Se suman los términos hasta el primero cuyo
; valor absoluto es menor que cota. coseno-recursivo deja las sumas
; pendientes; coseno las lleva en un acumulador.
; (pi-por-leibniz 1e-4) ; ⇒ un número cerca de 3.1414

; Invariante: (producto-por-potencia a b e) = a · b^e
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; firma: numero -> numero
(define (e-aproximado cota)
  ...)

; firma: numero -> numero
(define (pi-por-leibniz cota)
  ...)

; firma: numero -> numero
(define (pi-por-wallis cota)
  ...)

; firma: numero numero -> numero
(define (coseno-recursivo x cota)
  ...)

; firma: numero numero -> numero
(define (coseno x cota)
  ...)
;;; solucion
; Invariante: (producto-por-potencia a b e) = a · b^e
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; firma: natural -> numero
(define (termino-de-e n)
  (producto-por-potencia 1 (+ 1 (/ 1.0 n)) n))

; e-desde: el primer término, desde el n-ésimo, que difiere del anterior
; en menos que cota.
; firma: natural numero -> numero
(define (e-desde n cota)
  (let ((actual (termino-de-e n))
        (siguiente (termino-de-e (+ n 1))))
    (if (< (abs (- siguiente actual)) cota)
        siguiente
        (e-desde (+ n 1) cota))))

; firma: numero -> numero
(define (e-aproximado cota)
  (e-desde 1 cota))

; Invariante: suma es la suma de los términos 0 a k - 1, y signo es el
; signo del término k.
; firma: natural numero numero numero -> numero
(define (leibniz-desde k signo suma cota)
  (let ((termino (/ signo (+ (* 2 k) 1))))
    (if (< (abs termino) cota)
        suma
        (leibniz-desde (+ k 1) (- signo) (+ suma termino) cota))))

; firma: numero -> numero
(define (pi-por-leibniz cota)
  (* 4 (leibniz-desde 0 1.0 0 cota)))

; Invariante: producto es el producto de los factores 1 a k - 1.
; firma: natural numero numero -> numero
(define (wallis-desde k producto cota)
  (let ((factor (/ (* 4.0 k k) (- (* 4 k k) 1))))
    (if (< (- factor 1) cota)
        producto
        (wallis-desde (+ k 1) (* producto factor) cota))))

; firma: numero -> numero
(define (pi-por-wallis cota)
  (* 2 (wallis-desde 1 1 cota)))

; siguiente-termino: el término k + 1 de la serie del coseno, a partir del
; término k.
; firma: numero numero natural -> numero
(define (siguiente-termino x termino k)
  (- (/ (* termino x x)
        (* (+ (* 2 k) 1) (+ (* 2 k) 2)))))

; coseno-desde: la suma de los términos desde el k-ésimo, que es termino.
; firma: numero numero natural numero -> numero
(define (coseno-desde x termino k cota)
  (if (< (abs termino) cota)
      0
      (+ termino
         (coseno-desde x (siguiente-termino x termino k) (+ k 1) cota))))

; firma: numero numero -> numero
(define (coseno-recursivo x cota)
  (coseno-desde x 1.0 0 cota))

; Invariante: suma es la suma de los términos 0 a k - 1, y termino es el
; término k.
; firma: numero numero natural numero numero -> numero
(define (coseno-sumado x termino k suma cota)
  (if (< (abs termino) cota)
      suma
      (coseno-sumado x
                     (siguiente-termino x termino k)
                     (+ k 1)
                     (+ suma termino)
                     cota)))

; firma: numero numero -> numero
(define (coseno x cota)
  (coseno-sumado x 1.0 0 0 cota))
;;; pruebas
(probar-aprox "e, de a poco" (e-aproximado 1e-5) 2.718281828 0.01)
(probar "e es mayor que los términos" (< (e-aproximado 1e-5) 2.718281828) #t)
(probar-aprox "π por Leibniz" (pi-por-leibniz 1e-4) 3.141592653589793 0.001)
(probar-aprox "π por Leibniz, más términos" (pi-por-leibniz 1e-5) 3.141592653589793 0.0001)
(probar-aprox "π por Wallis" (pi-por-wallis 1e-6) 3.141592653589793 0.01)
(probar-aprox "coseno de 0" (coseno 0 1e-12) 1 1e-12)
(probar-aprox "coseno de 1" (coseno 1 1e-12) 0.5403023058681398 1e-9)
(probar-aprox "coseno de π/3" (coseno 1.0471975511965976 1e-12) 0.5 1e-9)
(probar-aprox "coseno de π" (coseno 3.141592653589793 1e-12) -1 1e-9)
(probar-aprox "coseno recursivo de 1" (coseno-recursivo 1 1e-12) 0.5403023058681398 1e-9)
(probar-aprox "coseno recursivo de 2" (coseno-recursivo 2 1e-12) -0.4161468365471424 1e-9)
(probar-aprox "las dos versiones" (coseno-recursivo 0.7 1e-12) (coseno 0.7 1e-12) 1e-12)
