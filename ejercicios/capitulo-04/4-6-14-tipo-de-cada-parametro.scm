; fuentes: 61A-H6.X
;;; propuesto
; atomo?, de la sección 4.5: todo lo que no es un par.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tablas de la sección 3.9.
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

; Una definición citada: (define (nombre parametro ...) cuerpo).
; firma: s-expresion -> (lista-de simbolo)
(define (parametros d)
  (cdr (cadr d)))

; firma: s-expresion -> s-expresion
(define (cuerpo d)
  (caddr d))

; El tipo que pide cada procedimiento a sus argumentos; ninguno si no
; pide ninguno de los dos.
; firma: s-expresion -> simbolo
(define (tipo-que-pide op)
  (cond ((memq op '(+ - * / = < >)) 'numero)
        ((memq op '(car cdr null? length append)) 'lista)
        (else 'ninguno)))

; tipos-de-parametros: la tabla de cada parámetro de la definición d con
; su tipo (procedimiento, numero, lista, desconocido o conflicto), en el
; orden de los parámetros.
; firma: s-expresion -> (tabla-de simbolo simbolo)
(define (tipos-de-parametros d)
  ...)
;;; solucion
; atomo?, de la sección 4.5: todo lo que no es un par.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tablas de la sección 3.9.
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

; Una definición citada: (define (nombre parametro ...) cuerpo).
; firma: s-expresion -> (lista-de simbolo)
(define (parametros d)
  (cdr (cadr d)))

; firma: s-expresion -> s-expresion
(define (cuerpo d)
  (caddr d))

; El tipo que pide cada procedimiento a sus argumentos; ninguno si no
; pide ninguno de los dos.
; firma: s-expresion -> simbolo
(define (tipo-que-pide op)
  (cond ((memq op '(+ - * / = < >)) 'numero)
        ((memq op '(car cdr null? length append)) 'lista)
        (else 'ninguno)))

; combinado: el tipo de un parámetro que tenía viejo y aparece en un
; uso que pide nuevo.
; firma: simbolo simbolo -> simbolo
(define (combinado viejo nuevo)
  (cond ((eq? nuevo 'ninguno) viejo)
        ((eq? viejo 'desconocido) nuevo)
        ((eq? viejo nuevo) viejo)
        (else 'conflicto)))

; anotado: la tabla con el uso de x anotado, si x es un parámetro; si
; no lo es, la misma tabla.
; firma: atomo simbolo (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (anotado x tipo tabla)
  (let ((viejo (valor-de x tabla #f)))
    (if viejo
        (sobrescrita x (combinado viejo tipo) tabla)
        tabla)))

; firma: (lista-de simbolo) -> (tabla-de simbolo simbolo)
(define (tabla-inicial ps)
  (if (null? ps)
      '()
      (cons (cons (car ps) 'desconocido)
            (tabla-inicial (cdr ps)))))

; usos-en: la tabla, con los usos que hay en la S-expresión x. Un átomo
; suelto no es un uso; una cita tampoco. Una lista es una aplicación: su
; primer elemento está en posición de operador.
; firma: s-expresion (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (usos-en x tabla)
  (cond ((atomo? x) tabla)
        ((eq? (car x) 'quote) tabla)
        (else (usos-en-argumentos (car x)
                                  (cdr x)
                                  (usos-del-operador (car x) tabla)))))

; firma: s-expresion (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (usos-del-operador op tabla)
  (if (atomo? op)
      (anotado op 'procedimiento tabla)
      (usos-en op tabla)))

; Las tres preguntas de la sección 4.5 sobre la lista de argumentos: la
; lista vacía, un primero que es un átomo (un uso que pide el tipo de
; op) y un primero que es una lista (se recorre).
; firma: s-expresion (lista-de s-expresion) (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (usos-en-argumentos op args tabla)
  (cond ((null? args) tabla)
        ((atomo? (car args))
         (usos-en-argumentos op
                             (cdr args)
                             (anotado (car args) (tipo-que-pide op) tabla)))
        (else (usos-en-argumentos op
                                  (cdr args)
                                  (usos-en (car args) tabla)))))

; firma: s-expresion -> (tabla-de simbolo simbolo)
(define (tipos-de-parametros d)
  (usos-en (cuerpo d) (tabla-inicial (parametros d))))
;;; alternativa lista-de-usos
; atomo?, de la sección 4.5: todo lo que no es un par.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tablas de la sección 3.9.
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

; Una definición citada: (define (nombre parametro ...) cuerpo).
; firma: s-expresion -> (lista-de simbolo)
(define (parametros d)
  (cdr (cadr d)))

; firma: s-expresion -> s-expresion
(define (cuerpo d)
  (caddr d))

; El tipo que pide cada procedimiento a sus argumentos; ninguno si no
; pide ninguno de los dos.
; firma: s-expresion -> simbolo
(define (tipo-que-pide op)
  (cond ((memq op '(+ - * / = < >)) 'numero)
        ((memq op '(car cdr null? length append)) 'lista)
        (else 'ninguno)))

; firma: simbolo simbolo -> simbolo
(define (combinado viejo nuevo)
  (cond ((eq? nuevo 'ninguno) viejo)
        ((eq? viejo 'desconocido) nuevo)
        ((eq? viejo nuevo) viejo)
        (else 'conflicto)))

; En dos pasos. Primero, la lista de todos los usos de x, cada uno un
; par (atomo . tipo pedido), sin mirar si el átomo es un parámetro.
; firma: s-expresion -> (lista-de (par-de atomo simbolo))
(define (usos x)
  (cond ((atomo? x) '())
        ((eq? (car x) 'quote) '())
        (else (append (usos-del-operador (car x))
                      (usos-de-argumentos (car x) (cdr x))))))

; firma: s-expresion -> (lista-de (par-de atomo simbolo))
(define (usos-del-operador op)
  (if (atomo? op)
      (list (cons op 'procedimiento))
      (usos op)))

; firma: s-expresion (lista-de s-expresion) -> (lista-de (par-de atomo simbolo))
(define (usos-de-argumentos op args)
  (cond ((null? args) '())
        ((atomo? (car args))
         (cons (cons (car args) (tipo-que-pide op))
               (usos-de-argumentos op (cdr args))))
        (else (append (usos (car args))
                      (usos-de-argumentos op (cdr args))))))

; Después, para cada parámetro, se combinan sus usos, desde desconocido.
; firma: simbolo (lista-de (par-de atomo simbolo)) simbolo -> simbolo
(define (tipo-segun-usos p us tipo)
  (cond ((null? us) tipo)
        ((eq? (car (car us)) p)
         (tipo-segun-usos p (cdr us) (combinado tipo (cdr (car us)))))
        (else (tipo-segun-usos p (cdr us) tipo))))

; firma: (lista-de simbolo) (lista-de (par-de atomo simbolo)) -> (tabla-de simbolo simbolo)
(define (tabla-de-tipos ps us)
  (if (null? ps)
      '()
      (cons (cons (car ps) (tipo-segun-usos (car ps) us 'desconocido))
            (tabla-de-tipos (cdr ps) us))))

; firma: s-expresion -> (tabla-de simbolo simbolo)
(define (tipos-de-parametros d)
  (tabla-de-tipos (parametros d) (usos (cuerpo d))))
;;; pruebas
(probar "dos números"
        (tipos-de-parametros '(define (f a b) (+ a b)))
        '((a . numero) (b . numero)))
(probar "sin parámetros" (tipos-de-parametros '(define (constante) 42)) '())
(probar "una lista y un parámetro que solo se pasa"
        (tipos-de-parametros
         '(define (largo-mas l n) (if (null? l) n (+ 1 (largo-mas (cdr l) n)))))
        '((l . lista) (n . desconocido)))
(probar "un procedimiento"
        (tipos-de-parametros '(define (dos-veces f x) (f (f x))))
        '((f . procedimiento) (x . desconocido)))
(probar "un conflicto entre procedimiento y lista"
        (tipos-de-parametros '(define (g h k) (h (car h) k)))
        '((h . conflicto) (k . desconocido)))
(probar "un conflicto entre número y lista"
        (tipos-de-parametros '(define (raro v) (+ v (length v))))
        '((v . conflicto)))
(probar "la misma clase dos veces no es un conflicto"
        (tipos-de-parametros '(define (chico? x) (< x (* x 2))))
        '((x . numero)))
(probar "un nombre citado no es un uso"
        (tipos-de-parametros '(define (con-cita a b) (cons 'a (* b b))))
        '((a . desconocido) (b . numero)))
(probar "una lista citada tampoco"
        (tipos-de-parametros '(define (lista-fija a) (append '(a b) (list a))))
        '((a . desconocido)))
(probar "cuatro clases en una definición"
        (tipos-de-parametros
         '(define (mezcla a b c d e) (a (append b c) (+ 1 d) (e d (car e)))))
        '((a . procedimiento) (b . lista) (c . lista) (d . numero) (e . conflicto)))
(probar "adentro de un cond"
        (tipos-de-parametros
         '(define (suma-lista l) (cond ((null? l) 0) (else (+ (car l) (suma-lista (cdr l)))))))
        '((l . lista)))
(probar "un operador que es una aplicación"
        (tipos-de-parametros '(define (h f g x) ((f g) x)))
        '((f . procedimiento) (g . desconocido) (x . desconocido)))
(probar "un parámetro que no se usa"
        (tipos-de-parametros '(define (primero-de l basura) (car l)))
        '((l . lista) (basura . desconocido)))
(probar-error "una definición sin lista de parámetros"
              (tipos-de-parametros '(define f 3)))
