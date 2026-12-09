; fuentes: ML-7.15
;;; propuesto
; A. separados: el reconocedor de una o más secuencias de e separadas
;    por secuencias de d (MacLennan lo escribe D || E). Por ejemplo,
;    (separados numeral coma) reconoce 12,7,300.
; B. lista-de-numerales: numerales separados por comas, sobre listas de
;    caracteres sin espacios.
; C. lista-entre-corchetes: un corchete [, después una lista de numerales
;    o nada, y un corchete ]: reconoce [] y [4,15].
; ((separados (terminal 'x) (terminal 'y)) '(x y x z)) ; ⇒ ((y x z) (z)), en algún orden
; (reconocida? lista-de-numerales (string->list "12,7,300")) ; ⇒ #t

; Los reconocedores y combinadores del ejercicio 5-9-30. En las firmas,
; reconocedor abrevia ((lista-de a) -> (lista-de (lista-de a))).
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; La vacía siempre se reconoce, sin consumir: el único resto es la
; entrada entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; Un solo resto, el cdr, si la entrada empieza con s; ninguno si no.
; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; Cada resto de r1 es un lugar donde puede empezar r2: los cortes de la
; entrada que sirven, sin probarlos todos.
; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; La ecuación: clausura de r es la vacía, o r seguido de clausura de r.
; La lambda demora (clausura r) hasta que hay una entrada: sin ella, la
; definición se llamaría a sí misma para siempre.
; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    ((alternativa palabra-vacia (secuencia r (clausura r))) entrada)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (secuencia r (clausura r)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; Del ejercicio 5-9-30.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral (clausura-positiva digito))

; firma: reconocedor reconocedor -> reconocedor
(define (separados e d)
  ...)

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-de-numerales
  ...)

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-entre-corchetes
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; La vacía siempre se reconoce, sin consumir: el único resto es la
; entrada entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; Un solo resto, el cdr, si la entrada empieza con s; ninguno si no.
; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; Cada resto de r1 es un lugar donde puede empezar r2: los cortes de la
; entrada que sirven, sin probarlos todos.
; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; La ecuación: clausura de r es la vacía, o r seguido de clausura de r.
; La lambda demora (clausura r) hasta que hay una entrada: sin ella, la
; definición se llamaría a sí misma para siempre.
; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    ((alternativa palabra-vacia (secuencia r (clausura r))) entrada)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (secuencia r (clausura r)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; Del ejercicio 5-9-30.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral (clausura-positiva digito))

; Una e, y después cero o más veces «d seguido de e».
; firma: reconocedor reconocedor -> reconocedor
(define (separados e d)
  (secuencia e (clausura (secuencia d e))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-de-numerales
  (separados numeral (terminal #\,)))

; «Una lista de numerales o nada» es una alternativa con palabra-vacia.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-entre-corchetes
  (secuencia (terminal #\[)
             (secuencia (alternativa palabra-vacia lista-de-numerales)
                        (terminal #\]))))
;;; alternativa recursiva
; Por recursión: una e sola, o una e, una d y otra vez separados. La
; lambda demora la llamada hasta que hay una entrada, como en clausura.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; La vacía siempre se reconoce, sin consumir: el único resto es la
; entrada entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; Un solo resto, el cdr, si la entrada empieza con s; ninguno si no.
; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; Cada resto de r1 es un lugar donde puede empezar r2: los cortes de la
; entrada que sirven, sin probarlos todos.
; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; La ecuación: clausura de r es la vacía, o r seguido de clausura de r.
; La lambda demora (clausura r) hasta que hay una entrada: sin ella, la
; definición se llamaría a sí misma para siempre.
; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    ((alternativa palabra-vacia (secuencia r (clausura r))) entrada)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (secuencia r (clausura r)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; Del ejercicio 5-9-30.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral (clausura-positiva digito))

; firma: reconocedor reconocedor -> reconocedor
(define (separados e d)
  (lambda (entrada)
    ((alternativa e (secuencia e (secuencia d (separados e d)))) entrada)))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-de-numerales
  (separados numeral (terminal #\,)))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-entre-corchetes
  (secuencia (terminal #\[)
             (secuencia (alternativa palabra-vacia lista-de-numerales)
                        (terminal #\]))))
;;; alternativa separador-al-final
; El mismo lenguaje agrupado al revés: cero o más veces «e seguido de d»,
; y una e al final. e (d e)* y (e d)* e reconocen las mismas secuencias.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; La vacía siempre se reconoce, sin consumir: el único resto es la
; entrada entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; Un solo resto, el cdr, si la entrada empieza con s; ninguno si no.
; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; Cada resto de r1 es un lugar donde puede empezar r2: los cortes de la
; entrada que sirven, sin probarlos todos.
; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; La ecuación: clausura de r es la vacía, o r seguido de clausura de r.
; La lambda demora (clausura r) hasta que hay una entrada: sin ella, la
; definición se llamaría a sí misma para siempre.
; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    ((alternativa palabra-vacia (secuencia r (clausura r))) entrada)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (secuencia r (clausura r)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; Del ejercicio 5-9-30.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral (clausura-positiva digito))

; firma: reconocedor reconocedor -> reconocedor
(define (separados e d)
  (secuencia (clausura (secuencia e d)) e))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-de-numerales
  (separados numeral (terminal #\,)))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define lista-entre-corchetes
  (secuencia (terminal #\[)
             (secuencia (alternativa palabra-vacia lista-de-numerales)
                        (terminal #\]))))
;;; pruebas
(probar "separados: tres e"
        (reconocida? (separados (terminal 'x) (terminal 'y)) '(x y x y x))
        #t)
(probar "separados: una sola e" (reconocida? (separados (terminal 'x) (terminal 'y)) '(x)) #t)
(probar "separados: termina en d"
        (reconocida? (separados (terminal 'x) (terminal 'y)) '(x y))
        #f)
(probar "separados: dos e seguidas"
        (reconocida? (separados (terminal 'x) (terminal 'y)) '(x x))
        #f)
(probar "separados: nada" ((separados (terminal 'x) (terminal 'y)) '()) '())
(probar "separados: los restos, en cualquier orden"
        (sort ((separados (terminal 'x) (terminal 'y)) '(x y x z))
              (lambda (a b) (> (length a) (length b))))
        '((y x z) (z)))
(probar "separados con un separador de dos símbolos"
        (reconocida? (separados (terminal 'x) (secuencia (terminal 'y) (terminal 'y)))
                     '(x y y x))
        #t)
(probar "numerales: tres" (reconocida? lista-de-numerales (string->list "12,7,300")) #t)
(probar "numerales: uno" (reconocida? lista-de-numerales (string->list "5")) #t)
(probar "numerales: dos comas seguidas" (reconocida? lista-de-numerales (string->list "1,,2")) #f)
(probar "numerales: empieza con coma" (reconocida? lista-de-numerales (string->list ",1")) #f)
(probar "numerales: termina con coma" (reconocida? lista-de-numerales (string->list "1,")) #f)
(probar "numerales: vacía" (reconocida? lista-de-numerales '()) #f)
(probar "corchetes vacíos" (reconocida? lista-entre-corchetes (string->list "[]")) #t)
(probar "corchetes con dos" (reconocida? lista-entre-corchetes (string->list "[4,15]")) #t)
(probar "corchetes con una coma sola" (reconocida? lista-entre-corchetes (string->list "[,]")) #f)
(probar "corchete sin cerrar" (reconocida? lista-entre-corchetes (string->list "[1")) #f)
(probar "sin corchetes" (reconocida? lista-entre-corchetes (string->list "1,2")) #f)
(probar "corchetes anidados" (reconocida? lista-entre-corchetes (string->list "[[1]]")) #f)
