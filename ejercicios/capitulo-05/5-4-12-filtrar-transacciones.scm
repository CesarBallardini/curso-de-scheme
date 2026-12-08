; fuentes: CS3-fa92-mt2-P2a, CS3-fa92-mt2-P2b, CS3-fa92-mt2-P2c
;;; propuesto
; Las transacciones de una caja de ahorro son las del ejercicio 5-1-16:
; (transaccion mes dia monto), con el monto negativo si es un retiro.
; Una transacción es grande si su monto, sin el signo, pasa de un
; monto dado.
; A. grandes-del-mes: las transacciones de un mes que son grandes, en su
;    orden. Completar la pregunta interna, que ve mes y monto.
; B. del-mes y grandes: un filtro cada una. Con ellas,
;    grandes-del-mes-en-dos-filtros, que da lo mismo que A filtrando
;    dos veces: primero por el mes, después por el monto.
; (grandes-del-mes caja-de-marzo 3 5000)
; ; ⇒ ((transaccion 3 9 7200) (transaccion 3 28 -6400))

; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

; firma: a -> booleano
(define (transaccion? x)
  (and (pair? x) (eq? (car x) 'transaccion)))

; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

(define caja-de-marzo
  (list (crea-transaccion 3 2 5000)
        (crea-transaccion 4 1 7000)
        (crea-transaccion 3 9 7200)
        (crea-transaccion 3 15 -5000)
        (crea-transaccion 4 20 -9100)
        (crea-transaccion 3 28 -6400)))

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes transacciones mes monto)
  ; firma: transaccion -> booleano
  (define (grande-y-del-mes? t)
    ...)
  (filtrar grande-y-del-mes? transacciones))

; firma: natural (lista-de transaccion) -> (lista-de transaccion)
(define (del-mes mes transacciones)
  ...)

; firma: numero (lista-de transaccion) -> (lista-de transaccion)
(define (grandes monto transacciones)
  ...)

; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes-en-dos-filtros transacciones mes monto)
  ...)
;;; solucion
; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

; firma: a -> booleano
(define (transaccion? x)
  (and (pair? x) (eq? (car x) 'transaccion)))

; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; La pregunta interna recibe solo la transacción; mes y monto los ve
; porque está definida adentro de grandes-del-mes.
; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes transacciones mes monto)
  ; firma: transaccion -> booleano
  (define (grande-y-del-mes? t)
    (and (= (transaccion-mes t) mes)
         (> (abs (transaccion-monto t)) monto)))
  (filtrar grande-y-del-mes? transacciones))

; firma: natural (lista-de transaccion) -> (lista-de transaccion)
(define (del-mes mes transacciones)
  (filtrar (lambda (t) (= (transaccion-mes t) mes)) transacciones))

; firma: numero (lista-de transaccion) -> (lista-de transaccion)
(define (grandes monto transacciones)
  (filtrar (lambda (t) (> (abs (transaccion-monto t)) monto)) transacciones))

; El segundo filtro recibe lo que dejó el primero.
; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes-en-dos-filtros transacciones mes monto)
  (grandes monto (del-mes mes transacciones)))
;;; alternativa con-lambda
; Las preguntas sin nombre, escritas en el lugar donde se usan.
; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

; firma: a -> booleano
(define (transaccion? x)
  (and (pair? x) (eq? (car x) 'transaccion)))

; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes transacciones mes monto)
  (filtrar (lambda (t)
             (and (= (transaccion-mes t) mes)
                  (> (abs (transaccion-monto t)) monto)))
           transacciones))

; firma: natural (lista-de transaccion) -> (lista-de transaccion)
(define (del-mes mes transacciones)
  (filtrar (lambda (t) (= (transaccion-mes t) mes)) transacciones))

; firma: numero (lista-de transaccion) -> (lista-de transaccion)
(define (grandes monto transacciones)
  (filtrar (lambda (t) (> (abs (transaccion-monto t)) monto)) transacciones))

; Los filtros en el otro orden: primero por el monto. Cada uno conserva
; el orden y deja pasar según su propia pregunta, así que el resultado
; es el mismo.
; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes-en-dos-filtros transacciones mes monto)
  (del-mes mes (grandes monto transacciones)))
;;; alternativa de-primer-orden
; El molde «filtrar» de la sección 3.5, con la pregunta adentro, como
; los-que-cumplen del ejercicio 5-1-16 pero sin recibirla.
; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

; firma: a -> booleano
(define (transaccion? x)
  (and (pair? x) (eq? (car x) 'transaccion)))

; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes transacciones mes monto)
  (cond ((null? transacciones) '())
        ((and (= (transaccion-mes (car transacciones)) mes)
              (> (abs (transaccion-monto (car transacciones))) monto))
         (cons (car transacciones) (grandes-del-mes (cdr transacciones) mes monto)))
        (else (grandes-del-mes (cdr transacciones) mes monto))))

; firma: natural (lista-de transaccion) -> (lista-de transaccion)
(define (del-mes mes transacciones)
  (cond ((null? transacciones) '())
        ((= (transaccion-mes (car transacciones)) mes)
         (cons (car transacciones) (del-mes mes (cdr transacciones))))
        (else (del-mes mes (cdr transacciones)))))

; firma: numero (lista-de transaccion) -> (lista-de transaccion)
(define (grandes monto transacciones)
  (cond ((null? transacciones) '())
        ((> (abs (transaccion-monto (car transacciones))) monto)
         (cons (car transacciones) (grandes monto (cdr transacciones))))
        (else (grandes monto (cdr transacciones)))))

; firma: (lista-de transaccion) natural numero -> (lista-de transaccion)
(define (grandes-del-mes-en-dos-filtros transacciones mes monto)
  (grandes monto (del-mes mes transacciones)))
;;; pruebas
(define caja-1
  (list (crea-transaccion 3 2 5000)
        (crea-transaccion 4 1 7000)
        (crea-transaccion 3 9 7200)
        (crea-transaccion 3 15 -5000)
        (crea-transaccion 4 20 -9100)
        (crea-transaccion 3 28 -6400)))
(define caja-2
  (list (crea-transaccion 3 5 1200)
        (crea-transaccion 2 8 6000)
        (crea-transaccion 3 12 8000)
        (crea-transaccion 4 3 9000)
        (crea-transaccion 3 30 300)))

(probar "A: prueba 1" (grandes-del-mes caja-1 3 5000)
        (list (crea-transaccion 3 9 7200) (crea-transaccion 3 28 -6400)))
(probar "A: prueba 2" (grandes-del-mes caja-2 3 5000)
        (list (crea-transaccion 3 12 8000)))
(probar "A: otro mes" (grandes-del-mes caja-1 4 5000)
        (list (crea-transaccion 4 1 7000) (crea-transaccion 4 20 -9100)))
(probar "A: otro monto" (grandes-del-mes caja-1 3 7000)
        (list (crea-transaccion 3 9 7200)))
(probar "A: un mes sin transacciones" (grandes-del-mes caja-2 12 0) '())
(probar "A: la caja vacía" (grandes-del-mes '() 3 5000) '())

(probar "B: del-mes" (del-mes 4 caja-2) (list (crea-transaccion 4 3 9000)))
(probar "B: del-mes, en su orden" (map transaccion-dia (del-mes 3 caja-1)) '(2 9 15 28))
(probar "B: del-mes, ninguna" (del-mes 7 caja-1) '())
(probar "B: grandes, retiros también" (map transaccion-monto (grandes 7000 caja-1)) '(7200 -9100))
(probar "B: grandes, ninguna" (grandes 10000 caja-2) '())
(probar "B: grandes, la caja vacía" (grandes 0 '()) '())
(probar "B: dos filtros, prueba 1" (grandes-del-mes-en-dos-filtros caja-1 3 5000)
        (grandes-del-mes caja-1 3 5000))
(probar "B: dos filtros, prueba 2" (grandes-del-mes-en-dos-filtros caja-2 3 5000)
        (list (crea-transaccion 3 12 8000)))
(probar "B: dos filtros, otro mes y otro monto" (grandes-del-mes-en-dos-filtros caja-2 2 5999)
        (list (crea-transaccion 2 8 6000)))
(probar-error "A: algo que no es una lista" (grandes-del-mes 5 3 5000))
;;; contexto
; Las dos pruebas de grandes-del-mes, con el mes 3 y el monto 5000.
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

(define caja-1
  (list (crea-transaccion 3 2 5000)
        (crea-transaccion 4 1 7000)
        (crea-transaccion 3 9 7200)
        (crea-transaccion 3 15 -5000)
        (crea-transaccion 4 20 -9100)
        (crea-transaccion 3 28 -6400)))

(define caja-2
  (list (crea-transaccion 3 5 1200)
        (crea-transaccion 2 8 6000)
        (crea-transaccion 3 12 8000)
        (crea-transaccion 4 3 9000)
        (crea-transaccion 3 30 300)))
;;; clasificar
; Prueba 1: (grandes-del-mes caja-1 3 5000) tiene que dar las del 9 y el
; 28 de marzo. Prueba 2: (grandes-del-mes caja-2 3 5000) tiene que dar
; solo la del 12 de marzo. Cada fila cambia una sola cosa en la
; solución de A.
; opciones: rompe la prueba 1, rompe la prueba 2, rompe las dos, no rompe ninguna
"Cambiar > por >= en la comparación del monto" ; ⇒ rompe la prueba 1
; En caja-1 hay dos transacciones de marzo de exactamente 5000, una de cada signo: con >= entran. En caja-2 ningún monto vale 5000, y la respuesta no cambia. Es la respuesta del examen original.
"Cambiar = por <= en la comparación del mes" ; ⇒ rompe la prueba 2
; Pasan también los meses anteriores. caja-1 no tiene nada antes de marzo, pero caja-2 tiene un depósito grande en febrero, el de 6000.
"Quitar el abs del monto" ; ⇒ rompe la prueba 1
; Sin abs, un retiro grande tiene monto negativo y nunca pasa de 5000. caja-1 pierde el retiro del 28; caja-2 no tiene retiros.
"Cambiar and por or" ; ⇒ rompe las dos
; Pasan todas las de marzo y todas las grandes de cualquier mes: en caja-1 entran las del 2 y el 15 de marzo y las dos de abril, y en caja-2, las de febrero y de abril y las chicas de marzo.
"Cambiar filtrar por rechazados" ; ⇒ rompe las dos
; rechazados devuelve justo las que no cumplen: el complemento de la respuesta, en las dos cajas.
"Escribir las dos preguntas del and en el otro orden" ; ⇒ no rompe ninguna
; and da lo mismo en los dos órdenes cuando las dos preguntas terminan sin error, y aquí siempre terminan.
"Cambiar transaccion-mes por transaccion-dia" ; ⇒ rompe las dos
; En caja-1 ninguna transacción es de un día 3, y el resultado queda vacío. En caja-2, la del 3 de abril pasa por su día, y la del 12 de marzo deja de pasar.
