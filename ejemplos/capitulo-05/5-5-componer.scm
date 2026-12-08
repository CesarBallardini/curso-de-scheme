; fuentes: FRSF-fos-composicion, ML-6-ej6, L6-ej22, MK-AP-1..13
; componer recibe dos funciones y devuelve una tercera: la que aplica
; primero g y después f al resultado. Se lee «f después de g».

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; El orden importa: la de la derecha se aplica primero.
((componer cuadrado sucesor) 4)                ; ⇒ 25
((componer sucesor cuadrado) 4)                ; ⇒ 17

; Una composición es una función como cualquier otra: se le puede dar
; un nombre con define, sin escribir su parámetro.
; firma: (lista-de a) -> booleano
(define vacia? (componer zero? length))

(vacia? '())                                   ; ⇒ #t
(vacia? '(a b c))                              ; ⇒ #f

; cadr es car después de cdr.
; firma: (lista-de a) -> a
(define segundo (componer car cdr))

(segundo '(sol luna mar))                      ; ⇒ luna

; Tres funciones: da lo mismo cuál par se compone primero.
((componer sucesor (componer cuadrado abs)) -3)
                                               ; ⇒ 10
((componer (componer sucesor cuadrado) abs) -3)
                                               ; ⇒ 10

; Tuberías. Con filtrar, de la sección 5.4, y las secciones de la 5.3,
; una consulta es una cadena de funciones que se leen de derecha a
; izquierda.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; Un cliente es un par (nombre . saldo), como en 5-4-filtrar.
(define clientes '((ana . 1200) (beto . -300) (carla . 0) (dario . -50)))

; Un deudor tiene el saldo negativo: negative? después de cdr.
; firma: (par-de simbolo numero) -> booleano
(define deudor? (componer negative? cdr))

(deudor? '(beto . -300))                       ; ⇒ #t

; Los nombres de los deudores: primero filtrar, después map car.
; firma: (lista-de (par-de simbolo numero)) -> (lista-de simbolo)
(define nombres-de-deudores
  (componer (seccion-izquierda map car)
            (seccion-izquierda filtrar deudor?)))

(nombres-de-deudores clientes)                 ; ⇒ (beto dario)

; Lo que se debe en total: filtrar, quedarse con los saldos, sumarlos.
; firma: (lista-de (par-de simbolo numero)) -> numero
(define deuda-total
  (componer (seccion-izquierda apply +)
            (componer (seccion-izquierda map cdr)
                      (seccion-izquierda filtrar deudor?))))

(deuda-total clientes)                         ; ⇒ -350
(deuda-total '((eva . 10)))                    ; ⇒ 0
