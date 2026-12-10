; fuentes: PY-fa19-disc11.slice
;;; propuesto
; tramo-de-flujo: la lista de los elementos de s en las posiciones
; desde, desde + 1, ..., hasta - 1, contando desde 0. Se supone
; 0 <= desde <= hasta; si son iguales, el tramo es vacío.
;    (tramo-de-flujo (naturales-desde 10) 2 5)       ; ⇒ (12 13 14)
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

; firma: (flujo-de a) natural natural -> (lista-de a)
(define (tramo-de-flujo s desde hasta)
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

; Desde 0, el tramo son los primeros hasta. Si no, el tramo de s es el
; de su cola, con las dos posiciones corridas en uno.
(define (tramo-de-flujo s desde hasta)
  (if (= desde 0)
      (primeros hasta s)
      (tramo-de-flujo (cola s) (- desde 1) (- hasta 1))))
;;; alternativa con-elemento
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

(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; El elemento de cada posición del tramo, con map sobre las posiciones.
; Cada elemento recorre el flujo desde el principio.
(define (tramo-de-flujo s desde hasta)
  (map (lambda (k) (elemento s k)) (intervalo desde (- hasta 1))))
;;; alternativa sin-par-de-mas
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

; Con su propia recursión, que no pide la cola del último elemento: no
; arma el par de la posición hasta.
(define (tramo-de-flujo s desde hasta)
  (cond ((= desde hasta) '())
        ((> desde 0) (tramo-de-flujo (cola s) (- desde 1) (- hasta 1)))
        ((= hasta 1) (list (cabeza s)))
        (else (cons (cabeza s) (tramo-de-flujo (cola s) 0 (- hasta 1))))))
;;; pruebas
(probar "un tramo en el medio"
        (tramo-de-flujo (let desde ((n 0)) (cons n (delay (desde (+ n 1))))) 3 7)
        '(3 4 5 6))
(probar "desde 0 es como primeros"
        (tramo-de-flujo (let desde ((n 0)) (cons n (delay (desde (+ n 1))))) 0 4)
        '(0 1 2 3))
(probar "un tramo vacío en el medio"
        (tramo-de-flujo (let desde ((n 0)) (cons n (delay (desde (+ n 1))))) 5 5)
        '())
(probar "un tramo vacío al principio"
        (tramo-de-flujo (let desde ((n 0)) (cons n (delay (desde (+ n 1))))) 0 0)
        '())
(probar "un tramo de un solo elemento"
        (tramo-de-flujo (let desde ((n 1)) (cons (* n n) (delay (desde (+ n 1))))) 9 10)
        '(100))
(probar "un tramo de un flujo de símbolos que se repite"
        (letrec ((s (cons 'a (delay (cons 'b (delay (cons 'c (delay s))))))))
          (tramo-de-flujo s 2 7))
        '(c a b c a))
(probar "un tramo lejano"
        (tramo-de-flujo (let desde ((n 0)) (cons n (delay (desde (+ n 2))))) 200 203)
        '(400 402 404))
(probar "no se calcula nada después del tramo"
        (tramo-de-flujo (let desde ((n 0)) (cons (if (= n 6) (/ 1 0) n) (delay (desde (+ n 1))))) 2 5)
        '(2 3 4))
