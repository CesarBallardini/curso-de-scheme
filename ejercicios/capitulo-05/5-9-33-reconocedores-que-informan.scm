; fuentes: ML-7.20
;;; propuesto
; A. cortado: el reconocedor r con la vuelta atrás cortada: se queda con
;    su primer resto, si tiene alguno.
; Un informante devuelve (reconocido resto) si reconoce, o
; (esperaba nombre resto) si falla: qué esperaba, y la entrada que
; quedaba donde lo esperaba.
; B. informante: el informante del reconocedor r, con su primer resto;
;    nombre es lo que se esperaba.
; C. seguido-de: lo de i1 y después lo de i2, sin vuelta atrás.
; D. clausura-informante: cero o más veces lo de i; termina con éxito
;    si i falla sin consumir nada, y con el error de i si falla después
;    de consumir.
; E. diagnostico: aceptada, o (esperaba nombre en k), con la posición k
;    desde 1; si sobra algo, (esperaba fin en k).
; F. suma: enteros separados por el símbolo +.
; ((cortado (clausura (terminal 'a))) '(a a b)) ; ⇒ ((a a b))
; ((informante 'x (terminal 'x)) '(y)) ; ⇒ (esperaba x (y))
; (diagnostico suma '(2 + + 3)) ; ⇒ (esperaba entero en 3)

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

; Un resultado es (reconocido resto) o (esperaba nombre resto). En las
; firmas, informante abrevia ((lista-de a) -> resultado), y un informe es
; el símbolo aceptada o la lista (esperaba nombre en posicion).

; firma: reconocedor -> reconocedor
(define (cortado r)
  ...)

; firma: simbolo reconocedor -> informante
(define (informante nombre r)
  ...)

; firma: informante informante -> informante
(define (seguido-de i1 i2)
  ...)

; firma: informante -> informante
(define (clausura-informante i)
  ...)

; firma: informante (lista-de a) -> informe
(define (diagnostico i entrada)
  ...)

; firma: (lista-de a) -> resultado
(define suma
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

; Un resultado es (reconocido resto) o (esperaba nombre resto). En las
; firmas, informante abrevia ((lista-de a) -> resultado), y un informe es
; el símbolo aceptada o la lista (esperaba nombre en posicion).

; firma: reconocedor -> reconocedor
(define (cortado r)
  (lambda (entrada)
    (let ((restos (r entrada)))
      (if (null? restos)
          '()
          (list (car restos))))))

; El primer resto de r, o el error con lo que se esperaba y la entrada
; que quedaba.
; firma: simbolo reconocedor -> informante
(define (informante nombre r)
  (lambda (entrada)
    (let ((restos (r entrada)))
      (if (null? restos)
          (list 'esperaba nombre entrada)
          (list 'reconocido (car restos))))))

; Sin vuelta atrás: si i1 falla, su error es el de la secuencia; si no,
; i2 sigue desde el resto de i1, y lo que dé i2 es el resultado.
; firma: informante informante -> informante
(define (seguido-de i1 i2)
  (lambda (entrada)
    (let ((resultado (i1 entrada)))
      (if (eq? (car resultado) 'reconocido)
          (i2 (cadr resultado))
          resultado))))

; Si i falla en la entrada misma, sin consumir, la repetición termina
; ahí, con éxito. Si falla después de consumir, el error sigue. Un resto
; es siempre una cola de la entrada, así que eq? reconoce la misma.
; firma: informante -> informante
(define (clausura-informante i)
  (lambda (entrada)
    (let ((resultado (i entrada)))
      (cond ((eq? (car resultado) 'reconocido)
             ((clausura-informante i) (cadr resultado)))
            ((eq? (caddr resultado) entrada) (list 'reconocido entrada))
            (else resultado)))))

; La posición, desde 1, del primer elemento del resto.
; firma: (lista-de a) (lista-de a) -> natural-positivo
(define (posicion entrada resto)
  (+ 1 (- (length entrada) (length resto))))

; firma: informante (lista-de a) -> informe
(define (diagnostico i entrada)
  (let ((resultado (i entrada)))
    (cond ((eq? (car resultado) 'esperaba)
           (list 'esperaba (cadr resultado) 'en (posicion entrada (caddr resultado))))
          ((null? (cadr resultado)) 'aceptada)
          (else (list 'esperaba 'fin 'en (posicion entrada (cadr resultado)))))))

; firma: (lista-de a) -> resultado
(define suma
  (seguido-de (informante 'entero (elemento-que integer?))
              (clausura-informante
               (seguido-de (informante '+ (terminal '+))
                           (informante 'entero (elemento-que integer?))))))
;;; alternativa con-cortado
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

; Un resultado es (reconocido resto) o (esperaba nombre resto). En las
; firmas, informante abrevia ((lista-de a) -> resultado), y un informe es
; el símbolo aceptada o la lista (esperaba nombre en posicion).

; informante con cortado; clausura-informante con seguido-de, y la
; pregunta «¿consumió?» por los largos; diagnostico con la posición
; dentro.
; firma: reconocedor -> reconocedor
(define (cortado r)
  (lambda (entrada)
    (let ((restos (r entrada)))
      (if (null? restos)
          '()
          (list (car restos))))))

; firma: simbolo reconocedor -> informante
(define (informante nombre r)
  (lambda (entrada)
    (let ((restos ((cortado r) entrada)))
      (if (null? restos)
          (list 'esperaba nombre entrada)
          (cons 'reconocido restos)))))

; firma: informante informante -> informante
(define (seguido-de i1 i2)
  (lambda (entrada)
    (let ((resultado (i1 entrada)))
      (if (eq? (car resultado) 'esperaba)
          resultado
          (i2 (cadr resultado))))))

; firma: informante -> informante
(define (clausura-informante i)
  (lambda (entrada)
    (let ((resultado ((seguido-de i (clausura-informante i)) entrada)))
      (if (and (eq? (car resultado) 'esperaba)
               (= (length (caddr resultado)) (length entrada)))
          (list 'reconocido entrada)
          resultado))))

; firma: informante (lista-de a) -> informe
(define (diagnostico i entrada)
  (let* ((resultado (i entrada))
         (resto (if (eq? (car resultado) 'esperaba) (caddr resultado) (cadr resultado)))
         (k (+ 1 (- (length entrada) (length resto)))))
    (cond ((eq? (car resultado) 'esperaba) (list 'esperaba (cadr resultado) 'en k))
          ((null? resto) 'aceptada)
          (else (list 'esperaba 'fin 'en k)))))

; firma: (lista-de a) -> resultado
(define suma
  (let ((entero (informante 'entero (elemento-que integer?))))
    (seguido-de entero
                (clausura-informante (seguido-de (informante '+ (terminal '+)) entero)))))
;;; pruebas
(probar "cortado: un resto" ((cortado (terminal 'a)) '(a b)) '((b)))
(probar "cortado: ninguno" ((cortado (terminal 'a)) '(b)) '())
(probar "cortado: el primero de la clausura"
        ((cortado (clausura (terminal 'a))) '(a a b))
        '((a a b)))
(probar "cortado: pierde soluciones"
        (reconocida? (cortado (clausura (terminal 'a))) '(a a))
        #f)
(probar "cortado: el primero de una alternativa"
        ((cortado (alternativa (terminal 'a) (secuencia (terminal 'a) (terminal 'a)))) '(a a))
        '((a)))
(probar "informante: reconoce" ((informante 'x (terminal 'x)) '(x y)) '(reconocido (y)))
(probar "informante: falla" ((informante 'x (terminal 'x)) '(y)) '(esperaba x (y)))
(probar "informante: entrada vacía" ((informante 'x (terminal 'x)) '()) '(esperaba x ()))
(probar "informante: el primer resto de la clausura"
        ((informante 'aes (clausura-positiva (terminal 'a))) '(a a b))
        '(reconocido (a b)))
(probar "seguido-de: los dos"
        ((seguido-de (informante 'x (terminal 'x)) (informante 'y (terminal 'y))) '(x y z))
        '(reconocido (z)))
(probar "seguido-de: falla el segundo"
        ((seguido-de (informante 'x (terminal 'x)) (informante 'y (terminal 'y))) '(x z))
        '(esperaba y (z)))
(probar "seguido-de: falla el primero"
        ((seguido-de (informante 'x (terminal 'x)) (informante 'y (terminal 'y))) '(z))
        '(esperaba x (z)))
(probar "clausura-informante: dos vueltas"
        ((clausura-informante (seguido-de (informante '+ (terminal '+))
                                          (informante 'entero (elemento-que integer?))))
         '(+ 1 + 2 x))
        '(reconocido (x)))
(probar "clausura-informante: ninguna vuelta"
        ((clausura-informante (seguido-de (informante '+ (terminal '+))
                                          (informante 'entero (elemento-que integer?))))
         '(x))
        '(reconocido (x)))
(probar "clausura-informante: falla después de consumir"
        ((clausura-informante (seguido-de (informante '+ (terminal '+))
                                          (informante 'entero (elemento-que integer?))))
         '(+ 1 + x))
        '(esperaba entero (x)))
(probar "clausura-informante: entrada vacía"
        ((clausura-informante (informante 'x (terminal 'x))) '())
        '(reconocido ()))
(probar "diagnostico: aceptada" (diagnostico (informante 'x (terminal 'x)) '(x)) 'aceptada)
(probar "diagnostico: sobra" (diagnostico (informante 'x (terminal 'x)) '(x x)) '(esperaba fin en 2))
(probar "diagnostico: falla" (diagnostico (informante 'x (terminal 'x)) '(y)) '(esperaba x en 1))
(probar "suma de tres" (diagnostico suma '(2 + 3 + 4)) 'aceptada)
(probar "suma de uno" (diagnostico suma '(7)) 'aceptada)
(probar "dos signos seguidos" (diagnostico suma '(2 + + 3)) '(esperaba entero en 3))
(probar "empieza con signo" (diagnostico suma '(+ 2)) '(esperaba entero en 1))
(probar "dos enteros seguidos" (diagnostico suma '(2 3)) '(esperaba fin en 2))
(probar "termina en signo" (diagnostico suma '(2 + 3 +)) '(esperaba entero en 5))
(probar "suma vacía" (diagnostico suma '()) '(esperaba entero en 1))
