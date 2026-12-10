; fuentes: ML-7-ej10, ML-2-ej7, L21-ej19, V-6A, WFM-ej-integracion, SICP-ej-flujos-infinitos
; Un flujo es un par cuya cola es una promesa: (cons a (delay resto)).
; No tiene caso base: el resto siempre existe, y se calcula cuando se pide.

; Sin promesa, una lista no se puede contener a sí misma: define calcula
; el lado derecho antes de dar el nombre.
(define unos-sin-promesa (cons 1 unos-sin-promesa)) ; ⇒ error

; Los selectores de los flujos.
; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; Los unos: un par cuya cola es la promesa del mismo par.
; firma: (flujo-de natural)
(define unos
  (cons 1 (delay unos)))

(cabeza unos)                               ; ⇒ 1
(cabeza (cola unos))                        ; ⇒ 1
(cabeza (cola (cola unos)))                 ; ⇒ 1
(eq? (cola unos) unos)                      ; ⇒ #t

; Los naturales desde n: n, y la promesa de los naturales desde n + 1.
; firma: entero -> (flujo-de entero)
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define naturales
  (naturales-desde 0))

(cabeza (cola (cola naturales)))            ; ⇒ 2

; primeros: los primeros n elementos, en una lista común.
; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; elemento: el de la posición n, contando desde 0.
; firma: (flujo-de a) natural -> a
(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(primeros 5 unos)                           ; ⇒ (1 1 1 1 1)
(primeros 6 (naturales-desde 10))           ; ⇒ (10 11 12 13 14 15)
(elemento naturales 1000)                   ; ⇒ 1000
(primeros 0 naturales)                      ; ⇒ ()

; mapa-flujo: el primero transformado, y la promesa del resto
; transformado. Sin caso base, como los flujos.
; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(primeros 5 (mapa-flujo (lambda (n) (* n n)) naturales))  ; ⇒ (0 1 4 9 16)
(primeros 4 (mapa-flujo (lambda (n) (* 2 n)) unos))       ; ⇒ (2 2 2 2)

; Un elemento que da error no molesta mientras nadie arme su par. El de
; la posición 2 es 1/0: elemento llega hasta la posición 1 sin armarlo,
; pero primeros calcula (cola s) antes de llamarse con n = 0, y lo arma.
(define inversos
  (mapa-flujo (lambda (n) (/ 1 n)) (naturales-desde -2)))
(elemento inversos 0)                       ; ⇒ -1/2
(elemento inversos 1)                       ; ⇒ -1
(primeros 2 inversos)                       ; ⇒ error
(elemento inversos 3)                       ; ⇒ error
