; fuentes: —
; El orden normal, imitado en Scheme: el argumento que podría no
; terminar se pasa demorado en una lambda sin parámetros, y se llama
; recién donde se usa. Así corren Ω, Y y Θ, que en orden aplicativo no
; terminan.

; firma: a -> (b -> a)
(define k
  (lambda (x) (lambda (y) x)))

; Ω demorado: (lambda () Ω) ya es un valor. K no usa su segundo
; argumento, así que nunca lo llama.
((k 'a) (lambda () ((lambda (x) (x x)) (lambda (x) (x x)))))   ; ⇒ a

; Y, con el argumento de f demorado: f recibe (lambda () (x x)) en lugar
; de (x x).
; firma: ((-> (a -> b)) -> (a -> b)) -> (a -> b)
(define y-demorado
  (lambda (f)
    ((lambda (x) (f (lambda () (x x))))
     (lambda (x) (f (lambda () (x x)))))))

; La fábrica recibe el largo demorado, y lo llama, (largo), donde lo usa.
; firma: (-> ((lista-de a) -> natural)) -> ((lista-de a) -> natural)
(define fabrica-de-largo-demorada
  (lambda (largo)
    (lambda (l)
      (if (null? l)
          0
          (+ 1 ((largo) (cdr l)))))))

((y-demorado fabrica-de-largo-demorada) '(a b c))   ; ⇒ 3

; Θ = (A A), con A = λx.λy.(y ((x x) y)), y el argumento de y demorado.
; firma: ((-> (a -> b)) -> (a -> b)) -> (a -> b)
(define theta-demorado
  ((lambda (x) (lambda (y) (y (lambda () ((x x) y)))))
   (lambda (x) (lambda (y) (y (lambda () ((x x) y)))))))

((theta-demorado fabrica-de-largo-demorada) '(a b c d))   ; ⇒ 4

; El factorial, con la misma fábrica de siempre y (fact) donde se usa.
((y-demorado
  (lambda (fact)
    (lambda (n)
      (if (= n 0)
          1
          (* n ((fact) (- n 1)))))))
 6)                                                  ; ⇒ 720

; Z es Y con la autoaplicación demorada de otra manera: con una lambda
; de un parámetro (expansión η), que se desenvuelve sola al aplicarla.
; Por eso la fábrica de Z no cambia: no hay que escribir (largo).
; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (x) (f (lambda (v) ((x x) v))))
     (lambda (x) (f (lambda (v) ((x x) v)))))))

((z (lambda (largo)
      (lambda (l)
        (if (null? l) 0 (+ 1 (largo (cdr l)))))))
 '(a b))                                             ; ⇒ 2

; Con delay y force (sección 6.2), la misma demora: además, la promesa
; recuerda el largo armado, y (x x) se calcula una sola vez por promesa.
; firma: ((promesa-de (a -> b)) -> (a -> b)) -> (a -> b)
(define y-con-promesas
  (lambda (f)
    ((lambda (x) (f (delay (x x))))
     (lambda (x) (f (delay (x x)))))))

((y-con-promesas
  (lambda (largo)
    (lambda (l)
      (if (null? l) 0 (+ 1 ((force largo) (cdr l)))))))
 '(a b c d e))                                       ; ⇒ 5
