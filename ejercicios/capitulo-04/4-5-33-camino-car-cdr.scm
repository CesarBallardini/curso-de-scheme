; fuentes: CS3-fa02-f-P5a, CS3-fa02-f-P5b, PY-sp21-ep08.directions
;;; propuesto
; Parte A. expresion-de-acceso: la expresión, como lista, hecha de car y
; cdr aplicados al símbolo nombre, que extrae el número n de la lista l
; si l se llama nombre. Si n aparece más de una vez, la de más a la
; izquierda; si no aparece, #f.
; (expresion-de-acceso 2 '(1 (2 3)) 'datos) ; ⇒ (car (car (cdr datos)))
;
; Parte B. letras-de-acceso: las letras a y d que van entre la c y la r
; para extraer x de l, como lista de símbolos, en el orden en que se
; escriben; #f si x no está. Esta versión tiene dos errores. Corregirla
; con el menor cambio posible.
; (letras-de-acceso 2 '((1 2) (3 4))) ; ⇒ (a d a), porque (cadar '((1 2) (3 4))) es 2

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: numero (lista-de s-expresion) simbolo -> (o s-expresion #f)
(define (expresion-de-acceso n l nombre)
  ...)

; firma: atomo (lista-de s-expresion) -> (o (lista-de simbolo) #f)
(define (letras-de-acceso x l)
  (cond ((null? l) #f)
        ((equal? x (car l)) (list 'a))
        ((letras-de-acceso x (car l))
         (append (letras-de-acceso x (car l)) (list 'a)))
        ((letras-de-acceso x (cdr l))
         (cons 'd (letras-de-acceso x (cdr l))))
        (else #f)))
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; expresion es una expresión cuyo valor es la lista l. Si n es un primero
; atómico de l, se llega a él con car; si no, se busca en la sublista,
; con car, y después en el resto, con cdr. or devuelve la primera
; respuesta que no es #f.
; firma: numero (lista-de s-expresion) s-expresion -> (o s-expresion #f)
(define (acceso-en n l expresion)
  (cond ((null? l) #f)
        ((atomo? (car l))
         (if (equal? n (car l))
             (list 'car expresion)
             (acceso-en n (cdr l) (list 'cdr expresion))))
        (else (or (acceso-en n (car l) (list 'car expresion))
                  (acceso-en n (cdr l) (list 'cdr expresion))))))

; Al principio, la expresión que vale l es el nombre solo.
; firma: numero (lista-de s-expresion) simbolo -> (o s-expresion #f)
(define (expresion-de-acceso n l nombre)
  (acceso-en n l nombre))

; Dos cambios: un átomo no se puede recorrer (antes solo se miraba la
; lista vacía), y la d del cdr se aplica primero, así que va al final.
; firma: atomo (lista-de s-expresion) -> (o (lista-de simbolo) #f)
(define (letras-de-acceso x l)
  (cond ((atomo? l) #f)
        ((equal? x (car l)) (list 'a))
        ((letras-de-acceso x (car l))
         (append (letras-de-acceso x (car l)) (list 'a)))
        ((letras-de-acceso x (cdr l))
         (append (letras-de-acceso x (cdr l)) (list 'd)))
        (else #f)))
;;; alternativa sobre-pares
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Dos preguntas, sobre el dato entero, como en la fuente: un par se
; recorre por el car y por el cdr; cualquier otra cosa se compara con n.
; firma: numero s-expresion s-expresion -> (o s-expresion #f)
(define (acceso-en n s expresion)
  (cond ((pair? s)
         (or (acceso-en n (car s) (list 'car expresion))
             (acceso-en n (cdr s) (list 'cdr expresion))))
        ((equal? n s) expresion)
        (else #f)))

; firma: numero (lista-de s-expresion) simbolo -> (o s-expresion #f)
(define (expresion-de-acceso n l nombre)
  (acceso-en n l nombre))

; firma: atomo (lista-de s-expresion) -> (o (lista-de simbolo) #f)
(define (letras-de-acceso x l)
  (cond ((atomo? l) #f)
        ((equal? x (car l)) (list 'a))
        ((letras-de-acceso x (car l))
         (append (letras-de-acceso x (car l)) (list 'a)))
        ((letras-de-acceso x (cdr l))
         (append (letras-de-acceso x (cdr l)) (list 'd)))
        (else #f)))
;;; alternativa desde-la-expresion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: numero (lista-de s-expresion) s-expresion -> (o s-expresion #f)
(define (acceso-en n l expresion)
  (cond ((null? l) #f)
        ((atomo? (car l))
         (if (equal? n (car l))
             (list 'car expresion)
             (acceso-en n (cdr l) (list 'cdr expresion))))
        (else (or (acceso-en n (car l) (list 'car expresion))
                  (acceso-en n (cdr l) (list 'cdr expresion))))))

; firma: numero (lista-de s-expresion) simbolo -> (o s-expresion #f)
(define (expresion-de-acceso n l nombre)
  (acceso-en n l nombre))

; Las letras de una expresión de car y cdr, de afuera hacia adentro, como
; en el ejercicio 1-8-40; un símbolo, el nombre, no tiene letras.
; firma: s-expresion -> (lista-de simbolo)
(define (letras-de-la-expresion e)
  (if (symbol? e)
      '()
      (cons (if (eq? (car e) 'car) 'a 'd)
            (letras-de-la-expresion (car (cdr e))))))

; Una sola búsqueda: la expresión, y de ella las letras. El nombre l es
; cualquiera: no aparece en las letras.
; firma: atomo (lista-de s-expresion) -> (o (lista-de simbolo) #f)
(define (letras-de-acceso x l)
  (let ((expresion (acceso-en x l 'l)))
    (if expresion
        (letras-de-la-expresion expresion)
        #f)))
;;; pruebas
(define datos '(1 (2 3) ((4))))
(probar "el primero" (expresion-de-acceso 1 datos 'datos) '(car datos))
(probar "en una sublista" (expresion-de-acceso 2 datos 'datos) '(car (car (cdr datos))))
(probar "segundo de una sublista"
        (expresion-de-acceso 3 datos 'datos)
        '(car (cdr (car (cdr datos)))))
(probar "tres niveles adentro"
        (expresion-de-acceso 4 datos 'datos)
        '(car (car (car (cdr (cdr datos))))))
(probar "con otro nombre" (expresion-de-acceso 4 '((3 4) 5) 'b) '(car (cdr (car b))))
(probar "repetido: el de más a la izquierda" (expresion-de-acceso 7 '((8 7) 7) 'l) '(car (cdr (car l))))
(probar "no está" (expresion-de-acceso 9 datos 'datos) #f)
(probar "en la vacía" (expresion-de-acceso 1 '() 'nada) #f)
(probar "cadar" (letras-de-acceso 2 '((1 2) (3 4))) '(a d a))
(probar "el quinto" (letras-de-acceso 'e '(a b c d e f)) '(a d d d d))
(probar "no está" (letras-de-acceso 'boca '(river racing)) #f)
(probar "no está, en una lista de uno" (letras-de-acceso 'x '(y)) #f)
(probar "el segundo" (letras-de-acceso 'x '(y x)) '(a d))
(probar "el primero" (letras-de-acceso 'x '(x)) '(a))
(probar "adentro del primero" (letras-de-acceso 'x '((x))) '(a a))
(probar "más adentro" (letras-de-acceso 'c '(a (b (c)))) '(a a d a d))
(probar "en la vacía" (letras-de-acceso 'x '()) #f)
;;; contexto
(define (atomo? x)
  (not (pair? x)))

; La versión del código, con sus dos errores.
(define (con-errores x l)
  (cond ((null? l) #f)
        ((equal? x (car l)) (list 'a))
        ((con-errores x (car l))
         (append (con-errores x (car l)) (list 'a)))
        ((con-errores x (cdr l))
         (cons 'd (con-errores x (cdr l))))
        (else #f)))

; La misma, con el primer error corregido.
(define (con-un-error x l)
  (cond ((atomo? l) #f)
        ((equal? x (car l)) (list 'a))
        ((con-un-error x (car l))
         (append (con-un-error x (car l)) (list 'a)))
        ((con-un-error x (cdr l))
         (cons 'd (con-un-error x (cdr l))))
        (else #f)))
;;; predecir
(con-errores 'x '(x))                  ; ⇒ (a)
; x es el primero: car. Anda bien.
(con-errores 'x '((x)))                ; ⇒ (a a)
; x es el primero del primero: caar. También anda.
(con-errores 'x '(y))                  ; ⇒ error
; y no es x, y la tercera pregunta busca x adentro de y: (con-errores 'x 'y) no es la lista vacía, y (car 'y) da un error. Debería dar #f.
(con-errores 'x '(y x))                ; ⇒ error
; El mismo error: antes de mirar el resto, busca adentro de y.
(con-un-error 'x '(y z))               ; ⇒ #f
; Con un átomo como l, la primera pregunta responde #f: ya no hay error.
(con-un-error 'x '(y x))               ; ⇒ (d a)
; Se llega a x con cdr y después car: (cadr l). La d se aplica primero y va a la derecha; esta versión la pone a la izquierda.
;;; clasificar
; opciones: null? por atomo?, equal? por eqv?, a al final por a adelante, d adelante por d al final
"¿Qué cambio corrige el error de (con-errores 'x '(y))?" ; ⇒ null? por atomo?
; Hay que responder #f con cualquier átomo, no solo con la lista vacía; atomo? también responde #t con ella.
"¿Qué cambio corrige el resultado de (con-un-error 'x '(y x))?" ; ⇒ d adelante por d al final
; En c…r, la operación que se aplica primero es la de la derecha. La a de la tercera pregunta ya va al final, y la d de la cuarta tiene que ir igual.
