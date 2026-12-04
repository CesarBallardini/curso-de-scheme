; fuentes: FA02-P1-7, FA02-P1-8, TSPL-3.6.3
;;; propuesto
; Un histograma es una lista de casilleros, y cada casillero tiene una
; etiqueta (un símbolo) y una cuenta (un natural).
; casillero, casillero-etiqueta, casillero-cuenta: el constructor y los
; selectores de un casillero.
; histograma-en-cero: el histograma con un casillero en 0 por etiqueta.
; incrementado: un histograma nuevo, con uno más en el casillero de la
; etiqueta; si no hay casillero de esa etiqueta, se agrega al final, en 1.
; histograma-de: el histograma de los datos, con un casillero por cada
; etiqueta, en ese orden, aunque su cuenta sea 0.
; dibujo: un renglón por casillero, con la etiqueta, dos puntos, un
; espacio y un asterisco por cada unidad de la cuenta.
; Desde histograma-en-cero, las funciones usan los casilleros solo con
; el constructor y los selectores.
; (dibujo (histograma-de '(sol nubes lluvia) '(sol nubes sol sol)))
; ; ⇒ ("sol: ***" "nubes: *" "lluvia: ")

; firma: simbolo natural -> casillero
(define (casillero etiqueta cuenta)
  ...)

; firma: casillero -> simbolo
(define (casillero-etiqueta c)
  ...)

; firma: casillero -> natural
(define (casillero-cuenta c)
  ...)

; firma: (lista-de simbolo) -> (lista-de casillero)
(define (histograma-en-cero etiquetas)
  ...)

; firma: simbolo (lista-de casillero) -> (lista-de casillero)
(define (incrementado etiqueta histograma)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de casillero)
(define (histograma-de etiquetas datos)
  ...)

; firma: (lista-de casillero) -> (lista-de cadena)
(define (dibujo histograma)
  ...)
;;; solucion
; Un casillero es un par (etiqueta . cuenta): un histograma es una tabla
; de frecuencias que también tiene las etiquetas en 0.
; firma: simbolo natural -> casillero
(define (casillero etiqueta cuenta)
  (cons etiqueta cuenta))

; firma: casillero -> simbolo
(define (casillero-etiqueta c)
  (car c))

; firma: casillero -> natural
(define (casillero-cuenta c)
  (cdr c))

; firma: (lista-de simbolo) -> (lista-de casillero)
(define (histograma-en-cero etiquetas)
  (if (null? etiquetas)
      '()
      (cons (casillero (car etiquetas) 0)
            (histograma-en-cero (cdr etiquetas)))))

; Como sobrescrita del texto: el casillero de la etiqueta se reemplaza
; en su lugar por uno con la cuenta más uno.
; firma: simbolo (lista-de casillero) -> (lista-de casillero)
(define (incrementado etiqueta histograma)
  (cond ((null? histograma) (list (casillero etiqueta 1)))
        ((equal? (casillero-etiqueta (car histograma)) etiqueta)
         (cons (casillero etiqueta (+ 1 (casillero-cuenta (car histograma))))
               (cdr histograma)))
        (else (cons (car histograma)
                    (incrementado etiqueta (cdr histograma))))))

; Como frecuencias del texto, pero desde el histograma en cero.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de casillero)
(define (histograma-de etiquetas datos)
  (if (null? datos)
      (histograma-en-cero etiquetas)
      (incrementado (car datos) (histograma-de etiquetas (cdr datos)))))

; renglon: la etiqueta y sus asteriscos. make-string arma una cadena de
; n caracteres iguales.
; firma: casillero -> cadena
(define (renglon c)
  (string-append (symbol->string (casillero-etiqueta c))
                 ": "
                 (make-string (casillero-cuenta c) #\*)))

; firma: (lista-de casillero) -> (lista-de cadena)
(define (dibujo histograma)
  (if (null? histograma)
      '()
      (cons (renglon (car histograma)) (dibujo (cdr histograma)))))
;;; alternativa iterativa
; Otra representación, una lista de dos elementos, y los datos anotados
; de izquierda a derecha con un acumulador.
; firma: simbolo natural -> casillero
(define (casillero etiqueta cuenta)
  (list etiqueta cuenta))

; firma: casillero -> simbolo
(define (casillero-etiqueta c)
  (car c))

; firma: casillero -> natural
(define (casillero-cuenta c)
  (car (cdr c)))

; firma: (lista-de simbolo) -> (lista-de casillero)
(define (histograma-en-cero etiquetas)
  (if (null? etiquetas)
      '()
      (cons (casillero (car etiquetas) 0)
            (histograma-en-cero (cdr etiquetas)))))

; firma: simbolo (lista-de casillero) -> (lista-de casillero)
(define (incrementado etiqueta histograma)
  (cond ((null? histograma) (list (casillero etiqueta 1)))
        ((equal? (casillero-etiqueta (car histograma)) etiqueta)
         (cons (casillero etiqueta (+ 1 (casillero-cuenta (car histograma))))
               (cdr histograma)))
        (else (cons (car histograma)
                    (incrementado etiqueta (cdr histograma))))))

; anotados: el histograma con todos los datos anotados.
; firma: (lista-de simbolo) (lista-de casillero) -> (lista-de casillero)
(define (anotados datos histograma)
  (if (null? datos)
      histograma
      (anotados (cdr datos) (incrementado (car datos) histograma))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de casillero)
(define (histograma-de etiquetas datos)
  (anotados datos (histograma-en-cero etiquetas)))

; asteriscos: una cadena de n asteriscos, sin make-string.
; firma: natural -> cadena
(define (asteriscos n)
  (if (= n 0)
      ""
      (string-append "*" (asteriscos (- n 1)))))

; firma: casillero -> cadena
(define (renglon c)
  (string-append (symbol->string (casillero-etiqueta c))
                 ": "
                 (asteriscos (casillero-cuenta c))))

; firma: (lista-de casillero) -> (lista-de cadena)
(define (dibujo histograma)
  (if (null? histograma)
      '()
      (cons (renglon (car histograma)) (dibujo (cdr histograma)))))
;;; pruebas
(probar "la etiqueta de un casillero" (casillero-etiqueta (casillero 'sol 4)) 'sol)
(probar "la cuenta de un casillero" (casillero-cuenta (casillero 'sol 4)) 4)
(probar "en cero" (dibujo (histograma-en-cero '(sol nubes))) '("sol: " "nubes: "))
(probar "uno más"
        (casillero-cuenta (car (incrementado 'sol (list (casillero 'sol 2)))))
        3)
(probar "uno más, en el segundo casillero"
        (dibujo (incrementado 'nubes (list (casillero 'sol 2) (casillero 'nubes 0))))
        '("sol: **" "nubes: *"))
(probar "una etiqueta nueva va al final"
        (dibujo (incrementado 'niebla (histograma-en-cero '(sol))))
        '("sol: " "niebla: *"))
(probar "el histograma viejo no cambia"
        (let ((h (list (casillero 'sol 2))))
          (list (casillero-cuenta (car (incrementado 'sol h)))
                (casillero-cuenta (car h))))
        '(3 2))
(probar "el histograma de una semana"
        (dibujo (histograma-de '(sol nubes lluvia) '(sol nubes sol sol lluvia sol nubes)))
        '("sol: ****" "nubes: **" "lluvia: *"))
(probar "con una etiqueta en cero"
        (dibujo (histograma-de '(sol nubes lluvia) '(sol nubes sol sol)))
        '("sol: ***" "nubes: *" "lluvia: "))
(probar "sin datos" (dibujo (histograma-de '(sol) '())) '("sol: "))
(probar "el dibujo de un histograma armado a mano"
        (dibujo (list (casillero 'a 5) (casillero 'b 0) (casillero 'c 2)))
        '("a: *****" "b: " "c: **"))
(probar "sin casilleros" (dibujo '()) '())
