; fuentes: TYS-6.1-ej2, TYS-6.1-ej1, TSPL-3.2-ej2, TSPL-3.2-ej3, TSPL-3.5-ej3, PRE-3.2b
; letrec: los nombres se ven entre sí y a sí mismos.
(define (paridades n)
  (letrec ((par? (lambda (k) (if (= k 0) #t (impar? (- k 1)))))
           (impar? (lambda (k) (if (= k 0) #f (par? (- k 1))))))
    (list (par? n) (impar? n))))
(paridades 10)                                ; ⇒ (#t #f)
(paridades 7)                                 ; ⇒ (#f #t)

; Una suma recursiva, local al procedimiento.
(define (suma-hasta-local n)
  (letrec ((suma (lambda (k)
                   (if (= k 0)
                       0
                       (+ k (suma (- k 1)))))))
    (suma n)))
(suma-hasta-local 10)                         ; ⇒ 55

; letrec también liga valores que no son procedimientos, si no se usan
; entre sí al ligarlos.
(letrec ((a 5) (b 6)) (* a b))                ; ⇒ 30

; Un cuerpo con define internos es un letrec.
(define (suma-hasta-interna n)
  (define (suma k)
    (if (= k 0)
        0
        (+ k (suma (- k 1)))))
  (suma n))
(suma-hasta-interna 10)                       ; ⇒ 55
