; fuentes: UA-T2-2.7, CA-ej-pensar-en-una-capa, CA-ej-suma-de-los-primeros
; suma-hasta suma los enteros de 1 a n; la suma de ninguno vale 0.
(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))
(suma-hasta 0)                                ; ⇒ 0
(suma-hasta 1)                                ; ⇒ 1
(suma-hasta 4)                                ; ⇒ 10
(suma-hasta 100)                              ; ⇒ 5050

; La misma suma con 1 como caso base: sirve para n ≥ 1, pero no para 0.
(define (suma-desde-uno n)
  (if (= n 1)
      1
      (+ n (suma-desde-uno (- n 1)))))
(suma-desde-uno 4)                            ; ⇒ 10

; alfabeto-hasta: la cadena de las letras desde la a hasta una dada.
(define (alfabeto-hasta letra)
  (if (char=? letra #\a)
      "a"
      (string-append
        (alfabeto-hasta (integer->char (- (char->integer letra) 1)))
        (string letra))))
(alfabeto-hasta #\a)                          ; ⇒ "a"
(alfabeto-hasta #\e)                          ; ⇒ "abcde"
(alfabeto-hasta #\j)                          ; ⇒ "abcdefghij"
