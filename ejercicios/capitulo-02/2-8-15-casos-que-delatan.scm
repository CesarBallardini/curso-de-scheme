; fuentes: CS017-F17-HW6-6
;;; propuesto
; Dos funciones sobre listas, cada una con un error. Para cada una, escribir
; una entrada en la que responde #t cuando la respuesta correcta es #f.
;
; 1. segmento? responde si los elementos de s aparecen en l uno detrás de
;    otro, seguidos, como (2 3) en (1 2 3 4).
(define (segmento-con-error? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        ((equal? (car s) (car l)) (segmento-con-error? (cdr s) (cdr l)))
        (else (segmento-con-error? s (cdr l)))))

; Una lista con s y l: (s l).
(define caso-del-segmento
  (list '(...) '(...)))

; 2. creciente? responde si cada elemento de la lista es menor que el que
;    lo sigue.
(define (creciente-con-error? lista)
  (cond ((null? lista) #t)
        ((null? (cdr lista)) #t)
        ((null? (cddr lista)) (< (car lista) (cadr lista)))
        (else (and (< (car lista) (cadr lista))
                   (creciente-con-error? (cddr lista))))))

; Una lista que creciente-con-error? declara creciente sin serlo.
(define caso-de-creciente
  '(...))
;;; solucion
(define (segmento-con-error? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        ((equal? (car s) (car l)) (segmento-con-error? (cdr s) (cdr l)))
        (else (segmento-con-error? s (cdr l)))))

(define caso-del-segmento
  (list '(1 3) '(1 2 3)))

(define (creciente-con-error? lista)
  (cond ((null? lista) #t)
        ((null? (cdr lista)) #t)
        ((null? (cddr lista)) (< (car lista) (cadr lista)))
        (else (and (< (car lista) (cadr lista))
                   (creciente-con-error? (cddr lista))))))

(define caso-de-creciente
  '(1 5 2 6))
;;; pruebas
(define (prefijo? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        (else (and (equal? (car s) (car l)) (prefijo? (cdr s) (cdr l))))))
(define (segmento? s l)
  (or (prefijo? s l)
      (and (pair? l) (segmento? s (cdr l)))))
(define (creciente? lista)
  (or (null? lista)
      (null? (cdr lista))
      (and (< (car lista) (cadr lista)) (creciente? (cdr lista)))))
(define (segmento-equivocado? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        ((equal? (car s) (car l)) (segmento-equivocado? (cdr s) (cdr l)))
        (else (segmento-equivocado? s (cdr l)))))
(define (creciente-equivocado? lista)
  (cond ((null? lista) #t)
        ((null? (cdr lista)) #t)
        ((null? (cddr lista)) (< (car lista) (cadr lista)))
        (else (and (< (car lista) (cadr lista))
                   (creciente-equivocado? (cddr lista))))))

(probar "el caso del segmento es una lista de dos listas"
        (and (list? caso-del-segmento) (= (length caso-del-segmento) 2))
        #t)
(probar "la versión con error dice que s es un segmento de l"
        (segmento-equivocado? (car caso-del-segmento) (cadr caso-del-segmento))
        #t)
(probar "pero s no es un segmento de l"
        (segmento? (car caso-del-segmento) (cadr caso-del-segmento))
        #f)
(probar "la versión con error dice que el caso es creciente"
        (creciente-equivocado? caso-de-creciente)
        #t)
(probar "pero el caso no es creciente"
        (creciente? caso-de-creciente)
        #f)
