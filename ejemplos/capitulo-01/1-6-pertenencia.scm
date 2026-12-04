; fuentes: —
; memq busca un elemento en una lista: devuelve la cola que empieza con
; él, o #f si no está.
(memq 'c '(a b c d))             ; ⇒ (c d)
(memq 'a '(a b c d))             ; ⇒ (a b c d)
(memq 'z '(a b c d))             ; ⇒ #f
(memq 'c '())                    ; ⇒ #f

; La cola cuenta como verdadera.
(if (memq 'c '(a b c d)) 'esta 'no-esta)    ; ⇒ esta

; Solo encuentra la primera aparición.
(memv 2 '(1 2 3 2 1))            ; ⇒ (2 3 2 1)

; Tres versiones, con tres igualdades: memq usa eq?, memv usa eqv? y
; member usa equal?.
(memv 101 '(100 101 102))        ; ⇒ (101 102)
(memv 2.5 '(1 2.5 4))            ; ⇒ (2.5 4)
(memv 2 '(1 2.0 3))              ; ⇒ #f
(member "mate" '("te" "mate" "cafe"))       ; ⇒ ("mate" "cafe")
(memv "mate" '("te" "mate" "cafe"))         ; ⇒ #f
(member '(1 2) '((0 1) (1 2) (2 3)))        ; ⇒ ((1 2) (2 3))
(memv '(1 2) '((0 1) (1 2) (2 3)))          ; ⇒ #f

; Un predicado que responde #t o #f.
(define (fin-de-semana? dia)
  (if (memq dia '(sabado domingo)) #t #f))
(fin-de-semana? 'sabado)         ; ⇒ #t
(fin-de-semana? 'martes)         ; ⇒ #f

; Si alcanza con un valor verdadero, la cola sirve tal cual.
(define (vocal? c)
  (memv c '(#\a #\e #\i #\o #\u)))
(vocal? #\i)                     ; ⇒ (#\i #\o #\u)
(vocal? #\x)                     ; ⇒ #f
(if (vocal? #\i) 'vocal 'consonante)        ; ⇒ vocal
