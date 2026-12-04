; fuentes: CA-4.15
;;; propuesto
; Entre n monedas iguales a la vista hay una falsa, más liviana, y se
; tiene una balanza de dos platillos.
; pesadas-por-mitades: la mayor cantidad de pesadas que necesita esta
; estrategia. Con una moneda, esa es la falsa: ninguna pesada. Con una
; cantidad par, se pesan dos mitades y se sigue con la más liviana. Con
; una cantidad impar, se aparta una y se pesan dos mitades de las demás:
; si pesan igual, la apartada es la falsa; si no, se sigue con la más
; liviana. En el peor caso, una cantidad impar necesita lo mismo que una
; moneda menos.
; pesadas-por-tercios: la mayor cantidad de pesadas si en cada paso se
; arman tres montones, dos de ellos del mismo tamaño y ninguno más
; grande que esos dos, y se pesan los dos iguales: si pesan igual, la
; falsa está en el tercero; si no, en el más liviano.
; (pesadas-por-mitades 8) ; ⇒ 3
; (pesadas-por-tercios 9) ; ⇒ 2

; firma: natural -> natural
(define (pesadas-por-mitades n)
  ...)

; firma: natural -> natural
(define (pesadas-por-tercios n)
  ...)
;;; solucion
; firma: natural -> natural
(define (pesadas-por-mitades n)
  (cond ((= n 1) 0)
        ((even? n) (+ 1 (pesadas-por-mitades (quotient n 2))))
        (else (pesadas-por-mitades (- n 1)))))

; Con n monedas, los dos montones iguales tienen k = n/3 redondeado hacia
; arriba, y el tercero lo que sobra, que no es más que k. En el peor
; caso, la falsa está en un montón de k.
; firma: natural -> natural
(define (pesadas-por-tercios n)
  (if (= n 1)
      0
      (+ 1 (pesadas-por-tercios (quotient (+ n 2) 3)))))
;;; alternativa con-acumulador
; Invariante: (pesadas-por-mitades-desde n hechas) es hechas más las
; pesadas que faltan con n monedas.
; firma: natural natural -> natural
(define (pesadas-por-mitades-desde n hechas)
  (cond ((= n 1) hechas)
        ((even? n) (pesadas-por-mitades-desde (quotient n 2) (+ hechas 1)))
        (else (pesadas-por-mitades-desde (- n 1) hechas))))

; firma: natural -> natural
(define (pesadas-por-mitades n)
  (pesadas-por-mitades-desde n 0))

; Invariante: (pesadas-por-tercios-desde n hechas) es hechas más las
; pesadas que faltan con n monedas.
; firma: natural natural -> natural
(define (pesadas-por-tercios-desde n hechas)
  (if (= n 1)
      hechas
      (pesadas-por-tercios-desde (quotient (+ n 2) 3) (+ hechas 1))))

; firma: natural -> natural
(define (pesadas-por-tercios n)
  (pesadas-por-tercios-desde n 0))
;;; pruebas
; intervalo: la lista de m a n.
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))
; logaritmo-en-base-2: el mayor p con 2^p <= n (ejercicio 3-7-08).
(define (logaritmo-en-base-2 n)
  (if (= n 1)
      0
      (+ 1 (logaritmo-en-base-2 (quotient n 2)))))
; exponente-que-alcanza: el menor t, desde t, con 3^t >= n.
(define (exponente-que-alcanza n t)
  (if (>= (expt 3 t) n)
      t
      (exponente-que-alcanza n (+ t 1))))
(probar "mitades, una moneda" (pesadas-por-mitades 1) 0)
(probar "mitades, de 2 a 9"
        (map pesadas-por-mitades '(2 3 4 5 6 7 8 9))
        '(1 1 2 2 2 2 3 3))
(probar "mitades, 1000 y 1024" (map pesadas-por-mitades '(1000 1024)) '(9 10))
(probar "mitades, el mayor p con 2^p <= n"
        (map pesadas-por-mitades (intervalo 1 300))
        (map logaritmo-en-base-2 (intervalo 1 300)))
(probar "mitades, un millón" (pesadas-por-mitades 1000000) 19)
(probar "tercios, una moneda" (pesadas-por-tercios 1) 0)
(probar "tercios, de 2 a 10"
        (map pesadas-por-tercios '(2 3 4 5 9 10))
        '(1 1 2 2 2 3))
(probar "tercios, 27 y 28" (map pesadas-por-tercios '(27 28)) '(3 4))
(probar "tercios, el menor t con 3^t >= n"
        (map pesadas-por-tercios (intervalo 1 300))
        (map (lambda (n) (exponente-que-alcanza n 0)) (intervalo 1 300)))
(probar "tercios, un millón" (pesadas-por-tercios 1000000) 13)
;;; clasificar
; ¿Cómo crece cada cantidad con n?
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"las pesadas de pesadas-por-mitades"           ; ⇒ logarítmico
; Cada pesada parte las monedas por la mitad: log₂ n, redondeado hacia abajo.
"las pesadas de pesadas-por-tercios"           ; ⇒ logarítmico
; Cada pesada deja un tercio: log₃ n, redondeado hacia arriba. log₃ n es log₂ n dividido por log₂ 3, una constante: el mismo orden.
"las pesadas si se pesan las monedas de a dos, una contra otra, hasta que dos no pesen igual" ; ⇒ lineal
; En el peor caso, la falsa está en la última pareja, o es la que sobra: unas n/2 pesadas, la mitad de n, que sigue creciendo como n.
"las preguntas para adivinar un número entre 1 y n (ejercicio 3-7-42)" ; ⇒ logarítmico
; Cada pregunta deja la mitad del intervalo, como cada pesada deja la mitad de las monedas.
