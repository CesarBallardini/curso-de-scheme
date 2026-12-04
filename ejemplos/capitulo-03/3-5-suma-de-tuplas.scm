; fuentes: TLS-tup+, 6090-HW5-1
; Una tupla es una lista de números. Sumar dos tuplas es sumar sus
; elementos posición a posición: las dos listas se recorren juntas.

; Primera versión: las dos tuplas tienen el mismo largo. Basta preguntar
; por una de las dos: si una es vacía, la otra también.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (suma-de-tuplas-iguales t1 t2)
  (if (null? t1)
      '()
      (cons (+ (car t1) (car t2))
            (suma-de-tuplas-iguales (cdr t1) (cdr t2)))))

(suma-de-tuplas-iguales '(3 6 9) '(1 2 3))     ; ⇒ (4 8 12)
(suma-de-tuplas-iguales '() '())               ; ⇒ ()

; Con largos distintos, la primera versión pide el car de la vacía.
(suma-de-tuplas-iguales '(1 2) '(5))           ; ⇒ error

; Segunda versión: largos cualesquiera. Lo que sobra de la más larga se
; copia al final. Si una es vacía, el resultado es la otra.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (suma-de-tuplas t1 t2)
  (cond ((null? t1) t2)
        ((null? t2) t1)
        (else (cons (+ (car t1) (car t2))
                    (suma-de-tuplas (cdr t1) (cdr t2))))))

(suma-de-tuplas '(3 6 9) '(1 2 3))             ; ⇒ (4 8 12)
(suma-de-tuplas '(1 2) '(5))                   ; ⇒ (6 2)
(suma-de-tuplas '(5) '(1 2 3))                 ; ⇒ (6 2 3)
(suma-de-tuplas '() '(7 8))                    ; ⇒ (7 8)
(suma-de-tuplas '() '())                       ; ⇒ ()
