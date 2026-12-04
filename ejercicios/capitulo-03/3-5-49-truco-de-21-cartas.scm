; fuentes: UA-P04-E6
;;; propuesto
; El truco de las 21 cartas. Alguien elige una carta de un mazo de 21.
; Se reparten las cartas en tres montones, de a una y por turno: la
; primera al primer montón, la segunda al segundo, la tercera al tercero,
; la cuarta otra vez al primero, y así. La persona dice en qué montón
; está su carta, y se vuelve a armar el mazo con ese montón entre los
; otros dos. Después de tres rondas, la carta elegida es la del medio,
; la undécima.
; montones: los tres montones de un mazo, como lista de tres listas.
; monton-con: el montón donde está la carta c.
; recompuesto: el mazo armado con el montón elegido en el medio.
; ronda: el mazo después de una ronda, si la carta elegida es c.
; posicion-final: la posición, desde 1, de la carta c en el mazo después
; de tres rondas.
; (montones '(1 2 3 4 5 6 7)) ; ⇒ ((1 4 7) (2 5) (3 6))

(define mazo '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21))

; firma: (lista-de carta) -> (lista-de (lista-de carta))
(define (montones m)
  ...)

; firma: carta (lista-de (lista-de carta)) -> (lista-de carta)
(define (monton-con c ms)
  ...)

; firma: (lista-de (lista-de carta)) (lista-de carta) -> (lista-de carta)
(define (recompuesto ms elegido)
  ...)

; firma: (lista-de carta) carta -> (lista-de carta)
(define (ronda m c)
  ...)

; firma: carta -> numero
(define (posicion-final c)
  ...)

; Para las pruebas: la posición final de cada carta del mazo.
; firma: (lista-de carta) -> (lista-de numero)
(define (posiciones-finales cartas)
  (if (null? cartas)
      '()
      (cons (posicion-final (car cartas)) (posiciones-finales (cdr cartas)))))
;;; solucion
(define mazo '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21))

; cada-tercera: la primera carta, la cuarta, la séptima y así.
; firma: (lista-de carta) -> (lista-de carta)
(define (cada-tercera l)
  (cond ((null? l) '())
        ((or (null? (cdr l)) (null? (cdr (cdr l)))) (list (car l)))
        (else (cons (car l) (cada-tercera (cdr (cdr (cdr l))))))))

; firma: (lista-de carta) -> (lista-de (lista-de carta))
(define (montones m)
  (list (cada-tercera m)
        (cada-tercera (cdr m))
        (cada-tercera (cdr (cdr m)))))

; firma: carta (lista-de (lista-de carta)) -> (lista-de carta)
(define (monton-con c ms)
  (cond ((member c (car ms)) (car ms))
        ((member c (car (cdr ms))) (car (cdr ms)))
        (else (car (cdr (cdr ms))))))

; Los dos montones que no se eligieron van uno arriba y otro abajo.
; firma: (lista-de (lista-de carta)) (lista-de carta) -> (lista-de carta)
(define (recompuesto ms elegido)
  (let ((primero (car ms))
        (segundo (car (cdr ms)))
        (tercero (car (cdr (cdr ms)))))
    (cond ((equal? elegido primero) (append segundo elegido tercero))
          ((equal? elegido segundo) (append primero elegido tercero))
          (else (append primero elegido segundo)))))

; firma: (lista-de carta) carta -> (lista-de carta)
(define (ronda m c)
  (let ((ms (montones m)))
    (recompuesto ms (monton-con c ms))))

; firma: a (lista-de a) -> numero
(define (posicion x l)
  (if (equal? x (car l))
      1
      (+ 1 (posicion x (cdr l)))))

; firma: carta -> numero
(define (posicion-final c)
  (posicion c (ronda (ronda (ronda mazo c) c) c)))

; firma: (lista-de carta) -> (lista-de numero)
(define (posiciones-finales cartas)
  (if (null? cartas)
      '()
      (cons (posicion-final (car cartas)) (posiciones-finales (cdr cartas)))))
;;; pruebas
(probar "montones" (montones '(1 2 3 4 5 6 7)) '((1 4 7) (2 5) (3 6)))
(probar "montones del mazo" (montones mazo) '((1 4 7 10 13 16 19) (2 5 8 11 14 17 20) (3 6 9 12 15 18 21)))
(probar "el montón de una carta" (monton-con 5 '((1 4) (2 5) (3 6))) '(2 5))
(probar "recompuesto" (recompuesto '((1 4) (2 5) (3 6)) '(3 6)) '(1 4 3 6 2 5))
(probar "una ronda conserva las cartas" (length (ronda mazo 8)) 21)
(probar "la carta 1" (posicion-final 1) 11)
(probar "la carta 21" (posicion-final 21) 11)
(probar "las 21 cartas" (posiciones-finales mazo) '(11 11 11 11 11 11 11 11 11 11 11 11 11 11 11 11 11 11 11 11 11))
