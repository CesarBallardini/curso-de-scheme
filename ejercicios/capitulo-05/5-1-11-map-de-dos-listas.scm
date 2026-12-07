; fuentes: CA-7.47, FT98-PS2-C7, CS017-F17-HW6-3, DP-2.2-3, CA-7.9
;;; propuesto
; A. mapeo-2: la lista de los valores de f, un procedimiento de dos
;    argumentos, en los elementos de la misma posición de l1 y l2, que
;    tienen el mismo largo. Sin usar map.
; B. maximos: el mayor de cada posición de dos listas de números del
;    mismo largo, con mapeo-2.
; C. elegidos: de cada lista de listas, el elemento de la posición que
;    dice la lista posiciones (contando desde 0, como list-ref), con
;    mapeo-2.
; D. cumplen-uno-a-uno?: si cada elemento de a cumple, con el de la misma
;    posición de b, el predicado p de dos argumentos. Si los largos
;    difieren, #f. Con ella, menores-uno-a-uno? del ejercicio 3-6-22 en
;    una línea.
; (mapeo-2 + '(1 2 3) '(10 20 30)) ; ⇒ (11 22 33)
; (cumplen-uno-a-uno? < '(1 2 3) '(2 3 4)) ; ⇒ #t

; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (mapeo-2 f l1 l2)
  ...)

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (maximos l1 l2)
  ...)

; firma: (lista-de (lista-de a)) (lista-de natural) -> (lista-de a)
(define (elegidos listas posiciones)
  ...)

; firma: (a b -> booleano) (lista-de a) (lista-de b) -> booleano
(define (cumplen-uno-a-uno? p a b)
  ...)

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (menores-uno-a-uno? a b)
  ...)
;;; solucion
; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (mapeo-2 f l1 l2)
  (if (null? l1)
      '()
      (cons (f (car l1) (car l2))
            (mapeo-2 f (cdr l1) (cdr l2)))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (maximos l1 l2)
  (mapeo-2 max l1 l2))

; firma: (lista-de (lista-de a)) (lista-de natural) -> (lista-de a)
(define (elegidos listas posiciones)
  (mapeo-2 list-ref listas posiciones))

; firma: (a b -> booleano) (lista-de a) (lista-de b) -> booleano
(define (cumplen-uno-a-uno? p a b)
  (cond ((and (null? a) (null? b)) #t)
        ((or (null? a) (null? b)) #f)
        (else (and (p (car a) (car b))
                   (cumplen-uno-a-uno? p (cdr a) (cdr b))))))

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (menores-uno-a-uno? a b)
  (cumplen-uno-a-uno? < a b))
;;; alternativa con-lambda
; mapeo-2 con cond; maximos y elegidos con una lambda en lugar del nombre
; de la primitiva; cumplen-uno-a-uno? con mapeo-2: mismos largos, y
; ningún #f entre los resultados de p.
; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (mapeo-2 f l1 l2)
  (cond ((null? l1) '())
        (else (cons (f (car l1) (car l2))
                    (mapeo-2 f (cdr l1) (cdr l2))))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (maximos l1 l2)
  (mapeo-2 (lambda (x y) (if (> x y) x y)) l1 l2))

; firma: (lista-de (lista-de a)) (lista-de natural) -> (lista-de a)
(define (elegidos listas posiciones)
  (mapeo-2 (lambda (l k) (list-ref l k)) listas posiciones))

; firma: (a b -> booleano) (lista-de a) (lista-de b) -> booleano
(define (cumplen-uno-a-uno? p a b)
  (and (= (length a) (length b))
       (not (memq #f (mapeo-2 p a b)))))

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (menores-uno-a-uno? a b)
  (cumplen-uno-a-uno? < a b))
;;; pruebas
(probar "A: sumas" (mapeo-2 + '(1 2 3) '(10 20 30)) '(11 22 33))
(probar "A: la vacía" (mapeo-2 + '() '()) '())
(probar "A: pares con cons" (mapeo-2 cons '(a b) '(1 2)) '((a . 1) (b . 2)))
(probar "A: el orden de los argumentos" (mapeo-2 - '(10 10) '(1 4)) '(9 6))
(probar "A: una lambda" (mapeo-2 (lambda (x y) (list y x)) '(a b) '(c d)) '((c a) (d b)))
(probar "A: lo mismo que map" (mapeo-2 * '(2 3 4) '(5 6 7)) (map * '(2 3 4) '(5 6 7)))
(probar "B: el mayor de cada posición" (maximos '(3 8 1 5) '(4 2 1 9)) '(4 8 1 9))
(probar "B: la vacía" (maximos '() '()) '())
(probar "B: negativos y racionales" (maximos '(-3 1/2) '(-7 2/3)) '(-3 2/3))
(probar "C: posiciones distintas" (elegidos '((a b c) (d e) (f)) '(2 0 0)) '(c d f))
(probar "C: todos los primeros" (elegidos '((1 2) (3 4) (5 6)) '(0 0 0)) '(1 3 5))
(probar "C: la vacía" (elegidos '() '()) '())
(probar-error "C: una posición fuera de la lista" (elegidos '((a b)) '(5)))
(probar "D: menores, sí" (cumplen-uno-a-uno? < '(1 2 3) '(2 3 4)) #t)
(probar "D: menores, no" (cumplen-uno-a-uno? < '(1 5 3) '(2 3 4)) #f)
(probar "D: largos distintos" (cumplen-uno-a-uno? < '(1 2) '(5 6 7)) #f)
(probar "D: largos distintos, al revés" (cumplen-uno-a-uno? < '(1 2 3) '(5 6)) #f)
(probar "D: dos vacías" (cumplen-uno-a-uno? < '() '()) #t)
(probar "D: con =" (cumplen-uno-a-uno? = '(1 2) '(1 2)) #t)
(probar "D: cadenas" (cumplen-uno-a-uno? string=? '("sol" "mar") '("sol" "rio")) #f)
(probar "D: una lambda" (cumplen-uno-a-uno? (lambda (x y) (= y (* 2 x))) '(1 4 0) '(2 8 0)) #t)
(probar "D: menores-uno-a-uno?, sí" (menores-uno-a-uno? '(0 -1) '(1 0)) #t)
(probar "D: menores-uno-a-uno?, iguales no" (menores-uno-a-uno? '(1 2) '(1 3)) #f)
(probar "D: menores-uno-a-uno?, largos distintos" (menores-uno-a-uno? '(1) '()) #f)
