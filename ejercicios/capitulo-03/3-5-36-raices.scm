; fuentes: ML-3.49
;;; propuesto
; raices: la raíz cuadrada de cada número de una lista de números no
; negativos.
; (raices '(2.25 0.25)) ; ⇒ (1.5 0.5)

; firma: (lista-de numero) -> (lista-de numero)
(define (raices l)
  ...)
;;; solucion
; firma: (lista-de numero) -> (lista-de numero)
(define (raices l)
  (if (null? l)
      '()
      (cons (sqrt (car l)) (raices (cdr l)))))
;;; pruebas
(probar-aprox "la primera" (car (raices '(2.25 0.25))) 1.5 1e-9)
(probar-aprox "la segunda" (car (cdr (raices '(2.25 0.25)))) 0.5 1e-9)
(probar-aprox "un cuadrado exacto" (car (raices '(49))) 7 1e-9)
(probar-aprox "dos" (car (raices '(2))) 1.4142135623730951 1e-9)
(probar "la vacía" (raices '()) '())
(probar "el largo" (length (raices '(1 4 9 16))) 4)
;;; contexto
(define (raices l)
  (if (null? l)
      '()
      (cons (sqrt (car l)) (raices (cdr l)))))

(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l)) (cuadrados (cdr l)))))
;;; predecir
(raices '(2.25 0.25))                          ; ⇒ (1.5 0.5)
; Las dos raíces son exactas en binario: 1.5 y 0.5 se escriben sin error.
(cuadrados (raices '(2.25)))                   ; ⇒ (2.25)
; La identidad vale: la raíz de 2.25 es 1.5, y 1.5 por 1.5 es 2.25.
(cuadrados (raices '(2)))                      ; ⇒ (2.0000000000000004)
; La raíz de 2 no tiene escritura exacta en binario: se redondea, y el cuadrado del redondeo ya no es 2. La identidad vale para los números reales, no para los inexactos.
(raices (cuadrados '(-3)))                     ; ⇒ (3.0)
; Al revés, con un negativo: el cuadrado de -3 es 9 y su raíz, 3. La raíz devuelve siempre la no negativa, así que la identidad falla con los negativos. En el sitio el 3 es inexacto, 3.0; en Racket es 3, exacto, porque el informe deja elegir.
(raices '(-4))                                 ; ⇒ (+nan.0)
; La raíz de un negativo no es un número real. El sitio devuelve +nan.0, «no es un número»; Racket devuelve el complejo 0+2i. Por eso (cuadrados (raices l)) no tiene valor real si l tiene un negativo, aunque (raices (cuadrados l)) sí.
