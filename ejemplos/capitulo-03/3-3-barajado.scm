; fuentes: CA-ej-perfect-shuffle
; El barajado perfecto: el mazo se parte en dos mitades iguales y se
; vuelve a armar tomando una carta de cada mitad, por turno.

; primeros, del ejercicio 3-2-08, y sin-los-primeros, del 1-8-49: los
; primeros n elementos de l, y lo que queda después de ellos.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; intercalada: la primera de a, la primera de b, la segunda de a, la
; segunda de b, y así. Precondición: a y b tienen el mismo largo.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (intercalada a b)
  (if (null? a)
      '()
      (cons (car a) (cons (car b) (intercalada (cdr a) (cdr b))))))

(intercalada '(roja roja roja) '(negra negra negra)) ; ⇒ (roja negra roja negra roja negra)
(intercalada '(1 2 3) '(a b c))                ; ⇒ (1 a 2 b 3 c)
(intercalada '() '())                          ; ⇒ ()

; barajada: el mazo partido en dos mitades e intercalado. Precondición: el
; mazo tiene una cantidad par de cartas.
; firma: (lista-de a) -> (lista-de a)
(define (barajada mazo)
  (let ((mitad (quotient (length mazo) 2)))
    (intercalada (primeros mitad mazo) (sin-los-primeros mitad mazo))))

(define mazo-de-8 '(1 2 3 4 5 6 7 8))
(barajada mazo-de-8)                           ; ⇒ (1 5 2 6 3 7 4 8)
(barajada (barajada mazo-de-8))                ; ⇒ (1 3 5 7 2 4 6 8)
(barajada (barajada (barajada mazo-de-8)))     ; ⇒ (1 2 3 4 5 6 7 8)

; La carta de arriba y la de abajo no se mueven nunca.
(define mazo
  '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26
    27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52))
(length (barajada mazo))                       ; ⇒ 52
(primeros 6 (barajada mazo))                   ; ⇒ (1 27 2 28 3 29)
(sin-los-primeros 48 (barajada mazo))          ; ⇒ (25 51 26 52)
