; fuentes: CA-4.18
;;; propuesto
; suma-de-intervalo suma los enteros de a a b recorriéndolos de a uno, y
; sumas-de-suma-de-intervalo cuenta sus sumas: solo las que juntan
; números del intervalo, no las que calculan a + 1. Ya están escritas.
; suma-por-mitades: la misma suma, partiendo el intervalo por la mitad,
; sumando cada mitad de la misma manera y juntando las dos sumas. Un
; intervalo vacío (a > b) suma 0; uno de un solo número, ese número.
; sumas-de-suma-por-mitades: cuántas sumas de números del intervalo hace
; (suma-por-mitades a b); las que calculan la mitad no cuentan.
; (suma-por-mitades 1 10) ; ⇒ 55
; (sumas-de-suma-por-mitades 1 10) ; ⇒ 9

; firma: entero entero -> entero
(define (suma-de-intervalo a b)
  (if (> a b)
      0
      (+ a (suma-de-intervalo (+ a 1) b))))

; firma: entero entero -> natural
(define (sumas-de-suma-de-intervalo a b)
  (if (> a b)
      0
      (+ 1 (sumas-de-suma-de-intervalo (+ a 1) b))))

; firma: entero entero -> entero
(define (suma-por-mitades a b)
  ...)

; firma: entero entero -> natural
(define (sumas-de-suma-por-mitades a b)
  ...)
;;; solucion
; firma: entero entero -> entero
(define (suma-de-intervalo a b)
  (if (> a b)
      0
      (+ a (suma-de-intervalo (+ a 1) b))))

; firma: entero entero -> natural
(define (sumas-de-suma-de-intervalo a b)
  (if (> a b)
      0
      (+ 1 (sumas-de-suma-de-intervalo (+ a 1) b))))

; medio: el último número de la primera mitad. Como b - a no es
; negativo, quotient redondea hacia abajo, y medio queda entre a y b - 1
; cuando a < b: las dos mitades son más cortas que el intervalo.
; firma: entero entero -> entero
(define (medio a b)
  (+ a (quotient (- b a) 2)))

; firma: entero entero -> entero
(define (suma-por-mitades a b)
  (cond ((> a b) 0)
        ((= a b) a)
        (else (+ (suma-por-mitades a (medio a b))
                 (suma-por-mitades (+ (medio a b) 1) b)))))

; Los mismos casos: los dos casos base no suman; los demás hacen una
; suma, la que junta las dos mitades, más las de cada mitad.
; firma: entero entero -> natural
(define (sumas-de-suma-por-mitades a b)
  (cond ((> a b) 0)
        ((= a b) 0)
        (else (+ 1
                 (sumas-de-suma-por-mitades a (medio a b))
                 (sumas-de-suma-por-mitades (+ (medio a b) 1) b)))))
;;; alternativa con-el-par
; firma: entero entero -> entero
(define (suma-de-intervalo a b)
  (if (> a b)
      0
      (+ a (suma-de-intervalo (+ a 1) b))))

; firma: entero entero -> natural
(define (sumas-de-suma-de-intervalo a b)
  (if (> a b)
      0
      (+ 1 (sumas-de-suma-de-intervalo (+ a 1) b))))

; suma-por-mitades-contada: el par (suma . sumas hechas).
; firma: entero entero -> (par-de entero natural)
(define (suma-por-mitades-contada a b)
  (cond ((> a b) (cons 0 0))
        ((= a b) (cons a 0))
        (else (let ((medio (+ a (quotient (- b a) 2))))
                (let ((izquierda (suma-por-mitades-contada a medio))
                      (derecha (suma-por-mitades-contada (+ medio 1) b)))
                  (cons (+ (car izquierda) (car derecha))
                        (+ 1 (cdr izquierda) (cdr derecha))))))))

; firma: entero entero -> entero
(define (suma-por-mitades a b)
  (car (suma-por-mitades-contada a b)))

; firma: entero entero -> natural
(define (sumas-de-suma-por-mitades a b)
  (cdr (suma-por-mitades-contada a b)))
;;; pruebas
; La suma de a a b por la fórmula de Gauss.
(define (suma-de-gauss a b)
  (/ (* (+ a b) (+ (- b a) 1)) 2))
(probar "de 1 a 10" (suma-por-mitades 1 10) 55)
(probar "un solo número" (suma-por-mitades 7 7) 7)
(probar "vacío" (suma-por-mitades 5 4) 0)
(probar "con negativos" (suma-por-mitades -3 -2) -5)
(probar "cruzando el cero" (suma-por-mitades -6 9) (suma-de-gauss -6 9))
(probar "de 1 a 1000" (suma-por-mitades 1 1000) 500500)
(probar "sumas de 1 a 10" (sumas-de-suma-por-mitades 1 10) 9)
(probar "sumas de un solo número" (sumas-de-suma-por-mitades 7 7) 0)
(probar "sumas del vacío" (sumas-de-suma-por-mitades 5 4) 0)
(probar "sumas: n - 1, sea cual sea n"
        (map (lambda (b) (sumas-de-suma-por-mitades 1 b)) '(2 3 4 5 8 13 100 1000))
        '(1 2 3 4 7 12 99 999))
(probar "sumas con negativos" (sumas-de-suma-por-mitades -10 10) 20)
(probar "una suma menos que de a uno"
        (- (sumas-de-suma-de-intervalo 1 500) (sumas-de-suma-por-mitades 1 500))
        1)
;;; clasificar
; ¿Cómo crece cada cantidad con el largo n del intervalo?
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"las sumas de suma-de-intervalo"               ; ⇒ lineal
; Una por número: n.
"las sumas de suma-por-mitades"                ; ⇒ lineal
; Una por cada intervalo partido, n − 1: partir no ahorra sumas.
"las llamadas de suma-por-mitades"             ; ⇒ lineal
; n hojas de un solo número y n − 1 intervalos partidos: 2n − 1, si n > 0.
"la mayor cantidad de sumas pendientes a la vez, en suma-de-intervalo" ; ⇒ lineal
; Mientras suma el último número, esperan las n − 1 sumas de los anteriores.
"la mayor cantidad de sumas pendientes a la vez, en suma-por-mitades" ; ⇒ logarítmico
; Esperan solo las sumas del camino que lleva a la llamada en curso, una por nivel: unas log₂ n.
"las sumas de la fórmula de Gauss, (a + b)(b − a + 1)/2" ; ⇒ constante
; Dos sumas, una resta, una multiplicación y una división, sea cual sea el intervalo.
