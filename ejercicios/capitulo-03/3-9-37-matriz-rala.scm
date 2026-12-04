; fuentes: FRSF-parcial-2C2018-ej4, FRSF-guia2-ej34
;;; propuesto
; Una matriz se escribe como lista de filas, y cada fila como lista de
; números; filas y columnas se numeran desde 1. Si casi todos sus
; elementos son 0, es una matriz rala, y conviene guardar solo los otros
; en una tabla ((fila columna) . valor).
; compacta: la tabla de los elementos distintos de 0 de una matriz, en
; el orden de las filas y, dentro de cada fila, de las columnas.
; elemento: el valor de la fila y la columna en una matriz compacta, 0
; si la tabla no lo tiene.
; con-elemento: una matriz compacta nueva con ese valor en esa fila y
; esa columna, en cualquier orden; si el valor es 0, sin su par.
; valor-de, sin-clave y sobrescrita, de la sección, ya están escritas.
; (compacta horas-extra) ; ⇒ (((1 3) . 2) ((3 1) . 3) ((3 5) . 1) ((4 4) . 4))
; (elemento (compacta horas-extra) 3 5) ; ⇒ 1

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Las horas extra de cuatro empleados (filas) en los cinco días de una
; semana (columnas).
(define horas-extra
  '((0 0 2 0 0)
    (0 0 0 0 0)
    (3 0 0 0 1)
    (0 0 0 4 0)))

; firma: (lista-de (lista-de numero)) -> (tabla-de (lista natural natural) numero)
(define (compacta matriz)
  ...)

; firma: (tabla-de (lista natural natural) numero) natural natural -> numero
(define (elemento rala fila columna)
  ...)

; firma: (tabla-de (lista natural natural) numero) natural natural numero
;        -> (tabla-de (lista natural natural) numero)
(define (con-elemento rala fila columna valor)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

(define horas-extra
  '((0 0 2 0 0)
    (0 0 0 0 0)
    (3 0 0 0 1)
    (0 0 0 4 0)))

; fila-compacta: los pares de los elementos distintos de 0 de la fila i,
; cuyo primer elemento está en la columna j.
; firma: (lista-de numero) natural natural -> (tabla-de (lista natural natural) numero)
(define (fila-compacta fila i j)
  (cond ((null? fila) '())
        ((= (car fila) 0) (fila-compacta (cdr fila) i (+ j 1)))
        (else (cons (cons (list i j) (car fila))
                    (fila-compacta (cdr fila) i (+ j 1))))))

; filas-compactas: los pares de las filas, la primera de las cuales es
; la fila i.
; firma: (lista-de (lista-de numero)) natural -> (tabla-de (lista natural natural) numero)
(define (filas-compactas filas i)
  (if (null? filas)
      '()
      (append (fila-compacta (car filas) i 1)
              (filas-compactas (cdr filas) (+ i 1)))))

; firma: (lista-de (lista-de numero)) -> (tabla-de (lista natural natural) numero)
(define (compacta matriz)
  (filas-compactas matriz 1))

; La clave es la lista (fila columna); lo que falta vale 0.
; firma: (tabla-de (lista natural natural) numero) natural natural -> numero
(define (elemento rala fila columna)
  (valor-de (list fila columna) rala 0))

; Un 0 no se guarda: se quita el par, si estaba. Otro valor reemplaza al
; viejo o se agrega.
; firma: (tabla-de (lista natural natural) numero) natural natural numero
;        -> (tabla-de (lista natural natural) numero)
(define (con-elemento rala fila columna valor)
  (if (= valor 0)
      (sin-clave (list fila columna) rala)
      (sobrescrita (list fila columna) valor rala)))
;;; alternativa sin-append
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

(define horas-extra
  '((0 0 2 0 0)
    (0 0 0 0 0)
    (3 0 0 0 1)
    (0 0 0 4 0)))

; Como pares-delante del ejercicio 3-8-23: los pares de la fila van
; delante de resto, sin concatenar.
; firma: (lista-de numero) natural natural (tabla-de (lista natural natural) numero)
;        -> (tabla-de (lista natural natural) numero)
(define (fila-delante fila i j resto)
  (cond ((null? fila) resto)
        ((= (car fila) 0) (fila-delante (cdr fila) i (+ j 1) resto))
        (else (cons (cons (list i j) (car fila))
                    (fila-delante (cdr fila) i (+ j 1) resto)))))

; firma: (lista-de (lista-de numero)) natural -> (tabla-de (lista natural natural) numero)
(define (filas-compactas filas i)
  (if (null? filas)
      '()
      (fila-delante (car filas) i 1 (filas-compactas (cdr filas) (+ i 1)))))

; firma: (lista-de (lista-de numero)) -> (tabla-de (lista natural natural) numero)
(define (compacta matriz)
  (filas-compactas matriz 1))

; firma: (tabla-de (lista natural natural) numero) natural natural -> numero
(define (elemento rala fila columna)
  (valor-de (list fila columna) rala 0))

; firma: (tabla-de (lista natural natural) numero) natural natural numero
;        -> (tabla-de (lista natural natural) numero)
(define (con-elemento rala fila columna valor)
  (if (= valor 0)
      (sin-clave (list fila columna) rala)
      (sobrescrita (list fila columna) valor rala)))
;;; pruebas
(define (posicion-anterior? a b)
  (or (< (car (car a)) (car (car b)))
      (and (= (car (car a)) (car (car b)))
           (< (car (cdr (car a))) (car (cdr (car b)))))))
(probar "la forma compacta"
        (compacta horas-extra)
        '(((1 3) . 2) ((3 1) . 3) ((3 5) . 1) ((4 4) . 4)))
(probar "todo en cero" (compacta '((0 0) (0 0))) '())
(probar "la matriz vacía" (compacta '()) '())
(probar "una matriz de un elemento" (compacta '((5))) '(((1 1) . 5)))
(probar "una fila con todo" (compacta '((7 8))) '(((1 1) . 7) ((1 2) . 8)))
(probar "leer un elemento" (elemento (compacta horas-extra) 3 5) 1)
(probar "leer un cero" (elemento (compacta horas-extra) 2 2) 0)
(probar "leer fuera de la matriz" (elemento (compacta horas-extra) 9 9) 0)
(probar "escribir un valor nuevo"
        (elemento (con-elemento (compacta horas-extra) 2 2 7) 2 2)
        7)
(probar "escribir un valor nuevo agrega un par"
        (length (con-elemento (compacta horas-extra) 2 2 7))
        5)
(probar "reemplazar un valor"
        (sort (con-elemento (compacta horas-extra) 4 4 6) posicion-anterior?)
        '(((1 3) . 2) ((3 1) . 3) ((3 5) . 1) ((4 4) . 6)))
(probar "escribir un cero quita el par"
        (sort (con-elemento (compacta horas-extra) 1 3 0) posicion-anterior?)
        '(((3 1) . 3) ((3 5) . 1) ((4 4) . 4)))
(probar "un cero donde ya había cero"
        (length (con-elemento (compacta horas-extra) 2 4 0))
        4)
(probar "la matriz vieja no cambia"
        (let ((rala (compacta horas-extra)))
          (list (elemento (con-elemento rala 1 3 9) 1 3) (elemento rala 1 3)))
        '(9 2))
