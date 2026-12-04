; fuentes: UCO-P4-E14
;;; propuesto
; ordenados: un procedimiento con cualquier cantidad de argumentos
; numéricos, que devuelve la lista de esos números de menor a mayor.
; mediana: el número del medio de sus argumentos, ordenados; la cantidad
; de argumentos es impar.
; ordenada-por-mezcla, de la sección, ya está escrita.
; (ordenados 5 2 8) ; ⇒ (2 5 8)
; (mediana 7 1 4 9 3) ; ⇒ 4

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      l
      (mezcla (ordenada-por-mezcla (en-posiciones-impares l))
              (ordenada-por-mezcla (en-posiciones-pares l)))))

; firma: numero ... -> (lista-de numero)
(define (ordenados . numeros)
  ...)

; firma: numero ... -> numero
(define (mediana . numeros)
  ...)
;;; solucion
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      l
      (mezcla (ordenada-por-mezcla (en-posiciones-impares l))
              (ordenada-por-mezcla (en-posiciones-pares l)))))

; Los argumentos llegan juntos en la lista numeros.
; firma: numero ... -> (lista-de numero)
(define (ordenados . numeros)
  (ordenada-por-mezcla numeros))

; firma: numero ... -> numero
(define (mediana . numeros)
  (list-ref (ordenada-por-mezcla numeros) (quotient (length numeros) 2)))
;;; pruebas
(probar "tres" (ordenados 5 2 8) '(2 5 8))
(probar "ninguno" (ordenados) '())
(probar "uno" (ordenados 4) '(4))
(probar "repetidos" (ordenados 3 1 3 1) '(1 1 3 3))
(probar "mediana de cinco" (mediana 7 1 4 9 3) 4)
(probar "mediana de uno" (mediana 6) 6)
(probar "mediana de tres" (mediana 10 30 20) 20)
