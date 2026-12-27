; fuentes: CS3-fa92-f-P3a, CS3-fa92-f-P3b, CS3-fa91-f-P3a, CS3-fa91-f-P3b, UA-P05-E1c
;;; propuesto
; Dos pares de funciones casi iguales y una quinta, parejas-de-largo,
; escritas por separado.
; A. valido-segun?: lo que comparten los dos validadores (una lista de
;    cuatro elementos, con un mes y un día válidos en el segundo y el
;    tercer lugar), y además la prueba p, que recibe x. Redefinir
;    transaccion-valida? y movimiento-valido? con ella.
; B. coincidencias-segun: cuántas posiciones de a y b, listas del mismo
;    largo, cumplen la prueba igual?, que recibe el elemento de a y el de
;    b. Redefinir aciertos y rojos-en-comun con ella.
; C. parejas-segun: los pares (x . y) de los elementos de la misma
;    posición de l1 y l2, listas del mismo largo, que cumplen la prueba,
;    en orden. Redefinir parejas-de-largo con ella.
; (coincidencias-segun < '(1 5 3) '(2 4 6))  ; ⇒ 2
; (parejas-segun < '(1 5 3) '(2 4 6))        ; ⇒ ((1 . 2) (3 . 6))

; Las transacciones y los movimientos del ejercicio 5-1-16.
; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))
; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

; firma: natural natural numero -> movimiento
(define (crea-retiro mes dia monto)
  (list 'retiro mes dia monto))
; firma: natural natural numero -> movimiento
(define (crea-deposito mes dia monto)
  (list 'deposito mes dia monto))
; firma: movimiento -> booleano
(define (retiro? m)
  (eq? (car m) 'retiro))
; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))
; firma: movimiento -> numero
(define (movimiento-monto m) (cadddr m))

; Un mes de 1 a 12 y un día de 1 a 30: los meses cuentan 30 días, como
; en 5-1-16.
; firma: a a -> booleano
(define (fecha-valida? mes dia)
  (and (integer? mes) (<= 1 mes 12)
       (integer? dia) (<= 1 dia 30)))

; Una transacción válida: el monto es un número distinto de cero.
; firma: a -> booleano
(define (transaccion-valida? x)
  (and (list? x)
       (= (length x) 4)
       (fecha-valida? (cadr x) (caddr x))
       (eq? (car x) 'transaccion)
       (number? (transaccion-monto x))
       (not (= (transaccion-monto x) 0))))

; Un movimiento válido: un retiro o un depósito, con el monto positivo.
; firma: a -> booleano
(define (movimiento-valido? x)
  (and (list? x)
       (= (length x) 4)
       (fecha-valida? (cadr x) (caddr x))
       (or (retiro? x) (deposito? x))
       (number? (movimiento-monto x))
       (positive? (movimiento-monto x))))

; Mastermind: el código y el intento son listas de colores del mismo
; largo. aciertos: las posiciones con el mismo color en los dos.
; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (aciertos codigo intento)
  (cond ((null? codigo) 0)
        ((eq? (car codigo) (car intento))
         (+ 1 (aciertos (cdr codigo) (cdr intento))))
        (else (aciertos (cdr codigo) (cdr intento)))))

; rojos-en-comun: las posiciones con rojo en los dos.
; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (rojos-en-comun codigo intento)
  (cond ((null? codigo) 0)
        ((and (eq? (car codigo) 'rojo) (eq? (car intento) 'rojo))
         (+ 1 (rojos-en-comun (cdr codigo) (cdr intento))))
        (else (rojos-en-comun (cdr codigo) (cdr intento)))))

; parejas-de-largo: los pares (palabra . n) de la misma posición en que
; la palabra tiene n letras.
; firma: (lista-de simbolo) (lista-de natural) -> (lista-de (par-de simbolo natural))
(define (parejas-de-largo palabras largos)
  (cond ((null? palabras) '())
        ((= (string-length (symbol->string (car palabras))) (car largos))
         (cons (cons (car palabras) (car largos))
               (parejas-de-largo (cdr palabras) (cdr largos))))
        (else (parejas-de-largo (cdr palabras) (cdr largos)))))

; A.
; firma: (a -> booleano) a -> booleano
(define (valido-segun? p x)
  ...)

; firma: a -> booleano
(define (transaccion-valida? x)
  ...)

; firma: a -> booleano
(define (movimiento-valido? x)
  ...)

; B.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> natural
(define (coincidencias-segun igual? a b)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (aciertos codigo intento)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (rojos-en-comun codigo intento)
  ...)

; C.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> (lista-de (par-de a b))
(define (parejas-segun prueba l1 l2)
  ...)

; firma: (lista-de simbolo) (lista-de natural) -> (lista-de (par-de simbolo natural))
(define (parejas-de-largo palabras largos)
  ...)
;;; solucion
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))
; firma: movimiento -> booleano
(define (retiro? m)
  (eq? (car m) 'retiro))
; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))
; firma: movimiento -> numero
(define (movimiento-monto m) (cadddr m))

; firma: a a -> booleano
(define (fecha-valida? mes dia)
  (and (integer? mes) (<= 1 mes 12)
       (integer? dia) (<= 1 dia 30)))

; A. Lo común queda en valido-segun?; lo propio de cada uno, en p. p
; se pregunta al final: para entonces x ya es una lista de cuatro.
; firma: (a -> booleano) a -> booleano
(define (valido-segun? p x)
  (and (list? x)
       (= (length x) 4)
       (fecha-valida? (cadr x) (caddr x))
       (p x)))

; firma: a -> booleano
(define (transaccion-valida? x)
  (valido-segun? (lambda (t)
                   (and (eq? (car t) 'transaccion)
                        (number? (transaccion-monto t))
                        (not (= (transaccion-monto t) 0))))
                 x))

; firma: a -> booleano
(define (movimiento-valido? x)
  (valido-segun? (lambda (m)
                   (and (or (retiro? m) (deposito? m))
                        (number? (movimiento-monto m))
                        (positive? (movimiento-monto m))))
                 x))

; B. La pregunta de la segunda cláusula pasa a ser el parámetro igual?.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> natural
(define (coincidencias-segun igual? a b)
  (cond ((null? a) 0)
        ((igual? (car a) (car b))
         (+ 1 (coincidencias-segun igual? (cdr a) (cdr b))))
        (else (coincidencias-segun igual? (cdr a) (cdr b)))))

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (aciertos codigo intento)
  (coincidencias-segun eq? codigo intento))

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (rojos-en-comun codigo intento)
  (coincidencias-segun (lambda (x y) (and (eq? x 'rojo) (eq? y 'rojo)))
                       codigo intento))

; C. Lo mismo, pero se guarda el par en lugar de contar uno.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> (lista-de (par-de a b))
(define (parejas-segun prueba l1 l2)
  (cond ((null? l1) '())
        ((prueba (car l1) (car l2))
         (cons (cons (car l1) (car l2))
               (parejas-segun prueba (cdr l1) (cdr l2))))
        (else (parejas-segun prueba (cdr l1) (cdr l2)))))

; firma: (lista-de simbolo) (lista-de natural) -> (lista-de (par-de simbolo natural))
(define (parejas-de-largo palabras largos)
  (parejas-segun (lambda (p n) (= (string-length (symbol->string p)) n))
                 palabras largos))
;;; alternativa contar-las-parejas
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))
; firma: movimiento -> booleano
(define (retiro? m)
  (eq? (car m) 'retiro))
; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))
; firma: movimiento -> numero
(define (movimiento-monto m) (cadddr m))

; firma: a a -> booleano
(define (fecha-valida? mes dia)
  (and (integer? mes) (<= 1 mes 12)
       (integer? dia) (<= 1 dia 30)))

; La prueba de cada validador, con nombre: se puede probar sola.
; firma: transaccion -> booleano
(define (monto-de-transaccion-valido? t)
  (and (eq? (car t) 'transaccion)
       (number? (transaccion-monto t))
       (not (= (transaccion-monto t) 0))))

; firma: movimiento -> booleano
(define (monto-de-movimiento-valido? m)
  (and (or (retiro? m) (deposito? m))
       (number? (movimiento-monto m))
       (positive? (movimiento-monto m))))

; firma: (a -> booleano) a -> booleano
(define (valido-segun? p x)
  (and (list? x)
       (= (length x) 4)
       (fecha-valida? (cadr x) (caddr x))
       (p x)))

; firma: a -> booleano
(define (transaccion-valida? x)
  (valido-segun? monto-de-transaccion-valido? x))

; firma: a -> booleano
(define (movimiento-valido? x)
  (valido-segun? monto-de-movimiento-valido? x))

; firma: (a b -> booleano) (lista-de a) (lista-de b) -> (lista-de (par-de a b))
(define (parejas-segun prueba l1 l2)
  (cond ((null? l1) '())
        ((prueba (car l1) (car l2))
         (cons (cons (car l1) (car l2))
               (parejas-segun prueba (cdr l1) (cdr l2))))
        (else (parejas-segun prueba (cdr l1) (cdr l2)))))

; Contar las coincidencias es contar las parejas: una recursión menos.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> natural
(define (coincidencias-segun igual? a b)
  (length (parejas-segun igual? a b)))

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (aciertos codigo intento)
  (coincidencias-segun eq? codigo intento))

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (rojos-en-comun codigo intento)
  (coincidencias-segun (lambda (x y) (and (eq? x 'rojo) (eq? y 'rojo)))
                       codigo intento))

; firma: (lista-de simbolo) (lista-de natural) -> (lista-de (par-de simbolo natural))
(define (parejas-de-largo palabras largos)
  (parejas-segun (lambda (p n) (= (string-length (symbol->string p)) n))
                 palabras largos))
;;; pruebas
(probar "A: valido-segun?, cualquier prueba que acepta" (valido-segun? (lambda (x) #t) '(algo 3 14 0)) #t)
(probar "A: valido-segun?, la prueba rechaza" (valido-segun? (lambda (x) #f) '(transaccion 3 14 -2500)) #f)
(probar "A: valido-segun?, la prueba mira x" (valido-segun? (lambda (x) (symbol? (cadddr x))) '(nota 5 9 hola)) #t)
(probar "A: valido-segun?, un mes 13" (valido-segun? (lambda (x) #t) '(algo 13 14 0)) #f)
(probar "A: valido-segun?, tres elementos" (valido-segun? (lambda (x) #t) '(algo 3 14)) #f)
(probar "A: valido-segun?, no es una lista" (valido-segun? (lambda (x) #t) 2500) #f)
(probar "A: una transacción válida" (transaccion-valida? '(transaccion 3 14 -2500)) #t)
(probar "A: un monto racional" (transaccion-valida? '(transaccion 12 30 1/2)) #t)
(probar "A: un monto cero" (transaccion-valida? '(transaccion 3 14 0)) #f)
(probar "A: el día 31" (transaccion-valida? '(transaccion 3 31 100)) #f)
(probar "A: un día no entero" (transaccion-valida? '(transaccion 3 5/2 100)) #f)
(probar "A: un monto que no es un número" (transaccion-valida? '(transaccion 3 14 "100")) #f)
(probar "A: un movimiento no es una transacción" (transaccion-valida? '(retiro 3 14 2500)) #f)
(probar "A: una transacción con un campo de más" (transaccion-valida? '(transaccion 3 14 100 7)) #f)
(probar "A: un retiro válido" (movimiento-valido? '(retiro 3 14 2500)) #t)
(probar "A: un depósito válido" (movimiento-valido? '(deposito 4 1 4300)) #t)
(probar "A: un retiro negativo" (movimiento-valido? '(retiro 3 14 -2500)) #f)
(probar "A: una transacción no es un movimiento" (movimiento-valido? '(transaccion 3 14 2500)) #f)
(probar "A: el mes 0" (movimiento-valido? '(deposito 0 1 5)) #f)
(probar "B: coincidencias-segun con <" (coincidencias-segun < '(1 5 3) '(2 4 6)) 2)
(probar "B: coincidencias-segun con equal?" (coincidencias-segun equal? '("a" (b) 3) '("a" (b) 4)) 2)
(probar "B: coincidencias-segun con una lambda" (coincidencias-segun (lambda (x y) (= (+ x y) 10)) '(1 5 3 9) '(9 4 7 0)) 2)
(probar "B: coincidencias-segun, listas vacías" (coincidencias-segun eq? '() '()) 0)
(probar "B: aciertos" (aciertos '(rojo azul verde rojo) '(rojo verde verde azul)) 2)
(probar "B: todos los aciertos" (aciertos '(negro blanco) '(negro blanco)) 2)
(probar "B: ningún acierto" (aciertos '(azul rojo) '(rojo azul)) 0)
(probar "B: rojos-en-comun" (rojos-en-comun '(rojo azul rojo rojo) '(rojo rojo verde rojo)) 2)
(probar "B: sin rojos en común" (rojos-en-comun '(azul azul) '(azul azul)) 0)
(probar "C: parejas-segun con <" (parejas-segun < '(1 5 3) '(2 4 6)) '((1 . 2) (3 . 6)))
(probar "C: parejas-segun con cadenas del mismo largo"
        (parejas-segun (lambda (x y) (= (string-length x) (string-length y)))
                       '("sol" "a" "pez" "uva") '("mar" "ojo" "luz" "kiwi"))
        '(("sol" . "mar") ("pez" . "luz")))
(probar "C: parejas-segun, ninguna" (parejas-segun > '(1 2) '(3 4)) '())
(probar "C: parejas-segun, listas vacías" (parejas-segun = '() '()) '())
(probar "C: parejas-de-largo" (parejas-de-largo '(la casa de piedra) '(2 3 2 6))
        '((la . 2) (de . 2) (piedra . 6)))
(probar "C: parejas-de-largo, ninguna" (parejas-de-largo '(sol) '(4)) '())
(probar-error "B: la prueba no es un procedimiento" (coincidencias-segun 5 '(a) '(a)))
