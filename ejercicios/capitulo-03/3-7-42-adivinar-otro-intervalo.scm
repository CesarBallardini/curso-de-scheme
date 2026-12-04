; fuentes: DP-2.4-4
;;; propuesto
; En el juego de adivinar, alguien piensa un número secreto entre menor y
; mayor, y la otra persona pregunta por el del medio, (quotient (+ menor
; mayor) 2): si no es, le dicen si el secreto es mayor o menor, y sigue
; con la mitad que corresponde. El secreto está entre menor y mayor.
; preguntas: los números preguntados, en orden, hasta acertar el secreto.
; preguntas-sobre lleva los ya preguntados, al revés.
; Invariante: el resultado es hechas (dada vuelta), seguida de las
; preguntas que faltan para encontrar el secreto entre menor y mayor
; cantidad-de-preguntas: cuántas preguntas hacen falta, con un contador
; que empieza en 1.
; invertida (★ 3-7-01) ya está escrita.
; (preguntas 70 1 100) ; ⇒ (50 75 62 68 71 69 70)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: entero entero entero (lista-de entero) -> (lista-de entero)
(define (preguntas-sobre secreto menor mayor hechas)
  ...)

; firma: entero entero entero -> (lista-de entero)
(define (preguntas secreto menor mayor)
  ...)

; firma: entero entero entero natural -> natural
(define (cantidad-de-preguntas-desde secreto menor mayor n)
  ...)

; firma: entero entero entero -> natural
(define (cantidad-de-preguntas secreto menor mayor)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; Invariante: el resultado es hechas (dada vuelta), seguida de las
; preguntas que faltan para encontrar el secreto entre menor y mayor
; firma: entero entero entero (lista-de entero) -> (lista-de entero)
(define (preguntas-sobre secreto menor mayor hechas)
  (let ((medio (quotient (+ menor mayor) 2)))
    (cond ((= medio secreto) (invertida (cons medio hechas)))
          ((< medio secreto)
           (preguntas-sobre secreto (+ medio 1) mayor (cons medio hechas)))
          (else (preguntas-sobre secreto menor (- medio 1) (cons medio hechas))))))

; firma: entero entero entero -> (lista-de entero)
(define (preguntas secreto menor mayor)
  (preguntas-sobre secreto menor mayor '()))

; Invariante: el resultado es n más las preguntas que faltan después de
; la del medio de menor y mayor
; firma: entero entero entero natural -> natural
(define (cantidad-de-preguntas-desde secreto menor mayor n)
  (let ((medio (quotient (+ menor mayor) 2)))
    (cond ((= medio secreto) n)
          ((< medio secreto)
           (cantidad-de-preguntas-desde secreto (+ medio 1) mayor (+ n 1)))
          (else (cantidad-de-preguntas-desde secreto menor (- medio 1) (+ n 1))))))

; firma: entero entero entero -> natural
(define (cantidad-de-preguntas secreto menor mayor)
  (cantidad-de-preguntas-desde secreto menor mayor 1))
;;; pruebas
(probar "entre 1 y 100" (preguntas 70 1 100) '(50 75 62 68 71 69 70))
(probar "acierta a la primera" (preguntas 50 1 100) '(50))
(probar "otro intervalo" (preguntas 1500 1000 2000) '(1500))
(probar "otro intervalo, el borde" (preguntas 2000 1000 2000) '(1500 1750 1875 1938 1969 1985 1993 1997 1999 2000))
(probar "con negativos" (preguntas -7 -10 10) '(0 -5 -8 -6 -7))
(probar "cuántas, entre 1 y 100" (cantidad-de-preguntas 70 1 100) 7)
(probar "cuántas, a la primera" (cantidad-de-preguntas 50 1 100) 1)
(probar "cuántas, como el largo" (cantidad-de-preguntas 1234 1000 2000) (length (preguntas 1234 1000 2000)))
(probar "nunca más de 20 en un millón" (<= (cantidad-de-preguntas 777777 1 1000000) 20) #t)
