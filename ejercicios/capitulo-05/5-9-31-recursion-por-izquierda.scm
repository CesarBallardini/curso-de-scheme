; fuentes: ML-7.13, ML-7.14
;;; propuesto
; A. recursiva-por-izquierda: el reconocedor del lenguaje S que cumple
;    S = S sufijo | base, sin que se llame a sí mismo: una base seguida
;    de cero o más sufijos.
; B. recursiva-por-derecha: el de S = prefijo S | base: cero o más
;    prefijos seguidos de una base.
; C. Con ellas, sobre listas de caracteres sin espacios:
;    resta-encadenada: R = R - numeral | numeral, como 12-3-4;
;    potencia-encadenada: P = numeral ^ P | numeral, como 2^3^2.
; ((recursiva-por-izquierda (terminal 'a) (terminal 'b)) '(a b c)) ; ⇒ ((b c) (c)), en algún orden
; ((recursiva-por-derecha (terminal 'a) (terminal 'b)) '(a a b)) ; ⇒ (())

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
(define (recursiva-por-izquierda base sufijo)
  ...)

; firma: reconocedor reconocedor -> reconocedor
(define (recursiva-por-derecha prefijo base)
  ...)

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define resta-encadenada
  ...)

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define potencia-encadenada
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

; S = S sufijo | base: toda secuencia de S es una base y después
; sufijos, tantos como veces se usó la primera regla.
; firma: reconocedor reconocedor -> reconocedor
(define (recursiva-por-izquierda base sufijo)
  (secuencia base (clausura sufijo)))

; S = prefijo S | base: prefijos, tantos como veces se usó la primera
; regla, y una base al final.
; firma: reconocedor reconocedor -> reconocedor
(define (recursiva-por-derecha prefijo base)
  (secuencia (clausura prefijo) base))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define resta-encadenada
  (recursiva-por-izquierda numeral (secuencia (terminal #\-) numeral)))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define potencia-encadenada
  (recursiva-por-derecha (secuencia numeral (terminal #\^)) numeral))
;;; alternativa recursiones-que-terminan
; La recursión por derecha, escrita tal cual, termina: prefijo consume
; algo antes de la llamada. La recursión por izquierda se transforma en
; una por derecha: S = base S', con S' = sufijo S' | vacía.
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

; firma: reconocedor -> reconocedor
(define (cola-de-sufijos sufijo)
  (lambda (entrada)
    ((alternativa (secuencia sufijo (cola-de-sufijos sufijo)) palabra-vacia) entrada)))

; firma: reconocedor reconocedor -> reconocedor
(define (recursiva-por-izquierda base sufijo)
  (secuencia base (cola-de-sufijos sufijo)))

; firma: reconocedor reconocedor -> reconocedor
(define (recursiva-por-derecha prefijo base)
  (lambda (entrada)
    ((alternativa (secuencia prefijo (recursiva-por-derecha prefijo base)) base) entrada)))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define resta-encadenada
  (recursiva-por-izquierda numeral (secuencia (terminal #\-) numeral)))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define potencia-encadenada
  (recursiva-por-derecha (secuencia numeral (terminal #\^)) numeral))
;;; pruebas
(probar "izquierda: los restos, en cualquier orden"
        (sort ((recursiva-por-izquierda (terminal 'a) (terminal 'b)) '(a b b c))
              (lambda (x y) (> (length x) (length y))))
        '((b b c) (b c) (c)))
(probar "izquierda: sin base" ((recursiva-por-izquierda (terminal 'a) (terminal 'b)) '(b a)) '())
(probar "izquierda: la base sola"
        (reconocida? (recursiva-por-izquierda (terminal 'a) (terminal 'b)) '(a))
        #t)
(probar "izquierda: el sufijo antes de la base"
        (reconocida? (recursiva-por-izquierda (terminal 'a) (terminal 'b)) '(b a))
        #f)
(probar "derecha: dos prefijos y la base"
        ((recursiva-por-derecha (terminal 'a) (terminal 'b)) '(a a b c))
        '((c)))
(probar "derecha: la base sola" ((recursiva-por-derecha (terminal 'a) (terminal 'b)) '(b)) '(()))
(probar "derecha: sin base" ((recursiva-por-derecha (terminal 'a) (terminal 'b)) '(a a)) '())
(probar "derecha: la base antes del prefijo"
        (reconocida? (recursiva-por-derecha (terminal 'a) (terminal 'b)) '(b a))
        #f)
(probar "resta de tres" (reconocida? resta-encadenada (string->list "12-3-4")) #t)
(probar "resta de uno" (reconocida? resta-encadenada (string->list "8")) #t)
(probar "resta que termina en signo" (reconocida? resta-encadenada (string->list "8-")) #f)
(probar "resta que empieza con signo" (reconocida? resta-encadenada (string->list "-8")) #f)
(probar "resta con dos signos" (reconocida? resta-encadenada (string->list "8--3")) #f)
(probar "potencia de tres" (reconocida? potencia-encadenada (string->list "2^3^2")) #t)
(probar "potencia de uno" (reconocida? potencia-encadenada (string->list "10")) #t)
(probar "potencia que termina en signo" (reconocida? potencia-encadenada (string->list "2^")) #f)
(probar "potencia con dos signos" (reconocida? potencia-encadenada (string->list "2^^3")) #f)
(probar "potencia: los restos, en cualquier orden"
        (map list->string
             (sort (potencia-encadenada (string->list "2^3-"))
                   (lambda (x y) (> (length x) (length y)))))
        '("^3-" "-"))
;;; contexto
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

; Las dos reglas escritas tal cual, como funciones.
; R = R - numeral | numeral
(define (resta-directa entrada)
  ((alternativa (secuencia resta-directa (secuencia (terminal #\-) numeral))
                numeral)
   entrada))

; La misma, con la base primero.
(define (resta-base-primero entrada)
  ((alternativa numeral
                (secuencia resta-base-primero (secuencia (terminal #\-) numeral)))
   entrada))

; P = numeral ^ P | numeral
(define (potencia-directa entrada)
  ((alternativa (secuencia (secuencia numeral (terminal #\^)) potencia-directa)
                numeral)
   entrada))
;;; predecir
(reconocida? potencia-directa (string->list "2^3^2")) ; ⇒ #t
; Antes de llamarse a sí misma, potencia-directa consume un numeral y un ^: cada llamada recibe una entrada más corta.
(potencia-directa (string->list "7"))                ; ⇒ (())
; La primera regla no reconoce nada (falta el ^), y la segunda reconoce el 7.
(reconocida? resta-directa (string->list "8-3"))    ; ⇒ no-termina
; Lo primero que hace resta-directa es llamarse a sí misma con la misma entrada, sin consumir nada.
(resta-base-primero (string->list "8"))             ; ⇒ no-termina
; Poner la base primero no alcanza: alternativa calcula los restos de las dos reglas, y la segunda se llama con la misma entrada.
(define potencia-sin-lambda
  (alternativa (secuencia (secuencia numeral (terminal #\^)) potencia-sin-lambda)
               numeral))                            ; ⇒ error
; Sin la lambda de la función, define evalúa la regla en el momento, y potencia-sin-lambda todavía no tiene valor.
((clausura palabra-vacia) '(a))                     ; ⇒ no-termina
; La clausura vuelve a empezar después de cada éxito de palabra-vacia, que no consume nada: la misma entrada otra vez.
