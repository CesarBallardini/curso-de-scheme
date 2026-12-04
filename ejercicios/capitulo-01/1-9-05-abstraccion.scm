; fuentes: —
; En el capítulo 6, un término del cálculo lambda es una lista:
; (λ x M) es una abstracción, y (M N) es una aplicación. Aquí solo se
; reconoce la forma, sin darle significado.
;;; propuesto
; Responde si un dato es una lista de tres elementos cuyo primer
; elemento es el símbolo λ.
(define (abstraccion? dato)
  ...)

; El parámetro de una abstracción (su segundo elemento).
(define (parametro-de abstraccion)
  ...)
;;; solucion
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

(define (parametro-de abstraccion)
  (cadr abstraccion))
;;; pruebas
(probar "identidad" (abstraccion? '(λ x x)) #t)
(probar "con cuerpo compuesto" (abstraccion? '(λ y (y y))) #t)
(probar "una aplicación no lo es" (abstraccion? '(x y)) #f)
(probar "faltan elementos" (abstraccion? '(λ x)) #f)
(probar "sobran elementos" (abstraccion? '(λ x x x)) #f)
(probar "no es una lista" (abstraccion? 'λ) #f)
(probar "otro primer símbolo" (abstraccion? '(lambda x x)) #f)
(probar "parámetro" (parametro-de '(λ z (z z))) 'z)
(probar "parámetro de la identidad" (parametro-de '(λ x x)) 'x)
