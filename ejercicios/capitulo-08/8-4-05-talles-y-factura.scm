; fuentes: DP-7.1-1, DP-7.1-2, DP-7.1-5
;;; propuesto
; filtrar y todos?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; pertenece?, de la sección 3.2 (dada).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las tablas con esquema del ejemplo 8-4-tablas-con-esquema (dadas).
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

; seleccion-de-filas, proyeccion-de-columnas y reunion, de los
; ejercicios 8-4-01 y 8-4-02 (dadas).
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las columnas que quedan, en el orden de la tabla; cada fila nueva
; tiene sus celdas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; La fila sin la celda de la posición k.
; firma: natural (lista-de a) -> (lista-de a)
(define (sin-posicion k l)
  (if (= k 0)
      (cdr l)
      (cons (car l) (sin-posicion (- k 1) (cdr l)))))

; Para cada fila de t1, una fila nueva por cada fila de t2 que coincide
; con ella en la columna: la de t1 seguida de la de t2 sin esa celda.
; firma: simbolo tabla tabla -> (tabla o simbolo)
(define (reunion nombre t1 t2)
  (let ((k1 (posicion-de-columna nombre (tabla-esquema t1)))
        (k2 (posicion-de-columna nombre (tabla-esquema t2))))
    (if (and k1 k2)
        (crea-tabla
         (append (tabla-esquema t1) (sin-posicion k2 (tabla-esquema t2)))
         (plegar-derecha
          (lambda (f1 resto)
            (append (map (lambda (f2) (append f1 (sin-posicion k2 f2)))
                         (filtrar (lambda (f2)
                                    (equal? (list-ref f1 k1) (list-ref f2 k2)))
                                  (tabla-filas t2)))
                    resto))
          '()
          (tabla-filas t1)))
        'columna-inexistente)))

; Los talles de cada medida, en centímetros, con los dos extremos
; incluidos: (medida talle desde hasta).
(define talles
  (crea-tabla '(medida talle desde hasta)
              '((pecho s 84 91)
                (pecho m 92 99)
                (pecho l 100 107)
                (pecho xl 108 115)
                (cuello s 36 37)
                (cuello m 38 39)
                (cuello l 40 41)
                (cuello xl 42 43)
                (cintura s 70 77)
                (cintura m 78 85)
                (cintura l 86 93)
                (cintura xl 94 101))))

; Cada prenda, la medida que decide su talle y su precio en pesos.
(define prendas
  (crea-tabla '(prenda medida precio)
              '((campera pecho 58000)
                (buzo pecho 32000)
                (remera pecho 14000)
                (camisa cuello 24000)
                (pantalon cintura 36000))))

; Las medidas de dos clientes, en centímetros.
(define medidas-de-lucia
  (crea-tabla '(medida valor)
              '((pecho 95)
                (cuello 37)
                (cintura 80))))

(define medidas-de-tomas
  (crea-tabla '(medida valor)
              '((pecho 112)
                (cuello 44)
                (cintura 90))))

; A. talle-para: el talle de una medida con un valor, según una tabla de
;    talles, o el símbolo sin-talle si ningún talle de esa medida lo
;    abarca.
;    (talle-para 'pecho 95 talles)                 ; ⇒ m
;    (talle-para 'cuello 44 talles)                ; ⇒ sin-talle
; firma: simbolo natural tabla -> (valor o simbolo)
(define (talle-para medida valor talles)
  ...)

; B. talles-del-cliente: la tabla (medida valor talle) con el talle de
;    cada medida del cliente; una medida que no tiene talle no aparece.
;    Las filas, en cualquier orden. Con una reunión.
;    (talles-del-cliente medidas-de-tomas talles)
;    ; ⇒ ((medida valor talle) (pecho 112 xl) (cintura 90 l)),
;    ;   con las filas en cualquier orden
; firma: tabla tabla -> tabla
(define (talles-del-cliente medidas talles)
  ...)

; C. factura: recibe la compra, una lista de prendas, y devuelve la
;    tabla (prenda talle precio) con una línea por cada prenda de la
;    compra, en su orden, con el talle que le corresponde al cliente por
;    la medida de la prenda. Una prenda que no está en la tabla de
;    prendas, o cuya medida no tiene talle para el cliente, no va.
;    (factura '(campera camisa remera) medidas-de-tomas prendas talles)
;    ; ⇒ ((prenda talle precio) (campera xl 58000) (remera xl 14000))
; firma: (lista-de simbolo) tabla tabla tabla -> tabla
(define (factura compra medidas prendas talles)
  ...)

; D. total-de-factura: la suma de los precios de una factura.
;    (total-de-factura (factura '(campera camisa remera) medidas-de-tomas
;                               prendas talles))
;    ; ⇒ 72000
; firma: tabla -> natural
(define (total-de-factura f)
  ...)
;;; solucion
; filtrar y todos?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; pertenece?, de la sección 3.2 (dada).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las tablas con esquema del ejemplo 8-4-tablas-con-esquema (dadas).
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

; seleccion-de-filas, proyeccion-de-columnas y reunion, de los
; ejercicios 8-4-01 y 8-4-02 (dadas).
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las columnas que quedan, en el orden de la tabla; cada fila nueva
; tiene sus celdas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; La fila sin la celda de la posición k.
; firma: natural (lista-de a) -> (lista-de a)
(define (sin-posicion k l)
  (if (= k 0)
      (cdr l)
      (cons (car l) (sin-posicion (- k 1) (cdr l)))))

; Para cada fila de t1, una fila nueva por cada fila de t2 que coincide
; con ella en la columna: la de t1 seguida de la de t2 sin esa celda.
; firma: simbolo tabla tabla -> (tabla o simbolo)
(define (reunion nombre t1 t2)
  (let ((k1 (posicion-de-columna nombre (tabla-esquema t1)))
        (k2 (posicion-de-columna nombre (tabla-esquema t2))))
    (if (and k1 k2)
        (crea-tabla
         (append (tabla-esquema t1) (sin-posicion k2 (tabla-esquema t2)))
         (plegar-derecha
          (lambda (f1 resto)
            (append (map (lambda (f2) (append f1 (sin-posicion k2 f2)))
                         (filtrar (lambda (f2)
                                    (equal? (list-ref f1 k1) (list-ref f2 k2)))
                                  (tabla-filas t2)))
                    resto))
          '()
          (tabla-filas t1)))
        'columna-inexistente)))

; Los talles de cada medida, en centímetros, con los dos extremos
; incluidos: (medida talle desde hasta).
(define talles
  (crea-tabla '(medida talle desde hasta)
              '((pecho s 84 91)
                (pecho m 92 99)
                (pecho l 100 107)
                (pecho xl 108 115)
                (cuello s 36 37)
                (cuello m 38 39)
                (cuello l 40 41)
                (cuello xl 42 43)
                (cintura s 70 77)
                (cintura m 78 85)
                (cintura l 86 93)
                (cintura xl 94 101))))

; Cada prenda, la medida que decide su talle y su precio en pesos.
(define prendas
  (crea-tabla '(prenda medida precio)
              '((campera pecho 58000)
                (buzo pecho 32000)
                (remera pecho 14000)
                (camisa cuello 24000)
                (pantalon cintura 36000))))

; Las medidas de dos clientes, en centímetros.
(define medidas-de-lucia
  (crea-tabla '(medida valor)
              '((pecho 95)
                (cuello 37)
                (cintura 80))))

(define medidas-de-tomas
  (crea-tabla '(medida valor)
              '((pecho 112)
                (cuello 44)
                (cintura 90))))

; firma: simbolo natural tabla -> (valor o simbolo)
(define (talle-para medida valor talles)
  (let ((abarcan (seleccion-de-filas
                  (lambda (esquema fila)
                    (and (eq? (valor-en-columna 'medida esquema fila) medida)
                         (<= (valor-en-columna 'desde esquema fila)
                             valor
                             (valor-en-columna 'hasta esquema fila))))
                  talles)))
    (if (null? (tabla-filas abarcan))
        'sin-talle
        (valor-en-columna 'talle (tabla-esquema abarcan) (car (tabla-filas abarcan))))))

; La reunión pega a cada medida del cliente todos los talles de esa
; medida; la selección deja el que abarca el valor.
; firma: tabla tabla -> tabla
(define (talles-del-cliente medidas talles)
  (proyeccion-de-columnas
   '(medida valor talle)
   (seleccion-de-filas (lambda (esquema fila)
                         (<= (valor-en-columna 'desde esquema fila)
                             (valor-en-columna 'valor esquema fila)
                             (valor-en-columna 'hasta esquema fila)))
                       (reunion 'medida medidas talles))))

; Para cada prenda de la compra, su fila de prendas reunida por medida
; con los talles del cliente: a lo sumo una fila, de esquema
; (prenda medida precio valor talle).
; firma: (lista-de simbolo) tabla tabla tabla -> tabla
(define (factura compra medidas prendas talles)
  (let ((del-cliente (talles-del-cliente medidas talles)))
    (crea-tabla
     '(prenda talle precio)
     (plegar-derecha
      (lambda (prenda resto)
        (let ((linea (reunion 'medida
                              (seleccion-de-filas (columna-igual-a 'prenda prenda) prendas)
                              del-cliente)))
          (if (null? (tabla-filas linea))
              resto
              (let ((esquema (tabla-esquema linea))
                    (fila (car (tabla-filas linea))))
                (cons (list prenda
                            (valor-en-columna 'talle esquema fila)
                            (valor-en-columna 'precio esquema fila))
                      resto)))))
      '()
      compra))))

; firma: tabla -> natural
(define (total-de-factura f)
  (plegar-derecha (lambda (fila suma) (+ (valor-en-columna 'precio (tabla-esquema f) fila) suma))
                  0
                  (tabla-filas f)))
;;; alternativa sin-reunion
; filtrar y todos?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; pertenece?, de la sección 3.2 (dada).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las tablas con esquema del ejemplo 8-4-tablas-con-esquema (dadas).
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

; seleccion-de-filas, proyeccion-de-columnas y reunion, de los
; ejercicios 8-4-01 y 8-4-02 (dadas).
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las columnas que quedan, en el orden de la tabla; cada fila nueva
; tiene sus celdas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; La fila sin la celda de la posición k.
; firma: natural (lista-de a) -> (lista-de a)
(define (sin-posicion k l)
  (if (= k 0)
      (cdr l)
      (cons (car l) (sin-posicion (- k 1) (cdr l)))))

; Para cada fila de t1, una fila nueva por cada fila de t2 que coincide
; con ella en la columna: la de t1 seguida de la de t2 sin esa celda.
; firma: simbolo tabla tabla -> (tabla o simbolo)
(define (reunion nombre t1 t2)
  (let ((k1 (posicion-de-columna nombre (tabla-esquema t1)))
        (k2 (posicion-de-columna nombre (tabla-esquema t2))))
    (if (and k1 k2)
        (crea-tabla
         (append (tabla-esquema t1) (sin-posicion k2 (tabla-esquema t2)))
         (plegar-derecha
          (lambda (f1 resto)
            (append (map (lambda (f2) (append f1 (sin-posicion k2 f2)))
                         (filtrar (lambda (f2)
                                    (equal? (list-ref f1 k1) (list-ref f2 k2)))
                                  (tabla-filas t2)))
                    resto))
          '()
          (tabla-filas t1)))
        'columna-inexistente)))

; Los talles de cada medida, en centímetros, con los dos extremos
; incluidos: (medida talle desde hasta).
(define talles
  (crea-tabla '(medida talle desde hasta)
              '((pecho s 84 91)
                (pecho m 92 99)
                (pecho l 100 107)
                (pecho xl 108 115)
                (cuello s 36 37)
                (cuello m 38 39)
                (cuello l 40 41)
                (cuello xl 42 43)
                (cintura s 70 77)
                (cintura m 78 85)
                (cintura l 86 93)
                (cintura xl 94 101))))

; Cada prenda, la medida que decide su talle y su precio en pesos.
(define prendas
  (crea-tabla '(prenda medida precio)
              '((campera pecho 58000)
                (buzo pecho 32000)
                (remera pecho 14000)
                (camisa cuello 24000)
                (pantalon cintura 36000))))

; Las medidas de dos clientes, en centímetros.
(define medidas-de-lucia
  (crea-tabla '(medida valor)
              '((pecho 95)
                (cuello 37)
                (cintura 80))))

(define medidas-de-tomas
  (crea-tabla '(medida valor)
              '((pecho 112)
                (cuello 44)
                (cintura 90))))

; firma: simbolo natural tabla -> (valor o simbolo)
(define (talle-para medida valor talles)
  (let ((abarcan (seleccion-de-filas
                  (lambda (esquema fila)
                    (and (eq? (valor-en-columna 'medida esquema fila) medida)
                         (<= (valor-en-columna 'desde esquema fila)
                             valor
                             (valor-en-columna 'hasta esquema fila))))
                  talles)))
    (if (null? (tabla-filas abarcan))
        'sin-talle
        (valor-en-columna 'talle (tabla-esquema abarcan) (car (tabla-filas abarcan))))))

; Sin reunión: para cada medida del cliente, talle-para.
; firma: tabla tabla -> tabla
(define (talles-del-cliente medidas talles)
  (crea-tabla
   '(medida valor talle)
   (filtrar (lambda (fila) (not (eq? (caddr fila) 'sin-talle)))
            (map (lambda (fila)
                   (let ((medida (valor-en-columna 'medida (tabla-esquema medidas) fila))
                         (valor (valor-en-columna 'valor (tabla-esquema medidas) fila)))
                     (list medida valor (talle-para medida valor talles))))
                 (tabla-filas medidas)))))

; La celda de una columna en la primera fila que tiene un valor en
; otra, o #f si no hay ninguna: una búsqueda, como valor-de de la 3.9.
; firma: simbolo simbolo valor tabla -> (o-falso valor)
(define (dato-de columna clave valor tabla)
  (let ((filas (tabla-filas (seleccion-de-filas (columna-igual-a clave valor) tabla))))
    (if (null? filas)
        #f
        (valor-en-columna columna (tabla-esquema tabla) (car filas)))))

; Con búsquedas: la medida y el precio de la prenda, el valor del
; cliente para esa medida, y talle-para.
; firma: (lista-de simbolo) tabla tabla tabla -> tabla
(define (factura compra medidas prendas talles)
  (crea-tabla
   '(prenda talle precio)
   (filtrar (lambda (linea) (not (eq? (cadr linea) 'sin-talle)))
            (map (lambda (prenda)
                   (let ((medida (dato-de 'medida 'prenda prenda prendas)))
                     (let ((valor (and medida (dato-de 'valor 'medida medida medidas))))
                       (list prenda
                             (if valor (talle-para medida valor talles) 'sin-talle)
                             (dato-de 'precio 'prenda prenda prendas)))))
                 compra))))

; firma: tabla -> natural
(define (total-de-factura f)
  (plegar-derecha + 0 (map caddr (tabla-filas f))))
;;; pruebas
(define talles-infantiles
  (crea-tabla '(medida talle desde hasta)
              '((pecho 4 56 59)
                (pecho 6 60 63)
                (pecho 8 64 67)
                (cintura 4 50 53)
                (cintura 6 54 57)
                (cintura 8 58 61))))
(define medidas-de-renata
  (crea-tabla '(medida valor)
              '((pecho 83)
                (cuello 40)
                (cintura 101))))
(define medidas-de-nico
  (crea-tabla '(medida valor)
              '((pecho 62)
                (cintura 59))))
; Comparar las filas como conjuntos: si la tabla obtenida tiene el mismo
; esquema, la misma cantidad de filas y las mismas filas que la
; esperada, en cualquier orden, devuelve la esperada; si no, la obtenida.
(define (prueba-contenidas? filas otras)
  (cond ((null? filas) #t)
        ((member (car filas) otras) (prueba-contenidas? (cdr filas) otras))
        (else #f)))
(define (prueba-como-conjunto obtenida esperada)
  (if (and (pair? obtenida)
           (equal? (car obtenida) (car esperada))
           (= (length (cdr obtenida)) (length (cdr esperada)))
           (prueba-contenidas? (cdr obtenida) (cdr esperada))
           (prueba-contenidas? (cdr esperada) (cdr obtenida)))
      esperada
      obtenida))
(probar "talle-para pecho 95 en talles" (talle-para 'pecho 95 talles) 'm)
(probar "talle-para pecho 84 en talles" (talle-para 'pecho 84 talles) 's)
(probar "talle-para pecho 115 en talles" (talle-para 'pecho 115 talles) 'xl)
(probar "talle-para pecho 116 en talles" (talle-para 'pecho 116 talles) 'sin-talle)
(probar "talle-para cuello 44 en talles" (talle-para 'cuello 44 talles) 'sin-talle)
(probar "talle-para cintura 80 en talles" (talle-para 'cintura 80 talles) 'm)
(probar "talle-para cuello 38 en talles" (talle-para 'cuello 38 talles) 'm)
(probar "talle-para manga 60 en talles" (talle-para 'manga 60 talles) 'sin-talle)
(probar "talle-para pecho 61 en talles-infantiles" (talle-para 'pecho 61 talles-infantiles) 6)
(probar "talle-para cintura 58 en talles-infantiles" (talle-para 'cintura 58 talles-infantiles) 8)
(probar "talle-para con una tabla de talles sin filas" (talle-para 'pecho 95 (crea-tabla '(medida talle desde hasta) '())) 'sin-talle)
(define prueba-esperada-1 '((medida valor talle) (pecho 95 m) (cuello 37 s) (cintura 80 m)))
(probar "talles-del-cliente con medidas-de-lucia y talles" (prueba-como-conjunto (talles-del-cliente medidas-de-lucia talles) prueba-esperada-1) prueba-esperada-1)
(define prueba-esperada-2 '((medida valor talle) (pecho 112 xl) (cintura 90 l)))
(probar "talles-del-cliente con medidas-de-tomas y talles" (prueba-como-conjunto (talles-del-cliente medidas-de-tomas talles) prueba-esperada-2) prueba-esperada-2)
(define prueba-esperada-3 '((medida valor talle) (cuello 40 l) (cintura 101 xl)))
(probar "talles-del-cliente con medidas-de-renata y talles" (prueba-como-conjunto (talles-del-cliente medidas-de-renata talles) prueba-esperada-3) prueba-esperada-3)
(define prueba-esperada-4 '((medida valor talle) (pecho 62 6) (cintura 59 8)))
(probar "talles-del-cliente con medidas-de-nico y talles-infantiles" (prueba-como-conjunto (talles-del-cliente medidas-de-nico talles-infantiles) prueba-esperada-4) prueba-esperada-4)
(define prueba-esperada-5 '((medida valor talle)))
(probar "talles-del-cliente con medidas-de-lucia y talles-infantiles" (prueba-como-conjunto (talles-del-cliente medidas-de-lucia talles-infantiles) prueba-esperada-5) prueba-esperada-5)
(probar "talles-del-cliente sin medidas" (talles-del-cliente (crea-tabla '(medida valor) '()) talles) '((medida valor talle)))
(probar "factura de campera camisa pantalon con medidas-de-lucia" (factura '(campera camisa pantalon) medidas-de-lucia prendas talles) '((prenda talle precio) (campera m 58000) (camisa s 24000) (pantalon m 36000)))
(probar "factura de campera camisa remera con medidas-de-tomas" (factura '(campera camisa remera) medidas-de-tomas prendas talles) '((prenda talle precio) (campera xl 58000) (remera xl 14000)))
(probar "factura de buzo camisa pantalon con medidas-de-renata" (factura '(buzo camisa pantalon) medidas-de-renata prendas talles) '((prenda talle precio) (camisa l 24000) (pantalon xl 36000)))
(probar "factura de pantalon gorro remera con medidas-de-lucia" (factura '(pantalon gorro remera) medidas-de-lucia prendas talles) '((prenda talle precio) (pantalon m 36000) (remera m 14000)))
(probar "factura de remera remera buzo con medidas-de-tomas" (factura '(remera remera buzo) medidas-de-tomas prendas talles) '((prenda talle precio) (remera xl 14000) (remera xl 14000) (buzo xl 32000)))
(probar "factura de una compra vacía con medidas-de-lucia" (factura '() medidas-de-lucia prendas talles) '((prenda talle precio)))
(probar "total-de-factura de campera camisa pantalon con medidas-de-lucia" (total-de-factura (factura '(campera camisa pantalon) medidas-de-lucia prendas talles)) 118000)
(probar "total-de-factura de campera camisa remera con medidas-de-tomas" (total-de-factura (factura '(campera camisa remera) medidas-de-tomas prendas talles)) 72000)
(probar "total-de-factura de buzo camisa pantalon con medidas-de-renata" (total-de-factura (factura '(buzo camisa pantalon) medidas-de-renata prendas talles)) 60000)
(probar "total-de-factura de remera remera buzo con medidas-de-tomas" (total-de-factura (factura '(remera remera buzo) medidas-de-tomas prendas talles)) 60000)
(probar "total-de-factura de una compra vacía con medidas-de-lucia" (total-de-factura (factura '() medidas-de-lucia prendas talles)) 0)
(probar "total-de-factura de una factura escrita a mano" (total-de-factura (crea-tabla '(prenda talle precio) '((gorro unico 9000) (bufanda unico 11000)))) 20000)
