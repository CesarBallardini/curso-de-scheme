; fuentes: DP-3.1-4
;;; propuesto
; nombre-del-dia: de un número de 1 a 7 al nombre del día, con el lunes
; como día 1, por enumeración con case.
; habil?: responde si el día número n es de lunes a viernes, por casos.
; (nombre-del-dia 3) ; ⇒ "miércoles"

; firma: numero -> cadena
(define (nombre-del-dia n)
  ...)

; firma: numero -> booleano
(define (habil? n)
  ...)
;;; solucion
; firma: numero -> cadena
(define (nombre-del-dia n)
  (case n
    ((1) "lunes")
    ((2) "martes")
    ((3) "miércoles")
    ((4) "jueves")
    ((5) "viernes")
    ((6) "sábado")
    ((7) "domingo")))

; firma: numero -> booleano
(define (habil? n)
  (<= 1 n 5))
;;; alternativa habil-por-enumeracion
; firma: numero -> cadena
(define (nombre-del-dia n)
  (case n
    ((1) "lunes")
    ((2) "martes")
    ((3) "miércoles")
    ((4) "jueves")
    ((5) "viernes")
    ((6) "sábado")
    ((7) "domingo")))

; firma: numero -> booleano
(define (habil? n)
  (case n
    ((1 2 3 4 5) #t)
    ((6 7) #f)))
;;; pruebas
(probar "(nombre-del-dia 3)" (nombre-del-dia 3) "miércoles")
(probar "el primero" (nombre-del-dia 1) "lunes")
(probar "el último" (nombre-del-dia 7) "domingo")
(probar "el sábado" (nombre-del-dia 6) "sábado")
(probar "(habil? 1)" (habil? 1) #t)
(probar "(habil? 5)" (habil? 5) #t)
(probar "(habil? 6)" (habil? 6) #f)
(probar "(habil? 7)" (habil? 7) #f)
