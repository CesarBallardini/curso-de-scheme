; fuentes: ML-7-ej11, TSPL-2.9-ej7, CBN-1-compartir, MIC-ej-evaluacion-perezosa
; La sucesión de Fibonacci como lista infinita, definida a partir de sí
; misma: 0, 1, y después la suma, elemento a elemento, de la sucesión y
; de su resto. Dos veces: con procedimientos sin argumentos y con promesas.

; Con procedimientos sin argumentos: el cdr es (lambda () resto), y para
; llegar al resto se lo llama. Cada llamada vuelve a calcular.
(define (sumar-sin-memoria a b)
  (cons (+ (car a) (car b))
        (lambda () (sumar-sin-memoria ((cdr a)) ((cdr b))))))

(define fibonacci-sin-memoria
  (cons 0 (lambda ()
            (cons 1 (lambda ()
                      (sumar-sin-memoria fibonacci-sin-memoria
                                         ((cdr fibonacci-sin-memoria))))))))

; El elemento n, contando desde 0.
(define (elemento-sin-memoria s n)
  (if (= n 0)
      (car s)
      (elemento-sin-memoria ((cdr s)) (- n 1))))

(elemento-sin-memoria fibonacci-sin-memoria 6)    ; ⇒ 8
(elemento-sin-memoria fibonacci-sin-memoria 10)   ; ⇒ 55

; Con promesas: el mismo programa, con delay en lugar de lambda y force
; en lugar de la llamada. Cada promesa se calcula una sola vez.
(define (cola s)
  (force (cdr s)))

(define (sumar-flujos a b)
  (cons (+ (car a) (car b))
        (delay (sumar-flujos (cola a) (cola b)))))

(define fibonacci
  (cons 0 (delay (cons 1 (delay (sumar-flujos fibonacci (cola fibonacci)))))))

(define (elemento s n)
  (if (= n 0)
      (car s)
      (elemento (cola s) (- n 1))))

(elemento fibonacci 6)                            ; ⇒ 8
(elemento fibonacci 10)                           ; ⇒ 55
; El mismo valor, pero sin repetir cuentas: el elemento 100 sale enseguida.
(elemento fibonacci 100)                          ; ⇒ 354224848179261915075

; Una promesa compartida: la suma se escribe una vez y se usa dos veces.
; Con la promesa, se calcula una sola vez; con la lambda, una por llamada.
(define (cuadrado-por-necesidad p)
  (* (force p) (force p)))
(define (cuadrado-por-nombre x)
  (* (x) (x)))
(cuadrado-por-necesidad (delay (+ 2 3)))          ; ⇒ 25
(cuadrado-por-nombre (lambda () (+ 2 3)))         ; ⇒ 25
