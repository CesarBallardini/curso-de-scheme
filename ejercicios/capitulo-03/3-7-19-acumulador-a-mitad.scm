; fuentes: HtDP2e-ej-496
; Cada función del contexto recorre como su versión con acumulador, pero se
; detiene a mitad de camino y devuelve el acumulador en ese momento.
; Predecir cada valor sin ejecutar nada: alcanza con el invariante.
;;; contexto
; El factorial iterativo: (producto k acumulado) vale acumulado · k!.
; acumulado-al-llegar: el acumulado cuando k llega a k-buscado.
(define (acumulado-al-llegar n k-buscado)
  (let producto ((k n) (acumulado 1))
    (if (= k k-buscado)
        acumulado
        (producto (- k 1) (* k acumulado)))))

; La suma con acumulador: (suma-desde l s) vale s más la suma de l.
; suma-al-llegar: s cuando lo que falta recorrer es el resto dado.
(define (suma-al-llegar l resto)
  (let suma-desde ((l l) (s 0))
    (if (equal? l resto)
        s
        (suma-desde (cdr l) (+ s (car l))))))

; La reversa con acumulador: (invertida-sobre l acumulada) vale l al revés
; delante de acumulada.
; acumulada-al-llegar: acumulada cuando lo que falta es el resto dado.
(define (acumulada-al-llegar l resto)
  (let invertida-sobre ((l l) (acumulada '()))
    (if (equal? l resto)
        acumulada
        (invertida-sobre (cdr l) (cons (car l) acumulada)))))
;;; predecir
(acumulado-al-llegar 5 3)                      ; ⇒ 20
; El invariante: acumulado · 3! = 5! = 120, así que el acumulado es 120 / 6, 20. Es 5 · 4: los factores que ya se multiplicaron.
(acumulado-al-llegar 6 2)                      ; ⇒ 360
; acumulado · 2! = 720: el acumulado es 360, que es 6 · 5 · 4 · 3.
(acumulado-al-llegar 10 8)                     ; ⇒ 90
; Faltan 8!; lo hecho es 10 · 9.
(acumulado-al-llegar 4 4)                      ; ⇒ 1
; Todavía no se multiplicó nada: el acumulado es su valor inicial.
(acumulado-al-llegar 7 0)                      ; ⇒ 5040
; Con k = 0 el recorrido terminó: el acumulado es la respuesta, 7!.
(suma-al-llegar '(4 8 15 16 23 42) '(16 23 42)) ; ⇒ 27
; Lo que ya se sumó son los elementos que quedaron atrás: 4 + 8 + 15.
(suma-al-llegar '(4 8 15 16 23 42) '())       ; ⇒ 108
; Con todo recorrido, el acumulador es la suma entera.
(acumulada-al-llegar '(a b c d e) '(d e))      ; ⇒ (c b a)
; Pasaron a, b y c, en ese orden: cada uno quedó adelante del anterior.
(acumulada-al-llegar '(a b c d e) '(a b c d e)) ; ⇒ ()
; Al empezar, la acumulada es la vacía.
