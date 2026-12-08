; fuentes: ML-6.57
;;; propuesto
; Una función finita es una tabla de la sección 3.9, una lista de pares
; (clave . valor); una función de Scheme es un procedimiento. procedure?
; los distingue: una tabla, aunque sea la vacía, no es un procedimiento.
; A. tabla-transformada: la tabla con f aplicada a cada valor; las claves
;    quedan.
; B. funcion-de-tabla: el procedimiento que a cada clave de la tabla le
;    da su valor, y que da error con una clave que no está.
; C. composicion: «f después de g», donde cada una puede ser una tabla o
;    un procedimiento. Si las dos son procedimientos, un procedimiento;
;    si las dos son tablas, la tabla compuesta (una clave de g cuyo
;    valor no es clave de f queda afuera); si g es una tabla y f un
;    procedimiento, una tabla; si f es una tabla y g un procedimiento, un
;    procedimiento, porque las claves posibles de g no se conocen.
; D. Una liquidación de sueldos con tablas: legajos da el nombre de cada
;    número de legajo; tarifas, lo que gana cada uno por hora, y una
;    semana es una lista de pares (legajo . horas). Sin lambda: con
;    composicion, construccion, producto-de y seccion-izquierda,
;    tarifa-por-legajo (una tabla), pago (de un par (legajo . horas)) y
;    liquidacion (de una semana: una lista (nombre pago) por par).
; (tabla-transformada - '((a . 1) (b . 2)))      ; ⇒ ((a . -1) (b . -2))
; ((funcion-de-tabla '((a . 1) (b . 2))) 'b)     ; ⇒ 2
; (composicion '((1 . uno) (2 . dos)) '((x . 2) (y . 3)))   ; ⇒ ((x . dos))
; ((composicion '((1 . uno) (2 . dos)) length) '(p q))      ; ⇒ dos
; (liquidacion semana)                    ; ⇒ ((ana 15000) (bruno 14400))

; componer y construccion, de la sección 5.5; seccion-izquierda, de la
; 5.3, y producto-de, del ejemplo 5-5-a-nivel-de-funciones.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (producto-de f g)
  (lambda (x) (* (f x) (g x))))

; compuesta, del ejercicio 3-9-29: la composición de dos tablas.
; firma: (tabla-de b c) (tabla-de a b) -> (tabla-de a c)
(define (compuesta f g)
  (if (null? g)
      '()
      (let ((par (assoc (cdr (car g)) f))
            (resto (compuesta f (cdr g))))
        (if par
            (cons (cons (car (car g)) (cdr par)) resto)
            resto))))

(define legajos '((101 . ana) (102 . bruno) (103 . carla)))
(define tarifas '((ana . 1500) (bruno . 1800) (dario . 2000)))
(define semana '((101 . 10) (102 . 8)))

; firma: (b -> c) (tabla-de a b) -> (tabla-de a c)
(define (tabla-transformada f tabla)
  ...)

; firma: (tabla-de a b) -> (a -> b)
(define (funcion-de-tabla tabla)
  ...)

; La firma depende de lo que reciba: ver el enunciado.
(define (composicion f g)
  ...)

; firma: (tabla-de natural numero)
(define tarifa-por-legajo
  ...)

; firma: (par-de natural numero) -> numero
(define pago
  ...)

; firma: (lista-de (par-de natural numero)) -> (lista-de (lista-de simbolo numero))
(define liquidacion
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (producto-de f g)
  (lambda (x) (* (f x) (g x))))

; firma: (tabla-de b c) (tabla-de a b) -> (tabla-de a c)
(define (compuesta f g)
  (if (null? g)
      '()
      (let ((par (assoc (cdr (car g)) f))
            (resto (compuesta f (cdr g))))
        (if par
            (cons (cons (car (car g)) (cdr par)) resto)
            resto))))

(define legajos '((101 . ana) (102 . bruno) (103 . carla)))
(define tarifas '((ana . 1500) (bruno . 1800) (dario . 2000)))
(define semana '((101 . 10) (102 . 8)))

; Cada par (clave . valor) pasa a (clave . (f valor)).
; firma: (b -> c) (tabla-de a b) -> (tabla-de a c)
(define (tabla-transformada f tabla)
  (map (lambda (par) (cons (car par) (f (cdr par)))) tabla))

; assoc da el par o #f; el cdr de #f es un error, que es lo que se pide
; fuera del dominio.
; firma: (tabla-de a b) -> (a -> b)
(define (funcion-de-tabla tabla)
  (lambda (x) (cdr (assoc x tabla))))

; Un caso por cada combinación. Con un procedimiento a la derecha, el
; resultado es un procedimiento: la tabla de la izquierda se vuelve uno.
; firma: (b -> c) (a -> b) -> (a -> c), y lo mismo con tablas
(define (composicion f g)
  (cond ((and (procedure? f) (procedure? g)) (componer f g))
        ((procedure? f) (tabla-transformada f g))
        ((procedure? g) (componer (funcion-de-tabla f) g))
        (else (compuesta f g))))

; De legajo a nombre, de nombre a tarifa: carla no tiene tarifa y queda
; afuera.
; firma: (tabla-de natural numero)
(define tarifa-por-legajo (composicion tarifas legajos))

; La tarifa del legajo (car del par) por las horas (cdr del par).
; firma: (par-de natural numero) -> numero
(define pago (producto-de (composicion tarifa-por-legajo car) cdr))

; De cada par, el nombre y el pago, y eso para cada par de la semana.
; firma: (lista-de (par-de natural numero)) -> (lista-de (lista-de simbolo numero))
(define liquidacion
  (seccion-izquierda map (construccion (composicion legajos car) pago)))
;;; alternativa filtrando-antes
; Dos tablas: primero se quitan de g los pares cuyo valor no es clave de
; f, y después se transforman los valores con la función de f. Así
; alcanza con tabla-transformada y funcion-de-tabla, sin compuesta.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (producto-de f g)
  (lambda (x) (* (f x) (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define legajos '((101 . ana) (102 . bruno) (103 . carla)))
(define tarifas '((ana . 1500) (bruno . 1800) (dario . 2000)))
(define semana '((101 . 10) (102 . 8)))

; firma: (b -> c) (tabla-de a b) -> (tabla-de a c)
(define (tabla-transformada f tabla)
  (map (lambda (par) (cons (car par) (f (cdr par)))) tabla))

; firma: (tabla-de a b) -> (a -> b)
(define (funcion-de-tabla tabla)
  (lambda (x) (cdr (assoc x tabla))))

; firma: (b -> c) (a -> b) -> (a -> c), y lo mismo con tablas
(define (composicion f g)
  (cond ((procedure? g)
         (componer (if (procedure? f) f (funcion-de-tabla f)) g))
        ((procedure? f) (tabla-transformada f g))
        (else
         (tabla-transformada (funcion-de-tabla f)
                             (filtrar (lambda (par) (assoc (cdr par) f)) g)))))

; firma: (tabla-de natural numero)
(define tarifa-por-legajo (composicion tarifas legajos))

; firma: (par-de natural numero) -> numero
(define pago (producto-de (composicion tarifa-por-legajo car) cdr))

; firma: (lista-de (par-de natural numero)) -> (lista-de (lista-de simbolo numero))
(define liquidacion
  (seccion-izquierda map (construccion (composicion legajos car) pago)))
;;; pruebas
(probar "A: el ejemplo" (tabla-transformada - '((a . 1) (b . 2))) '((a . -1) (b . -2)))
(probar "A: otra función" (tabla-transformada symbol->string '((1 . uno) (2 . dos))) '((1 . "uno") (2 . "dos")))
(probar "A: la tabla vacía" (tabla-transformada abs '()) '())

(probar "B: una clave" ((funcion-de-tabla '((a . 1) (b . 2))) 'b) 2)
(probar "B: claves que son listas" ((funcion-de-tabla '(((1 2) . par) ((3) . uno))) '(3)) 'uno)
(probar-error "B: una clave que no está" ((funcion-de-tabla '((a . 1))) 'z))
(probar "B: dos a la vez"
        (let ((f (funcion-de-tabla '((a . 1)))) (g (funcion-de-tabla '((a . 2)))))
          (list (f 'a) (g 'a)))
        '(1 2))

(probar "C: dos procedimientos" ((composicion (lambda (x) (* 10 x)) abs) -4) 40)
(probar "C: el orden de dos procedimientos" ((composicion abs (lambda (x) (- x 10))) 4) 6)
(probar "C: un procedimiento después de una tabla"
        (composicion (lambda (x) (* x x)) '((a . 3) (b . -2)))
        '((a . 9) (b . 4)))
(probar "C: dos tablas" (composicion '((1 . uno) (2 . dos)) '((x . 2) (y . 3) (z . 1)))
        '((x . dos) (z . uno)))
(probar "C: dos tablas, ninguna clave en común" (composicion '((1 . uno)) '((x . 5))) '())
(probar "C: una tabla después de un procedimiento" ((composicion '((1 . uno) (2 . dos)) length) '(p q)) 'dos)
(probar-error "C: fuera del dominio" ((composicion '((1 . uno) (2 . dos)) length) '()))
(probar "C: qué es cada resultado"
        (list (procedure? (composicion abs -))
              (procedure? (composicion abs '((a . 1))))
              (procedure? (composicion '((1 . a)) '((b . 1))))
              (procedure? (composicion '((1 . a)) abs)))
        '(#t #f #f #t))
(probar "C: tres, mezcladas"
        (composicion - (composicion '((1 . 10) (2 . 20)) '((x . 2) (y . 1))))
        '((x . -20) (y . -10)))

(probar "D: tarifa por legajo" tarifa-por-legajo '((101 . 1500) (102 . 1800)))
(probar "D: un pago" (pago '(102 . 8)) 14400)
(probar "D: otro pago" (pago '(101 . 1/2)) 750)
(probar "D: la liquidación" (liquidacion semana) '((ana 15000) (bruno 14400)))
(probar "D: otra semana" (liquidacion '((102 . 1) (101 . 2) (102 . 3))) '((bruno 1800) (ana 3000) (bruno 5400)))
(probar-error "D: carla no tiene tarifa" (pago '(103 . 5)))
