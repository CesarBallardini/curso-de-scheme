; fuentes: ML-7-ej3, ML-7.12, ML-7.6
;;; propuesto
; Un lenguaje es un conjunto de secuencias. Un reconocedor de un lenguaje
; recibe una lista de entrada y devuelve la lista de los restos que
; pueden quedar después de reconocer, al principio de la entrada, una
; secuencia del lenguaje: la lista de éxitos, vacía si no reconoce
; ninguna. En las firmas, reconocedor abrevia
; ((lista-de a) -> (lista-de (lista-de a))).
; A. Escribir los reconocedores básicos y los combinadores:
;    palabra-vacia: reconoce la secuencia vacía (no consume nada);
;    terminal: el reconocedor de la secuencia de un solo elemento s;
;    secuencia: lo de r1 seguido de lo de r2 (con mapeo-aplanado);
;    alternativa: lo de r1 o lo de r2 (primero los restos de r1);
;    clausura: cero o más veces lo de r (r no reconoce la vacía);
;    clausura-positiva: una o más veces lo de r;
;    reconocida?: si r reconoce la entrada entera.
; El orden de los restos de clausura no importa.
; (palabra-vacia '(a b)) ; ⇒ ((a b))
; ((terminal 'a) '(a b)) ; ⇒ ((b))
; ((secuencia (terminal 'a) (terminal 'b)) '(a b c)) ; ⇒ ((c))
; ((clausura (terminal 'a)) '(a a b)) ; ⇒ ((a a b) (a b) (b)), en algún orden
; B. Con ellos, sobre listas de caracteres sin espacios:
;    numeral: uno o más dígitos;
;    factor: un numeral, o una expresión entre paréntesis;
;    termino: un factor seguido de cero o más «* factor»;
;    expresion: un término seguido de cero o más «+ término».
; (reconocida? expresion (string->list "2*(31+4)")) ; ⇒ #t

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; Ya está escrita: reconoce un elemento cualquiera de opciones.
; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  ...)

; firma: a -> reconocedor
(define (terminal s)
  ...)

; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  ...)

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  ...)

; firma: reconocedor -> reconocedor
(define (clausura r)
  ...)

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  ...)

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  ...)

; Ya está escrito.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral
  ...)

; factor se define antes que expresion, que todavía no existe.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define factor
  ...)

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define termino
  ...)

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define expresion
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

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral (clausura-positiva digito))

; expresion se nombra dentro de una lambda: se busca recién cuando factor
; recibe una entrada, y para entonces ya está definida.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define factor
  (alternativa numeral
               (secuencia (terminal #\()
                          (secuencia (lambda (entrada) (expresion entrada))
                                     (terminal #\))))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define termino
  (secuencia factor (clausura (secuencia (terminal #\*) factor))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define expresion
  (secuencia termino (clausura (secuencia (terminal #\+) termino))))
;;; alternativa clausura-directa
; La clausura sin alternativa ni palabra-vacia: la entrada misma (cero
; veces), y lo que deja la clausura después de cada resto de r.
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

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    (cons entrada (mapeo-aplanado (clausura r) (r entrada)))))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (lambda (entrada)
    (mapeo-aplanado (clausura r) (r entrada))))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral (clausura-positiva digito))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define factor
  (alternativa numeral
               (secuencia (terminal #\()
                          (secuencia (lambda (entrada) (expresion entrada))
                                     (terminal #\))))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define termino
  (secuencia factor (clausura (secuencia (terminal #\*) factor))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define expresion
  (secuencia termino (clausura (secuencia (terminal #\+) termino))))
;;; alternativa como-maclennan
; Las dos clausuras de MacLennan, una en términos de la otra: la de cero
; o más es la vacía o la de una o más, y la de una o más es r seguido de
; la de cero o más. La lambda de clausura-positiva corta el círculo.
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

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; firma: reconocedor -> reconocedor
(define (clausura r)
  (alternativa palabra-vacia (clausura-positiva r)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (lambda (entrada)
    ((secuencia r (clausura r)) entrada)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define digito (uno-de (string->list "0123456789")))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define numeral (clausura-positiva digito))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define factor
  (alternativa numeral
               (secuencia (terminal #\()
                          (secuencia (lambda (entrada) (expresion entrada))
                                     (terminal #\))))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define termino
  (secuencia factor (clausura (secuencia (terminal #\*) factor))))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define expresion
  (secuencia termino (clausura (secuencia (terminal #\+) termino))))
;;; alternativa gramatica-con-funciones
; La gramática con define de funciones: cada nombre se busca recién al
; aplicarlo, así que el orden de las definiciones no importa. A cambio,
; cada aplicación vuelve a armar los combinadores.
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

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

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

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (expresion entrada)
  ((secuencia termino (clausura (secuencia (terminal #\+) termino))) entrada))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (termino entrada)
  ((secuencia factor (clausura (secuencia (terminal #\*) factor))) entrada))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (factor entrada)
  ((alternativa numeral
                (secuencia (terminal #\() (secuencia expresion (terminal #\)))))
   entrada))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (numeral entrada)
  ((clausura-positiva digito) entrada))

; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (digito entrada)
  ((uno-de (string->list "0123456789")) entrada))
;;; pruebas
(probar "palabra-vacia no consume" (palabra-vacia '(a b)) '((a b)))
(probar "palabra-vacia de la vacía" (palabra-vacia '()) '(()))
(probar "terminal: empieza con s" ((terminal 'a) '(a b)) '((b)))
(probar "terminal: empieza con otro" ((terminal 'a) '(b a)) '())
(probar "terminal: entrada vacía" ((terminal 'a) '()) '())
(probar "terminal de caracteres" ((terminal #\+) (string->list "+1")) (list (list #\1)))
(probar "secuencia de dos terminales"
        ((secuencia (terminal 'a) (terminal 'b)) '(a b c))
        '((c)))
(probar "secuencia: falla el segundo" ((secuencia (terminal 'a) (terminal 'b)) '(a a)) '())
(probar "secuencia: falla el primero" ((secuencia (terminal 'a) (terminal 'b)) '(b b)) '())
(probar "secuencia con la vacía" ((secuencia palabra-vacia (terminal 'a)) '(a)) '(()))
(probar "alternativa: las dos reconocen, primero r1"
        ((alternativa (terminal 'a) (secuencia (terminal 'a) (terminal 'a))) '(a a))
        '((a) ()))
(probar "alternativa: solo r2" ((alternativa (terminal 'a) (terminal 'b)) '(b c)) '((c)))
(probar "alternativa: ninguna" ((alternativa (terminal 'a) (terminal 'b)) '(c)) '())
(probar "clausura: cero, una o dos, en cualquier orden"
        (sort ((clausura (terminal 'a)) '(a a b)) (lambda (x y) (> (length x) (length y))))
        '((a a b) (a b) (b)))
(probar "clausura: cero veces" ((clausura (terminal 'a)) '(b)) '((b)))
(probar "clausura de la vacía" ((clausura (terminal 'a)) '()) '(()))
(probar "clausura de una secuencia"
        (sort ((clausura (secuencia (terminal 'a) (terminal 'b))) '(a b a b a))
              (lambda (x y) (> (length x) (length y))))
        '((a b a b a) (a b a) (a)))
(probar "clausura-positiva: una o más"
        (sort ((clausura-positiva (terminal 'a)) '(a a b)) (lambda (x y) (> (length x) (length y))))
        '((a b) (b)))
(probar "clausura-positiva: ninguna vez no basta" ((clausura-positiva (terminal 'a)) '(b)) '())
(probar "clausura-positiva de la vacía" ((clausura-positiva (terminal 'a)) '()) '())
(probar "reconocida?: toda la entrada" (reconocida? (clausura (terminal 'a)) '(a a a)) #t)
(probar "reconocida?: sobra algo" (reconocida? (terminal 'a) '(a a)) #f)
(probar "reconocida?: nada" (reconocida? (terminal 'a) '(b)) #f)
(probar "numeral de tres cifras" (reconocida? numeral (string->list "307")) #t)
(probar "numeral vacío" (reconocida? numeral '()) #f)
(probar "numeral con una letra" (reconocida? numeral (string->list "3x")) #f)
(probar "un número es una expresión" (reconocida? expresion (string->list "42")) #t)
(probar "suma y producto" (reconocida? expresion (string->list "1+2*3+4")) #t)
(probar "con paréntesis" (reconocida? expresion (string->list "2*(31+4)")) #t)
(probar "paréntesis anidados" (reconocida? expresion (string->list "((7))*(1+(2))")) #t)
(probar "sin espacios: con un espacio no" (reconocida? expresion (string->list "1 +2")) #f)
(probar "falta un operando" (reconocida? expresion (string->list "2+")) #f)
(probar "dos operadores seguidos" (reconocida? expresion (string->list "2**3")) #f)
(probar "paréntesis sin cerrar" (reconocida? expresion (string->list "(1+2")) #f)
(probar "paréntesis vacíos" (reconocida? expresion (string->list "()")) #f)
(probar "entrada vacía" (reconocida? expresion '()) #f)
(probar "los restos de una suma"
        (map list->string
             (sort (expresion (string->list "1+2"))
                   (lambda (x y) (> (length x) (length y)))))
        '("+2" ""))
(probar "los restos de un producto entre paréntesis"
        (map list->string
             (sort (expresion (string->list "(5)*6+"))
                   (lambda (x y) (> (length x) (length y)))))
        '("*6+" "+"))
