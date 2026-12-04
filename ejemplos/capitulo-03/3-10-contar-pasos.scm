; fuentes: ML-2-ej6, ML-3-ej7, ML-3-ej9, ML-3.88, ML-3.89, CA-ej-reverse-add-to-end, HtDP2e-ej-493, CS017-F17-HW5-6
; El trabajo de un procedimiento se cuenta, no se cronometra: cada car,
; cdr, cons y null? es un paso, y se cuenta cuántos cons hace según el
; largo de la lista. La cuenta es otra función, con los mismos casos que
; la que se mide, que devuelve un número en lugar de una lista.

; concatenada, de la sección 3.3.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; cons-de-concatenada: cuántos cons hace (concatenada l1 l2). Donde
; concatenada hace un cons, la cuenta suma 1; donde devuelve l2, sin
; armar nada, la cuenta es 0.
; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada l1 l2)
  (if (null? l1)
      0
      (+ 1 (cons-de-concatenada (cdr l1) l2))))

(concatenada '(a b c) '(d e f g h))            ; ⇒ (a b c d e f g h)
(cons-de-concatenada '(a b c) '(d e f g h))    ; ⇒ 3
(cons-de-concatenada '(d e f g h) '(a b c))    ; ⇒ 5
(cons-de-concatenada '() '(a b c))             ; ⇒ 0

; con-ultimo y reversa, de la sección 3.3.
; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; cons-de-con-ultimo: con-ultimo copia l, un cons por elemento, y arma
; un par más para x: el largo de l más 1.
; firma: (lista-de a) a -> natural
(define (cons-de-con-ultimo l x)
  (if (null? l)
      1
      (+ 1 (cons-de-con-ultimo (cdr l) x))))

; cons-de-reversa: los cons de dar vuelta el resto, más los del
; con-ultimo del final. Ese con-ultimo recibe la reversa del resto, que
; tiene el largo del resto, y su cuenta solo depende del largo: se le
; pasa el resto, sin darlo vuelta.
; firma: (lista-de a) -> natural
(define (cons-de-reversa l)
  (if (null? l)
      0
      (+ (cons-de-reversa (cdr l))
         (cons-de-con-ultimo (cdr l) (car l)))))

(cons-de-con-ultimo '(b c d) 'a)               ; ⇒ 4
(cons-de-reversa '(a b c d))                   ; ⇒ 10

; La lista de 1 a n, de la sección 3.6, para medir con cualquier largo.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Para 0, 1, 2, ... elementos: cada largo suma el largo nuevo.
(map (lambda (n) (cons-de-reversa (intervalo 1 n))) '(0 1 2 3 4 5 6)) ; ⇒ (0 1 3 6 10 15 21)

; La recurrencia R(0) = 0, R(n) = R(n - 1) + n tiene la forma cerrada
; n(n + 1)/2, el número triangular.
; firma: natural -> natural
(define (triangular n)
  (/ (* n (+ n 1)) 2))

(equal? (map (lambda (n) (cons-de-reversa (intervalo 1 n))) '(0 1 2 5 10 100))
        (map triangular '(0 1 2 5 10 100)))   ; ⇒ #t
(triangular 100)                               ; ⇒ 5050
(triangular 1000)                              ; ⇒ 500500

; invertida, del ejercicio 3-7-01: un solo recorrido con acumulador.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; cons-de-invertida-sobre: un cons por elemento de l; el acumulador no
; cambia la cuenta.
; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-invertida-sobre l acumulada)
  (if (null? l)
      0
      (+ 1 (cons-de-invertida-sobre (cdr l) (cons (car l) acumulada)))))

; firma: (lista-de a) -> natural
(define (cons-de-invertida l)
  (cons-de-invertida-sobre l '()))

(invertida '(a b c d))                         ; ⇒ (d c b a)
(cons-de-invertida '(a b c d))                 ; ⇒ 4

; Las dos, lado a lado, con 10 y con 100 elementos.
(list (cons-de-reversa (intervalo 1 10)) (cons-de-invertida (intervalo 1 10)))   ; ⇒ (55 10)
(list (cons-de-reversa (intervalo 1 100)) (cons-de-invertida (intervalo 1 100))) ; ⇒ (5050 100)
