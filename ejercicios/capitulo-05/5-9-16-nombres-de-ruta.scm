; fuentes: ML-7.18
;;; propuesto
; Un nombre de ruta es una lista de símbolos: /usr/local/bin se escribe
; (/ usr / local / bin), con el símbolo / como barra.
; A. elemento-que: el reconocedor de un elemento que cumple p.
; B. nombre: un símbolo distinto de /.
; C. ruta-absoluta: la barra sola (la raíz), o una o más veces una barra
;    seguida de un nombre. ruta-relativa: uno o más nombres separados
;    por barras. ruta: una de las dos. Ninguna termina en barra, salvo
;    la raíz.
; ((elemento-que number?) '(3 a)) ; ⇒ ((a))
; (reconocida? ruta-absoluta '(/ usr / local / bin)) ; ⇒ #t
; (reconocida? ruta-relativa '(docs / notas)) ; ⇒ #t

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

; firma: (a -> booleano) -> reconocedor
(define (elemento-que p)
  ...)

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define nombre
  ...)

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-absoluta
  ...)

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-relativa
  ...)

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta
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

; Como terminal, pero la pregunta la hace p.
; firma: (a -> booleano) -> reconocedor
(define (elemento-que p)
  (lambda (entrada)
    (if (and (pair? entrada) (p (car entrada)))
        (list (cdr entrada))
        '())))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define nombre
  (elemento-que (lambda (x) (and (symbol? x) (not (eq? x '/))))))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-absoluta
  (alternativa (terminal '/)
               (clausura-positiva (secuencia (terminal '/) nombre))))

; Un nombre, y cero o más veces «barra seguida de nombre».
; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-relativa
  (secuencia nombre (clausura (secuencia (terminal '/) nombre))))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta
  (alternativa ruta-absoluta ruta-relativa))
;;; alternativa barra-y-relativa
; Una ruta absoluta es una barra seguida de una ruta relativa o de nada:
; así la raíz no es un caso aparte.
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

; firma: (a -> booleano) -> reconocedor
(define (elemento-que p)
  (lambda (entrada)
    (if (and (pair? entrada) (p (car entrada)))
        (list (cdr entrada))
        '())))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define nombre
  (elemento-que (lambda (x) (and (symbol? x) (not (eq? x '/))))))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-relativa
  (secuencia nombre (clausura (secuencia (terminal '/) nombre))))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-absoluta
  (secuencia (terminal '/) (alternativa palabra-vacia ruta-relativa)))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta
  (alternativa ruta-absoluta ruta-relativa))
;;; alternativa con-separados
; separados, del ejercicio 5-9-15: una ruta relativa son nombres
; separados por barras. La ruta, una barra opcional y una relativa, o la
; raíz sola.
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

; firma: (a -> booleano) -> reconocedor
(define (elemento-que p)
  (lambda (entrada)
    (if (and (pair? entrada) (p (car entrada)))
        (list (cdr entrada))
        '())))

; firma: reconocedor reconocedor -> reconocedor
(define (separados e d)
  (secuencia e (clausura (secuencia d e))))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define nombre
  (elemento-que (lambda (x) (and (symbol? x) (not (eq? x '/))))))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-relativa
  (separados nombre (terminal '/)))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta-absoluta
  (alternativa (terminal '/) (secuencia (terminal '/) ruta-relativa)))

; firma: (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define ruta
  (alternativa (terminal '/)
               (secuencia (alternativa palabra-vacia (terminal '/)) ruta-relativa)))
;;; pruebas
(probar "elemento-que: cumple" ((elemento-que number?) '(3 a)) '((a)))
(probar "elemento-que: no cumple" ((elemento-que number?) '(a 3)) '())
(probar "elemento-que: entrada vacía" ((elemento-que number?) '()) '())
(probar "elemento-que con símbolos" ((elemento-que symbol?) '(sol 1)) '((1)))
(probar "nombre: un símbolo" (nombre '(usr / bin)) '((/ bin)))
(probar "nombre: la barra no es un nombre" (nombre '(/ bin)) '())
(probar "nombre: un número tampoco" (nombre '(7)) '())
(probar "absoluta de tres nombres" (reconocida? ruta-absoluta '(/ usr / local / bin)) #t)
(probar "absoluta: la raíz" (reconocida? ruta-absoluta '(/)) #t)
(probar "absoluta de un nombre" (reconocida? ruta-absoluta '(/ tmp)) #t)
(probar "absoluta sin la barra inicial" (reconocida? ruta-absoluta '(usr / bin)) #f)
(probar "absoluta con barra al final" (reconocida? ruta-absoluta '(/ usr /)) #f)
(probar "absoluta con dos barras" (reconocida? ruta-absoluta '(/ / usr)) #f)
(probar "relativa de dos nombres" (reconocida? ruta-relativa '(docs / notas)) #t)
(probar "relativa de un nombre" (reconocida? ruta-relativa '(notas)) #t)
(probar "relativa con barra inicial" (reconocida? ruta-relativa '(/ notas)) #f)
(probar "relativa con barra al final" (reconocida? ruta-relativa '(docs /)) #f)
(probar "relativa vacía" (reconocida? ruta-relativa '()) #f)
(probar "ruta absoluta" (reconocida? ruta '(/ usr / local / bin)) #t)
(probar "ruta relativa" (reconocida? ruta '(docs / notas)) #t)
(probar "ruta: la raíz" (reconocida? ruta '(/)) #t)
(probar "ruta: dos nombres sin barra" (reconocida? ruta '(/ usr local)) #f)
(probar "ruta vacía" (reconocida? ruta '()) #f)
(probar "ruta: los restos de una absoluta, en cualquier orden"
        (sort (ruta '(/ usr / bin)) (lambda (a b) (> (length a) (length b))))
        '((usr / bin) (/ bin) ()))
