; fuentes: CS3-su98-mt1-P6
;;; propuesto
; tramo-reemplazado: la lista l con el tramo que va de a hasta b, los dos
; incluidos, reemplazado por la lista nueva. a y b pueden venir en
; cualquier orden. Precondición: a y b están en l.
; posicion (de la sección 1.8, desde 0), primeros, sin-los-primeros y
; concatenada ya están escritas. Completar los cuatro huecos del let*.
; (tramo-reemplazado '(do re mi fa sol la) 're 'fa '(x y)) ; ⇒ (do x y sol la)
; (tramo-reemplazado '(do re mi fa sol la) 'fa 're '(x y)) ; ⇒ (do x y sol la)

; firma: a (lista-de a) -> numero o #f
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) a a (lista-de a) -> (lista-de a)
(define (tramo-reemplazado l a b nueva)
  (let* ((pa (posicion a l))
         (pb (posicion b l))
         (desde ...)
         (hasta ...)
         (antes ...)
         (despues ...))
    (concatenada antes (concatenada nueva despues))))
;;; solucion
; firma: a (lista-de a) -> numero o #f
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) a a (lista-de a) -> (lista-de a)
(define (tramo-reemplazado l a b nueva)
  (let* ((pa (posicion a l))
         (pb (posicion b l))
         (desde (min pa pb))
         (hasta (max pa pb))
         (antes (primeros desde l))
         (despues (sin-los-primeros (+ hasta 1) l)))
    (concatenada antes (concatenada nueva despues))))
;;; pruebas
(define escala '(do re mi fa sol la))
(probar "en orden" (tramo-reemplazado escala 're 'fa '(x y)) '(do x y sol la))
(probar "al revés" (tramo-reemplazado escala 'fa 're '(x y)) '(do x y sol la))
(probar "desde el principio" (tramo-reemplazado escala 'do 'mi '(z)) '(z fa sol la))
(probar "hasta el final" (tramo-reemplazado escala 'sol 'la '(si)) '(do re mi fa si))
(probar "un solo elemento" (tramo-reemplazado escala 'mi 'mi '(x)) '(do re x fa sol la))
(probar "por la vacía: se borra el tramo" (tramo-reemplazado escala 're 'sol '()) '(do la))
(probar "la lista entera" (tramo-reemplazado escala 'la 'do '(nada)) '(nada))
