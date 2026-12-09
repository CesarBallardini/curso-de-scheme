; fuentes: TLS-A, TLS-shuffle, TLS-C, TFP-ej-ackermann, BB-ej-3.2
;;; contexto
; La función de Ackermann, sobre dos naturales.
(define (ackermann n m)
  (cond ((= n 0) (+ m 1))
        ((= m 0) (ackermann (- n 1) 1))
        (else (ackermann (- n 1) (ackermann n (- m 1))))))
; Un dato es un átomo o una lista de dos datos. Si el primero es una
; lista, se intercambian los dos; si no, se deja el primero y se sigue
; con el segundo.
(define (intercambiada p)
  (cond ((not (pair? p)) p)
        ((pair? (car p)) (intercambiada (list (cadr p) (car p))))
        (else (list (car p) (intercambiada (cadr p))))))
; La regla de Collatz: un par se divide por 2, un impar se multiplica
; por 3 y se le suma 1, hasta llegar a 1.
(define (collatz n)
  (cond ((= n 1) 1)
        ((even? n) (collatz (quotient n 2)))
        (else (collatz (+ (* 3 n) 1)))))
;;; predecir
(ackermann 1 2)                        ; ⇒ 4
; Con n = 1, el resultado es m + 2.
(ackermann 2 3)                        ; ⇒ 9
; Con n = 2, es 2m + 3.
(ackermann 3 3)                        ; ⇒ 61
; Con n = 3, es 2 elevado a m + 3, menos 3: 64 - 3. Ya son unas dos mil quinientas llamadas.
(ackermann 4 2)                        ; ⇒ no-termina
; El resultado tiene casi veinte mil cifras, y el cálculo, que se hace sumando de a uno, no termina en ningún tiempo razonable. En teoría termina; en la práctica, el navegador lo corta.
(intercambiada '(a (b c)))             ; ⇒ (a (b c))
; El primero es un átomo: queda, y se sigue con (b c), cuyo primero también es un átomo.
(intercambiada '((a b) c))             ; ⇒ (c (a b))
; El primero es una lista: se intercambian, y queda (c (a b)), cuyo primero es un átomo.
(intercambiada '((a b) (c d)))         ; ⇒ no-termina
; Los dos son listas. Al intercambiarlos, el primero sigue siendo una lista, y se vuelven a intercambiar: ((c d) (a b)), ((a b) (c d)), y así para siempre.
(collatz 27)                           ; ⇒ 1
; Llega a 1 después de 111 pasos, pasando por 9232.
;;; clasificar
; ¿Termina con todos los datos de su dominio?
; opciones: total, parcial, nadie lo sabe
ackermann                              ; ⇒ total
; Termina con todo par de naturales: en cada llamada baja n, o n queda igual y baja m. Que tarde no la hace parcial.
intercambiada                          ; ⇒ parcial
; Con ((a b) (c d)) no termina: alcanza un dato de su dominio para el que no hay valor.
collatz                                ; ⇒ nadie lo sabe
; Se comprobó para todos los números hasta más de 10^20, pero nadie demostró que llegue a 1 desde cualquier natural positivo.
"mcd, de la sección, sobre dos naturales con el segundo positivo" ; ⇒ total
; El segundo argumento baja en cada llamada, porque el resto es menor que el divisor.
"buscado?, de la sección, sobre listas de símbolos y posiciones" ; ⇒ parcial
; Con (3 oro 4 1) no termina.
"largo, de la sección 3.1, sobre listas"                         ; ⇒ total
; Una recursión natural: cada llamada recibe una lista más corta.
