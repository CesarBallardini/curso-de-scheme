; fuentes: ML-6.151
;;; propuesto
; A. conjunto-mapeo: la imagen del conjunto c por f, es decir, el
;    conjunto de los (f x) de los x de c, sin repetidos.
; B. conjunto-filtrado: el conjunto de los elementos de c que cumplen p.
; C. tabla-mapeo: la tabla con las mismas claves que t, en el mismo
;    orden, y f aplicada a cada valor.
; D. tabla-compuesta: la tabla que lleva cada clave k de t1 al valor
;    que t2 le da a (el valor de k en t1). Si el valor de k en t1 no es
;    clave de t2, k no aparece. Las claves quedan en el orden de t1.
; (conjunto-mapeo abs '(-2 1 2 -1))             ; ⇒ (2 1)
; (tabla-mapeo (lambda (v) (* 2 v)) '((a . 1) (b . 5)))
;                                               ; ⇒ ((a . 2) (b . 10))
; (tabla-compuesta '((x . 10) (y . 20)) '((ana . x) (eva . z) (luz . y)))
;                                               ; ⇒ ((ana . 10) (luz . 20))

; De la sección 3.8.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; De la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> b) (conjunto-de a) -> (conjunto-de b)
(define (conjunto-mapeo f c)
  ...)

; firma: (a -> booleano) (conjunto-de a) -> (conjunto-de a)
(define (conjunto-filtrado p c)
  ...)

; firma: (v -> w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-mapeo f t)
  ...)

; firma: (tabla-de v w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-compuesta t2 t1)
  ...)
;;; solucion
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; La imagen: map transforma cada elemento, y dos elementos distintos
; pueden ir a parar al mismo valor; sin-repetidos los junta.
; firma: (a -> b) (conjunto-de a) -> (conjunto-de b)
(define (conjunto-mapeo f c)
  (sin-repetidos (map f c)))

; Quitar elementos de una lista sin repetidos no crea repetidos.
; firma: (a -> booleano) (conjunto-de a) -> (conjunto-de a)
(define (conjunto-filtrado p c)
  (filtrar p c))

; Cada par se rearma con su clave y el valor transformado.
; firma: (v -> w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-mapeo f t)
  (map (lambda (par) (cons (car par) (f (cdr par)))) t))

; Primero quedan los pares de t1 cuyo valor es clave de t2; después,
; cada valor se cambia por el que le da t2: un tabla-mapeo.
; firma: (tabla-de v w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-compuesta t2 t1)
  (tabla-mapeo (lambda (v) (valor-de v t2 'sin-valor))
               (filtrar (lambda (par) (assoc (cdr par) t2)) t1)))
;;; alternativa recursivas
; Las cuatro de primer orden, cada una con su recursión.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (a -> b) (conjunto-de a) -> (conjunto-de b)
(define (conjunto-mapeo f c)
  (if (null? c)
      '()
      (let ((resto (conjunto-mapeo f (cdr c))))
        (if (pertenece? (f (car c)) resto)
            resto
            (cons (f (car c)) resto)))))

; firma: (a -> booleano) (conjunto-de a) -> (conjunto-de a)
(define (conjunto-filtrado p c)
  (cond ((null? c) '())
        ((p (car c)) (cons (car c) (conjunto-filtrado p (cdr c))))
        (else (conjunto-filtrado p (cdr c)))))

; firma: (v -> w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-mapeo f t)
  (if (null? t)
      '()
      (cons (cons (car (car t)) (f (cdr (car t))))
            (tabla-mapeo f (cdr t)))))

; firma: (tabla-de v w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-compuesta t2 t1)
  (cond ((null? t1) '())
        ((assoc (cdr (car t1)) t2)
         (cons (cons (car (car t1)) (cdr (assoc (cdr (car t1)) t2)))
               (tabla-compuesta t2 (cdr t1))))
        (else (tabla-compuesta t2 (cdr t1)))))
;;; alternativa con-plegado
; La imagen se arma agregando cada (f x) al conjunto, como el agregado
; de la sección 3.8, con un plegado por la derecha de la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: (a -> b) (conjunto-de a) -> (conjunto-de b)
(define (conjunto-mapeo f c)
  (plegar-derecha (lambda (x resto) (agregado (f x) resto)) '() c))

; firma: (a -> booleano) (conjunto-de a) -> (conjunto-de a)
(define (conjunto-filtrado p c)
  (plegar-derecha (lambda (x resto) (if (p x) (cons x resto) resto)) '() c))

; firma: (v -> w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-mapeo f t)
  (plegar-derecha (lambda (par resto) (cons (cons (car par) (f (cdr par))) resto))
                  '()
                  t))

; firma: (tabla-de v w) (tabla-de c v) -> (tabla-de c w)
(define (tabla-compuesta t2 t1)
  (plegar-derecha (lambda (par resto)
                    (let ((encontrado (assoc (cdr par) t2)))
                      (if encontrado
                          (cons (cons (car par) (cdr encontrado)) resto)
                          resto)))
                  '()
                  t1))
;;; pruebas
(probar "imagen por abs, en cualquier orden"
        (sort (conjunto-mapeo abs '(-2 1 2 -1 3)) <)
        '(1 2 3))
(probar "la imagen no tiene repetidos"
        (length (conjunto-mapeo (lambda (n) (modulo n 3)) '(1 2 3 4 5 6 7)))
        3)
(probar "imagen del vacío" (conjunto-mapeo abs '()) '())
(probar "imagen por una función constante"
        (conjunto-mapeo (lambda (x) 'cero) '(a b c))
        '(cero))
(probar "imagen por una inyectiva tiene el mismo cardinal"
        (sort (conjunto-mapeo (lambda (n) (* 10 n)) '(3 1 2)) <)
        '(10 20 30))
(probar "filtrar los pares"
        (sort (conjunto-filtrado even? '(5 2 8 3 4)) <)
        '(2 4 8))
(probar "filtrar con una lambda"
        (conjunto-filtrado (lambda (s) (eq? s 'sol)) '(luna sol nube))
        '(sol))
(probar "filtrar sin ninguno" (conjunto-filtrado negative? '(1 2 3)) '())
(probar "tabla-mapeo sobre los valores"
        (tabla-mapeo (lambda (v) (* 2 v)) '((a . 1) (b . 5)))
        '((a . 2) (b . 10)))
(probar "tabla-mapeo con otra función"
        (tabla-mapeo - '((lunes . 3) (martes . -4) (miercoles . 0)))
        '((lunes . -3) (martes . 4) (miercoles . 0)))
(probar "tabla-mapeo cambia el tipo de los valores"
        (tabla-mapeo even? '((x . 1) (y . 2)))
        '((x . #f) (y . #t)))
(probar "tabla-mapeo de la vacía" (tabla-mapeo abs '()) '())
(probar "tabla-compuesta, con una clave que falta"
        (tabla-compuesta '((x . 10) (y . 20)) '((ana . x) (eva . z) (luz . y)))
        '((ana . 10) (luz . 20)))
(probar "tabla-compuesta: dos claves al mismo valor"
        (tabla-compuesta '((rojo . "pare") (verde . "siga"))
                         '((esquina-1 . verde) (esquina-2 . rojo) (esquina-3 . verde)))
        '((esquina-1 . "siga") (esquina-2 . "pare") (esquina-3 . "siga")))
(probar "tabla-compuesta con números como claves"
        (tabla-compuesta '((1 . uno) (2 . dos)) '((a . 2) (b . 3) (c . 1)))
        '((a . dos) (c . uno)))
(probar "tabla-compuesta sin coincidencias"
        (tabla-compuesta '((p . 1)) '((a . q) (b . r)))
        '())
(probar "tabla-compuesta con un valor #f en t2"
        (tabla-compuesta '((x . #f)) '((a . x)))
        '((a . #f)))
(probar-error "conjunto-mapeo con algo que no es función"
              (conjunto-mapeo 3 '(1 2)))
