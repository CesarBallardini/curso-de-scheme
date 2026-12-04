; fuentes: L99-P08, CS3-fa04-mt2-P1a, ML-3.68
;;; propuesto
; sin-repetidos-consecutivos: la lista l con cada tramo de elementos
; iguales consecutivos reducido a uno solo. El orden no cambia, y un
; elemento que vuelve a aparecer más adelante, después de otro distinto,
; se conserva.
; (sin-repetidos-consecutivos '(a a b c c a)) ; ⇒ (a b c a)
; (sin-repetidos-consecutivos '(1 1 1)) ; ⇒ (1)

; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  ...)
;;; solucion
; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (cond ((null? l) '())
        ((null? (cdr l)) l)
        ((equal? (car l) (car (cdr l)))
         (sin-repetidos-consecutivos (cdr l)))
        (else (cons (car l) (sin-repetidos-consecutivos (cdr l))))))
;;; alternativa mirando-el-resultado
; Se compara el primero con el primero del resultado del resto, que ya no
; tiene repetidos consecutivos.
; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (if (null? l)
      '()
      (let ((del-resto (sin-repetidos-consecutivos (cdr l))))
        (if (and (pair? del-resto) (equal? (car l) (car del-resto)))
            del-resto
            (cons (car l) del-resto)))))
;;; pruebas
(probar "tramos" (sin-repetidos-consecutivos '(a a b c c a)) '(a b c a))
(probar "la vacía" (sin-repetidos-consecutivos '()) '())
(probar "un elemento" (sin-repetidos-consecutivos '(z)) '(z))
(probar "todos iguales" (sin-repetidos-consecutivos '(1 1 1)) '(1))
(probar "sin repetidos" (sin-repetidos-consecutivos '(1 2 3)) '(1 2 3))
(probar "alternados" (sin-repetidos-consecutivos '(a b a b)) '(a b a b))
(probar "al final" (sin-repetidos-consecutivos '(x y y)) '(x y))
(probar "ordenada descendente" (sin-repetidos-consecutivos '(9 9 7 4 4 4 1)) '(9 7 4 1))
(probar "cadenas y listas" (sin-repetidos-consecutivos '("a" "a" (1) (1) "a")) '("a" (1) "a"))
