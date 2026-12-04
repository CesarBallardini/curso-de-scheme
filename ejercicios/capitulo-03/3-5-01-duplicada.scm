; fuentes: L99-P14, PY-fa22-lab10.duplicate, 6090-HW5-1
;;; propuesto
; duplicada: la lista l con cada elemento escrito dos veces seguidas.
; (duplicada '(a b c)) ; ⇒ (a a b b c c)
; (duplicada '()) ; ⇒ ()

; firma: (lista-de a) -> (lista-de a)
(define (duplicada l)
  ...)
;;; solucion
; firma: (lista-de a) -> (lista-de a)
(define (duplicada l)
  (if (null? l)
      '()
      (cons (car l)
            (cons (car l)
                  (duplicada (cdr l))))))
;;; alternativa con-append
; firma: (lista-de a) -> (lista-de a)
(define (duplicada l)
  (if (null? l)
      '()
      (append (list (car l) (car l))
              (duplicada (cdr l)))))
;;; pruebas
(probar "tres símbolos" (duplicada '(a b c)) '(a a b b c c))
(probar "la vacía" (duplicada '()) '())
(probar "un elemento" (duplicada '(7)) '(7 7))
(probar "repetidos" (duplicada '(1 1 2)) '(1 1 1 1 2 2))
(probar "sublistas" (duplicada '((1 2) ())) '((1 2) (1 2) () ()))
(probar "el largo se duplica" (length (duplicada '(a b c d e))) 10)
