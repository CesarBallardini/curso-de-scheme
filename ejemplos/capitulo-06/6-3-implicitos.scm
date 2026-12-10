; fuentes: L21-ej20, TFP-ej-pares-implicitos
; Flujos definidos a partir de sí mismos: la definición usa el flujo que
; se está definiendo, detrás de un delay.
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

(define unos
  (cons 1 (delay unos)))

; sumar-flujos: el flujo de las sumas, posición por posición.
; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

(primeros 4 (sumar-flujos unos unos))           ; ⇒ (2 2 2 2)

; Los naturales: 0, y después la suma de los unos con los naturales.
; Cada elemento es el anterior más 1.
(define naturales
  (cons 0 (delay (sumar-flujos unos naturales))))

(primeros 8 naturales)                          ; ⇒ (0 1 2 3 4 5 6 7)

; Las potencias de 2: 1, y después el flujo sumado consigo mismo. Cada
; elemento es el anterior más el anterior.
(define potencias-de-2
  (cons 1 (delay (sumar-flujos potencias-de-2 potencias-de-2))))

(primeros 10 potencias-de-2)                    ; ⇒ (1 2 4 8 16 32 64 128 256 512)
(elemento potencias-de-2 64)                    ; ⇒ 18446744073709551616

; Los pares desde 2: 2, y después el flujo sumado con un flujo de doses.
(define doses
  (sumar-flujos unos unos))
(define pares
  (cons 2 (delay (sumar-flujos doses pares))))

(primeros 6 pares)                              ; ⇒ (2 4 6 8 10 12)
