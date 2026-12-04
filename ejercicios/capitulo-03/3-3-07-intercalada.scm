; fuentes: PY-sp23-hw09.interleave, COMP210-S03-HW6-3, FRSF-tp3-2C2025-A-2
;;; propuesto
; intercalada: un elemento de a, uno de b, otro de a, otro de b, y así. Las
; listas pueden tener largos distintos: cuando una se acaba, lo que queda de
; la otra va al final, en orden.
; (intercalada '(1 2 3) '(a b c)) ; ⇒ (1 a 2 b 3 c)
; (intercalada '(1 2 3 4 5) '(a b)) ; ⇒ (1 a 2 b 3 4 5)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (intercalada a b)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (intercalada a b)
  (cond ((null? a) b)
        ((null? b) a)
        (else (cons (car a) (cons (car b) (intercalada (cdr a) (cdr b)))))))
;;; alternativa por-turnos
; En cada llamada, las listas cambian de lugar: la que acaba de dar un
; elemento pasa a esperar su turno.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (intercalada a b)
  (if (null? a)
      b
      (cons (car a) (intercalada b (cdr a)))))
;;; pruebas
(probar "del mismo largo" (intercalada '(1 2 3) '(a b c)) '(1 a 2 b 3 c))
(probar "la primera más larga" (intercalada '(1 2 3 4 5) '(a b)) '(1 a 2 b 3 4 5))
(probar "la segunda más larga" (intercalada '(1) '(a b c)) '(1 a b c))
(probar "la primera vacía" (intercalada '() '(a b)) '(a b))
(probar "la segunda vacía" (intercalada '(1 2) '()) '(1 2))
(probar "las dos vacías" (intercalada '() '()) '())
(probar "el largo es la suma de los largos"
        (length (intercalada '(1 2 3 4) '(a b c d e f g)))
        11)
