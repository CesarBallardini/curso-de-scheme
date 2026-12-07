; fuentes: DP-2.2-1
;;; propuesto
; predecesores: cada número de l menos uno, en el mismo orden.
; A. predecesores, con recursión, como sucesores en la sección 3.5.
; B. predecesores-con-mapeo, la misma función sin recursión: con mapeo,
;    que ya está escrita.
; (predecesores '(10 1 0)) ; ⇒ (9 0 -1)

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (predecesores l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (predecesores-con-mapeo l)
  ...)
;;; solucion
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (predecesores l)
  (if (null? l)
      '()
      (cons (- (car l) 1)
            (predecesores (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (predecesores-con-mapeo l)
  (mapeo (lambda (n) (- n 1)) l))
;;; alternativa con-predecesor
; La cuenta de un elemento con nombre: predecesor, como en el ejemplo
; 2-6-producto-por-sumas. Con un nombre, también sirve el map de R5RS.
; firma: numero -> numero
(define (predecesor n)
  (- n 1))

; firma: (lista-de numero) -> (lista-de numero)
(define (predecesores l)
  (if (null? l)
      '()
      (cons (predecesor (car l))
            (predecesores (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (predecesores-con-mapeo l)
  (map predecesor l))
;;; pruebas
(probar "A: tres números" (predecesores '(10 1 0)) '(9 0 -1))
(probar "A: la vacía" (predecesores '()) '())
(probar "A: racionales" (predecesores '(1/2 -3)) '(-1/2 -4))
(probar "A: el orden se conserva" (predecesores '(5 9 2)) '(4 8 1))
(probar "B: tres números" (predecesores-con-mapeo '(10 1 0)) '(9 0 -1))
(probar "B: la vacía" (predecesores-con-mapeo '()) '())
(probar "B: racionales" (predecesores-con-mapeo '(3/2 100)) '(1/2 99))
(probar "B: las dos dan lo mismo" (predecesores-con-mapeo '(7 -7 0 12))
        (predecesores '(7 -7 0 12)))
