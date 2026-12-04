; fuentes: CS2500-F17-Ex1-5
;;; propuesto
; Un perro es una lista (nombre velocidad), en kilómetros por hora. Un
; trineo es una lista (tope perros): la velocidad más alta que aguanta el
; trineo y la lista de los perros que lo tiran.
; velocidad-maxima: la velocidad máxima del trineo, que es la menor entre
; su tope y las velocidades de sus perros: el trineo va tan rápido como el
; más lento. Sin perros, es el tope.
; (velocidad-maxima trineo-del-sur) ; ⇒ 32

(define trineo-del-sur
  (list 40 '((rayo 32) (nieve 45) (lobo 38))))

; firma: trineo -> numero
(define (velocidad-maxima trineo)
  ...)
;;; solucion
(define trineo-del-sur
  (list 40 '((rayo 32) (nieve 45) (lobo 38))))

; menor-velocidad: la menor entre cota y las velocidades de los perros.
; firma: numero (lista-de perro) -> numero
(define (menor-velocidad cota perros)
  (if (null? perros)
      cota
      (min (car (cdr (car perros)))
           (menor-velocidad cota (cdr perros)))))

; firma: trineo -> numero
(define (velocidad-maxima trineo)
  (menor-velocidad (car trineo) (car (cdr trineo))))
;;; pruebas
(probar "el perro más lento" (velocidad-maxima trineo-del-sur) 32)
(probar "el tope manda" (velocidad-maxima (list 25 '((rayo 32) (nieve 45)))) 25)
(probar "sin perros, el tope" (velocidad-maxima (list 40 '())) 40)
(probar "un perro" (velocidad-maxima (list 40 '((lobo 38)))) 38)
(probar "empate entre el tope y un perro" (velocidad-maxima (list 30 '((sol 30) (luna 50)))) 30)
