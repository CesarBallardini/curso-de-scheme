; fuentes: L21-ej21, 61A-N11, L21-ej17, TFP-ej-criba-total, SICP-ej-flujos-primos
; La criba de Eratóstenes: de los naturales desde 2, el primero es primo;
; se tachan sus múltiplos, y se repite con lo que queda.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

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

; sin-multiplos: los elementos de s que no son múltiplos de p. Salta los
; múltiplos hasta encontrar uno que no lo es, y promete el resto.
; firma: natural-positivo (flujo-de natural) -> (flujo-de natural)
(define (sin-multiplos p s)
  (if (= 0 (remainder (cabeza s) p))
      (sin-multiplos p (cola s))
      (cons (cabeza s) (delay (sin-multiplos p (cola s))))))

(primeros 8 (sin-multiplos 3 (naturales-desde 1)))  ; ⇒ (1 2 4 5 7 8 10 11)

; criba: el primero de s es primo; el resto es la criba de lo que queda
; después de tachar sus múltiplos.
; firma: (flujo-de natural) -> (flujo-de natural)
(define (criba s)
  (cons (cabeza s)
        (delay (criba (sin-multiplos (cabeza s) (cola s))))))

(define primos
  (criba (naturales-desde 2)))

(primeros 10 primos)                    ; ⇒ (2 3 5 7 11 13 17 19 23 29)
(elemento primos 99)                    ; ⇒ 541

; primeros-mientras: los primeros elementos, mientras cumplan p. Se
; detiene en el primero que no cumple, sin mirar los que siguen.
; firma: (a -> booleano) (flujo-de a) -> (lista-de a)
(define (primeros-mientras p s)
  (if (p (cabeza s))
      (cons (cabeza s) (primeros-mientras p (cola s)))
      '()))

(primeros-mientras (lambda (n) (< n 60)) primos)
; ⇒ (2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59)

; Con listas comunes, el centésimo primo obliga a adivinar hasta dónde
; generar: con 500 no alcanza, con 600 sí.
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define (primo? n)
  (let con-divisor ((d 2))
    (cond ((> (* d d) n) #t)
          ((= 0 (remainder n d)) #f)
          (else (con-divisor (+ d 1))))))

(length (filtrar primo? (intervalo 2 500)))     ; ⇒ 95
(list-ref (filtrar primo? (intervalo 2 600)) 99) ; ⇒ 541

; La tubería de la sección 5.6, con flujos: la suma de los cuadrados
; impares menores que 1000. Nadie dice cuántos impares hacen falta: el
; corte está en el valor.
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(define impares
  (mapa-flujo (lambda (n) (+ (* 2 n) 1)) (naturales-desde 0)))

(primeros-mientras (lambda (x) (< x 1000))
                   (mapa-flujo (lambda (n) (* n n)) impares))
; ⇒ (1 9 25 49 81 121 169 225 289 361 441 529 625 729 841 961)
(plegar-derecha + 0
                (primeros-mientras (lambda (x) (< x 1000))
                                   (mapa-flujo (lambda (n) (* n n)) impares)))
; ⇒ 5456
