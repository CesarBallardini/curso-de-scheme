; fuentes: HtDP2e-ej-494
;;; propuesto
; ordenada-por-insercion, de la sección 3.6, ordena sin acumulador.
; ordenada-sobre: la otra manera, con un acumulador. Los elementos de l
; se insertan de a uno, en orden, en ordenados, que empieza vacía.
; Invariante: ordenados está ordenada, y el resultado es la lista ordenada
; de los elementos de ordenados y de l.
; ordenada-con-acumulador: l ordenada, con ordenada-sobre.
; (ordenada-con-acumulador '(7 2 9 4 2)) ; ⇒ (2 2 4 7 9)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (ordenada-sobre l ordenados)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-con-acumulador l)
  ...)
;;; solucion
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; Invariante: ordenados está ordenada, y el resultado es la lista ordenada
; de los elementos de ordenados y de l.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (ordenada-sobre l ordenados)
  (if (null? l)
      ordenados
      (ordenada-sobre (cdr l) (insertado-en-orden (car l) ordenados))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-con-acumulador l)
  (ordenada-sobre l '()))
;;; pruebas
(probar "desordenada" (ordenada-con-acumulador '(7 2 9 4 2)) '(2 2 4 7 9))
(probar "ya ordenada" (ordenada-con-acumulador '(1 2 3)) '(1 2 3))
(probar "al revés" (ordenada-con-acumulador '(3 2 1)) '(1 2 3))
(probar "la vacía" (ordenada-con-acumulador '()) '())
(probar "como la de la sección"
        (ordenada-con-acumulador '(5 -1 8 0 3 3 12 -7))
        (ordenada-por-insercion '(5 -1 8 0 3 3 12 -7)))
(probar "ordenada-sobre con algo ya ordenado"
        (ordenada-sobre '(4 1) '(2 3 9)) '(1 2 3 4 9))
(probar "como sort" (ordenada-con-acumulador '(10 9 8 7 6 5 4 3 2 1))
        (sort '(10 9 8 7 6 5 4 3 2 1) <))
;;; clasificar
; opciones: necesario, innecesario
"¿Le hace falta un acumulador a ordenada-por-insercion para ser correcta?" ; ⇒ innecesario
; La plantilla ya resuelve el problema: el resto ordenado más una inserción. Ningún dato de lo ya recorrido hace falta para tratar el primero, que es la señal de que se necesita un acumulador.
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera ordenada-por-insercion?"  ; ⇒ recursivo
; Cada llamada espera el resto ordenado para insertar su primero: las inserciones quedan pendientes.
"¿Qué proceso genera ordenada-sobre, sin contar el que genera insertado-en-orden?" ; ⇒ iterativo
; La llamada a ordenada-sobre es la última cosa que se hace: está en posición de cola. La inserción se hace antes, como argumento.
