; fuentes: UNAM-P2-E4
;;; propuesto
; sumas-desde-las-puntas: se suman el primero y el último de la lista de
; números l, se los quita, y se repite con lo que queda: la lista de esas
; sumas, en orden. Si l tiene una cantidad impar de elementos, #f. ultimo y
; sin-ultimo, del ejercicio 3-2-10, ya están escritas.
; (sumas-desde-las-puntas '(1 5 2 8 3 4)) ; ⇒ (5 8 10)
; (sumas-desde-las-puntas '(1 2 3)) ; ⇒ #f

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero) o #f
(define (sumas-desde-las-puntas l)
  ...)
;;; solucion
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; sumas-de-las-puntas: lo mismo, con la precondición de que el largo de l es
; par.
; firma: (lista-de numero) -> (lista-de numero)
(define (sumas-de-las-puntas l)
  (if (null? l)
      '()
      (cons (+ (car l) (ultimo l))
            (sumas-de-las-puntas (sin-ultimo (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero) o #f
(define (sumas-desde-las-puntas l)
  (if (even? (length l))
      (sumas-de-las-puntas l)
      #f))
;;; alternativa sin-length
; Sin contar antes: la recursión descubre que sobra uno cuando queda una
; lista de un elemento, y el #f sube sin cambios.
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero) o #f
(define (sumas-desde-las-puntas l)
  (cond ((null? l) '())
        ((null? (cdr l)) #f)
        (else (let ((resto (sumas-desde-las-puntas (sin-ultimo (cdr l)))))
                (if resto
                    (cons (+ (car l) (ultimo l)) resto)
                    #f)))))
;;; pruebas
(probar "seis números" (sumas-desde-las-puntas '(1 5 2 8 3 4)) '(5 8 10))
(probar "dos números" (sumas-desde-las-puntas '(7 3)) '(10))
(probar "la vacía" (sumas-desde-las-puntas '()) '())
(probar "cantidad impar" (sumas-desde-las-puntas '(1 2 3)) #f)
(probar "un solo número" (sumas-desde-las-puntas '(4)) #f)
(probar "todas iguales" (sumas-desde-las-puntas '(1 2 3 4 5 6 7 8)) '(9 9 9 9))
(probar "con negativos" (sumas-desde-las-puntas '(-2 0 5 2)) '(0 5))
