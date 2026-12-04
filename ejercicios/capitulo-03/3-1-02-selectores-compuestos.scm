; fuentes: PY-sp23-hw08.cadr-caddr, ML-2.6
;;; propuesto
; segundo: el segundo elemento de una lista; sin-los-dos-primeros: la lista
; sin sus dos primeros elementos; tercero: el tercer elemento. Solo con car
; y cdr, sin cadr, cddr ni caddr.
; (segundo '(lunes martes miercoles)) ; ⇒ martes
; (sin-los-dos-primeros '(lunes martes miercoles jueves)) ; ⇒ (miercoles jueves)
; (tercero '(lunes martes miercoles)) ; ⇒ miercoles

; firma: (lista-de a) -> a
(define (segundo l)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (sin-los-dos-primeros l)
  ...)

; firma: (lista-de a) -> a
(define (tercero l)
  ...)
;;; solucion
; firma: (lista-de a) -> a
(define (segundo l)
  (car (cdr l)))

; firma: (lista-de a) -> (lista-de a)
(define (sin-los-dos-primeros l)
  (cdr (cdr l)))

; firma: (lista-de a) -> a
(define (tercero l)
  (car (sin-los-dos-primeros l)))
;;; alternativa todo-con-car-y-cdr
; firma: (lista-de a) -> a
(define (segundo l)
  (car (cdr l)))

; firma: (lista-de a) -> (lista-de a)
(define (sin-los-dos-primeros l)
  (cdr (cdr l)))

; firma: (lista-de a) -> a
(define (tercero l)
  (car (cdr (cdr l))))
;;; pruebas
(define semana '(lunes martes miercoles jueves viernes))
(probar "segundo, como cadr" (segundo semana) (cadr semana))
(probar "segundo de dos" (segundo '(1 2)) 2)
(probar "segundo que es una lista" (segundo '(a (b c) d)) '(b c))
(probar "sin-los-dos-primeros, como cddr" (sin-los-dos-primeros semana) (cddr semana))
(probar "sin-los-dos-primeros de dos" (sin-los-dos-primeros '(1 2)) '())
(probar "tercero, como caddr" (tercero semana) (caddr semana))
(probar "tercero de tres" (tercero '(1 2 3)) 3)
(probar-error "tercero de una lista de dos" (tercero '(1 2)))
;;; predecir
; Con las primitivas, que hacen lo mismo que las tres funciones.
(cadr '(lunes martes))                         ; ⇒ martes
; La lista tiene dos elementos: alcanza para el segundo.
(cddr '(lunes martes))                         ; ⇒ ()
; Quitar los dos únicos elementos deja la vacía.
(caddr '(lunes martes))                        ; ⇒ error
; El tercero pide el car de la vacía: la lista tiene que tener tres elementos o más.
(caddr '(lunes martes . miercoles))            ; ⇒ error
; Un par con punto: el cdr del cdr es el símbolo miercoles, que no es un par, y no tiene car.
