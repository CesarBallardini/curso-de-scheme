; fuentes: UA-P03-E2c
;;; propuesto
; un-solo-repetido?: si en la lista hay exactamente un elemento que
; aparece dos veces, y todos los demás aparecen una sola vez.
; pertenece?, conjunto? y sin-primero ya están escritas.
; (un-solo-repetido? '(a b c b)) ; ⇒ #t
; (un-solo-repetido? '(a b a b)) ; ⇒ #f

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> booleano
(define (un-solo-repetido? l)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

; Si el primero no vuelve a aparecer, aparece una vez, y la pregunta pasa
; al resto. Si vuelve a aparecer, es el repetido: el resto tiene que ser
; un conjunto, para que lo tenga una sola vez más y los demás no repitan.
; firma: (lista-de a) -> booleano
(define (un-solo-repetido? l)
  (cond ((null? l) #f)
        ((pertenece? (car l) (cdr l)) (conjunto? (cdr l)))
        (else (un-solo-repetido? (cdr l)))))
;;; alternativa quitando-uno
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; alguno-la-arregla?: si quitar una aparición de alguno de los candidatos
; deja a l sin repetidos.
; firma: (lista-de a) (lista-de a) -> booleano
(define (alguno-la-arregla? candidatos l)
  (cond ((null? candidatos) #f)
        ((conjunto? (sin-primero (car candidatos) l)) #t)
        (else (alguno-la-arregla? (cdr candidatos) l))))

; La lista tiene repetidos, y quitando una sola aparición de un elemento
; deja de tenerlos.
; firma: (lista-de a) -> booleano
(define (un-solo-repetido? l)
  (and (not (conjunto? l))
       (alguno-la-arregla? l l)))
;;; alternativa contando
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; Sin repetidos, la lista pierde exactamente un elemento.
; firma: (lista-de a) -> booleano
(define (un-solo-repetido? l)
  (= (length l) (+ 1 (length (sin-repetidos l)))))
;;; pruebas
(probar "un par" (un-solo-repetido? '(a b c b)) #t)
(probar "dos pares" (un-solo-repetido? '(a b a b)) #f)
(probar "tres veces" (un-solo-repetido? '(a a a)) #f)
(probar "sin repetidos" (un-solo-repetido? '(a b c)) #f)
(probar "la vacía" (un-solo-repetido? '()) #f)
(probar "el par al principio" (un-solo-repetido? '(5 5 1 2)) #t)
(probar "el par separado" (un-solo-repetido? '(7 1 2 3 7)) #t)
(probar "un par y una terna" (un-solo-repetido? '(1 2 2 1 1)) #f)
