; fuentes: 61A-L2.7, CS3-fa04-mt2-P4c, CA-7.49, UA06-C2-E4, CS3-sp01-f-P2c
;;; propuesto
; Una oración es una lista de símbolos. Cada función de este ejercicio
; recibe un dato y devuelve un procedimiento de un argumento.
; A. detector-de: recibe una palabra y devuelve el predicado «la palabra
;    que recibe es esa».
; B. presente-en: recibe una oración y devuelve el predicado «la palabra
;    que recibe está en esa oración».
; C. todos-cumplen: recibe un predicado p y devuelve el predicado «todos
;    los elementos de la lista que recibe cumplen p».
; D. contador-de: recibe un predicado p y devuelve la función que da
;    cuántos elementos de una lista cumplen p.
; E. filtro-de: recibe un predicado p y devuelve la función que, de una
;    oración, deja las palabras que cumplen p, en su orden. Con filtrar,
;    de la sección 5.4, que el bloque trae escrito.
; Los predicados responden #t o #f.
; ((detector-de 'mar) 'mar)                        ; ⇒ #t
; ((presente-en '(el mar canta)) 'luna)            ; ⇒ #f
; ((todos-cumplen even?) '(2 4 5))                 ; ⇒ #f
; ((contador-de (detector-de 'el)) '(el mar y el sol)) ; ⇒ 2
; ((filtro-de (presente-en '(sol luna))) '(el sol y la luna))
; ; ⇒ (sol luna)

; De la sección 5.4: los elementos de l que cumplen p, en su orden.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (simbolo -> booleano)
(define (detector-de palabra)
  ...)

; firma: (lista-de simbolo) -> (simbolo -> booleano)
(define (presente-en oracion)
  ...)

; firma: (a -> booleano) -> ((lista-de a) -> booleano)
(define (todos-cumplen p)
  ...)

; firma: (a -> booleano) -> ((lista-de a) -> natural)
(define (contador-de p)
  ...)

; firma: (simbolo -> booleano) -> ((lista-de simbolo) -> (lista-de simbolo))
(define (filtro-de p)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (simbolo -> booleano)
(define (detector-de palabra)
  (lambda (w) (eq? w palabra)))

; member da la cola desde la palabra, o #f; el if lo vuelve #t o #f.
; firma: (lista-de simbolo) -> (simbolo -> booleano)
(define (presente-en oracion)
  (lambda (w)
    (if (member w oracion) #t #f)))

; La recursión va en una función interna, que ve a p, como en
; aplicada-si del ejemplo 5-3-aplica-si.
; firma: (a -> booleano) -> ((lista-de a) -> booleano)
(define (todos-cumplen p)
  (define (cumplen? l)
    (cond ((null? l) #t)
          ((p (car l)) (cumplen? (cdr l)))
          (else #f)))
  cumplen?)

; firma: (a -> booleano) -> ((lista-de a) -> natural)
(define (contador-de p)
  (define (cuenta l)
    (cond ((null? l) 0)
          ((p (car l)) (+ 1 (cuenta (cdr l))))
          (else (cuenta (cdr l)))))
  cuenta)

; firma: (simbolo -> booleano) -> ((lista-de simbolo) -> (lista-de simbolo))
(define (filtro-de p)
  (lambda (oracion) (filtrar p oracion)))
;;; alternativa con-auxiliar
; Primero, las funciones de primer orden, con todos los datos juntos;
; después, cada fábrica solo los separa: recibe el primero y espera el
; segundo.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo (lista-de simbolo) -> booleano
(define (esta-en? w oracion)
  (cond ((null? oracion) #f)
        ((eq? (car oracion) w) #t)
        (else (esta-en? w (cdr oracion)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (cumplen-todos? p l)
  (cond ((null? l) #t)
        ((p (car l)) (cumplen-todos? p (cdr l)))
        (else #f)))

; cuantos-cumplen, del ejercicio 5-1-17.
; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (cond ((null? l) 0)
        ((p (car l)) (+ 1 (cuantos-cumplen p (cdr l))))
        (else (cuantos-cumplen p (cdr l)))))

; firma: simbolo -> (simbolo -> booleano)
(define (detector-de palabra)
  (lambda (w) (eq? w palabra)))

; firma: (lista-de simbolo) -> (simbolo -> booleano)
(define (presente-en oracion)
  (lambda (w) (esta-en? w oracion)))

; firma: (a -> booleano) -> ((lista-de a) -> booleano)
(define (todos-cumplen p)
  (lambda (l) (cumplen-todos? p l)))

; firma: (a -> booleano) -> ((lista-de a) -> natural)
(define (contador-de p)
  (lambda (l) (cuantos-cumplen p l)))

; firma: (simbolo -> booleano) -> ((lista-de simbolo) -> (lista-de simbolo))
(define (filtro-de p)
  (lambda (oracion) (filtrar p oracion)))
;;; alternativa con-filtrar
; Sin recursión propia: contar es medir lo filtrado, y todos cumplen p
; cuando filtrar no quita ninguno.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (simbolo -> booleano)
(define (detector-de palabra)
  (lambda (w) (eq? w palabra)))

; firma: (lista-de simbolo) -> (simbolo -> booleano)
(define (presente-en oracion)
  (lambda (w)
    (not (null? (filtrar (detector-de w) oracion)))))

; firma: (a -> booleano) -> ((lista-de a) -> natural)
(define (contador-de p)
  (lambda (l) (length (filtrar p l))))

; firma: (a -> booleano) -> ((lista-de a) -> booleano)
(define (todos-cumplen p)
  (lambda (l) (= ((contador-de p) l) (length l))))

; firma: (simbolo -> booleano) -> ((lista-de simbolo) -> (lista-de simbolo))
(define (filtro-de p)
  (lambda (oracion) (filtrar p oracion)))
;;; pruebas
(define copla '(el mar y el sol y la luna))

(probar "A: la misma palabra" ((detector-de 'mar) 'mar) #t)
(probar "A: otra palabra" ((detector-de 'mar) 'sol) #f)
(probar "A: sobre una oración" (map (detector-de 'el) copla)
        '(#t #f #f #t #f #f #f #f))
(probar "A: dos detectores a la vez"
        (let ((es-sol? (detector-de 'sol)) (es-mar? (detector-de 'mar)))
          (list (es-sol? 'mar) (es-mar? 'mar)))
        '(#f #t))
(probar-error "A: la fábrica recibe un solo argumento" (detector-de 'mar 'mar))
(probar "B: está" ((presente-en '(el mar canta)) 'mar) #t)
(probar "B: no está" ((presente-en '(el mar canta)) 'luna) #f)
(probar "B: en la oración vacía" ((presente-en '()) 'mar) #f)
(probar "B: sobre una oración" (map (presente-en '(do re mi)) '(mi fa do))
        '(#t #f #t))
(probar "B: dos oraciones a la vez"
        (let ((en-la-copla? (presente-en copla)) (en-la-escala? (presente-en '(do re mi))))
          (list (en-la-copla? 'sol) (en-la-escala? 'sol) (en-la-copla? 're) (en-la-escala? 're)))
        '(#t #f #f #t))
(probar "C: todos pares" ((todos-cumplen even?) '(2 4 6)) #t)
(probar "C: uno impar" ((todos-cumplen even?) '(2 4 5 6)) #f)
(probar "C: la lista vacía" ((todos-cumplen negative?) '()) #t)
(probar "C: con un detector" ((todos-cumplen (detector-de 'la)) '(la la la)) #t)
(probar "C: notas de la escala"
        (map (todos-cumplen (presente-en '(do re mi fa sol la si)))
             '((do mi sol) (sol si re fa) (do ut)))
        '(#t #t #f))
(probar "C: dos predicados a la vez"
        (let ((positivos? (todos-cumplen positive?)) (simbolos? (todos-cumplen symbol?)))
          (list (positivos? '(3 1 2)) (simbolos? '(3 1 2))))
        '(#t #f))
(probar "D: los pares" ((contador-de even?) '(1 2 3 4 6)) 3)
(probar "D: una palabra" ((contador-de (detector-de 'el)) copla) 2)
(probar "D: las de la copla"
        ((contador-de (presente-en '(sol luna estrella))) copla) 2)
(probar "D: la lista vacía" ((contador-de symbol?) '()) 0)
(probar "D: dos contadores a la vez"
        (let ((negativos (contador-de negative?)) (ceros (contador-de zero?)))
          (list (negativos '(3 -1 0 -7)) (ceros '(3 -1 0 -7))))
        '(2 1))
(probar "E: las de la lista" ((filtro-de (presente-en '(sol luna))) '(el sol y la luna))
        '(sol luna))
(probar "E: las largas"
        ((filtro-de (lambda (w) (> (string-length (symbol->string w)) 3)))
         '(el gato come pan con queso))
        '(gato come queso))
(probar "E: ninguna" ((filtro-de (detector-de 'mar)) '(la luna)) '())
(probar "E: la oración vacía" ((filtro-de (detector-de 'mar)) '()) '())
(probar "E: dos filtros a la vez"
        (let ((sin-y (filtro-de (lambda (w) (not (eq? w 'y)))))
              (solo-el (filtro-de (detector-de 'el))))
          (list (sin-y copla) (solo-el copla)))
        '((el mar el sol la luna) (el el)))
