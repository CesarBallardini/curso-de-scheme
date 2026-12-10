; fuentes: PY-fa19-disc11.factorials-fibs, ST98-PS8-T4
; Los factoriales como flujo definido a partir de sí mismo: 0! = 1, y
; cada uno es el anterior por el natural que sigue.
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

; multiplicar-flujos: el flujo de los productos, posición por posición.
; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (multiplicar-flujos a b)
  (cons (* (cabeza a) (cabeza b))
        (delay (multiplicar-flujos (cola a) (cola b)))))

(primeros 4 (multiplicar-flujos (naturales-desde 1) (naturales-desde 1)))
                                                ; ⇒ (1 4 9 16)

; factoriales: 1, y después el producto de los factoriales por los
; naturales desde 1. El elemento k es k!.
(define factoriales
  (cons 1 (delay (multiplicar-flujos factoriales (naturales-desde 1)))))

(primeros 8 factoriales)                        ; ⇒ (1 1 2 6 24 120 720 5040)
(elemento factoriales 20)                       ; ⇒ 2432902008176640000

; El mismo valor que el procedimiento recursivo de la sección 1.8.
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

(factorial 20)                                  ; ⇒ 2432902008176640000
(equal? (primeros 15 factoriales)
        (map factorial '(0 1 2 3 4 5 6 7 8 9 10 11 12 13 14)))
                                                ; ⇒ #t
