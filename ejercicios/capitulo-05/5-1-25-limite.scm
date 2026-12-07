; fuentes: UCO-P3-E8
;;; propuesto
; Una sucesión se da por su término general: una función termino que
; recibe n = 1, 2, 3, … y devuelve el término n.
; A. limite: recibe termino y una tolerancia positiva, y devuelve una
;    aproximación del límite. Recorre los términos desde el 1 hasta el
;    primer par de términos seguidos que distan menos que la tolerancia,
;    |a(n + 1) - a(n)| < tolerancia, y devuelve el segundo, a(n + 1).
;    Con un proceso iterativo.
; B. e-aproximado, del ejercicio 3-7-28, sin escribir otro ciclo: una
;    llamada a limite con el término (1 + 1/n)ⁿ, calculado con
;    producto-por-potencia y con 1.0 para trabajar con inexactos.
; (limite (lambda (n) (/ 1 n)) 1/100) ; ⇒ 1/11

; firma: (natural -> numero) numero -> numero
(define (limite termino tolerancia)
  ...)

; Invariante: (producto-por-potencia a b e) = a · b^e
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; firma: numero -> numero
(define (e-aproximado cota)
  ...)
;;; solucion
; El ciclo lleva el índice n y el término n, ya calculado: en cada paso
; se calcula un solo término nuevo.
; firma: (natural -> numero) numero -> numero
(define (limite termino tolerancia)
  (let buscar ((n 1) (actual (termino 1)))
    (let ((siguiente (termino (+ n 1))))
      (if (< (abs (- siguiente actual)) tolerancia)
          siguiente
          (buscar (+ n 1) siguiente)))))

; Invariante: (producto-por-potencia a b e) = a · b^e
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; firma: numero -> numero
(define (e-aproximado cota)
  (limite (lambda (n) (producto-por-potencia 1 (+ 1 (/ 1.0 n)) n))
          cota))
;;; alternativa dos-terminos-por-paso
; Como e-desde en 3-7-28: cada paso calcula los dos términos que compara.
; Es más corta, pero calcula dos veces cada término del medio.
; firma: (natural -> numero) numero -> numero
(define (limite termino tolerancia)
  (define (desde n)
    (if (< (abs (- (termino (+ n 1)) (termino n))) tolerancia)
        (termino (+ n 1))
        (desde (+ n 1))))
  (desde 1))

; Invariante: (producto-por-potencia a b e) = a · b^e
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; El término de la sucesión de e, con nombre.
; firma: natural -> numero
(define (termino-de-e n)
  (producto-por-potencia 1 (+ 1 (/ 1.0 n)) n))

; firma: numero -> numero
(define (e-aproximado cota)
  (limite termino-de-e cota))
;;; pruebas
(probar "A: 1/n, hasta un centésimo" (limite (lambda (n) (/ 1 n)) 1/100) 1/11)
(probar "A: 2 - 1/2ⁿ, hasta un milésimo"
        (limite (lambda (n) (- 2 (/ 1 (expt 2 n)))) 1/1000) 2047/1024)
(probar "A: una sucesión constante" (limite (lambda (n) 5) 1) 5)
(probar "A: (3n + 1)/(n + 2), que tiende a 3"
        (limite (lambda (n) (/ (+ (* 3 n) 1) (+ n 2))) 1/1000) 211/72)
(probar-aprox "A: (3n + 1)/(n + 2), cerca de 3"
              (limite (lambda (n) (/ (+ (* 3 n) 1) (+ n 2))) 1/100000) 3 0.01)
(probar-aprox "A: 1/n con inexactos, cerca de 0"
              (limite (lambda (n) (/ 1.0 n)) 0.0001) 0 0.01)
(probar "A: decreciente hacia 1: (n + 1)/n" (limite (lambda (n) (/ (+ n 1) n)) 1/20) 7/6)
(probar-aprox "B: e con cota 0.001" (e-aproximado 0.001) 2.718281828 0.05)
(probar-aprox "B: e con cota 0.00001" (e-aproximado 0.00001) 2.718281828 0.01)
(probar "B: los términos quedan por debajo de e" (< (e-aproximado 0.00001) 2.718281828) #t)
(probar "B: menos cota, más cerca"
        (< (e-aproximado 0.001) (e-aproximado 0.00001)) #t)
;;; clasificar
; Sobre limite, con su criterio de parada: dos términos seguidos que
; distan menos que la tolerancia.
; opciones: verdadera, falsa
"(limite (lambda (n) (/ 1 n)) 1/100) devuelve un número que dista menos de 1/100 del límite, 0." ; ⇒ falsa
; Devuelve 1/11, que dista de 0 más de 9/100. El criterio mira la
; distancia entre dos términos, no la distancia al límite, que no se
; conoce.
"Si la sucesión converge, limite termina." ; ⇒ verdadera
; Si los términos se acercan a un número, también se acercan entre sí: la
; distancia entre dos seguidos termina siendo menor que cualquier
; tolerancia.
"Si limite termina, la sucesión converge." ; ⇒ falsa
; La serie armónica, 1 + 1/2 + … + 1/n, crece sin límite, pero dos
; términos seguidos distan 1/(n + 1): con tolerancia 1/100, limite
; termina en n = 100 y devuelve un número cercano a 5,2.
"Con el término (lambda (n) (if (even? n) 1 -1)), limite no termina." ; ⇒ verdadera
; Dos términos seguidos distan siempre 2: ninguna tolerancia menor que 2
; detiene la búsqueda.
