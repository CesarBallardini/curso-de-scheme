; fuentes: PY-sp18-lab13.rle
;;; propuesto
; A. longitudes-de-corridas: el flujo de las listas (valor cantidad), una
;    por cada corrida de elementos iguales (según equal?) seguidos. El
;    flujo puede ser infinito, si cada corrida es finita, o terminar en
;    '(), como los de flujo-de-lista; entonces el resultado también
;    termina.
;    (primeros 3 (longitudes-de-corridas (ciclo '(a a b c c c))))
;                                  ; ⇒ ((a 2) (b 1) (c 3))
; B. lista-de-flujo: la lista de los elementos de un flujo que termina en
;    '(). Es la inversa de flujo-de-lista.
;    (lista-de-flujo (longitudes-de-corridas (flujo-de-lista '(x x y))))
;                                  ; ⇒ ((x 2) (y 1))
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; ciclo, del ejemplo 6-3-turnos.
(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

; flujo-de-lista, del ejemplo 6-3-primera-solucion.
; firma: (lista-de a) -> (flujo-de a)
(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

; firma: (flujo-de a) -> (flujo-de (lista-de (a o natural-positivo)))
(define (longitudes-de-corridas s)
  ...)

; firma: (flujo-de a) -> (lista-de a)
(define (lista-de-flujo s)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

; Se cuentan los iguales a la cabeza que la siguen. Cuando el resto
; termina o empieza con otro elemento, la corrida está contada, y las
; corridas que siguen empiezan en el resto.
(define (longitudes-de-corridas s)
  (if (null? s)
      '()
      (let contando ((resto (cola s)) (cantidad 1))
        (if (and (not (null? resto)) (equal? (cabeza resto) (cabeza s)))
            (contando (cola resto) (+ cantidad 1))
            (cons (list (cabeza s) cantidad)
                  (delay (longitudes-de-corridas resto)))))))

(define (lista-de-flujo s)
  (if (null? s)
      '()
      (cons (cabeza s) (lista-de-flujo (cola s)))))
;;; alternativa corrida-y-resto
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

; sin-iguales-a: el flujo desde el primer elemento distinto de x.
; firma: a (flujo-de a) -> (flujo-de a)
(define (sin-iguales-a x s)
  (if (and (not (null? s)) (equal? (cabeza s) x))
      (sin-iguales-a x (cola s))
      s))

; cuantos-iguales-a: cuántos elementos iguales a x hay al principio.
; firma: a (flujo-de a) -> natural
(define (cuantos-iguales-a x s)
  (if (and (not (null? s)) (equal? (cabeza s) x))
      (+ 1 (cuantos-iguales-a x (cola s)))
      0))

(define (longitudes-de-corridas s)
  (if (null? s)
      '()
      (cons (list (cabeza s) (cuantos-iguales-a (cabeza s) s))
            (delay (longitudes-de-corridas (sin-iguales-a (cabeza s) s))))))

; Con un acumulador, al revés, y una vuelta al final.
(define (lista-de-flujo s)
  (let juntando ((s s) (hechos '()))
    (if (null? s)
        (reverse hechos)
        (juntando (cola s) (cons (cabeza s) hechos)))))
;;; pruebas
(probar "las corridas de un ciclo"
        (primeros 4 (longitudes-de-corridas
                     (let vuelta ((resto '(a a b c c c)))
                       (if (null? resto)
                           (vuelta '(a a b c c c))
                           (cons (car resto) (delay (vuelta (cdr resto))))))))
        '((a 2) (b 1) (c 3) (a 2)))
(probar "una corrida que junta el final de una vuelta con el principio de la siguiente"
        (primeros 5 (longitudes-de-corridas
                     (let vuelta ((resto '(x y x)))
                       (if (null? resto)
                           (vuelta '(x y x))
                           (cons (car resto) (delay (vuelta (cdr resto))))))))
        '((x 1) (y 1) (x 2) (y 1) (x 2)))
(probar "un flujo definido a partir de sí mismo"
        (letrec ((s (cons 0 (delay (cons 0 (delay (cons 1 (delay s))))))))
          (primeros 3 (longitudes-de-corridas s)))
        '((0 2) (1 1) (0 2)))
(probar "corridas largas"
        (primeros 2 (longitudes-de-corridas
                     (let desde ((n 0)) (cons (quotient n 300) (delay (desde (+ n 1)))))))
        '((0 300) (1 300)))
(probar "la primera corrida no mira más allá del elemento que la corta"
        (cabeza (longitudes-de-corridas
                 (cons 5 (delay (cons 5 (delay (cons 6 (delay (/ 1 0)))))))))
        '(5 2))
(probar "un flujo finito, hecho a mano"
        (lista-de-flujo (longitudes-de-corridas
                         (cons 'a (delay (cons 'a (delay (cons 'b (delay '()))))))))
        '((a 2) (b 1)))
(probar "elementos que son listas, comparados con equal?"
        (lista-de-flujo (longitudes-de-corridas
                         (cons '(1) (delay (cons '(1) (delay (cons '(2) (delay '()))))))))
        '(((1) 2) ((2) 1)))
(probar "el flujo vacío"
        (longitudes-de-corridas '())
        '())
(probar "la lista de un flujo finito"
        (lista-de-flujo (cons 3 (delay (cons 1 (delay (cons 4 (delay '())))))))
        '(3 1 4))
(probar "la lista del flujo vacío"
        (lista-de-flujo '())
        '())
(probar "un flujo finito de mil elementos"
        (length (lista-de-flujo (let desde ((n 0))
                                  (if (= n 1000)
                                      '()
                                      (cons n (delay (desde (+ n 1))))))))
        1000)
