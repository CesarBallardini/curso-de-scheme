; fuentes: L99-P15, UA-P04-E4a, UVA-TB-3
;;; propuesto
; copias: la lista de n copias de x.
; copias-del-par: lo mismo, con el dato y la cantidad en un par (x . n).
; repetidos-n-veces: cada elemento de l escrito n veces seguidas.
; en-sublistas-de-copias: cada elemento de l convertido en la lista de n
; copias de él.
; (repetidos-n-veces '(a b) 3) ; ⇒ (a a a b b b)
; (copias-del-par '(si . 2)) ; ⇒ (si si)
; (en-sublistas-de-copias '(a b) 2) ; ⇒ ((a a) (b b))

; firma: a numero -> (lista-de a)
(define (copias x n)
  ...)

; firma: (par-de a numero) -> (lista-de a)
(define (copias-del-par p)
  ...)

; firma: (lista-de a) numero -> (lista-de a)
(define (repetidos-n-veces l n)
  ...)

; firma: (lista-de a) numero -> (lista-de (lista-de a))
(define (en-sublistas-de-copias l n)
  ...)
;;; solucion
; firma: a numero -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: (par-de a numero) -> (lista-de a)
(define (copias-del-par p)
  (copias (car p) (cdr p)))

; firma: (lista-de a) numero -> (lista-de a)
(define (repetidos-n-veces l n)
  (if (null? l)
      '()
      (append (copias (car l) n)
              (repetidos-n-veces (cdr l) n))))

; firma: (lista-de a) numero -> (lista-de (lista-de a))
(define (en-sublistas-de-copias l n)
  (if (null? l)
      '()
      (cons (copias (car l) n)
            (en-sublistas-de-copias (cdr l) n))))
;;; alternativa copias-delante
; antepuestas-copias: n copias de x delante de la lista resto, sin append.
; firma: a numero (lista-de a) -> (lista-de a)
(define (antepuestas-copias x n resto)
  (if (= n 0)
      resto
      (cons x (antepuestas-copias x (- n 1) resto))))

; firma: a numero -> (lista-de a)
(define (copias x n)
  (antepuestas-copias x n '()))

; firma: (par-de a numero) -> (lista-de a)
(define (copias-del-par p)
  (copias (car p) (cdr p)))

; firma: (lista-de a) numero -> (lista-de a)
(define (repetidos-n-veces l n)
  (if (null? l)
      '()
      (antepuestas-copias (car l) n (repetidos-n-veces (cdr l) n))))

; firma: (lista-de a) numero -> (lista-de (lista-de a))
(define (en-sublistas-de-copias l n)
  (if (null? l)
      '()
      (cons (copias (car l) n)
            (en-sublistas-de-copias (cdr l) n))))
;;; pruebas
(probar "copias" (copias 'a 3) '(a a a))
(probar "ninguna copia" (copias 'a 0) '())
(probar "copias del par" (copias-del-par '(si . 2)) '(si si))
(probar "repetidos" (repetidos-n-veces '(a b) 3) '(a a a b b b))
(probar "repetidos una vez" (repetidos-n-veces '(1 2 3) 1) '(1 2 3))
(probar "repetidos cero veces" (repetidos-n-veces '(1 2 3) 0) '())
(probar "repetidos de la vacía" (repetidos-n-veces '() 4) '())
(probar "en sublistas" (en-sublistas-de-copias '(a b) 2) '((a a) (b b)))
(probar "en sublistas vacías" (en-sublistas-de-copias '(a b) 0) '(() ()))
