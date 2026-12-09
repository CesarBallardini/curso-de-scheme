; fuentes: CA-9.6
;;; propuesto
; Una secuencia es un par: su largo, y la función que da el elemento de
; cada posición, de 0 a largo - 1. Nada se calcula hasta que se pide.
; firma: natural (natural -> a) -> (secuencia-de a)
(define (secuencia largo elemento-en)
  (cons largo elemento-en))

; firma: (secuencia-de a) -> natural
(define (largo-secuencia s)
  (car s))

; firma: (secuencia-de a) natural -> a
(define (elemento-secuencia s i)
  ((cdr s) i))

; Los elementos, en una lista: aquí sí se calculan todos.
; firma: (secuencia-de a) -> (lista-de a)
(define (secuencia-como-lista s)
  (let recorrido ((i (- (largo-secuencia s) 1))
                  (hechos '()))
    (if (< i 0)
        hechos
        (recorrido (- i 1) (cons (elemento-secuencia s i) hechos)))))

; mapa-secuencia: la secuencia de los (f x), para cada x de s. Sin
; aplicar f al construirla: cada elemento se calcula cuando se lo pide.
; firma: (a -> b) (secuencia-de a) -> (secuencia-de b)
(define (mapa-secuencia f s)
  ...)
;;; solucion
(define (secuencia largo elemento-en)
  (cons largo elemento-en))

(define (largo-secuencia s)
  (car s))

(define (elemento-secuencia s i)
  ((cdr s) i))

(define (secuencia-como-lista s)
  (let recorrido ((i (- (largo-secuencia s) 1))
                  (hechos '()))
    (if (< i 0)
        hechos
        (recorrido (- i 1) (cons (elemento-secuencia s i) hechos)))))

(define (mapa-secuencia f s)
  (secuencia (largo-secuencia s)
             (lambda (i) (f (elemento-secuencia s i)))))
;;; alternativa con-componer
(define (secuencia largo elemento-en)
  (cons largo elemento-en))

(define (largo-secuencia s)
  (car s))

(define (elemento-secuencia s i)
  ((cdr s) i))

(define (secuencia-como-lista s)
  (let recorrido ((i (- (largo-secuencia s) 1))
                  (hechos '()))
    (if (< i 0)
        hechos
        (recorrido (- i 1) (cons (elemento-secuencia s i) hechos)))))

; componer, de la sección 5.5.
(define (componer f g)
  (lambda (x) (f (g x))))

(define (mapa-secuencia f s)
  (secuencia (largo-secuencia s)
             (componer f (lambda (i) (elemento-secuencia s i)))))
;;; pruebas
(probar "los cuadrados de 1 a 4"
        (secuencia-como-lista (mapa-secuencia (lambda (x) (* x x))
                                              (secuencia 4 (lambda (i) (+ i 1)))))
        '(1 4 9 16))
(probar "el largo no cambia"
        (largo-secuencia (mapa-secuencia (lambda (x) (* x x)) (secuencia 7 (lambda (i) i))))
        7)
(probar "la secuencia vacía"
        (secuencia-como-lista (mapa-secuencia (lambda (x) (/ 1 0)) (secuencia 0 (lambda (i) i))))
        '())
(probar "no aplica f a los elementos que no se piden"
        (elemento-secuencia (mapa-secuencia (lambda (x) (/ 12 x)) (secuencia 4 (lambda (i) i))) 3)
        4)
(probar "el largo, sin aplicar f a nadie"
        (largo-secuencia (mapa-secuencia (lambda (x) (/ 12 x)) (secuencia 4 (lambda (i) i))))
        4)
(probar-error "el elemento que falla, cuando se lo pide"
              (elemento-secuencia (mapa-secuencia (lambda (x) (/ 12 x)) (secuencia 4 (lambda (i) i))) 0))
(probar "dos mapas seguidos"
        (secuencia-como-lista
         (mapa-secuencia (lambda (x) (+ x 1))
                         (mapa-secuencia (lambda (x) (* 10 x)) (secuencia 3 (lambda (i) i)))))
        '(1 11 21))
(probar "una secuencia de símbolos"
        (elemento-secuencia (mapa-secuencia (lambda (x) (list x x)) (secuencia 2 (lambda (i) (if (= i 0) 'si 'no)))) 1)
        '(no no))
;;; contexto
(define (secuencia largo elemento-en)
  (cons largo elemento-en))
(define (largo-secuencia s)
  (car s))
(define (elemento-secuencia s i)
  ((cdr s) i))
(define (secuencia-como-lista s)
  (let recorrido ((i (- (largo-secuencia s) 1))
                  (hechos '()))
    (if (< i 0)
        hechos
        (recorrido (- i 1) (cons (elemento-secuencia s i) hechos)))))
(define cocientes
  (secuencia 4 (lambda (i) (/ 12 i))))
;;; predecir
(largo-secuencia cocientes)             ; ⇒ 4
; El largo está guardado en el car: no hace falta calcular ningún elemento.
(elemento-secuencia cocientes 3)        ; ⇒ 4
; Se aplica la función a 3, y nada más: 12 / 3.
(elemento-secuencia cocientes 2)        ; ⇒ 6
; 12 / 2.
(elemento-secuencia cocientes 0)        ; ⇒ error
; El elemento de la posición 0 es 12 / 0: el error aparece cuando se lo pide.
(secuencia-como-lista cocientes)        ; ⇒ error
; secuencia-como-lista pide todos los elementos, también el de la posición 0.
