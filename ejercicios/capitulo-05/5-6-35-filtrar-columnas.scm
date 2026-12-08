; fuentes: HtDP2e-ej-407
;;; propuesto
; Una tabla es una lista de filas del mismo largo; la primera es el
; encabezado, con el nombre (un símbolo) de cada columna. Sin recursión,
; salvo en A:
; A. plegar-derecha-dos: el plegado por la derecha de dos listas del
;    mismo largo a la vez. f recibe el primero de l1, el primero de l2 y
;    el resultado de plegar los restos; inicial es el valor de dos listas
;    vacías.
; B. fila-filtrada: las celdas de fila cuya marca, en la misma posición
;    de la lista de booleanos marcas, es #t, en su orden. Con
;    plegar-derecha-dos.
; C. proyeccion: la tabla con solo las columnas cuyo nombre está en la
;    lista columnas, en el orden de la tabla, encabezado incluido. Las
;    marcas se calculan una sola vez, a partir del encabezado.
; (plegar-derecha-dos (lambda (x y r) (+ (* x y) r)) 0 '(1 2 3) '(4 5 6)) ; ⇒ 32
; (fila-filtrada '("ana" 19 a #t) '(#t #f #f #t))   ; ⇒ ("ana" #t)
; (proyeccion alumnos '(nombre presente))
; ; ⇒ ((nombre presente) ("ana" #t) ("bruno" #f) ("carla" #t))

(define alumnos
  '((nombre edad comision presente)
    ("ana" 19 a #t)
    ("bruno" 22 b #f)
    ("carla" 20 a #t)))

; De la sección 3.2.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (a b c -> c) c (lista-de a) (lista-de b) -> c
(define (plegar-derecha-dos f inicial l1 l2)
  ...)

; firma: (lista-de a) (lista-de booleano) -> (lista-de a)
(define (fila-filtrada fila marcas)
  ...)

; firma: (lista-de (lista-de a)) (lista-de simbolo) -> (lista-de (lista-de a))
(define (proyeccion tabla columnas)
  ...)
;;; solucion
(define alumnos
  '((nombre edad comision presente)
    ("ana" 19 a #t)
    ("bruno" 22 b #f)
    ("carla" 20 a #t)))

; De la sección 3.2.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; plegar-derecha, con los dos primeros a la vez y los dos restos a la vez.
; firma: (a b c -> c) c (lista-de a) (lista-de b) -> c
(define (plegar-derecha-dos f inicial l1 l2)
  (if (null? l1)
      inicial
      (f (car l1) (car l2)
         (plegar-derecha-dos f inicial (cdr l1) (cdr l2)))))

; Una celda queda delante de lo que quedó del resto si su marca es #t.
; firma: (lista-de a) (lista-de booleano) -> (lista-de a)
(define (fila-filtrada fila marcas)
  (plegar-derecha-dos (lambda (celda marca resto)
                        (if marca (cons celda resto) resto))
                      '()
                      fila
                      marcas))

; Las marcas salen del encabezado, una vez. El encabezado es una fila
; más: filtrado con las mismas marcas, da el encabezado nuevo.
; firma: (lista-de (lista-de a)) (lista-de simbolo) -> (lista-de (lista-de a))
(define (proyeccion tabla columnas)
  (let ((marcas (map (lambda (nombre) (pertenece? nombre columnas))
                     (car tabla))))
    (map (lambda (fila) (fila-filtrada fila marcas)) tabla)))
;;; alternativa fundida
(define alumnos
  '((nombre edad comision presente)
    ("ana" 19 a #t)
    ("bruno" 22 b #f)
    ("carla" 20 a #t)))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (a b c -> c) c (lista-de a) (lista-de b) -> c
(define (plegar-derecha-dos f inicial l1 l2)
  (if (null? l1)
      inicial
      (f (car l1) (car l2)
         (plegar-derecha-dos f inicial (cdr l1) (cdr l2)))))

; firma: (lista-de a) (lista-de booleano) -> (lista-de a)
(define (fila-filtrada fila marcas)
  (plegar-derecha-dos (lambda (celda marca resto)
                        (if marca (cons celda resto) resto))
                      '()
                      fila
                      marcas))

; La proyección de una fila, fundida en un solo plegado: cada celda se
; recorre junto con el nombre de su columna, y la pregunta se hace en el
; lugar. Más corta, pero pregunta por cada nombre en cada fila.
; firma: (lista-de (lista-de a)) (lista-de simbolo) -> (lista-de (lista-de a))
(define (proyeccion tabla columnas)
  (map (lambda (fila)
         (plegar-derecha-dos (lambda (celda nombre resto)
                               (if (pertenece? nombre columnas)
                                   (cons celda resto)
                                   resto))
                             '()
                             fila
                             (car tabla)))
       tabla))
;;; pruebas
(probar "A: el producto interno"
        (plegar-derecha-dos (lambda (x y r) (+ (* x y) r)) 0 '(1 2 3) '(4 5 6))
        32)
(probar "A: list muestra el orden de los argumentos"
        (plegar-derecha-dos list 'fin '(1 2) '(a b))
        '(1 a (2 b fin)))
(probar "A: los pares de las dos listas"
        (plegar-derecha-dos (lambda (x y r) (cons (cons x y) r)) '() '(a b) '(1 2))
        '((a . 1) (b . 2)))
(probar "A: dos listas vacías" (plegar-derecha-dos + 'nada '() '()) 'nada)
(probar "A: la resta va de derecha a izquierda"
        (plegar-derecha-dos (lambda (x y r) (- (+ x y) r)) 0 '(10 1) '(5 2))
        12)
(probar "B: dos celdas de cuatro" (fila-filtrada '("ana" 19 a #t) '(#t #f #f #t)) '("ana" #t))
(probar "B: ninguna marca" (fila-filtrada '(1 2 3) '(#f #f #f)) '())
(probar "B: todas las marcas" (fila-filtrada '(x y) '(#t #t)) '(x y))
(probar "B: una fila vacía" (fila-filtrada '() '()) '())
(probar "C: dos columnas"
        (proyeccion alumnos '(nombre presente))
        '((nombre presente) ("ana" #t) ("bruno" #f) ("carla" #t)))
(probar "C: en el orden de la tabla"
        (proyeccion alumnos '(comision nombre))
        '((nombre comision) ("ana" a) ("bruno" b) ("carla" a)))
(probar "C: una columna" (proyeccion alumnos '(edad)) '((edad) (19) (22) (20)))
(probar "C: todas las columnas"
        (proyeccion alumnos '(presente comision edad nombre))
        alumnos)
(probar "C: ninguna columna" (proyeccion alumnos '()) '(() () () ()))
(probar "C: un nombre que no es columna" (proyeccion alumnos '(nota edad)) '((edad) (19) (22) (20)))
(probar "C: una tabla con solo el encabezado"
        (proyeccion '((sabor precio)) '(precio))
        '((precio)))
