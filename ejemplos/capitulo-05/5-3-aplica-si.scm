; fuentes: FRSF-fos-aplicaSi, DP-ej-operacion-entre-coordenadas, DP-ej-factorial-con-hasta
; aplicada-si: dada una condición p y una operación f, la función que
; recorre una lista y aplica f a los elementos que cumplen p. Los que no
; la cumplen quedan como estaban.
; La recursión va en una función interna, aplicada, que ve a p y a f.
; aplicada-si no recorre nada: devuelve aplicada.
; firma: (a -> booleano) (a -> a) -> ((lista-de a) -> (lista-de a))
(define (aplicada-si p f)
  (define (aplicada l)
    (cond ((null? l) '())
          ((p (car l)) (cons (f (car l)) (aplicada (cdr l))))
          (else (cons (car l) (aplicada (cdr l))))))
  aplicada)

; El valor absoluto de cada número: a los negativos se les cambia el
; signo, y los demás quedan.
((aplicada-si negative? -) '(3 -1 0 -7))       ; ⇒ (3 1 0 7)

; Un descuento del 10 % para los precios de más de 1000.
(define con-descuento
  (aplicada-si (lambda (p) (> p 1000)) (lambda (p) (* 9/10 p))))
(con-descuento '(500 2000 1200 1000))          ; ⇒ (500 1800 1080 1000)

; Los lunes pasan a ser feriado.
((aplicada-si (lambda (d) (eq? d 'lunes)) (lambda (d) 'feriado))
 '(lunes martes lunes jueves))                 ; ⇒ (feriado martes feriado jueves)

; Cada elemento se decide solo, sin mirar a los demás: es un map con
; una lambda que pregunta.
; firma: (a -> booleano) (a -> a) -> ((lista-de a) -> (lista-de a))
(define (aplicada-si p f)
  (lambda (l)
    (map (lambda (x) (if (p x) (f x) x)) l)))

((aplicada-si negative? -) '(3 -1 0 -7))       ; ⇒ (3 1 0 7)
((aplicada-si even? (lambda (n) (/ n 2))) '(6 7 8 9))
                                               ; ⇒ (3 7 4 9)
((aplicada-si odd? (lambda (n) (/ n 2))) '())  ; ⇒ ()
