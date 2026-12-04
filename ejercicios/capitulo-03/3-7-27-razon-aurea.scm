; fuentes: CA-ej-razon-aurea, CA-3.7, CA-3.8, UCO-P3-E6, UCO13-P3-E1
;;; propuesto
; La razón áurea φ = (1 + √5) / 2 cumple φ = 1 + 1/φ. Partiendo de 1 y
; aplicando una y otra vez x -> 1 + 1/x, las aproximaciones se acercan a φ.
; Con números exactos, son fracciones: 1, 2, 3/2, 5/3, 8/5, …
; mejorada: la aproximación que sigue a x, 1 + 1/x.
; aproximacion-aurea: la aproximación que se obtiene mejorando k veces el 1.
; suficiente?: si el error de la fracción x es seguro menor que cota. Para
; estas fracciones, el error es menor que uno sobre el cuadrado del
; denominador.
; aurea-con-error-menor-que: la primera aproximación, desde 1, que es
; suficiente para cota. Con denominator.
; radicales-recursiva y radicales-iterativa: φ también es el límite de
; √(1 + √(1 + √(1 + …))). Con n raíces sobre 1.0: n = 0 da 1.0, y cada
; raíz más es √(1 + lo anterior). Una deja operaciones pendientes y la otra
; no. Con 1.0, para trabajar con inexactos.
; binet: el n-ésimo número de Fibonacci por la fórmula de Binet,
; (φⁿ - ψⁿ) / √5, con ψ = (1 - √5) / 2, redondeado. producto-por-potencia,
; de la sección, ya está escrita.
; cociente-de-fibonacci: los cocientes de dos números de Fibonacci seguidos,
; 1/1, 2/1, 3/2, 5/3, …, hasta que dos seguidos difieran en menos que cota;
; devuelve el último. Con un auxiliar que lleva los dos números.
; (aproximacion-aurea 5) ; ⇒ 13/8
; (cociente-de-fibonacci 1/1000) ; ⇒ 89/55

; Invariante: (producto-por-potencia a b e) = a · b^e
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; firma: numero -> numero
(define (mejorada x)
  ...)

; firma: natural -> racional
(define (aproximacion-aurea k)
  ...)

; firma: racional racional -> booleano
(define (suficiente? x cota)
  ...)

; firma: racional -> racional
(define (aurea-con-error-menor-que cota)
  ...)

; firma: natural -> numero
(define (radicales-recursiva n)
  ...)

; firma: natural -> numero
(define (radicales-iterativa n)
  ...)

; firma: natural -> numero
(define (binet n)
  ...)

; firma: racional -> racional
(define (cociente-de-fibonacci cota)
  ...)
;;; solucion
; Invariante: (producto-por-potencia a b e) = a · b^e
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; firma: numero -> numero
(define (mejorada x)
  (+ 1 (/ 1 x)))

; mejorada-veces: x mejorada k veces.
; firma: numero natural -> numero
(define (mejorada-veces x k)
  (if (= k 0)
      x
      (mejorada-veces (mejorada x) (- k 1))))

; firma: natural -> racional
(define (aproximacion-aurea k)
  (mejorada-veces 1 k))

; firma: racional racional -> booleano
(define (suficiente? x cota)
  (< (/ 1 (* (denominator x) (denominator x))) cota))

; mejorada-hasta: la primera aproximación suficiente, desde x.
; firma: racional racional -> racional
(define (mejorada-hasta x cota)
  (if (suficiente? x cota)
      x
      (mejorada-hasta (mejorada x) cota)))

; firma: racional -> racional
(define (aurea-con-error-menor-que cota)
  (mejorada-hasta 1 cota))

; firma: natural -> numero
(define (radicales-recursiva n)
  (if (= n 0)
      1.0
      (sqrt (+ 1 (radicales-recursiva (- n 1))))))

; Invariante: x tiene ya las raíces hechas; faltan n.
; firma: numero natural -> numero
(define (radicales-desde x n)
  (if (= n 0)
      x
      (radicales-desde (sqrt (+ 1 x)) (- n 1))))

; firma: natural -> numero
(define (radicales-iterativa n)
  (radicales-desde 1.0 n))

; firma: natural -> numero
(define (binet n)
  (let ((phi (/ (+ 1 (sqrt 5.0)) 2))
        (psi (/ (- 1 (sqrt 5.0)) 2)))
    (round (/ (- (producto-por-potencia 1 phi n)
                 (producto-por-potencia 1 psi n))
              (sqrt 5.0)))))

; cociente-desde: a y b son dos números de Fibonacci seguidos.
; firma: natural natural racional -> racional
(define (cociente-desde a b cota)
  (let ((actual (/ b a))
        (siguiente (/ (+ a b) b)))
    (if (< (abs (- siguiente actual)) cota)
        siguiente
        (cociente-desde b (+ a b) cota))))

; firma: racional -> racional
(define (cociente-de-fibonacci cota)
  (cociente-desde 1 1 cota))
;;; pruebas
(define phi (/ (+ 1 (sqrt 5.0)) 2))
(probar "mejorada de 1" (mejorada 1) 2)
(probar "mejorada de 5/3" (mejorada 5/3) 8/5)
(probar "cinco veces" (aproximacion-aurea 5) 13/8)
(probar "diez veces" (aproximacion-aurea 10) 144/89)
(probar "ninguna vez" (aproximacion-aurea 0) 1)
(probar "suficiente" (suficiente? 89/55 1/1000) #t)
(probar "todavía no" (suficiente? 13/8 1/1000) #f)
(probar "error menor que un milésimo" (aurea-con-error-menor-que 1/1000) 55/34)
(probar "error menor que 10 a la -79: el denominador"
        (> (* (denominator (aurea-con-error-menor-que (/ 1 (expt 10 79))))
              (denominator (aurea-con-error-menor-que (/ 1 (expt 10 79)))))
           (expt 10 79))
        #t)
(probar-aprox "error menor que 10 a la -79: cerca de φ"
              (exact->inexact (aurea-con-error-menor-que (/ 1 (expt 10 79))))
              phi 1e-15)
(probar-aprox "treinta radicales" (radicales-recursiva 30) phi 1e-12)
(probar-aprox "treinta radicales, iterativa" (radicales-iterativa 30) phi 1e-12)
(probar "cero radicales" (radicales-iterativa 0) 1.0)
(probar "las dos dan lo mismo" (= (radicales-recursiva 12) (radicales-iterativa 12)) #t)
(probar-aprox "binet 10" (binet 10) 55 1e-9)
(probar-aprox "binet 30" (binet 30) 832040 1e-6)
(probar "cociente con un milésimo" (cociente-de-fibonacci 1/1000) 89/55)
(probar "cociente con un millonésimo" (cociente-de-fibonacci 1/1000000) 2584/1597)
