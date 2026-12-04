; fuentes: HtDP2e-ej-388, HtDP2e-ej-389, UA-P04-E1b, UA-P04-E3b
;;; propuesto
; salarios: un empleado es una lista (nombre tarifa); de la lista de
; empleados y la de horas trabajadas, en el mismo orden, la lista de
; listas (nombre monto).
; agenda: de una lista de nombres y la de sus teléfonos, en el mismo
; orden, la lista de registros (nombre telefono).
; elegidas-por-largo: de dos listas de cadenas, posición a posición, la
; más larga de las dos (la de la primera lista si empatan); si una lista
; es más larga, sus cadenas de más se agregan al final.
; apareados-positivos: de una lista de símbolos y una de números, del
; mismo largo, las listas (simbolo numero) con el número mayor que 0.
; (salarios '((ana 2000) (beto 1500)) '(10 4)) ; ⇒ ((ana 20000) (beto 6000))
; (elegidas-por-largo '("sol" "mar") '("luna" "rio" "lago")) ; ⇒ ("luna" "mar" "lago")
; (apareados-positivos '(a b c) '(3 0 -1)) ; ⇒ ((a 3))

; firma: (lista-de empleado) (lista-de numero) -> (lista-de (lista simbolo numero))
(define (salarios empleados horas)
  ...)

; firma: (lista-de simbolo) (lista-de cadena) -> (lista-de (lista simbolo cadena))
(define (agenda nombres telefonos)
  ...)

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de cadena)
(define (elegidas-por-largo l1 l2)
  ...)

; firma: (lista-de simbolo) (lista-de numero) -> (lista-de (lista simbolo numero))
(define (apareados-positivos simbolos numeros)
  ...)
;;; solucion
; firma: (lista-de empleado) (lista-de numero) -> (lista-de (lista simbolo numero))
(define (salarios empleados horas)
  (if (null? empleados)
      '()
      (cons (list (car (car empleados))
                  (* (car (cdr (car empleados))) (car horas)))
            (salarios (cdr empleados) (cdr horas)))))

; firma: (lista-de simbolo) (lista-de cadena) -> (lista-de (lista simbolo cadena))
(define (agenda nombres telefonos)
  (if (null? nombres)
      '()
      (cons (list (car nombres) (car telefonos))
            (agenda (cdr nombres) (cdr telefonos)))))

; firma: cadena cadena -> cadena
(define (elegida a b)
  (if (>= (string-length a) (string-length b)) a b))

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de cadena)
(define (elegidas-por-largo l1 l2)
  (cond ((null? l1) l2)
        ((null? l2) l1)
        (else (cons (elegida (car l1) (car l2))
                    (elegidas-por-largo (cdr l1) (cdr l2))))))

; firma: (lista-de simbolo) (lista-de numero) -> (lista-de (lista simbolo numero))
(define (apareados-positivos simbolos numeros)
  (cond ((null? simbolos) '())
        ((> (car numeros) 0)
         (cons (list (car simbolos) (car numeros))
               (apareados-positivos (cdr simbolos) (cdr numeros))))
        (else (apareados-positivos (cdr simbolos) (cdr numeros)))))
;;; pruebas
(probar "salarios" (salarios '((ana 2000) (beto 1500)) '(10 4)) '((ana 20000) (beto 6000)))
(probar "salarios de nadie" (salarios '() '()) '())
(probar "agenda" (agenda '(ana beto) '("4551234" "4329876")) '((ana "4551234") (beto "4329876")))
(probar "agenda vacía" (agenda '() '()) '())
(probar "elegidas" (elegidas-por-largo '("sol" "mar") '("luna" "rio" "lago")) '("luna" "mar" "lago"))
(probar "elegidas, la primera más larga" (elegidas-por-largo '("a" "bb" "c") '("xx")) '("xx" "bb" "c"))
(probar "elegidas, una vacía" (elegidas-por-largo '() '("a")) '("a"))
(probar "apareados" (apareados-positivos '(a b c) '(3 0 -1)) '((a 3)))
(probar "apareados todos" (apareados-positivos '(x y) '(1 2)) '((x 1) (y 2)))
(probar "apareados ninguno" (apareados-positivos '() '()) '())
