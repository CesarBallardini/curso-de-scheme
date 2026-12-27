; fuentes: CS3-fa91-f-P4a, CS3-fa91-f-P4b
;;; propuesto
; Esta versión de sin-repetidos-consecutivos (ejercicio 3-5-02) tiene un
; error. Corregirla con el menor cambio posible.
; (sin-repetidos-consecutivos '(a a a b)) ; ⇒ (a b)

; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (cond ((null? l) '())
        ((null? (cdr l)) l)
        ((equal? (car l) (car (cdr l)))
         (cons (car l) (sin-repetidos-consecutivos (cdr (cdr l)))))
        (else (cons (car l) (sin-repetidos-consecutivos (cdr l))))))
;;; solucion
; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (cond ((null? l) '())
        ((null? (cdr l)) l)
        ((equal? (car l) (car (cdr l)))
         (sin-repetidos-consecutivos (cdr l)))
        (else (cons (car l) (sin-repetidos-consecutivos (cdr l))))))
;;; pruebas
(probar "tres iguales" (sin-repetidos-consecutivos '(a a a b)) '(a b))
(probar "dos iguales" (sin-repetidos-consecutivos '(a a b)) '(a b))
(probar "cuatro iguales" (sin-repetidos-consecutivos '(1 1 1 1)) '(1))
(probar "dos tramos de tres" (sin-repetidos-consecutivos '(x x x y y y)) '(x y))
(probar "sin repetidos" (sin-repetidos-consecutivos '(1 2 1)) '(1 2 1))
(probar "la vacía" (sin-repetidos-consecutivos '()) '())
;;; contexto
(define (con-error l)
  (cond ((null? l) '())
        ((null? (cdr l)) l)
        ((equal? (car l) (car (cdr l)))
         (cons (car l) (con-error (cdr (cdr l)))))
        (else (cons (car l) (con-error (cdr l))))))
;;; predecir
(con-error '(a b c))                           ; ⇒ (a b c)
; Sin repetidos, la tercera cláusula no se usa: funciona bien.
(con-error '(a a b c c))                       ; ⇒ (a b c)
; Con tramos de dos, también: guarda uno y saltea los dos.
(con-error '(a a a b))                         ; ⇒ (a a b)
; Con un tramo de tres, guarda la primera a, saltea las dos primeras, y la tercera a empieza de nuevo: queda repetida.
(con-error '(1 1 1 1))                         ; ⇒ (1 1)
; Con cuatro, dos tramos de dos: un 1 por cada uno.
;;; clasificar
; opciones: con cualquier lista, con las que no tienen tramos de más de dos, con las que no tienen repetidos, con ninguna
"¿Con qué listas da el resultado correcto la versión con error?" ; ⇒ con las que no tienen tramos de más de dos
; Un tramo de dos se reduce bien, porque la versión guarda uno y saltea los dos; uno de tres o más deja más de una copia.
