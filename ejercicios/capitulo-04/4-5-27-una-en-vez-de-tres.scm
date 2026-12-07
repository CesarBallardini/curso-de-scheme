; fuentes: HtDP2e-ej-317, HtDP2e-ej-320, HtDP2e-ej-328
;;; propuesto
; Tres definiciones de datos que se nombran entre sí:
;   una S-expresión es un átomo o una lista de S-expresiones;
;   una lista de S-expresiones es '() o un par cuyo car es una
;   S-expresión y cuyo cdr es una lista de S-expresiones;
;   un átomo es un número, una cadena, un símbolo u otro dato que no es
;   un par.
; Y tres funciones, una por definición, que cuentan cuántas veces
; aparece el símbolo x.

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: s-expresion simbolo -> natural
(define (apariciones-sexp s x)
  (cond ((atomo? s) (apariciones-atomo s x))
        (else (apariciones-sl s x))))

; firma: (lista-de s-expresion) simbolo -> natural
(define (apariciones-sl l x)
  (cond ((null? l) 0)
        (else (+ (apariciones-sexp (car l) x)
                 (apariciones-sl (cdr l) x)))))

; firma: atomo simbolo -> natural
(define (apariciones-atomo a x)
  (cond ((number? a) 0)
        ((string? a) 0)
        ((symbol? a) (if (eq? a x) 1 0))
        (else 0)))

; A. Las tres funciones, reunidas en una con define internos. x no
; cambia en todo el recorrido: las funciones internas no lo reciben.
; (apariciones-profundas 'mate '((mate cocido) (te (mate)) mate)) ; ⇒ 3
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (define (de-sexp s)
    ...)
  (define (de-lista sl)
    ...)
  (define (de-atomo a)
    ...)
  (de-lista l))
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tres funciones, adentro de la que las usa. x es el de afuera.
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (define (de-sexp s)
    (cond ((atomo? s) (de-atomo s))
          (else (de-lista s))))
  (define (de-lista sl)
    (cond ((null? sl) 0)
          (else (+ (de-sexp (car sl))
                   (de-lista (cdr sl))))))
  (define (de-atomo a)
    (cond ((number? a) 0)
          ((string? a) 0)
          ((symbol? a) (if (eq? a x) 1 0))
          (else 0)))
  (de-lista l))
;;; alternativa tres-funciones
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: s-expresion simbolo -> natural
(define (apariciones-sexp s x)
  (cond ((atomo? s) (apariciones-atomo s x))
        (else (apariciones-sl s x))))

; firma: (lista-de s-expresion) simbolo -> natural
(define (apariciones-sl l x)
  (cond ((null? l) 0)
        (else (+ (apariciones-sexp (car l) x)
                 (apariciones-sl (cdr l) x)))))

; firma: atomo simbolo -> natural
(define (apariciones-atomo a x)
  (cond ((number? a) 0)
        ((string? a) 0)
        ((symbol? a) (if (eq? a x) 1 0))
        (else 0)))

; El punto de partida, con el nombre y el orden de los argumentos del
; ejemplo 4-5-s-expresiones.
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (apariciones-sl l x))
;;; alternativa paso-1-atomo-en-una-linea
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; equal? compara datos de cualquier clase: un número o una cadena nunca
; son iguales al símbolo x, y de-atomo queda en una línea.
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (define (de-sexp s)
    (cond ((atomo? s) (de-atomo s))
          (else (de-lista s))))
  (define (de-lista sl)
    (cond ((null? sl) 0)
          (else (+ (de-sexp (car sl))
                   (de-lista (cdr sl))))))
  (define (de-atomo a)
    (if (equal? a x) 1 0))
  (de-lista l))
;;; alternativa paso-2-sin-de-atomo
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; de-atomo no es recursiva: su cuerpo va en el lugar de la llamada, con
; s en lugar de a.
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (define (de-sexp s)
    (cond ((atomo? s) (if (equal? s x) 1 0))
          (else (de-lista s))))
  (define (de-lista sl)
    (cond ((null? sl) 0)
          (else (+ (de-sexp (car sl))
                   (de-lista (cdr sl))))))
  (de-lista l))
;;; alternativa paso-3-sin-de-sexp
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; de-sexp tampoco es recursiva por sí misma: su cuerpo va en el lugar de
; la llamada, con (car sl) en lugar de s.
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (define (de-lista sl)
    (cond ((null? sl) 0)
          (else (+ (cond ((atomo? (car sl))
                          (if (equal? (car sl) x) 1 0))
                         (else (de-lista (car sl))))
                   (de-lista (cdr sl))))))
  (de-lista l))
;;; alternativa paso-4-tres-preguntas
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; La pregunta de adentro sube al cond de afuera, y la suma entra en cada
; respuesta: quedan las tres preguntas de la sección, con la del átomo
; partida en dos.
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (define (de-lista sl)
    (cond ((null? sl) 0)
          ((atomo? (car sl))
           (cond ((equal? x (car sl)) (+ 1 (de-lista (cdr sl))))
                 (else (de-lista (cdr sl)))))
          (else (+ (de-lista (car sl))
                   (de-lista (cdr sl))))))
  (de-lista l))
;;; alternativa paso-5-como-el-ejemplo
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; de-lista recibe lo mismo que apariciones-profundas, salvo x: la función
; de afuera puede llamarse a sí misma, pasando x, y la interna sobra. Es
; apariciones-profundas del ejemplo 4-5-s-expresiones.
; firma: simbolo (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (cond ((null? l) 0)
        ((atomo? (car l))
         (cond ((equal? x (car l)) (+ 1 (apariciones-profundas x (cdr l))))
               (else (apariciones-profundas x (cdr l)))))
        (else (+ (apariciones-profundas x (car l))
                 (apariciones-profundas x (cdr l))))))
;;; alternativa dos-preguntas
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Una sola definición de datos: una S-expresión es un átomo o una lista
; de S-expresiones. El car de una lista es una S-expresión, y su cdr,
; una lista de S-expresiones, también lo es; la lista vacía es un átomo,
; que nunca es igual a x. Dos preguntas alcanzan.
; firma: simbolo s-expresion -> natural
(define (apariciones-profundas x s)
  (cond ((atomo? s) (if (equal? s x) 1 0))
        (else (+ (apariciones-profundas x (car s))
                 (apariciones-profundas x (cdr s))))))
;;; pruebas
(probar "el pedido de la sección"
        (apariciones-profundas 'mate '((mate cocido) (te (mate)) mate))
        3)
(probar "la lista vacía" (apariciones-profundas 'mate '()) 0)
(probar "una lista plana" (apariciones-profundas 'a '(a b a c a)) 3)
(probar "números y cadenas no son el símbolo"
        (apariciones-profundas 'mate '(1 "mate" mate (2 (mate "x"))))
        2)
(probar "en lo más hondo" (apariciones-profundas 'sol '(((((sol)))))) 1)
(probar "no está" (apariciones-profundas 'luna '((a b) c (d (e f)))) 0)
(probar "listas vacías adentro" (apariciones-profundas 'a '(a () (a ()))) 2)
(probar "una sola vez, tres niveles adentro"
        (apariciones-profundas 'e '((a b) c (d (e f))))
        1)
(probar "todas las hojas son x"
        (apariciones-profundas 'x '((x x) x ((x) x)))
        5)
