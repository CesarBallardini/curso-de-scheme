; fuentes: HtDP2e-ej-518, HtDP2e-ej-519
;;; propuesto
; Una lista con largo es un par (largo . lista): el car es la cantidad
; de elementos, y el cdr, la lista común. La vacía con largo,
; vacia-con-largo, ya está escrita.
; antepuesto: la lista con largo con x adelante; como cons, pero
; llevando la cuenta.
; largo-de: la cantidad de elementos, sin recorrer la lista.
; vacia?, primero y resto: como null?, car y cdr; resto devuelve otra
; lista con largo.
; desde-lista: la lista con largo con los mismos elementos que una lista
; común, armada con antepuesto.
; (desde-lista '(a b c)) ; ⇒ (3 a b c)
; (largo-de (antepuesto 'z (desde-lista '(a b c)))) ; ⇒ 4

; firma: (lista-con-largo-de a)
(define vacia-con-largo (cons 0 '()))

; firma: a (lista-con-largo-de a) -> (lista-con-largo-de a)
(define (antepuesto x l)
  ...)

; firma: (lista-con-largo-de a) -> natural
(define (largo-de l)
  ...)

; firma: (lista-con-largo-de a) -> booleano
(define (vacia? l)
  ...)

; firma: (lista-con-largo-no-vacia-de a) -> a
(define (primero l)
  ...)

; firma: (lista-con-largo-no-vacia-de a) -> (lista-con-largo-de a)
(define (resto l)
  ...)

; firma: (lista-de a) -> (lista-con-largo-de a)
(define (desde-lista l)
  ...)
;;; solucion
; firma: (lista-con-largo-de a)
(define vacia-con-largo (cons 0 '()))

; Un cons para el elemento y otro para el par del largo, más una suma.
; firma: a (lista-con-largo-de a) -> (lista-con-largo-de a)
(define (antepuesto x l)
  (cons (+ 1 (car l)) (cons x (cdr l))))

; Un paso, sea cual sea el largo.
; firma: (lista-con-largo-de a) -> natural
(define (largo-de l)
  (car l))

; firma: (lista-con-largo-de a) -> booleano
(define (vacia? l)
  (= (car l) 0))

; firma: (lista-con-largo-no-vacia-de a) -> a
(define (primero l)
  (car (cdr l)))

; El resto tiene un elemento menos: un par nuevo con el largo nuevo,
; delante del cdr de la lista común, que se comparte.
; firma: (lista-con-largo-no-vacia-de a) -> (lista-con-largo-de a)
(define (resto l)
  (cons (- (car l) 1) (cdr (cdr l))))

; firma: (lista-de a) -> (lista-con-largo-de a)
(define (desde-lista l)
  (if (null? l)
      vacia-con-largo
      (antepuesto (car l) (desde-lista (cdr l)))))
;;; alternativa con-length
; firma: (lista-con-largo-de a)
(define vacia-con-largo (cons 0 '()))

; firma: a (lista-con-largo-de a) -> (lista-con-largo-de a)
(define (antepuesto x l)
  (cons (+ 1 (car l)) (cons x (cdr l))))

; firma: (lista-con-largo-de a) -> natural
(define (largo-de l)
  (car l))

; firma: (lista-con-largo-de a) -> booleano
(define (vacia? l)
  (= (car l) 0))

; firma: (lista-con-largo-no-vacia-de a) -> a
(define (primero l)
  (car (cdr l)))

; firma: (lista-con-largo-no-vacia-de a) -> (lista-con-largo-de a)
(define (resto l)
  (cons (- (car l) 1) (cdr (cdr l))))

; La lista común se comparte entera: un recorrido para contarla, con
; length, y un solo cons.
; firma: (lista-de a) -> (lista-con-largo-de a)
(define (desde-lista l)
  (cons (length l) l))
;;; pruebas
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define tres (desde-lista '(a b c)))

(probar "la representación" tres '(3 a b c))
(probar "la vacía" (desde-lista '()) '(0))
(probar "largo de la vacía" (largo-de vacia-con-largo) 0)
(probar "largo de tres" (largo-de tres) 3)
(probar "antepuesto suma uno" (largo-de (antepuesto 'z tres)) 4)
(probar "antepuesto pone adelante" (antepuesto 'z tres) '(4 z a b c))
(probar "primero" (primero tres) 'a)
(probar "resto" (resto tres) '(2 b c))
(probar "el resto del resto" (largo-de (resto (resto tres))) 1)
(probar "vacía" (vacia? vacia-con-largo) #t)
(probar "no vacía" (vacia? tres) #f)
(probar "el resto de uno es vacío" (vacia? (resto (desde-lista '(solo)))) #t)
(probar "antepuesto sobre la vacía" (antepuesto 7 vacia-con-largo) '(1 7))
(probar "un largo de mil" (largo-de (desde-lista (intervalo 1 1000))) 1000)
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Los pasos de (largo l), de la sección 3.1, con una lista común de n elementos." ; ⇒ lineal
; Recorre la lista entera: un paso por elemento.
"Los pasos de (largo-de l), con una lista con largo de n elementos." ; ⇒ constante
; Un car: el largo ya está guardado.
"Los pasos de (antepuesto x l), según el largo de l." ; ⇒ constante
; Dos cons y una suma, sea cual sea el largo.
"Los pasos de (resto l), según el largo de l." ; ⇒ constante
; Una resta y un cons: la lista común se comparte, no se copia.
"Los pasos de (desde-lista l), según el largo de l." ; ⇒ lineal
; Un antepuesto por elemento.
