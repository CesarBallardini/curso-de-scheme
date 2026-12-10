; fuentes: ML-7.57, ML-7.58, ML-7.59
;;; propuesto
; El polvo de Cantor: se parte del intervalo [0, 1], se le quita el
; tercio del medio, a cada uno de los dos pedazos que quedan se le quita
; su tercio del medio, y así sin fin. La aproximación n es lo que queda
; después de n pasos: 2^n segmentos.
; A. extremos-de-cantor: la lista ordenada de los extremos de los
;    segmentos de la aproximación n; cada dos números seguidos, un
;    segmento.
;    (extremos-de-cantor 1)   ; ⇒ (0 1/3 2/3 1)
; B. aproximaciones-de-cantor: el flujo de esas listas, desde la
;    aproximación 0.
;    (primeros 2 aproximaciones-de-cantor)   ; ⇒ ((0 1) (0 1/3 2/3 1))
; C. longitudes-de-cantor: el flujo de las longitudes totales de las
;    aproximaciones, desde la 0.
;    (primeros 3 longitudes-de-cantor)       ; ⇒ (1 2/3 4/9)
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; iterado, del ejercicio 6-3-01.
(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

; firma: natural -> (lista-de numero)
(define (extremos-de-cantor n)
  ...)

; firma: (flujo-de (lista-de numero))
(define aproximaciones-de-cantor
  ...)

; firma: (flujo-de numero)
(define longitudes-de-cantor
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

; Los extremos de lo que queda del segmento de x a y después de n
; pasos: si no falta ninguno, x e y; si no, lo que queda de su primer
; tercio y lo que queda de su último tercio.
; firma: numero numero natural -> (lista-de numero)
(define (extremos-entre x y n)
  (if (= n 0)
      (list x y)
      (let ((tercio (/ (- y x) 3)))
        (append (extremos-entre x (+ x tercio) (- n 1))
                (extremos-entre (- y tercio) y (- n 1))))))

(define (extremos-de-cantor n)
  (extremos-entre 0 1 n))

; La aproximación de cada natural.
(define aproximaciones-de-cantor
  (mapa-flujo extremos-de-cantor (naturales-desde 0)))

; Cada paso deja dos tercios de lo que había.
(define longitudes-de-cantor
  (iterado (lambda (largo) (* 2/3 largo)) 1))
;;; alternativa refinando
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

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

; refinada: la aproximación siguiente. Toma los extremos de a dos, y
; cambia cada segmento por sus dos tercios de los costados.
; firma: (lista-de numero) -> (lista-de numero)
(define (refinada extremos)
  (if (null? extremos)
      '()
      (let* ((x (car extremos))
             (y (car (cdr extremos)))
             (tercio (/ (- y x) 3)))
        (cons x (cons (+ x tercio)
                      (cons (- y tercio)
                            (cons y (refinada (cdr (cdr extremos))))))))))

; Cada aproximación sale de la anterior: el trabajo hecho se aprovecha.
(define aproximaciones-de-cantor
  (iterado refinada '(0 1)))

(define (extremos-de-cantor n)
  (elemento aproximaciones-de-cantor n))

; largo-total: la suma de los largos de los segmentos.
; firma: (lista-de numero) -> numero
(define (largo-total extremos)
  (if (null? extremos)
      0
      (+ (- (car (cdr extremos)) (car extremos))
         (largo-total (cdr (cdr extremos))))))

; La longitud de cada aproximación, medida en su lista.
(define longitudes-de-cantor
  (mapa-flujo largo-total aproximaciones-de-cantor))
;;; pruebas
(probar "A: la aproximación 0 es el intervalo entero"
        (extremos-de-cantor 0)
        '(0 1))
(probar "A: la aproximación 2"
        (extremos-de-cantor 2)
        '(0 1/9 2/9 1/3 2/3 7/9 8/9 1))
(probar "A: la aproximación 6 tiene 64 segmentos"
        (length (extremos-de-cantor 6))
        128)
(probar "A: el primer segmento de la aproximación 5"
        (list (car (extremos-de-cantor 5)) (car (cdr (extremos-de-cantor 5))))
        '(0 1/243))
(probar "B: las tres primeras aproximaciones"
        (primeros 3 aproximaciones-de-cantor)
        '((0 1) (0 1/3 2/3 1) (0 1/9 2/9 1/3 2/3 7/9 8/9 1)))
(probar "B: la aproximación 4 del flujo es la de extremos-de-cantor"
        (equal? (elemento aproximaciones-de-cantor 4) (extremos-de-cantor 4))
        #t)
(probar "C: las primeras longitudes"
        (primeros 5 longitudes-de-cantor)
        '(1 2/3 4/9 8/27 16/81))
(probar "C: la longitud de la aproximación 10"
        (elemento longitudes-de-cantor 10)
        1024/59049)
(probar "C: la longitud, medida en los extremos de la aproximación 3"
        (let suma ((l (extremos-de-cantor 3)))
          (if (null? l)
              (elemento longitudes-de-cantor 3)
              (- (suma (cdr (cdr l))) (- (car (cdr l)) (car l)))))
        0)
