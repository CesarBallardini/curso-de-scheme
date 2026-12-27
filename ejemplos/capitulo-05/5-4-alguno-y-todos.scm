; fuentes: CHI-EJ-3.4, HtDP2e-mp-16.5-c, FRBA-G4-OSL8/9
; Dos preguntas sobre una lista entera: ¿algún elemento cumple p?, y
; ¿todos la cumplen? Las dos reciben la pregunta como argumento.

; alguno?: la vacía no tiene ninguno. Si no, el primero cumple, o alguno
; del resto cumple. or deja de mirar en cuanto encuentra uno.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

(alguno? negative? '(4 0 -2 7))                ; ⇒ #t
(alguno? negative? '(4 0 7))                   ; ⇒ #f
(alguno? negative? '())                        ; ⇒ #f

; alguno? devuelve lo que devuelve p en el primero que cumple: con
; member, una lista.
(alguno? (lambda (l) (member 'b l)) '((a) (a b c) (b)))  ; ⇒ (b c)

; todos?: en la vacía no hay ninguno que falle, así que todos cumplen.
; Si no, el primero cumple y todos los del resto cumplen. and deja de
; mirar en cuanto uno falla.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

(todos? even? '(2 8 4))                        ; ⇒ #t
(todos? even? '(2 7 4))                        ; ⇒ #f
(todos? even? '())                             ; ⇒ #t

; Los valores de la vacía son los neutros de or y de and, como los de
; (or) y (and) sin argumentos.
(or)                                           ; ⇒ #f
(and)                                          ; ⇒ #t

; Con filtrar: hay alguno si el filtro no queda vacío; son todos si el
; filtro no deja a nadie afuera.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno-con-filtrar? p l)
  (not (null? (filtrar p l))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos-con-filtrar? p l)
  (= (length (filtrar p l)) (length l)))

(alguno-con-filtrar? negative? '(4 0 -2 7))    ; ⇒ #t
(todos-con-filtrar? even? '(2 7 4))            ; ⇒ #f
(todos-con-filtrar? even? '())                 ; ⇒ #t

; Todos cumplen p si no hay alguno que no la cumpla.
(not (alguno? (lambda (x) (not (even? x))) '(2 8 4)))
                                               ; ⇒ #t

; ¿Hay algún punto cerca de q? Puntos como pares (x . y); cerca es a
; distancia menor que d. Se comparan los cuadrados, sin raíces.
; firma: punto (lista-de punto) numero -> booleano
(define (alguno-cerca? q puntos d)
  (alguno? (lambda (p)
             (< (+ (* (- (car p) (car q)) (- (car p) (car q)))
                   (* (- (cdr p) (cdr q)) (- (cdr p) (cdr q))))
                (* d d)))
           puntos))

(alguno-cerca? '(0 . 0) '((5 . 5) (3 . 1) (9 . 0)) 4)
                                               ; ⇒ #t
(alguno-cerca? '(0 . 0) '((5 . 5) (9 . 0)) 4)  ; ⇒ #f

; «Hay algún negativo» con una sección de la 5.3: el 0 fijo a la
; derecha de <.
; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

(alguno? (seccion-derecha < 0) '(3 1 -4 1 5))  ; ⇒ #t
(todos? (seccion-derecha < 0) '(3 1 -4 1 5))   ; ⇒ #f

; Todas las palabras tienen menos de seis letras.
(todos? (lambda (s) (< (string-length s) 6)) '("sol" "mate" "pan"))
                                               ; ⇒ #t
