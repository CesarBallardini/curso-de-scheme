; fuentes: TLS-8.52-8.57
;;; propuesto
; insertado-segun, del ejemplo 5-2-insertar-generico, arma el resultado
; con la función armado cuando encuentra la primera aparición de viejo.
; A. nuevo-en-su-lugar: una función de armar que deja nuevo en el lugar
;    de viejo.
; B. sustituido-el-primero, de la sección 3.5 (l con la primera aparición
;    de viejo cambiada por nuevo), sin recursión propia: con
;    insertado-segun y la función de armar de A, con nombre o escrita en
;    el lugar con una lambda.
; (nuevo-en-su-lugar 'b 'a '(c d))                    ; ⇒ (b c d)
; (sustituido-el-primero 'te 'mate '(agua mate leche)) ; ⇒ (agua te leche)

; firma: (a a (lista-de a) -> (lista-de a)) a a (lista-de a) -> (lista-de a)
(define (insertado-segun armado nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (armado nuevo viejo (cdr l)))
        (else (cons (car l) (insertado-segun armado nuevo viejo (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (nuevo-en-su-lugar nuevo viejo resto)
  ...)

; firma: a a (lista-de a) -> (lista-de a)
(define (sustituido-el-primero nuevo viejo l)
  ...)
;;; solucion
; firma: (a a (lista-de a) -> (lista-de a)) a a (lista-de a) -> (lista-de a)
(define (insertado-segun armado nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (armado nuevo viejo (cdr l)))
        (else (cons (car l) (insertado-segun armado nuevo viejo (cdr l))))))

; Donde estaba viejo va nuevo, y después el resto: viejo no se usa.
; firma: a a (lista-de a) -> (lista-de a)
(define (nuevo-en-su-lugar nuevo viejo resto)
  (cons nuevo resto))

; firma: a a (lista-de a) -> (lista-de a)
(define (sustituido-el-primero nuevo viejo l)
  (insertado-segun nuevo-en-su-lugar nuevo viejo l))
;;; alternativa con-lambda
; firma: (a a (lista-de a) -> (lista-de a)) a a (lista-de a) -> (lista-de a)
(define (insertado-segun armado nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (armado nuevo viejo (cdr l)))
        (else (cons (car l) (insertado-segun armado nuevo viejo (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (nuevo-en-su-lugar nuevo viejo resto)
  (cons nuevo resto))

; La función de armar, sin nombre, en el lugar donde se usa.
; firma: a a (lista-de a) -> (lista-de a)
(define (sustituido-el-primero nuevo viejo l)
  (insertado-segun (lambda (nuevo viejo resto) (cons nuevo resto))
                   nuevo viejo l))
;;; pruebas
(probar "A: nuevo en el lugar de viejo" (nuevo-en-su-lugar 'b 'a '(c d)) '(b c d))
(probar "A: con el resto vacío" (nuevo-en-su-lugar 1 2 '()) '(1))
(probar "A: viejo no aparece en el resultado" (nuevo-en-su-lugar "si" "no" '("no")) '("si" "no"))
(probar "A: con insertado-segun" (insertado-segun nuevo-en-su-lugar 1 2 '(3 2 2)) '(3 1 2))
(probar "B: la primera aparición" (sustituido-el-primero 'te 'mate '(agua mate leche mate))
        '(agua te leche mate))
(probar "B: al principio" (sustituido-el-primero 'te 'mate '(mate)) '(te))
(probar "B: al final" (sustituido-el-primero 'z 'c '(a b c)) '(a b z))
(probar "B: viejo no está" (sustituido-el-primero 'te 'cafe '(agua mate)) '(agua mate))
(probar "B: la lista vacía" (sustituido-el-primero 'te 'cafe '()) '())
(probar "B: cadenas" (sustituido-el-primero "dos" "tres" '("uno" "tres")) '("uno" "dos"))
(probar "B: listas, con equal?" (sustituido-el-primero '(0) '(1 2) '(a (1 2) b)) '(a (0) b))
(probar-error "B: una lista que no termina en ()" (sustituido-el-primero 'x 'y '(a . b)))
;;; contexto
; insertado-segun, como arriba, y tres funciones de las secciones 3.2 y
; 3.5. misterio usa insertado-segun con una función de armar que
; descarta nuevo y viejo.
(define (insertado-segun armado nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (armado nuevo viejo (cdr l)))
        (else (cons (car l) (insertado-segun armado nuevo viejo (cdr l))))))

(define (misterio x l)
  (insertado-segun (lambda (nuevo viejo resto) resto) #f x l))

(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
;;; predecir
((lambda (nuevo viejo resto) resto) 'a 'b '(c d)) ; ⇒ (c d)
; La función de armar de misterio devuelve su tercer argumento y no mira los otros dos.
(insertado-segun (lambda (nuevo viejo resto) resto) 'x 'b '(a b c)) ; ⇒ (a c)
; Al encontrar b, el resultado sigue con el resto, (c): b desaparece, y x no se usa.
(misterio 'pan '(yerba pan queso pan))  ; ⇒ (yerba queso pan)
; Solo la primera aparición: insertado-segun deja de recorrer cuando la encuentra, y el resto queda como está.
(misterio 'leche '(yerba pan))          ; ⇒ (yerba pan)
; Si x no está, la función de armar nunca se aplica, y la lista se copia entera.
(misterio 'yerba '(yerba))              ; ⇒ ()
; Está al principio y es el único: queda el resto, la lista vacía.
(misterio '(1 2) '(a (1 2) b))          ; ⇒ (a b)
; insertado-segun compara con equal?: una lista se encuentra como cualquier otro valor.
(misterio 'pan '())                     ; ⇒ ()
; La primera cláusula de insertado-segun.
(misterio 'pan)                         ; ⇒ error
; misterio recibe dos argumentos: con uno solo, la llamada es un error.
(insertado-segun (lambda (nuevo viejo resto) (list nuevo)) 'fin 'b '(a b c d)) ; ⇒ (a fin)
; Esta función de armar descarta el resto: la lista se corta donde estaba b.
(insertado-segun 'nada 'x 'q '(a b))    ; ⇒ (a b)
; El primer argumento no es un procedimiento, pero q no está: la función de armar nunca se aplica, y no hay error.
(insertado-segun 'nada 'x 'b '(a b))    ; ⇒ error
; Ahora b está, y aplicar el símbolo nada como procedimiento es un error.
;;; escribir
; ? misterio es una función de la sección 3.2 escrita de otra manera.
;   Escribir la llamada a una de las tres funciones del contexto de las
;   secciones 3.2 y 3.5 que da lo mismo que (misterio 'pan '(yerba pan
;   queso pan)).
(sin-primero 'pan '(yerba pan queso pan))
; misterio quita la primera aparición de x: es sin-primero, que da (yerba queso pan). sin-todos quitaría las dos, y pertenece? da un booleano.
; ? Con insertado-segun y una lambda, la lista (a b c b) con el primer b
;   cambiado por dos copias de x: (a x x c b).
(insertado-segun (lambda (nuevo viejo resto) (cons nuevo (cons nuevo resto))) 'x 'b '(a b c b))
; La función de armar pone dos veces nuevo delante del resto y descarta viejo.
