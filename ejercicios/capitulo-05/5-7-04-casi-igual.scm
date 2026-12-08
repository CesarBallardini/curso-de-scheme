; fuentes: CA-5.15, C311-a2-3, C311-F15-a2-3
;;; propuesto
; A. casi-igual: recibe una función f, un argumento a y un valor v, y
;    devuelve la función que da lo mismo que f, salvo en a (comparado
;    con equal?), donde da v.
; B. predicado-ampliado: recibe un predicado p y un valor x, y devuelve
;    el predicado que acepta a x (comparado con equal?) y a todo lo que
;    acepta p.
; (define casi-doble (casi-igual (lambda (n) (* 2 n)) 5 0))
; (map casi-doble '(4 5 6))                        ; ⇒ (8 0 12)
; (map (predicado-ampliado even? 1) '(0 1 2 3))    ; ⇒ (#t #t #t #f)

; Las piezas de la sección, por si sirven.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: (a -> b) a b -> (a -> b)
(define (casi-igual f a v)
  ...)

; firma: (a -> booleano) a -> (a -> booleano)
(define (predicado-ampliado p x)
  ...)
;;; solucion
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; Si el argumento es a, la constante v; si no, f.
; firma: (a -> b) a b -> (a -> b)
(define (casi-igual f a v)
  (condicional (igual-a a) (constante v) f))

; Si es x, sí; si no, lo que diga p. Es agregado, del ejemplo
; 5-7-conjuntos-como-predicados.
; firma: (a -> booleano) a -> (a -> booleano)
(define (predicado-ampliado p x)
  (condicional (igual-a x) (constante #t) p))
;;; alternativa con-lambda
; La versión directa: una lambda con un if.
; firma: (a -> b) a b -> (a -> b)
(define (casi-igual f a v)
  (lambda (y)
    (if (equal? y a)
        v
        (f y))))

; firma: (a -> booleano) a -> (a -> booleano)
(define (predicado-ampliado p x)
  (lambda (y)
    (or (equal? y x) (p y))))
;;; alternativa una-de-otra
; El predicado ampliado es casi igual a p: en x da #t.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: (a -> b) a b -> (a -> b)
(define (casi-igual f a v)
  (condicional (igual-a a) (constante v) f))

; firma: (a -> booleano) a -> (a -> booleano)
(define (predicado-ampliado p x)
  (casi-igual p x #t))
;;; pruebas
(probar "casi-igual devuelve un procedimiento" (procedure? (casi-igual abs 7 2)) #t)
(probar "casi-igual: en a da v" ((casi-igual abs -7 2) -7) 2)
(probar "casi-igual: fuera de a da lo de f" ((casi-igual abs -7 2) -9) 9)
(probar "casi-igual con map"
        (map (casi-igual (lambda (n) (* 2 n)) 5 0) '(4 5 6))
        '(8 0 12))
(probar "casi-igual con símbolos"
        (map (casi-igual symbol->string 'sol "Sol") '(luna sol))
        '("luna" "Sol"))
(probar "casi-igual compara con equal?: una lista como argumento"
        (map (casi-igual length '(a b) 100) '((a b) (c d) ()))
        '(100 2 0))
(probar "casi-igual no aplica f en a"
        ((casi-igual car '() 'nada) '())
        'nada)
(probar "casi-igual: dos a la vez"
        (let ((f (casi-igual - 1 'uno)) (g (casi-igual - 2 'dos)))
          (list (f 1) (f 2) (g 1) (g 2)))
        '(uno -2 -1 dos))
(probar "casi-igual sobre otra casi-igual"
        (map (casi-igual (casi-igual abs 1 'a) 2 'b) '(1 2 -3))
        '(a b 3))
(probar "predicado-ampliado devuelve un procedimiento"
        (procedure? (predicado-ampliado even? 1))
        #t)
(probar "predicado-ampliado acepta a x"
        ((predicado-ampliado even? 1) 1)
        #t)
(probar "predicado-ampliado acepta lo de p"
        ((predicado-ampliado even? 1) 0)
        #t)
(probar "predicado-ampliado rechaza lo demás"
        ((predicado-ampliado even? 1) 3)
        #f)
(probar "predicado-ampliado con map"
        (map (predicado-ampliado even? 1) '(0 1 2 3 4 5))
        '(#t #t #t #f #t #f))
(probar "dos ampliaciones encadenadas"
        (map (predicado-ampliado (predicado-ampliado even? 1) 3) '(0 1 2 3 4 5))
        '(#t #t #t #t #t #f))
(probar "predicado-ampliado con símbolos"
        (map (predicado-ampliado (lambda (s) (eq? s 'sol)) 'luna) '(sol luna mar))
        '(#t #t #f))
(probar "predicado-ampliado: dos a la vez"
        (let ((p (predicado-ampliado negative? 0)) (q (predicado-ampliado negative? 5)))
          (list (p 0) (p 5) (q 0) (q 5)))
        '(#t #f #f #t))
