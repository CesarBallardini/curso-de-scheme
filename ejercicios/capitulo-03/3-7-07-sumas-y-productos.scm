; fuentes: CA-7.41, HtDP2e-ej-495, HtDP2e-ej-499
;;; propuesto
; suma-de-cuadrados-desde: s más la suma de los cuadrados de los números de
; l, con la llamada recursiva en posición de cola.
; Invariante: (suma-de-cuadrados-desde l s) = s + la suma de los cuadrados de l
; suma-de-cuadrados: la suma de los cuadrados de l.
; producto-desde: p por el producto de los números de l, de cola.
; Invariante: (producto-desde l p) = p · el producto de l
; producto-de-cola: el producto de los números de l.
; (suma-de-cuadrados '(1 2 3)) ; ⇒ 14
; (producto-de-cola '(2 3 4)) ; ⇒ 24

; firma: (lista-de numero) numero -> numero
(define (suma-de-cuadrados-desde l s)
  ...)

; firma: (lista-de numero) -> numero
(define (suma-de-cuadrados l)
  ...)

; firma: (lista-de numero) numero -> numero
(define (producto-desde l p)
  ...)

; firma: (lista-de numero) -> numero
(define (producto-de-cola l)
  ...)
;;; solucion
; Invariante: (suma-de-cuadrados-desde l s) = s + la suma de los cuadrados de l
; firma: (lista-de numero) numero -> numero
(define (suma-de-cuadrados-desde l s)
  (if (null? l)
      s
      (suma-de-cuadrados-desde (cdr l) (+ s (* (car l) (car l))))))

; firma: (lista-de numero) -> numero
(define (suma-de-cuadrados l)
  (suma-de-cuadrados-desde l 0))

; Invariante: (producto-desde l p) = p · el producto de l
; firma: (lista-de numero) numero -> numero
(define (producto-desde l p)
  (if (null? l)
      p
      (producto-desde (cdr l) (* p (car l)))))

; firma: (lista-de numero) -> numero
(define (producto-de-cola l)
  (producto-desde l 1))
;;; pruebas
(probar "suma de cuadrados" (suma-de-cuadrados '(1 2 3)) 14)
(probar "suma de cuadrados de la vacía" (suma-de-cuadrados '()) 0)
(probar "con negativos" (suma-de-cuadrados '(-3 4)) 25)
(probar "desde s" (suma-de-cuadrados-desde '(2) 10) 14)
(probar "producto" (producto-de-cola '(2 3 4)) 24)
(probar "producto de la vacía" (producto-de-cola '()) 1)
(probar "con un cero" (producto-de-cola '(5 0 7)) 0)
(probar "desde p" (producto-desde '(3) 10) 30)
;;; contexto
; La suma de la sección 3.7, con acumulador.
(define (suma-desde l s)
  (if (null? l)
      s
      (suma-desde (cdr l) (+ s (car l)))))
;;; predecir
(suma-desde '(10 20 30) 0)                     ; ⇒ 60
; El valor de toda la evaluación.
(suma-desde '(20 30) 10)                       ; ⇒ 60
; Primer paso: la lista no es vacía; el resto, (20 30), y 0 + 10.
(suma-desde '(30) 30)                          ; ⇒ 60
; Segundo paso: 10 + 20.
(suma-desde '() 60)                            ; ⇒ 60
; Tercer paso: 30 + 30. Con la vacía, el acumulador es la respuesta.
(+ (+ (+ 0 10) 20) 30)                         ; ⇒ 60
; Las sumas de la versión con acumulador, en el orden en que se hacen: de izquierda a derecha.
(+ 10 (+ 20 (+ 30 0)))                         ; ⇒ 60
; Las de la suma sin acumulador, de la sección 3.4: la primera que se hace es la del último número con 0.
