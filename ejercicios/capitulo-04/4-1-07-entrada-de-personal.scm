; fuentes: Q1-7, Q1-8, FA02-Q1-10, Q1-6, FA02-Q1-9, HtDP2e-ej-69, HtDP2e-ej-68
;;; propuesto
; Una entrada de personal es una lista de tres elementos: la lista del
; apellido y los nombres de pila, el salario y el puesto, como
; (("Ferro" "Ana" "Lucía") 520000 contadora).
; Escribir el constructor y los selectores:
; - crea-entrada, que recibe el apellido, la lista de nombres de pila,
;   el salario y el puesto;
; - entrada-apellido, entrada-nombres (la lista de nombres de pila),
;   entrada-salario y entrada-puesto.
; Después, con los selectores, primer-nombre: el primero de los nombres
; de pila.
; (crea-entrada "Ferro" '("Ana" "Lucía") 520000 'contadora)
; ; ⇒ (("Ferro" "Ana" "Lucía") 520000 contadora)
; (primer-nombre (crea-entrada "Ferro" '("Ana" "Lucía") 520000 'contadora))
; ; ⇒ "Ana"

; firma: cadena (lista-de cadena) natural simbolo -> entrada
(define (crea-entrada apellido nombres salario puesto)
  ...)

; firma: entrada -> cadena
(define (entrada-apellido e)
  ...)

; firma: entrada -> (lista-de cadena)
(define (entrada-nombres e)
  ...)

; firma: entrada -> natural
(define (entrada-salario e)
  ...)

; firma: entrada -> simbolo
(define (entrada-puesto e)
  ...)

; firma: entrada -> cadena
(define (primer-nombre e)
  ...)
;;; solucion
; El apellido y los nombres van juntos en una lista, el primer elemento
; de la entrada.
; firma: cadena (lista-de cadena) natural simbolo -> entrada
(define (crea-entrada apellido nombres salario puesto)
  (list (cons apellido nombres) salario puesto))

; firma: entrada -> cadena
(define (entrada-apellido e)
  (car (car e)))

; firma: entrada -> (lista-de cadena)
(define (entrada-nombres e)
  (cdr (car e)))

; firma: entrada -> natural
(define (entrada-salario e)
  (car (cdr e)))

; firma: entrada -> simbolo
(define (entrada-puesto e)
  (car (cdr (cdr e))))

; Los nombres de pila son una lista: car sobre ella no rompe la regla de
; oro, porque no mira adentro de la entrada.
; firma: entrada -> cadena
(define (primer-nombre e)
  (car (entrada-nombres e)))
;;; pruebas
(define ana (crea-entrada "Ferro" '("Ana" "Lucía") 520000 'contadora))
(define bruno (crea-entrada "Ríos" '("Bruno") 380000 'cadete))

(probar "la representación" ana '(("Ferro" "Ana" "Lucía") 520000 contadora))
(probar "con un solo nombre" bruno '(("Ríos" "Bruno") 380000 cadete))
(probar "el apellido" (entrada-apellido ana) "Ferro")
(probar "los nombres de pila" (entrada-nombres ana) '("Ana" "Lucía"))
(probar "un solo nombre de pila" (entrada-nombres bruno) '("Bruno"))
(probar "el salario" (entrada-salario ana) 520000)
(probar "el puesto" (entrada-puesto bruno) 'cadete)
(probar "el primer nombre" (primer-nombre ana) "Ana")
(probar "el primer nombre de quien tiene uno" (primer-nombre bruno) "Bruno")
(probar "una entrada escrita a mano"
        (list (entrada-apellido '(("Sosa" "Juan" "Pablo" "María") 410000 chofer))
              (entrada-puesto '(("Sosa" "Juan" "Pablo" "María") 410000 chofer)))
        '("Sosa" chofer))
;;; contexto
(define e '(("Ferro" "Ana" "Lucía") 520000 contadora))
;;; escribir
; ? El salario de e, solo con car y cdr.
(car (cdr e))
; El salario es el segundo elemento: el car del cdr.
; ? El puesto de e, solo con car y cdr.
(car (cdr (cdr e)))
; El tercer elemento: dos cdr para llegar a su par, y un car.
; ? El apellido de e, solo con car y cdr.
(car (car e))
; El car de e es la lista del apellido y los nombres; su car es el apellido.
; ? La lista de los nombres de pila de e, solo con car y cdr.
(cdr (car e))
; Todo lo que sigue al apellido en esa lista: ("Ana" "Lucía").
; ? El segundo nombre de pila de e, solo con car y cdr.
(car (cdr (cdr (car e))))
; El tercer elemento de la lista de nombres: (car (cdr (cdr (car e)))), que también se escribe (caddr (car e)).
