; fuentes: 61A-H13.2a, 61A-H13.2b, 61A-H13.2c
;;; propuesto
; Con el mapeo-reduccion del ejercicio 5-6-23. Un correo es la lista
; (remitente asunto), dos símbolos.
; A. cuentas-de-asuntos: cuántos correos hay de cada asunto, como pares
;    (asunto . cantidad), en orden alfabético de los asuntos.
; B. asuntos-por-frecuencia: los asuntos, del más frecuente al menos
;    frecuente; los que empatan, en orden alfabético. Con sort.
; C. frecuentes-por-remitente: recibe k y los correos, y devuelve, para
;    cada remitente que mandó alguno, cuántos de sus correos tienen uno
;    de los k asuntos más frecuentes (los k primeros de B), como pares
;    (remitente . cantidad) en orden alfabético.
; (cuentas-de-asuntos '((ana asado) (beto asado) (ana informe)))
; ; ⇒ ((asado . 2) (informe . 1))
; (asuntos-por-frecuencia correos)
; ; ⇒ (oferta asado informe premio factura)
; (frecuentes-por-remitente 1 correos)        ; ⇒ ((banco . 1) (tienda . 3))

; plegar-derecha, de la sección; filtrar, de la 5.4; primeros, de la
; 3.3; valor-de y sobrescrita, de la 3.9; clave-anterior? y
; mapeo-reduccion, del ejercicio 5-6-23.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; El orden de las claves: los números de menor a mayor; los símbolos,
; por orden alfabético.
; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; Tres etapas, cada una un plegado. Los pares de todos los datos, uno
; detrás de otro; la tabla clave -> valores, armada desde el último par,
; para que cada valor quede adelante de los que vienen después; y cada
; grupo reducido. Al final, en el orden de las claves.
; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  (let* ((pares (plegar-derecha (lambda (dato resto) (append (mapeador dato) resto))
                                '()
                                datos))
         (grupos (plegar-derecha (lambda (par tabla)
                                   (sobrescrita (car par)
                                                (cons (cdr par) (valor-de (car par) tabla '()))
                                                tabla))
                                 '()
                                 pares)))
    (sort (map (lambda (grupo)
                 (cons (car grupo) (plegar-derecha reductor inicial (cdr grupo))))
               grupos)
          clave-anterior?)))

; Cada correo es (remitente asunto).
(define correos
  '((tienda oferta)
    (ana informe)
    (beto asado)
    (tienda oferta)
    (banco factura)
    (carla asado)
    (tienda premio)
    (ana asado)
    (banco oferta)
    (beto informe)
    (tienda oferta)
    (dario premio)))

; firma: (lista-de correo) -> (tabla-de simbolo natural-positivo)
(define (cuentas-de-asuntos correos)
  ...)

; firma: (lista-de correo) -> (lista-de simbolo)
(define (asuntos-por-frecuencia correos)
  ...)

; firma: natural (lista-de correo) -> (tabla-de simbolo natural-positivo)
(define (frecuentes-por-remitente k correos)
  ...)
;;; solucion
; plegar-derecha, de la sección; filtrar, de la 5.4; primeros, de la
; 3.3; valor-de y sobrescrita, de la 3.9; clave-anterior? y
; mapeo-reduccion, del ejercicio 5-6-23.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; El orden de las claves: los números de menor a mayor; los símbolos,
; por orden alfabético.
; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; Tres etapas, cada una un plegado. Los pares de todos los datos, uno
; detrás de otro; la tabla clave -> valores, armada desde el último par,
; para que cada valor quede adelante de los que vienen después; y cada
; grupo reducido. Al final, en el orden de las claves.
; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  (let* ((pares (plegar-derecha (lambda (dato resto) (append (mapeador dato) resto))
                                '()
                                datos))
         (grupos (plegar-derecha (lambda (par tabla)
                                   (sobrescrita (car par)
                                                (cons (cdr par) (valor-de (car par) tabla '()))
                                                tabla))
                                 '()
                                 pares)))
    (sort (map (lambda (grupo)
                 (cons (car grupo) (plegar-derecha reductor inicial (cdr grupo))))
               grupos)
          clave-anterior?)))

; Cada correo es (remitente asunto).
(define correos
  '((tienda oferta)
    (ana informe)
    (beto asado)
    (tienda oferta)
    (banco factura)
    (carla asado)
    (tienda premio)
    (ana asado)
    (banco oferta)
    (beto informe)
    (tienda oferta)
    (dario premio)))

; Cada correo da el par (asunto . 1), y el reductor suma.
; firma: (lista-de correo) -> (tabla-de simbolo natural-positivo)
(define (cuentas-de-asuntos correos)
  (mapeo-reduccion (lambda (correo) (list (cons (cadr correo) 1)))
                   +
                   0
                   correos))

; sort es estable: las cuentas llegan en orden alfabético, y las que
; empatan se quedan así.
; firma: (lista-de correo) -> (lista-de simbolo)
(define (asuntos-por-frecuencia correos)
  (map car (sort (cuentas-de-asuntos correos)
                 (lambda (a b) (> (cdr a) (cdr b))))))

; Un correo con uno de los asuntos frecuentes da el par (remitente . 1);
; los demás, ningún par.
; firma: natural (lista-de correo) -> (tabla-de simbolo natural-positivo)
(define (frecuentes-por-remitente k correos)
  (let ((frecuentes (primeros k (asuntos-por-frecuencia correos))))
    (mapeo-reduccion (lambda (correo)
                       (if (memq (cadr correo) frecuentes)
                           (list (cons (car correo) 1))
                           '()))
                     +
                     0
                     correos)))
;;; alternativa ordenando-por-cantidad
; plegar-derecha, de la sección; filtrar, de la 5.4; primeros, de la
; 3.3; valor-de y sobrescrita, de la 3.9; clave-anterior? y
; mapeo-reduccion, del ejercicio 5-6-23.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; El orden de las claves: los números de menor a mayor; los símbolos,
; por orden alfabético.
; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; Tres etapas, cada una un plegado. Los pares de todos los datos, uno
; detrás de otro; la tabla clave -> valores, armada desde el último par,
; para que cada valor quede adelante de los que vienen después; y cada
; grupo reducido. Al final, en el orden de las claves.
; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  (let* ((pares (plegar-derecha (lambda (dato resto) (append (mapeador dato) resto))
                                '()
                                datos))
         (grupos (plegar-derecha (lambda (par tabla)
                                   (sobrescrita (car par)
                                                (cons (cdr par) (valor-de (car par) tabla '()))
                                                tabla))
                                 '()
                                 pares)))
    (sort (map (lambda (grupo)
                 (cons (car grupo) (plegar-derecha reductor inicial (cdr grupo))))
               grupos)
          clave-anterior?)))

; Cada correo es (remitente asunto).
(define correos
  '((tienda oferta)
    (ana informe)
    (beto asado)
    (tienda oferta)
    (banco factura)
    (carla asado)
    (tienda premio)
    (ana asado)
    (banco oferta)
    (beto informe)
    (tienda oferta)
    (dario premio)))

; firma: (lista-de correo) -> (tabla-de simbolo natural-positivo)
(define (cuentas-de-asuntos correos)
  (mapeo-reduccion (lambda (correo) (list (cons (cadr correo) 1)))
                   +
                   0
                   correos))

; Como en la fuente, se aprovecha que mapeo-reduccion ordena las claves:
; un segundo mapeo-reduccion con la cantidad como clave junta los
; asuntos de cada cantidad, en orden alfabético, y deja las cantidades
; de menor a mayor. Se da vuelta y se pegan los grupos.
; firma: (lista-de correo) -> (lista-de simbolo)
(define (asuntos-por-frecuencia correos)
  (plegar-derecha (lambda (grupo resto) (append (cdr grupo) resto))
                  '()
                  (reverse (mapeo-reduccion (lambda (cuenta) (list (cons (cdr cuenta) (car cuenta))))
                                            cons
                                            '()
                                            (cuentas-de-asuntos correos)))))

; Los correos de asuntos frecuentes, filtrados antes de mapear.
; firma: natural (lista-de correo) -> (tabla-de simbolo natural-positivo)
(define (frecuentes-por-remitente k correos)
  (let ((frecuentes (primeros k (asuntos-por-frecuencia correos))))
    (mapeo-reduccion (lambda (correo) (list (cons (car correo) 1)))
                     +
                     0
                     (filtrar (lambda (correo) (memq (cadr correo) frecuentes)) correos))))
;;; pruebas
(probar "A: los correos"
        (cuentas-de-asuntos correos)
        '((asado . 3) (factura . 1) (informe . 2) (oferta . 4) (premio . 2)))
(probar "A: tres correos"
        (cuentas-de-asuntos '((ana asado) (beto asado) (ana informe)))
        '((asado . 2) (informe . 1)))
(probar "A: sin correos" (cuentas-de-asuntos '()) '())

(probar "B: los correos" (asuntos-por-frecuencia correos) '(oferta asado informe premio factura))
(probar "B: los empates, en orden alfabético"
        (asuntos-por-frecuencia '((a z) (b y) (c x) (d y)))
        '(y x z))
(probar "B: sin correos" (asuntos-por-frecuencia '()) '())

(probar "C: el asunto más frecuente" (frecuentes-por-remitente 1 correos) '((banco . 1) (tienda . 3)))
(probar "C: los dos más frecuentes"
        (frecuentes-por-remitente 2 correos)
        '((ana . 1) (banco . 1) (beto . 1) (carla . 1) (tienda . 3)))
(probar "C: ningún asunto" (frecuentes-por-remitente 0 correos) '())
(probar "C: más asuntos de los que hay: todos los correos"
        (frecuentes-por-remitente 10 correos)
        '((ana . 2) (banco . 2) (beto . 2) (carla . 1) (dario . 1) (tienda . 4)))
(probar "C: otros correos"
        (frecuentes-por-remitente 1 '((a z) (b y) (c x) (d y) (b y)))
        '((b . 2) (d . 1)))
