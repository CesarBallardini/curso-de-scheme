; fuentes: ML-7-ej5, FRBA-M4c, MIC-ej-objetos-infinitos
; Los naturales definidos a partir de sí mismos: 0, seguido de los
; sucesores de los naturales.
(define (sucesor n)
  (+ n 1))

; El resto de una lista cuyo cdr es una promesa.
(define (cola s)
  (force (cdr s)))

; mapa-flujo: el primero transformado, y la promesa de transformar el
; resto. Ningún caso base: la lista no termina nunca.
(define (mapa-flujo f s)
  (cons (f (car s))
        (delay (mapa-flujo f (cola s)))))

(define naturales
  (cons 0 (delay (mapa-flujo sucesor naturales))))

(car naturales)                                 ; ⇒ 0
(car (cola naturales))                          ; ⇒ 1
(car (cola (cola naturales)))                   ; ⇒ 2
(car (cola (cola (cola naturales))))            ; ⇒ 3

; primeros: los primeros n elementos, como una lista común.
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (car s) (primeros (- n 1) (cola s)))))

(primeros 6 naturales)                          ; ⇒ (0 1 2 3 4 5)

; La ecuación de la definición: el resto de los naturales es el mapa del
; sucesor sobre los naturales.
(primeros 5 (cola naturales))                   ; ⇒ (1 2 3 4 5)
(primeros 5 (mapa-flujo sucesor naturales))     ; ⇒ (1 2 3 4 5)

; Con la misma forma, otras listas infinitas: los pares y las potencias de 2.
(define pares
  (cons 0 (delay (mapa-flujo (lambda (n) (+ n 2)) pares))))
(primeros 5 pares)                              ; ⇒ (0 2 4 6 8)

(define potencias-de-2
  (cons 1 (delay (mapa-flujo (lambda (n) (* 2 n)) potencias-de-2))))
(primeros 8 potencias-de-2)                     ; ⇒ (1 2 4 8 16 32 64 128)

; La versión ansiosa, con map y sin promesas: definirla es posible, pero
; llamarla no termina, porque map necesita la lista entera antes de dar
; su primer elemento. El texto la ejecuta, con Detener a mano.
(define (naturales-ansiosos)
  (cons 0 (map sucesor (naturales-ansiosos))))
