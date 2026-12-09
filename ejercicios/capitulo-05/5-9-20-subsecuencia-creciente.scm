; fuentes: PY-fa19-hw07.lis
;;; propuesto
; Una subsecuencia de una lista se obtiene quitándole algunos elementos
; (ninguno, o todos) sin cambiar el orden de los que quedan. Es
; creciente si cada elemento es estrictamente mayor que el anterior.
; A. mayores-que: los elementos de l mayores que x, en el orden de l,
;    con filtrar y una sección, sin recursión propia.
; B. subsecuencia-creciente-maxima: una subsecuencia creciente de l del
;    mayor largo posible. Si hay varias, cualquiera.
; filtrar, seccion-izquierda y argumento-maximo ya están escritas.
; (mayores-que 4 '(7 2 5 4 9)) ; ⇒ (7 5 9)
; (subsecuencia-creciente-maxima '(10 1 2 11 3 4)) ; ⇒ (1 2 3 4)

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; Del ejemplo 5-9-mochila: en un empate, el primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (mayores-que x l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (subsecuencia-creciente-maxima l)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; (seccion-izquierda < x) es la pregunta «¿x es menor que y?».
; firma: numero (lista-de numero) -> (lista-de numero)
(define (mayores-que x l)
  (filtrar (seccion-izquierda < x) l))

; Usar o descartar el primero, como mejor-caja. Si se usa, lo que sigue
; sale de los mayores que él; si se descarta, del resto entero. De las
; dos, la más larga.
; firma: (lista-de numero) -> (lista-de numero)
(define (subsecuencia-creciente-maxima l)
  (if (null? l)
      '()
      (argumento-maximo
       length
       (list (cons (car l)
                   (subsecuencia-creciente-maxima (mayores-que (car l) (cdr l))))
             (subsecuencia-creciente-maxima (cdr l))))))
;;; alternativa generar-y-probar
; Las subsecuencias de una lista son sus subconjuntos, del ejercicio
; 5-2-18, que conservan el orden. Se generan todas, se filtran las
; crecientes y se elige la más larga.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (mayores-que x l)
  (filtrar (seccion-izquierda < x) l))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map (lambda (s) (cons (car l) s)) resto)))))

; firma: (lista-de numero) -> booleano
(define (creciente? l)
  (or (null? l)
      (null? (cdr l))
      (and (< (car l) (cadr l))
           (creciente? (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (subsecuencia-creciente-maxima l)
  (argumento-maximo length (filtrar creciente? (subconjuntos l))))
;;; alternativa sin-argumento-maximo
; La elección entre las dos ramas, escrita con un if: si las dos tienen
; el mismo largo, se queda con la que usa el primero.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (mayores-que x l)
  (filtrar (seccion-izquierda < x) l))

; firma: (lista-de numero) -> (lista-de numero)
(define (subsecuencia-creciente-maxima l)
  (if (null? l)
      '()
      (let ((con-el-primero
             (cons (car l)
                   (subsecuencia-creciente-maxima (mayores-que (car l) (cdr l)))))
            (sin-el-primero (subsecuencia-creciente-maxima (cdr l))))
        (if (>= (length con-el-primero) (length sin-el-primero))
            con-el-primero
            sin-el-primero))))
;;; pruebas
(probar "A: los mayores que 4" (mayores-que 4 '(7 2 5 4 9)) '(7 5 9))
(probar "A: ninguno" (mayores-que 10 '(7 2 5)) '())
(probar "A: de la vacía" (mayores-que 0 '()) '())
(probar "B: de la vacía" (subsecuencia-creciente-maxima '()) '())
(probar "B: una sola posible" (subsecuencia-creciente-maxima '(10 1 2 11 3 4)) '(1 2 3 4))
(probar "B: ya creciente, ella misma"
        (subsecuencia-creciente-maxima '(1 2 3 4 5 6 7 8 9 10))
        '(1 2 3 4 5 6 7 8 9 10))
(probar "B: decreciente, de largo 1"
        (length (subsecuencia-creciente-maxima '(9 7 5 3 1)))
        1)
(probar "B: estrictamente creciente: los iguales no sirven"
        (subsecuencia-creciente-maxima '(2 2 2))
        '(2))
(probar "B: ocho números: largo 4, creciente y subsecuencia"
        (let* ((l '(3 1 4 1 5 9 2 6))
               (r (subsecuencia-creciente-maxima l)))
          (list (length r)
                (let creciente? ((x r))
                  (or (null? x) (null? (cdr x))
                      (and (< (car x) (cadr x)) (creciente? (cdr x)))))
                (let subsecuencia? ((s r) (m l))
                  (cond ((null? s) #t)
                        ((null? m) #f)
                        ((= (car s) (car m)) (subsecuencia? (cdr s) (cdr m)))
                        (else (subsecuencia? s (cdr m)))))))
        '(4 #t #t))
(probar "B: doce números: largo 4, creciente y subsecuencia"
        (let* ((l '(8 3 11 5 1 9 12 4 6 2 10 7))
               (r (subsecuencia-creciente-maxima l)))
          (list (length r)
                (let creciente? ((x r))
                  (or (null? x) (null? (cdr x))
                      (and (< (car x) (cadr x)) (creciente? (cdr x)))))
                (let subsecuencia? ((s r) (m l))
                  (cond ((null? s) #t)
                        ((null? m) #f)
                        ((= (car s) (car m)) (subsecuencia? (cdr s) (cdr m)))
                        (else (subsecuencia? s (cdr m)))))))
        '(4 #t #t))
