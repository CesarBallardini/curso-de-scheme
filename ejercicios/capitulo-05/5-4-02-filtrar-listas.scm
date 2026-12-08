; fuentes: ML-6.41, ML-6.42, ML-6.43, NAV-9.5, UNAM-P2-E2
;;; contexto
; filtrar, alguno? y todos?, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; Las compras de cada día de la semana; el martes y el jueves no hubo.
(define compras '((pan leche) () (yerba) () (queso pan fideos)))

; Lecturas de un sensor, en grados enteros.
(define lecturas '(4 0 -3 0 0 12 7 0 -1))

; Cada comisión es el conjunto de los estudiantes que la eligieron.
(define comisiones '((ana dario) () (bruno) (carla eva fabian) ()))

; Tres días sin ninguna compra.
(define feriados '(() () ()))

; Una lista con datos de todos los tipos.
(define mezcla '(7 "siete" siete (7) 1/2 "" nada (a . b) #t -3))
;;; escribir
; Ninguna respuesta lleva recursión: cada una es una sola expresión
; con filtrar, alguno? o todos?, y lo que haga falta de R5RS.
; ? Las listas no vacías de compras.
(filtrar pair? compras)
; Una lista no vacía es un par: pair? es la pregunta, ya escrita. (lambda (l) (not (null? l))) dice lo mismo, con más palabras.
; ? Cuántos ceros tiene lecturas.
(length (filtrar zero? lecturas))
; Primero se separan los ceros, (0 0 0 0), y después se cuentan. (lambda (x) (= x 0)) sirve igual que zero?.
; ? Cuántas lecturas no son cero.
(length (filtrar (lambda (x) (not (zero? x))) lecturas))
; La pregunta al revés: la lambda niega la de la fila anterior. Las dos cuentas suman el largo de lecturas, 9.
; ? Los conjuntos no vacíos de comisiones.
(filtrar pair? comisiones)
; La misma expresión que para las compras: a filtrar no le importa que cada elemento sea un conjunto, porque un conjunto es una lista y el vacío es ().
; ? Cuántas comisiones quedaron vacías.
(length (filtrar null? comisiones))
; Ahora la pregunta es null?: se cuentan los vacíos.
; ? ¿Todas las listas de compras están vacías?
(todos? null? compras)
; El lunes hubo compras: la primera lista ya no es vacía, y todos? responde #f sin mirar el resto.
; ? ¿Todas las listas de feriados están vacías?
(todos? null? feriados)
; Los tres días son (): todos cumplen null?.
; ? ¿Hay algún día sin compras?
(alguno? null? compras)
; El martes: alguno? se detiene en la segunda lista.
; ? Los símbolos de mezcla.
(filtrar symbol? mezcla)
; siete y nada. Un booleano no es un símbolo, aunque #t se escriba con letras, y una cadena tampoco.
; ? Las cadenas de mezcla.
(filtrar string? mezcla)
; "siete" y la cadena vacía, que también es una cadena.
; ? Los números de mezcla.
(filtrar number? mezcla)
; 7, 1/2 y -3: los racionales también son números.
; ? Los pares de mezcla.
(filtrar pair? mezcla)
; (7) es una lista de un elemento, que es un par, y (a . b) es un par con punto: los dos pasan.
