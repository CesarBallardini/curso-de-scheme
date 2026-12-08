; fuentes: UA-P05-E5, UA-P10-E2/E5, CS2500-F17-Ex2-2
;;; propuesto
; plegar-derecha, plegar-izquierda, filtrar y todos? ya están escritas.
; Ninguna función se llama a sí misma.
; A. con-izquierda-sumada: los pares con n sumado a su car.
; B. el-mayor: el mayor elemento de una lista no vacía según mayor?, que
;    dice si su primer argumento es mayor que el segundo; si dos
;    empatan, el primero. Completar la lambda.
; C. todos-por-debajo?: si todos los números de una lista de listas no
;    vacías son menores que n; con todos? y el-mayor. Y
;    todos-por-debajo-con-plegado?, lo mismo, con plegados y sin todos?.
; D. Un alumno es una lista (nombre parcial-1 parcial-2); un parcial se
;    aprueba con 6. cuantos-aprueban-solo-el-primero: cuántos aprobaron
;    el primero y no el segundo, con un plegado y sin filtrar.
;    nombres-de-aprobados: los nombres de los que tienen un promedio de
;    6 o más, en su orden. promedios-de-parciales: el par con el
;    promedio del curso en cada parcial (el curso no es vacío), con un
;    solo plegado.
; E. multiplos-y-no-multiplos: el par (cuántos son múltiplos de k .
;    cuántos no), con un solo plegado.
; F. tablas-sumadas y puntos-acumulados, del ejercicio 3-9-17, con un
;    plegado cada una (y un map en la segunda).
; G. resumen, del ejercicio 4-1-38: el par (saldo . conceptos), con un
;    plegado.
; (con-izquierda-sumada 10 '((1 . 3) (0 . 9)))  ; ⇒ ((11 . 3) (10 . 9))
; (el-mayor > '(3 8 5))                         ; ⇒ 8
; (todos-por-debajo? '((10 30) (1 50)) 40)      ; ⇒ #f
; (multiplos-y-no-multiplos 3 '(3 4 6))         ; ⇒ (2 . 1)

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (plegar-derecha (lambda (x resto) (and (p x) resto)) #t l))

; F. El campeonato del ejercicio 3-9-17.
; firma: simbolo (lista-de simbolo) -> carrera
(define (carrera circuito llegada)
  (list circuito llegada))

; firma: carrera -> (lista-de simbolo)
(define (carrera-llegada c)
  (car (cdr c)))

(define puntos '((1 . 10) (2 . 6) (3 . 4) (4 . 3) (5 . 2) (6 . 1)))

(define carreras
  (list (carrera 'rafaela '(ortiz rossi castro vidal benitez mansilla lucero))
        (carrera 'parana '(rossi ortiz vidal lucero castro benitez mansilla))
        (carrera 'olavarria '(castro rossi ortiz mansilla vidal lucero))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (string<? (symbol->string (car a)) (symbol->string (car b))))))

; firma: (lista-de simbolo) natural (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-desde corredores puesto puntos)
  (if (null? corredores)
      '()
      (cons (cons (car corredores) (valor-de puesto puntos 0))
            (puntos-desde (cdr corredores) (+ puesto 1) puntos))))

; firma: carrera (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-de-la-carrera c puntos)
  (puntos-desde (carrera-llegada c) 1 puntos))

; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-puntos-sumados corredor n tabla)
  (cond ((null? tabla) (list (cons corredor n)))
        ((equal? (car (car tabla)) corredor)
         (cons (cons corredor (+ n (cdr (car tabla)))) (cdr tabla)))
        (else (cons (car tabla) (con-puntos-sumados corredor n (cdr tabla))))))

; G. Los movimientos de una cuenta del ejercicio 4-1-38.
; firma: natural -> movimiento
(define (crea-deposito monto)
  (list 'deposito monto))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: natural -> movimiento
(define (crea-extraccion monto)
  (list 'extraccion monto))

; firma: movimiento -> booleano
(define (extraccion? m)
  (eq? (car m) 'extraccion))

; firma: cadena natural -> movimiento
(define (crea-pago concepto monto)
  (list 'pago concepto monto))

; firma: movimiento -> natural
(define (deposito-monto m)
  (cadr m))

; firma: movimiento -> natural
(define (extraccion-monto m)
  (cadr m))

; firma: movimiento -> cadena
(define (pago-concepto m)
  (cadr m))

; firma: movimiento -> natural
(define (pago-monto m)
  (caddr m))

; firma: movimiento -> entero
(define (efecto m)
  (cond ((deposito? m) (deposito-monto m))
        ((extraccion? m) (- (extraccion-monto m)))
        (else (- (pago-monto m)))))

; firma: movimiento -> cadena
(define (concepto m)
  (cond ((deposito? m) "depósito")
        ((extraccion? m) "extracción")
        (else (pago-concepto m))))

; firma: numero (lista-de (par-de numero a)) -> (lista-de (par-de numero a))
(define (con-izquierda-sumada n pares)
  ...)

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (el-mayor mayor? l)
  (plegar-izquierda ... (car l) (cdr l)))

; firma: (lista-de (lista-no-vacia-de numero)) numero -> booleano
(define (todos-por-debajo? listas n)
  ...)

; firma: (lista-de (lista-no-vacia-de numero)) numero -> booleano
(define (todos-por-debajo-con-plegado? listas n)
  ...)

; firma: (lista-de alumno) -> natural
(define (cuantos-aprueban-solo-el-primero alumnos)
  ...)

; firma: (lista-de alumno) -> (lista-de simbolo)
(define (nombres-de-aprobados alumnos)
  ...)

; firma: (lista-no-vacia-de alumno) -> (par-de numero numero)
(define (promedios-de-parciales alumnos)
  ...)

; firma: natural-positivo (lista-de entero) -> (par-de natural natural)
(define (multiplos-y-no-multiplos k l)
  ...)

; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (tablas-sumadas a b)
  ...)

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-acumulados carreras puntos)
  ...)

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (tabla-de-posiciones carreras puntos)
  (sort (puntos-acumulados carreras puntos) antes-por-cuenta?))

; firma: (lista-de movimiento) -> (par-de entero (lista-de cadena))
(define (resumen movimientos)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (plegar-derecha (lambda (x resto) (and (p x) resto)) #t l))

; F. El campeonato del ejercicio 3-9-17.
; firma: simbolo (lista-de simbolo) -> carrera
(define (carrera circuito llegada)
  (list circuito llegada))

; firma: carrera -> (lista-de simbolo)
(define (carrera-llegada c)
  (car (cdr c)))

(define puntos '((1 . 10) (2 . 6) (3 . 4) (4 . 3) (5 . 2) (6 . 1)))

(define carreras
  (list (carrera 'rafaela '(ortiz rossi castro vidal benitez mansilla lucero))
        (carrera 'parana '(rossi ortiz vidal lucero castro benitez mansilla))
        (carrera 'olavarria '(castro rossi ortiz mansilla vidal lucero))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (string<? (symbol->string (car a)) (symbol->string (car b))))))

; firma: (lista-de simbolo) natural (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-desde corredores puesto puntos)
  (if (null? corredores)
      '()
      (cons (cons (car corredores) (valor-de puesto puntos 0))
            (puntos-desde (cdr corredores) (+ puesto 1) puntos))))

; firma: carrera (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-de-la-carrera c puntos)
  (puntos-desde (carrera-llegada c) 1 puntos))

; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-puntos-sumados corredor n tabla)
  (cond ((null? tabla) (list (cons corredor n)))
        ((equal? (car (car tabla)) corredor)
         (cons (cons corredor (+ n (cdr (car tabla)))) (cdr tabla)))
        (else (cons (car tabla) (con-puntos-sumados corredor n (cdr tabla))))))

; G. Los movimientos de una cuenta del ejercicio 4-1-38.
; firma: natural -> movimiento
(define (crea-deposito monto)
  (list 'deposito monto))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: natural -> movimiento
(define (crea-extraccion monto)
  (list 'extraccion monto))

; firma: movimiento -> booleano
(define (extraccion? m)
  (eq? (car m) 'extraccion))

; firma: cadena natural -> movimiento
(define (crea-pago concepto monto)
  (list 'pago concepto monto))

; firma: movimiento -> natural
(define (deposito-monto m)
  (cadr m))

; firma: movimiento -> natural
(define (extraccion-monto m)
  (cadr m))

; firma: movimiento -> cadena
(define (pago-concepto m)
  (cadr m))

; firma: movimiento -> natural
(define (pago-monto m)
  (caddr m))

; firma: movimiento -> entero
(define (efecto m)
  (cond ((deposito? m) (deposito-monto m))
        ((extraccion? m) (- (extraccion-monto m)))
        (else (- (pago-monto m)))))

; firma: movimiento -> cadena
(define (concepto m)
  (cond ((deposito? m) "depósito")
        ((extraccion? m) "extracción")
        (else (pago-concepto m))))

; A. Un par nuevo por cada par: map.
; firma: numero (lista-de (par-de numero a)) -> (lista-de (par-de numero a))
(define (con-izquierda-sumada n pares)
  (map (lambda (par) (cons (+ n (car par)) (cdr par))) pares))

; B. El mejor hasta ahí cambia solo si el siguiente es mayor.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (el-mayor mayor? l)
  (plegar-izquierda (lambda (mejor x) (if (mayor? x mejor) x mejor)) (car l) (cdr l)))

; C. Una lista está por debajo si su mayor lo está.
; firma: (lista-de (lista-no-vacia-de numero)) numero -> booleano
(define (todos-por-debajo? listas n)
  (todos? (lambda (sub) (< (el-mayor > sub) n)) listas))

; Las listas, unidas con un plegado, y la pregunta para cada número.
; firma: (lista-de (lista-no-vacia-de numero)) numero -> booleano
(define (todos-por-debajo-con-plegado? listas n)
  (plegar-derecha (lambda (x resto) (and (< x n) resto))
                  #t
                  (plegar-derecha append '() listas)))

; D. La cuenta crece solo con los que cumplen.
; firma: (lista-de alumno) -> natural
(define (cuantos-aprueban-solo-el-primero alumnos)
  (plegar-derecha (lambda (a cuenta)
                    (if (and (>= (cadr a) 6) (< (caddr a) 6)) (+ cuenta 1) cuenta))
                  0
                  alumnos))

; firma: (lista-de alumno) -> (lista-de simbolo)
(define (nombres-de-aprobados alumnos)
  (map car (filtrar (lambda (a) (>= (/ (+ (cadr a) (caddr a)) 2) 6)) alumnos)))

; Las dos sumas viajan juntas en un par; al final, se dividen.
; firma: (lista-no-vacia-de alumno) -> (par-de numero numero)
(define (promedios-de-parciales alumnos)
  (let ((sumas (plegar-derecha (lambda (a par)
                                 (cons (+ (cadr a) (car par)) (+ (caddr a) (cdr par))))
                               (cons 0 0)
                               alumnos))
        (n (length alumnos)))
    (cons (/ (car sumas) n) (/ (cdr sumas) n))))

; E. Cada número suma 1 a un lado del par.
; firma: natural-positivo (lista-de entero) -> (par-de natural natural)
(define (multiplos-y-no-multiplos k l)
  (plegar-derecha (lambda (x par)
                    (if (= (remainder x k) 0)
                        (cons (+ (car par) 1) (cdr par))
                        (cons (car par) (+ (cdr par) 1))))
                  (cons 0 0)
                  l))

; F. Cada par de a se suma a lo que dio el resto, que empieza en b.
; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (tablas-sumadas a b)
  (plegar-derecha (lambda (par tabla) (con-puntos-sumados (car par) (cdr par) tabla))
                  b
                  a))

; La tabla de cada carrera, y todas sumadas: tablas-sumadas ya recibe una
; tabla y lo que dio el resto.
; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-acumulados carreras puntos)
  (plegar-derecha tablas-sumadas
                  '()
                  (map (lambda (c) (puntos-de-la-carrera c puntos)) carreras)))

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (tabla-de-posiciones carreras puntos)
  (sort (puntos-acumulados carreras puntos) antes-por-cuenta?))

; G. El caso base y la cuenta de la recursión de 4-1-38, como argumentos.
; firma: (lista-de movimiento) -> (par-de entero (lista-de cadena))
(define (resumen movimientos)
  (plegar-derecha (lambda (m par)
                    (cons (+ (efecto m) (car par)) (cons (concepto m) (cdr par))))
                  (cons 0 '())
                  movimientos))
;;; alternativa otro-plegado
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (plegar-derecha (lambda (x resto) (and (p x) resto)) #t l))

; F. El campeonato del ejercicio 3-9-17.
; firma: simbolo (lista-de simbolo) -> carrera
(define (carrera circuito llegada)
  (list circuito llegada))

; firma: carrera -> (lista-de simbolo)
(define (carrera-llegada c)
  (car (cdr c)))

(define puntos '((1 . 10) (2 . 6) (3 . 4) (4 . 3) (5 . 2) (6 . 1)))

(define carreras
  (list (carrera 'rafaela '(ortiz rossi castro vidal benitez mansilla lucero))
        (carrera 'parana '(rossi ortiz vidal lucero castro benitez mansilla))
        (carrera 'olavarria '(castro rossi ortiz mansilla vidal lucero))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (string<? (symbol->string (car a)) (symbol->string (car b))))))

; firma: (lista-de simbolo) natural (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-desde corredores puesto puntos)
  (if (null? corredores)
      '()
      (cons (cons (car corredores) (valor-de puesto puntos 0))
            (puntos-desde (cdr corredores) (+ puesto 1) puntos))))

; firma: carrera (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-de-la-carrera c puntos)
  (puntos-desde (carrera-llegada c) 1 puntos))

; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-puntos-sumados corredor n tabla)
  (cond ((null? tabla) (list (cons corredor n)))
        ((equal? (car (car tabla)) corredor)
         (cons (cons corredor (+ n (cdr (car tabla)))) (cdr tabla)))
        (else (cons (car tabla) (con-puntos-sumados corredor n (cdr tabla))))))

; G. Los movimientos de una cuenta del ejercicio 4-1-38.
; firma: natural -> movimiento
(define (crea-deposito monto)
  (list 'deposito monto))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: natural -> movimiento
(define (crea-extraccion monto)
  (list 'extraccion monto))

; firma: movimiento -> booleano
(define (extraccion? m)
  (eq? (car m) 'extraccion))

; firma: cadena natural -> movimiento
(define (crea-pago concepto monto)
  (list 'pago concepto monto))

; firma: movimiento -> natural
(define (deposito-monto m)
  (cadr m))

; firma: movimiento -> natural
(define (extraccion-monto m)
  (cadr m))

; firma: movimiento -> cadena
(define (pago-concepto m)
  (cadr m))

; firma: movimiento -> natural
(define (pago-monto m)
  (caddr m))

; firma: movimiento -> entero
(define (efecto m)
  (cond ((deposito? m) (deposito-monto m))
        ((extraccion? m) (- (extraccion-monto m)))
        (else (- (pago-monto m)))))

; firma: movimiento -> cadena
(define (concepto m)
  (cond ((deposito? m) "depósito")
        ((extraccion? m) "extracción")
        (else (pago-concepto m))))

; alguno?, de la sección 5.4, y reduccion-izquierda, del ejercicio 5-6-02.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (plegar-derecha (lambda (x resto) (or (p x) resto)) #f l))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: numero (lista-de (par-de numero a)) -> (lista-de (par-de numero a))
(define (con-izquierda-sumada n pares)
  (plegar-derecha (lambda (par resto) (cons (cons (+ n (car par)) (cdr par)) resto))
                  '()
                  pares))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (el-mayor mayor? l)
  ((reduccion-izquierda (lambda (mejor x) (if (mayor? x mejor) x mejor))) l))

; Como la fuente: que ningún número de la sublista llegue a n.
; firma: (lista-de (lista-no-vacia-de numero)) numero -> booleano
(define (todos-por-debajo? listas n)
  (todos? (lambda (sub) (not (alguno? (lambda (x) (>= x n)) sub))) listas))

; Un plegado adentro de otro, sin unir las listas.
; firma: (lista-de (lista-no-vacia-de numero)) numero -> booleano
(define (todos-por-debajo-con-plegado? listas n)
  (plegar-derecha (lambda (sub resto)
                    (and (plegar-derecha (lambda (x r) (and (< x n) r)) #t sub) resto))
                  #t
                  listas))

; firma: (lista-de alumno) -> natural
(define (cuantos-aprueban-solo-el-primero alumnos)
  (plegar-izquierda (lambda (cuenta a)
                      (if (and (>= (cadr a) 6) (< (caddr a) 6)) (+ cuenta 1) cuenta))
                    0
                    alumnos))

; firma: (lista-de alumno) -> (lista-de simbolo)
(define (nombres-de-aprobados alumnos)
  (plegar-derecha (lambda (a resto)
                    (if (>= (+ (cadr a) (caddr a)) 12) (cons (car a) resto) resto))
                  '()
                  alumnos))

; firma: (lista-no-vacia-de alumno) -> (par-de numero numero)
(define (promedios-de-parciales alumnos)
  (let ((sumas (plegar-izquierda (lambda (par a)
                                   (cons (+ (car par) (cadr a)) (+ (cdr par) (caddr a))))
                                 (cons 0 0)
                                 alumnos)))
    (cons (/ (car sumas) (length alumnos)) (/ (cdr sumas) (length alumnos)))))

; firma: natural-positivo (lista-de entero) -> (par-de natural natural)
(define (multiplos-y-no-multiplos k l)
  (plegar-izquierda (lambda (par x)
                      (if (= (remainder x k) 0)
                          (cons (+ (car par) 1) (cdr par))
                          (cons (car par) (+ (cdr par) 1))))
                    (cons 0 0)
                    l))

; Por la izquierda: la tabla b recibe los pares de a de a uno.
; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (tablas-sumadas a b)
  (plegar-izquierda (lambda (tabla par) (con-puntos-sumados (car par) (cdr par) tabla))
                    b
                    a))

; Cada carrera suma sus puntos a la tabla que traen las anteriores.
; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-acumulados carreras puntos)
  (plegar-izquierda (lambda (tabla c) (tablas-sumadas (puntos-de-la-carrera c puntos) tabla))
                    '()
                    carreras))

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (tabla-de-posiciones carreras puntos)
  (sort (puntos-acumulados carreras puntos) antes-por-cuenta?))

; Por la izquierda, los conceptos se juntan al revés y se enderezan al final.
; firma: (lista-de movimiento) -> (par-de entero (lista-de cadena))
(define (resumen movimientos)
  (let ((par (plegar-izquierda (lambda (par m)
                                 (cons (+ (car par) (efecto m)) (cons (concepto m) (cdr par))))
                               (cons 0 '())
                               movimientos)))
    (cons (car par) (reverse (cdr par)))))
;;; pruebas
(define curso '((ana 8 4) (bruno 5 7) (carla 9 9) (dario 6 5) (elena 3 2) (fede 7 6)))
(define sueldo (crea-deposito 850000))
(define cajero (crea-extraccion 60000))
(define luz (crea-pago "luz" 7300))
(define internet (crea-pago "internet" 21500))
(probar "A: dos pares" (con-izquierda-sumada 10 '((1 . 3) (0 . 9))) '((11 . 3) (10 . 9)))
(probar "A: el cdr no se toca" (con-izquierda-sumada -1 '((5 a b) (2 . "x"))) '((4 a b) (1 . "x")))
(probar "A: sin pares" (con-izquierda-sumada 7 '()) '())
(probar "B: números" (el-mayor > '(3 8 5)) 8)
(probar "B: otro orden, el menor" (el-mayor < '(3 8 1 5)) 1)
(probar "B: la cadena más larga"
        (el-mayor (lambda (a b) (> (string-length a) (string-length b))) '("sol" "luna" "mar"))
        "luna")
(probar "B: un empate deja el primero"
        (el-mayor (lambda (a b) (> (cdr a) (cdr b))) '((x . 2) (y . 7) (z . 7)))
        '(y . 7))
(probar "B: uno solo" (el-mayor > '(42)) 42)
(probar "C: todos por debajo" (todos-por-debajo? '((10 30 20) (1 50 30) (30 40 90)) 100) #t)
(probar "C: uno llega justo" (todos-por-debajo? '((10 30 20) (1 50 30) (30 40 90)) 90) #f)
(probar "C: ninguna lista" (todos-por-debajo? '() 0) #t)
(probar "C: con plegado, por debajo" (todos-por-debajo-con-plegado? '((10 30 20) (1 50 30)) 51) #t)
(probar "C: con plegado, uno pasa" (todos-por-debajo-con-plegado? '((10 30 20) (1 50 30)) 50) #f)
(probar "C: con plegado, ninguna lista" (todos-por-debajo-con-plegado? '() 0) #t)
(probar "D: aprueban solo el primero" (cuantos-aprueban-solo-el-primero curso) 2)
(probar "D: nadie" (cuantos-aprueban-solo-el-primero '((zoe 2 9))) 0)
(probar "D: los aprobados" (nombres-de-aprobados curso) '(ana bruno carla fede))
(probar "D: ningún aprobado" (nombres-de-aprobados '((zoe 2 9) (ivo 5 6))) '())
(probar "D: los promedios" (promedios-de-parciales curso) '(19/3 . 11/2))
(probar "D: un solo alumno" (promedios-de-parciales '((zoe 2 9))) '(2 . 9))
(probar "E: de 3" (multiplos-y-no-multiplos 3 '(3 4 6 9 10)) '(3 . 2))
(probar "E: de 5, con el 0 y negativos" (multiplos-y-no-multiplos 5 '(0 -10 7)) '(2 . 1))
(probar "E: la vacía" (multiplos-y-no-multiplos 2 '()) '(0 . 0))
(probar "F: dos tablas"
        (sort (tablas-sumadas '((a . 1) (b . 2)) '((b . 5) (c . 3))) antes-por-cuenta?)
        '((b . 7) (c . 3) (a . 1)))
(probar "F: la primera vacía" (tablas-sumadas '() '((b . 5))) '((b . 5)))
(probar "F: la segunda vacía" (tablas-sumadas '((a . 4)) '()) '((a . 4)))
(probar "F: la tabla del campeonato"
        (tabla-de-posiciones carreras puntos)
        '((rossi . 22) (ortiz . 20) (castro . 16) (vidal . 9) (lucero . 4) (mansilla . 4) (benitez . 3)))
(probar "F: un empate se ordena por nombre"
        (tabla-de-posiciones (list (carrera 'junin '(vidal castro))
                                   (carrera 'azul '(castro vidal)))
                             puntos)
        '((castro . 16) (vidal . 16)))
(probar "F: sin carreras" (puntos-acumulados '() puntos) '())
(probar "G: el resumen de nada" (resumen '()) '(0))
(probar "G: un mes de movimientos"
        (resumen (list sueldo luz cajero internet))
        '(761200 "depósito" "luz" "extracción" "internet"))
(probar "G: el saldo puede quedar negativo" (car (resumen (list luz (crea-deposito 5000)))) -2300)
(probar "G: los conceptos en orden"
        (cdr (resumen (list internet cajero sueldo)))
        '("internet" "extracción" "depósito"))
;;; contexto
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))
;;; predecir
(length (filtrar (lambda (x) (= (remainder x 4) 0)) (intervalo 1 18)))
                                               ; ⇒ 4
; Los múltiplos de 4 entre 1 y 18 son 4, 8, 12 y 16.
(map (lambda (x) (+ x 50)) '(3 5 8 10 12))     ; ⇒ (53 55 58 60 62)
; map suma 50 a cada uno y conserva el orden.
(plegar-derecha + 0 (filtrar (lambda (x) (= (remainder x 5) 0)) (map (lambda (x) (+ x 50)) '(3 5 8 10 12))))
                                               ; ⇒ 115
; De (53 55 58 60 62) quedan los múltiplos de 5, 55 y 60, y se suman.
(map string-length (sort '("ala" "mariposa" "de" "sol") (lambda (a b) (< (string-length a) (string-length b)))))
                                               ; ⇒ (2 3 3 8)
; sort ordena las palabras por su largo; después, map cambia cada una por su largo.
(plegar-derecha (lambda (s n) (+ (string-length s) n)) 0 '("ala" "de" "sol"))
                                               ; ⇒ 8
; La lambda recibe la cadena y el largo del resto, en el orden de plegar-derecha: 3 + 2 + 3.
(plegar-izquierda (lambda (n s) (+ n (string-length s))) 0 '("ala" "de" "sol"))
                                               ; ⇒ 8
; Por la izquierda, lo acumulado llega primero: la lambda tiene los argumentos en ese orden.
(plegar-derecha (lambda (n s) (+ n (string-length s))) 0 '("ala" "de" "sol"))
                                               ; ⇒ error
; La lambda de la fila anterior, pasada a plegar-derecha: recibe "sol" como n y 0 como s, y string-length de 0 es un error.
(plegar-izquierda (lambda (pares s) (cons (cons s (string-length s)) pares)) '() '("ala" "de" "sol"))
                                               ; ⇒ (("sol" . 3) ("de" . 2) ("ala" . 3))
; Cada par va adelante de los ya armados: por la izquierda, la lista sale al revés.
