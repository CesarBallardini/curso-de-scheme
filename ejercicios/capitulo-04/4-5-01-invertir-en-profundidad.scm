; fuentes: 61A-L5.3, PDR-RES-007.2, FA02-Q1-23
;;; propuesto
; reversa-profunda: la lista con sus elementos en orden inverso, y cada
; elemento que es una lista, invertido a su vez, a cualquier profundidad.
; (reversa-profunda '((1 2) (3 4))) ; ⇒ ((4 3) (2 1))
; (reversa-profunda '(a (b c) d)) ; ⇒ (d (c b) a)

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (reversa-profunda l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tres preguntas. El primero va al final, con append, como en la
; reversa de la sección 3.3; si es una lista, va invertido.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (reversa-profunda l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (append (reversa-profunda (cdr l)) (list (car l))))
        (else
         (append (reversa-profunda (cdr l))
                 (list (reversa-profunda (car l)))))))
;;; alternativa con-if
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las dos últimas cláusulas solo difieren en qué va al final: un if
; elige ese elemento, porque un if es una expresión que tiene valor.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (reversa-profunda l)
  (if (null? l)
      '()
      (append (reversa-profunda (cdr l))
              (list (if (atomo? (car l))
                        (car l)
                        (reversa-profunda (car l)))))))
;;; alternativa con-acumulador
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Como invertida-sobre de la sección 3.7: cada elemento pasa adelante del
; acumulador, invertido si es una lista. Sin append.
; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (reversa-profunda-sobre l acumulado)
  (cond ((null? l) acumulado)
        ((atomo? (car l))
         (reversa-profunda-sobre (cdr l) (cons (car l) acumulado)))
        (else
         (reversa-profunda-sobre (cdr l)
                                 (cons (reversa-profunda (car l)) acumulado)))))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (reversa-profunda l)
  (reversa-profunda-sobre l '()))
;;; pruebas
(probar "dos sublistas" (reversa-profunda '((1 2) (3 4))) '((4 3) (2 1)))
(probar "una sublista en el medio" (reversa-profunda '(a (b c) d)) '(d (c b) a))
(probar "la lista vacía" (reversa-profunda '()) '())
(probar "una lista plana" (reversa-profunda '(sol luna mar)) '(mar luna sol))
(probar "tres niveles"
        (reversa-profunda '(a (b (c d)) e))
        '(e ((d c) b) a))
(probar "una sola sublista" (reversa-profunda '((a b c))) '((c b a)))
(probar "una lista vacía adentro" (reversa-profunda '(a () b)) '(b () a))
(probar "invertir dos veces devuelve la original"
        (reversa-profunda (reversa-profunda '((1 (2 3)) 4 (5))))
        '((1 (2 3)) 4 (5)))
;;; clasificar
; Parte B. Cinco versiones de reversa-profunda, todas con atomo? ya
; escrito. ¿Es correcta cada una? Una incorrecta da un valor distinto de
; la solución para alguna lista.
; opciones: correcta, incorrecta
(define (reversa-profunda l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (append (reversa-profunda (cdr l)) (list (car l))))
        (else
         (append (reversa-profunda (cdr l))
                 (reversa-profunda (car l)))))) ; ⇒ incorrecta
; Sin el list de la tercera cláusula, los elementos de la sublista invertida se pegan sueltos: ((1 2) (3 4)) da (4 3 2 1).
(define (reversa-profunda l)
  (if (null? l)
      '()
      (append (reversa-profunda (cdr l))
              (list (if (pair? (car l))
                        (reversa-profunda (car l))
                        (car l)))))) ; ⇒ correcta
; Es la alternativa con if, con la pregunta al revés: pair? es lo contrario de atomo?, y las dos ramas están intercambiadas.
(define (reversa-profunda l)
  (cond ((null? l) '())
        (else
         (append (reversa-profunda (cdr l)) (list (car l)))))) ; ⇒ incorrecta
; Es la reversa de la sección 3.3: invierte el primer nivel, pero cada sublista queda como estaba. ((1 2) (3 4)) da ((3 4) (1 2)).
(define (reversa-profunda x)
  (if (atomo? x)
      x
      (append (reversa-profunda (cdr x))
              (list (reversa-profunda (car x)))))) ; ⇒ correcta
; Recibe cualquier S-expresión: un átomo queda igual, y '(), que es un átomo para atomo?, también. Con un par, invierte el cdr y pone al final el car invertido, que si es un átomo queda igual. Hace dos preguntas en lugar de tres.
(define (reversa-profunda l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (append (list (car l)) (reversa-profunda (cdr l))))
        (else
         (append (reversa-profunda (cdr l))
                 (list (reversa-profunda (car l))))))) ; ⇒ incorrecta
; Los átomos se ponen adelante en lugar de al final: (a b c) da (a b c), sin invertir.
