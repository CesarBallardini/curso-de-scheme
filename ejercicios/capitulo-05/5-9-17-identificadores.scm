; fuentes: ML-7.19
;;; propuesto
; Sobre listas de caracteres:
; A. nombre-alfanumerico: una letra seguida de cero o más letras o
;    dígitos (char-alphabetic? y char-numeric?).
; B. consumido: lo que un reconocedor consumió de la entrada cuando deja
;    el resto: los primeros elementos de la entrada, tantos como la
;    diferencia de largos.
; C. restringido: el reconocedor r sin los éxitos que consumen una de
;    las secuencias prohibidas.
; D. identificador: un nombre alfanumérico que no es una palabra
;    reservada.
; (consumido '(a b c d) '(c d)) ; ⇒ (a b)
; (reconocida? identificador (string->list "sinos")) ; ⇒ #t
; (reconocida? identificador (string->list "sino")) ; ⇒ #f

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

; elemento-que, del ejercicio 5-9-16.
; firma: (a -> booleano) -> reconocedor
(define (elemento-que p)
  (lambda (entrada)
    (if (and (pair? entrada) (p (car entrada)))
        (list (cdr entrada))
        '())))

; filtrar, de la sección 5.4; primeros, del ejercicio 3-2-08.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Las palabras reservadas, como listas de caracteres.
; firma: (lista-de (lista-de caracter))
(define reservadas
  (map string->list (list "si" "sino" "mientras" "fin")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define nombre-alfanumerico
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (consumido entrada resto)
  ...)

; firma: reconocedor (lista-de (lista-de a)) -> reconocedor
(define (restringido r prohibidas)
  ...)

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define identificador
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

; elemento-que, del ejercicio 5-9-16.
; firma: (a -> booleano) -> reconocedor
(define (elemento-que p)
  (lambda (entrada)
    (if (and (pair? entrada) (p (car entrada)))
        (list (cdr entrada))
        '())))

; filtrar, de la sección 5.4; primeros, del ejercicio 3-2-08.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Las palabras reservadas, como listas de caracteres.
; firma: (lista-de (lista-de caracter))
(define reservadas
  (map string->list (list "si" "sino" "mientras" "fin")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define nombre-alfanumerico
  (secuencia (elemento-que char-alphabetic?)
             (clausura (elemento-que (lambda (c) (or (char-alphabetic? c)
                                                     (char-numeric? c)))))))

; El resto es una cola de la entrada: lo consumido son los elementos de
; adelante, tantos como la diferencia de largos.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (consumido entrada resto)
  (primeros (- (length entrada) (length resto)) entrada))

; Generar y probar: los restos de r, filtrados por lo que consumieron.
; firma: reconocedor (lista-de (lista-de a)) -> reconocedor
(define (restringido r prohibidas)
  (lambda (entrada)
    (filtrar (lambda (resto) (not (member (consumido entrada resto) prohibidas)))
             (r entrada))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define identificador
  (restringido nombre-alfanumerico reservadas))
;;; alternativa recursivas
; consumido por recursión: mientras la entrada sea más larga que el
; resto, su primero se consumió. restringido con mapeo-aplanado: cada
; resto da una lista de uno o de ninguno.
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

; elemento-que, del ejercicio 5-9-16.
; firma: (a -> booleano) -> reconocedor
(define (elemento-que p)
  (lambda (entrada)
    (if (and (pair? entrada) (p (car entrada)))
        (list (cdr entrada))
        '())))

; filtrar, de la sección 5.4; primeros, del ejercicio 3-2-08.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Las palabras reservadas, como listas de caracteres.
; firma: (lista-de (lista-de caracter))
(define reservadas
  (map string->list (list "si" "sino" "mientras" "fin")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define nombre-alfanumerico
  (secuencia (elemento-que char-alphabetic?)
             (clausura (alternativa (elemento-que char-alphabetic?)
                                    (elemento-que char-numeric?)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (consumido entrada resto)
  (if (= (length entrada) (length resto))
      '()
      (cons (car entrada) (consumido (cdr entrada) resto))))

; firma: reconocedor (lista-de (lista-de a)) -> reconocedor
(define (restringido r prohibidas)
  (lambda (entrada)
    (mapeo-aplanado (lambda (resto)
                      (if (member (consumido entrada resto) prohibidas)
                          '()
                          (list resto)))
                    (r entrada))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define identificador
  (restringido nombre-alfanumerico reservadas))
;;; pruebas
(probar "consumido: dos" (consumido '(a b c d) '(c d)) '(a b))
(probar "consumido: nada" (consumido '(a b) '(a b)) '())
(probar "consumido: todo" (consumido '(a b) '()) '(a b))
(probar "alfanumérico: letra y dígito" (reconocida? nombre-alfanumerico (string->list "x1")) #t)
(probar "alfanumérico: una letra" (reconocida? nombre-alfanumerico (string->list "q")) #t)
(probar "alfanumérico: mezclado" (reconocida? nombre-alfanumerico (string->list "abc9z")) #t)
(probar "alfanumérico: empieza con dígito" (reconocida? nombre-alfanumerico (string->list "1x")) #f)
(probar "alfanumérico: con guion bajo" (reconocida? nombre-alfanumerico (string->list "a_b")) #f)
(probar "alfanumérico: vacío" (reconocida? nombre-alfanumerico '()) #f)
(probar "restringido: saca un éxito"
        (sort ((restringido (clausura (terminal 'a)) '((a))) '(a a))
              (lambda (x y) (> (length x) (length y))))
        '((a a) ()))
(probar "restringido: la vacía también se puede prohibir"
        ((restringido (clausura (terminal 'a)) '(())) '(b))
        '())
(probar "restringido: sin prohibidas no cambia"
        ((restringido (terminal 'a) '()) '(a b))
        '((b)))
(probar "identificador común" (reconocida? identificador (string->list "x")) #t)
(probar "reservada" (reconocida? identificador (string->list "sino")) #f)
(probar "reservada corta" (reconocida? identificador (string->list "si")) #f)
(probar "otra reservada" (reconocida? identificador (string->list "mientras")) #f)
(probar "empieza como reservada" (reconocida? identificador (string->list "sinos")) #t)
(probar "reservada con dígito" (reconocida? identificador (string->list "fin2")) #t)
(probar "mayúscula: no es reservada" (reconocida? identificador (string->list "Si")) #t)
(probar "empieza con dígito" (reconocida? identificador (string->list "2x")) #f)
(probar "los restos de sino, en cualquier orden"
        (map list->string
             (sort (identificador (string->list "sino"))
                   (lambda (x y) (> (length x) (length y)))))
        '("ino" "o"))
