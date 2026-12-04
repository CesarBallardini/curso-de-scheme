; fuentes: FRSF-fos-cola-ej, CA-ej-reverse-onto, ML-3-ej8, ML-3.85, ML-3.94, FA02-Q1-21, HtDP2e-ej-500, PY-fa22-disc12.tail-helpers, COMP210-S03-Lab05
;;; propuesto
; largo-desde: n más el largo de l. La llamada recursiva tiene que estar en
; posición de cola.
; Invariante: (largo-desde l n) = n + (largo l)
; largo-de-cola: el largo de l, con largo-desde.
; invertida-sobre: los elementos de l, al revés, delante de acumulada,
; como quien pasa las cartas de un mazo a otro de a una.
; Invariante: (invertida-sobre l acumulada) = (append (reverse l) acumulada)
; invertida: l al revés, con invertida-sobre.
; (largo-de-cola '(a b c)) ; ⇒ 3
; (invertida '(a b c)) ; ⇒ (c b a)

; firma: (lista-de a) natural -> natural
(define (largo-desde l n)
  ...)

; firma: (lista-de a) -> natural
(define (largo-de-cola l)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  ...)
;;; solucion
; Invariante: (largo-desde l n) = n + (largo l)
; firma: (lista-de a) natural -> natural
(define (largo-desde l n)
  (if (null? l)
      n
      (largo-desde (cdr l) (+ n 1))))

; firma: (lista-de a) -> natural
(define (largo-de-cola l)
  (largo-desde l 0))

; Invariante: (invertida-sobre l acumulada) = (append (reverse l) acumulada)
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))
;;; alternativa con-let-con-nombre
; El mismo proceso con let con nombre (sección 1.8): el auxiliar queda
; dentro, y su valor inicial se escribe al lado de la variable.
; firma: (lista-de a) natural -> natural
(define (largo-desde l n)
  (if (null? l)
      n
      (largo-desde (cdr l) (+ n 1))))

; firma: (lista-de a) -> natural
(define (largo-de-cola l)
  (let contar ((resto l) (n 0))
    (if (null? resto)
        n
        (contar (cdr resto) (+ n 1)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (let pasar ((mazo l) (pila '()))
    (if (null? mazo)
        pila
        (pasar (cdr mazo) (cons (car mazo) pila)))))
;;; pruebas
(define (desde-uno-sobre n hechos)
  (if (= n 0)
      hechos
      (desde-uno-sobre (- n 1) (cons n hechos))))
(define larga (desde-uno-sobre 100000 '()))
(probar "largo de tres" (largo-de-cola '(a b c)) 3)
(probar "largo de la vacía" (largo-de-cola '()) 0)
(probar "largo-desde suma n" (largo-desde '(x y) 10) 12)
(probar "largo de una lista larga" (largo-de-cola larga) 100000)
(probar "invertida de tres" (invertida '(a b c)) '(c b a))
(probar "invertida de la vacía" (invertida '()) '())
(probar "invertida de uno" (invertida '(7)) '(7))
(probar "solo el primer nivel" (invertida '((1 2) 3 (4 5))) '((4 5) 3 (1 2)))
(probar "invertida-sobre deja la acumulada al final"
        (invertida-sobre '(1 2 3) '(4 5)) '(3 2 1 4 5))
(probar "invertida de una lista larga" (car (invertida larga)) 100000)
(probar "dos veces es la misma" (equal? (invertida (invertida larga)) larga) #t)
