; fuentes: HtDP2e-ej-502, HtDP2e-ej-503
;;; propuesto
; espejada: una lista no vacía espejada alrededor de su último elemento,
; (a b c) ⇒ (a b c b a), en un solo recorrido. espejada-sobre lleva los
; elementos ya recorridos, al revés.
; Invariante: (espejada-sobre l vistos) = (espejada l) seguida de vistos
; filas-rotadas: las filas de una matriz (una lista de filas, cada fila una
; lista de números), rotadas hasta que la primera no empiece con 0: las
; filas que empiezan con 0 y están antes de esa pasan al final, en el mismo
; orden. Si todas empiezan con 0, #f. filas-rotadas-sobre lleva las filas
; ya pasadas, al revés.
; Invariante: las filas de pasadas empiezan con 0 y estaban, al revés,
; antes de filas
; invertida (★ 3-7-01) y concatenada (sección 3.3) ya están escritas.
; (espejada '(a b c)) ; ⇒ (a b c b a)
; (filas-rotadas '((0 4) (0 1) (3 2))) ; ⇒ ((3 2) (0 4) (0 1))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-no-vacia-de a) (lista-de a) -> (lista-de a)
(define (espejada-sobre l vistos)
  ...)

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (espejada l)
  ...)

; firma: (lista-de (lista-de numero)) (lista-de (lista-de numero))
;        -> (lista-de (lista-de numero)) o #f
(define (filas-rotadas-sobre filas pasadas)
  ...)

; firma: (lista-de (lista-de numero)) -> (lista-de (lista-de numero)) o #f
(define (filas-rotadas m)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; Invariante: (espejada-sobre l vistos) = (espejada l) seguida de vistos
; firma: (lista-no-vacia-de a) (lista-de a) -> (lista-de a)
(define (espejada-sobre l vistos)
  (if (null? (cdr l))
      (cons (car l) vistos)
      (cons (car l) (espejada-sobre (cdr l) (cons (car l) vistos)))))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (espejada l)
  (espejada-sobre l '()))

; Invariante: las filas de pasadas empiezan con 0 y estaban, al revés,
; antes de filas
; firma: (lista-de (lista-de numero)) (lista-de (lista-de numero))
;        -> (lista-de (lista-de numero)) o #f
(define (filas-rotadas-sobre filas pasadas)
  (cond ((null? filas) #f)
        ((= (car (car filas)) 0)
         (filas-rotadas-sobre (cdr filas) (cons (car filas) pasadas)))
        (else (concatenada filas (invertida pasadas)))))

; firma: (lista-de (lista-de numero)) -> (lista-de (lista-de numero)) o #f
(define (filas-rotadas m)
  (filas-rotadas-sobre m '()))
;;; alternativa con-invertida
; El espejo como la lista seguida de su reversa sin el último: dos
; recorridos en lugar de uno.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-no-vacia-de a) (lista-de a) -> (lista-de a)
(define (espejada-sobre l vistos)
  (concatenada (espejada l) vistos))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (espejada l)
  (concatenada l (cdr (invertida l))))

; firma: (lista-de (lista-de numero)) (lista-de (lista-de numero))
;        -> (lista-de (lista-de numero)) o #f
(define (filas-rotadas-sobre filas pasadas)
  (cond ((null? filas) #f)
        ((= (car (car filas)) 0)
         (filas-rotadas-sobre (cdr filas) (cons (car filas) pasadas)))
        (else (concatenada filas (invertida pasadas)))))

; firma: (lista-de (lista-de numero)) -> (lista-de (lista-de numero)) o #f
(define (filas-rotadas m)
  (filas-rotadas-sobre m '()))
;;; pruebas
(probar "espejo de tres" (espejada '(a b c)) '(a b c b a))
(probar "espejo de uno" (espejada '(x)) '(x))
(probar "espejo de dos" (espejada '(1 2)) '(1 2 1))
(probar "espejada-sobre agrega al final" (espejada-sobre '(a b) '(z)) '(a b a z))
(probar "dos filas pasan al final"
        (filas-rotadas '((0 4) (0 1) (3 2))) '((3 2) (0 4) (0 1)))
(probar "la primera ya sirve"
        (filas-rotadas '((5 0 1) (0 2 2))) '((5 0 1) (0 2 2)))
(probar "las de después quedan en su lugar"
        (filas-rotadas '((0 1) (2 3) (0 5) (7 7))) '((2 3) (0 5) (7 7) (0 1)))
(probar "ninguna sirve" (filas-rotadas '((0 1) (0 2))) #f)
(probar "sin filas" (filas-rotadas '()) #f)
