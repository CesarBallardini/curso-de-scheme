; fuentes: L4-ej7, L4-ej8, SS-ej-reversa-salto-de-fe, SICP-ej-potencia-rapida
;;; propuesto
; potencia, de la sección 3.10, supone resuelto b^(n - 1) y lo
; multiplica por b.
; potencia-por-mitades: supone resuelto b^(n/2). Con n par, multiplica
; la potencia de la mitad por la potencia de la mitad, escribiendo la
; llamada dos veces; con n impar, multiplica b por la potencia de
; n - 1, como potencia. Con n = 0, 1.
; multiplicaciones-de-potencia-por-mitades: cuántas multiplicaciones
; hace (potencia-por-mitades b n); no depende de b.
; (potencia-por-mitades 2 10) ; ⇒ 1024
; (multiplicaciones-de-potencia-por-mitades 2) ; ⇒ 3

; firma: numero natural -> numero
(define (potencia b n)
  (if (= n 0)
      1
      (* b (potencia b (- n 1)))))

; firma: numero natural -> numero
(define (potencia-por-mitades b n)
  ...)

; firma: natural -> natural
(define (multiplicaciones-de-potencia-por-mitades n)
  ...)
;;; solucion
; firma: numero natural -> numero
(define (potencia b n)
  (if (= n 0)
      1
      (* b (potencia b (- n 1)))))

; firma: numero natural -> numero
(define (potencia-por-mitades b n)
  (cond ((= n 0) 1)
        ((even? n) (* (potencia-por-mitades b (quotient n 2))
                      (potencia-por-mitades b (quotient n 2))))
        (else (* b (potencia-por-mitades b (- n 1))))))

; Los mismos tres casos: con n par, una multiplicación más las de las
; dos llamadas, que son iguales.
; firma: natural -> natural
(define (multiplicaciones-de-potencia-por-mitades n)
  (cond ((= n 0) 0)
        ((even? n) (+ 1 (* 2 (multiplicaciones-de-potencia-por-mitades (quotient n 2)))))
        (else (+ 1 (multiplicaciones-de-potencia-por-mitades (- n 1))))))
;;; alternativa contada
; firma: numero natural -> numero
(define (potencia b n)
  (if (= n 0)
      1
      (* b (potencia b (- n 1)))))

; firma: numero natural -> numero
(define (potencia-por-mitades b n)
  (cond ((= n 0) 1)
        ((even? n) (* (potencia-por-mitades b (quotient n 2))
                      (potencia-por-mitades b (quotient n 2))))
        (else (* b (potencia-por-mitades b (- n 1))))))

; potencia-por-mitades-contada: el par (valor . multiplicaciones). Hace
; las mismas llamadas que potencia-por-mitades, y suma las cuentas de
; las dos mitades.
; firma: numero natural -> (par-de numero natural)
(define (potencia-por-mitades-contada b n)
  (cond ((= n 0) (cons 1 0))
        ((even? n)
         (let ((izquierda (potencia-por-mitades-contada b (quotient n 2)))
               (derecha (potencia-por-mitades-contada b (quotient n 2))))
           (cons (* (car izquierda) (car derecha))
                 (+ 1 (cdr izquierda) (cdr derecha)))))
        (else
         (let ((resto (potencia-por-mitades-contada b (- n 1))))
           (cons (* b (car resto)) (+ 1 (cdr resto)))))))

; firma: natural -> natural
(define (multiplicaciones-de-potencia-por-mitades n)
  (cdr (potencia-por-mitades-contada 1 n)))
;;; pruebas
(probar "exponente 0" (potencia-por-mitades 3 0) 1)
(probar "2 a la 10" (potencia-por-mitades 2 10) 1024)
(probar "una fracción" (potencia-por-mitades 1/2 3) 1/8)
(probar "como potencia" (potencia-por-mitades 7 45) (potencia 7 45))
(probar "sin multiplicar" (multiplicaciones-de-potencia-por-mitades 0) 0)
(probar "exponentes chicos"
        (map multiplicaciones-de-potencia-por-mitades '(1 2 3 4 5 6 7))
        '(1 3 4 7 8 9 10))
(probar "potencias de 2: 2n - 1"
        (map multiplicaciones-de-potencia-por-mitades '(1 2 4 8 16 1024))
        (map (lambda (n) (- (* 2 n) 1)) '(1 2 4 8 16 1024)))
(probar "n, más la mayor potencia de 2 que no pasa a n, menos 1"
        (map multiplicaciones-de-potencia-por-mitades '(100 777 1000))
        (list (+ 100 64 -1) (+ 777 512 -1) (+ 1000 512 -1)))
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las multiplicaciones de (potencia b n), según n." ; ⇒ lineal
; Una por cada unidad del exponente: n.
"Las multiplicaciones de (potencia-por-mitades b n), según n." ; ⇒ lineal
; Parte el exponente por la mitad, pero calcula cada mitad dos veces: con n = 2ᵏ, 2n − 1 multiplicaciones, más que potencia.
"Las multiplicaciones de potencia-rapida, de la sección 3.10, según n." ; ⇒ logarítmico
; Calcula la mitad una sola vez y la eleva al cuadrado: a lo sumo unas 2 log₂ n.
"Las llamadas que quedan pendientes a la vez (el espacio) de (potencia-por-mitades b n), según n." ; ⇒ logarítmico
; Las dos llamadas se hacen una después de la otra, y cada camino del árbol parte n por la mitad al menos cada dos llamadas: a lo sumo unas 2 log₂ n pendientes.
