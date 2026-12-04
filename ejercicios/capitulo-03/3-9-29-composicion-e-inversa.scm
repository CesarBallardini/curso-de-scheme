; fuentes: ML-4.84, ML-4.85
;;; propuesto
; compuesta: la tabla de «f después de g». A cada clave x de g le asigna
; el valor de f en el valor de g en x. Una clave de g cuyo valor no es
; clave de f queda afuera.
; tabla-inversa: la tabla que da vuelta cada par de una tabla inyectiva,
; o #f si la tabla no es inyectiva.
; (compuesta '((1187 . 9) (1203 . 7)) '((ana . 1203) (bruno . 1187) (dario . 1311)))
; ; ⇒ ((ana . 7) (bruno . 9))
; (tabla-inversa '((ana . 1203) (bruno . 1187))) ; ⇒ ((1203 . ana) (1187 . bruno))
; (tabla-inversa '((ana . rosario) (carla . rosario))) ; ⇒ #f

; Ya están escritas: valor-de y dominio, del texto, e inyectiva?, de
; 3-9-relaciones, con las funciones que usa.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

; firma: (lista-de (par-de a b)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; firma: (relacion-de a b) -> booleano
(define (funcion? rel)
  (conjunto? (primeros-de-cada-una rel)))

; firma: (lista-de (par-de a b)) -> (lista-de b)
(define (segundos-de-cada-par l)
  (if (null? l)
      '()
      (cons (cdr (car l))
            (segundos-de-cada-par (cdr l)))))

; firma: (relacion-de a b) -> booleano
(define (inyectiva? rel)
  (and (funcion? rel)
       (conjunto? (segundos-de-cada-par rel))))

; firma: (tabla-de b c) (tabla-de a b) -> (tabla-de a c)
(define (compuesta f g)
  ...)

; firma: (tabla-de a b) -> (tabla-de b a), o #f
(define (tabla-inversa tabla)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

; firma: (lista-de (par-de a b)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; firma: (relacion-de a b) -> booleano
(define (funcion? rel)
  (conjunto? (primeros-de-cada-una rel)))

; firma: (lista-de (par-de a b)) -> (lista-de b)
(define (segundos-de-cada-par l)
  (if (null? l)
      '()
      (cons (cdr (car l))
            (segundos-de-cada-par (cdr l)))))

; firma: (relacion-de a b) -> booleano
(define (inyectiva? rel)
  (and (funcion? rel)
       (conjunto? (segundos-de-cada-par rel))))

; Se recorre g. Si el valor del primer par es clave de f, el par nuevo
; lleva la clave de g y el valor de f; si no, la clave queda afuera.
; firma: (tabla-de b c) (tabla-de a b) -> (tabla-de a c)
(define (compuesta f g)
  (cond ((null? g) '())
        ((pertenece? (cdr (car g)) (dominio f))
         (cons (cons (car (car g)) (valor-de (cdr (car g)) f #f))
               (compuesta f (cdr g))))
        (else (compuesta f (cdr g)))))

; invertidos: cada par dado vuelta, como inversa en 3-9-relaciones.
; firma: (tabla-de a b) -> (relacion-de b a)
(define (invertidos tabla)
  (if (null? tabla)
      '()
      (cons (cons (cdr (car tabla)) (car (car tabla)))
            (invertidos (cdr tabla)))))

; La precondición primero: solo una tabla inyectiva tiene inversa.
; firma: (tabla-de a b) -> (tabla-de b a), o #f
(define (tabla-inversa tabla)
  (if (inyectiva? tabla)
      (invertidos tabla)
      #f))
;;; alternativa con-assoc
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

; firma: (lista-de (par-de a b)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; firma: (relacion-de a b) -> booleano
(define (funcion? rel)
  (conjunto? (primeros-de-cada-una rel)))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; assoc busca una sola vez: devuelve el par de f, o #f si el valor de g
; no es clave de f.
; firma: (tabla-de b c) (tabla-de a b) -> (tabla-de a c)
(define (compuesta f g)
  (if (null? g)
      '()
      (let ((par (assoc (cdr (car g)) f))
            (resto (compuesta f (cdr g))))
        (if par
            (cons (cons (car (car g)) (cdr par)) resto)
            resto))))

; firma: (tabla-de a b) -> (relacion-de b a)
(define (invertidos tabla)
  (if (null? tabla)
      '()
      (cons (cons (cdr (car tabla)) (car (car tabla)))
            (invertidos (cdr tabla)))))

; Como inyectiva-por-inversa?: se da vuelta la tabla, y se mira si el
; resultado es una función.
; firma: (tabla-de a b) -> (tabla-de b a), o #f
(define (tabla-inversa tabla)
  (let ((vuelta (invertidos tabla)))
    (if (funcion? vuelta)
        vuelta
        #f)))
;;; pruebas
(define (mismos-valores? claves f g)
  (or (null? claves)
      (let ((en-f (assoc (car claves) f))
            (en-g (assoc (car claves) g)))
        (and en-g
             (equal? (cdr en-f) (cdr en-g))
             (mismos-valores? (cdr claves) f g)))))
(define (misma-tabla? f g)
  (and (mismos-valores? (dominio f) f g)
       (mismos-valores? (dominio g) g f)))
(define legajos '((ana . 1203) (bruno . 1187) (carla . 1240) (dario . 1311)))
(define notas '((1187 . 9) (1203 . 7) (1240 . 10)))
(probar "las notas de cada alumno"
        (misma-tabla? (compuesta notas legajos) '((ana . 7) (bruno . 9) (carla . 10)))
        #t)
(probar "sin la clave cuyo legajo no tiene nota"
        (valor-de 'dario (compuesta notas legajos) 'sin-nota)
        'sin-nota)
(probar "al revés no se puede componer" (compuesta legajos notas) '())
(probar "con un valor #f"
        (compuesta '((1 . #f) (2 . #t)) '((a . 1) (b . 2)))
        '((a . #f) (b . #t)))
(probar "con g vacía" (compuesta notas '()) '())
(probar "con f vacía" (compuesta '() legajos) '())
(probar "la inversa"
        (misma-tabla? (tabla-inversa legajos)
                      '((1203 . ana) (1187 . bruno) (1240 . carla) (1311 . dario)))
        #t)
(probar "una tabla que no es inyectiva"
        (tabla-inversa '((ana . rosario) (bruno . parana) (carla . rosario)))
        #f)
(probar "la inversa de la vacía" (tabla-inversa '()) '())
(probar "la inversa de la inversa"
        (misma-tabla? (tabla-inversa (tabla-inversa legajos)) legajos)
        #t)
(probar "la inversa después de la tabla es la identidad"
        (misma-tabla? (compuesta (tabla-inversa legajos) legajos)
                      '((ana . ana) (bruno . bruno) (carla . carla) (dario . dario)))
        #t)
;;; clasificar
; opciones: tiene-inversa, no-tiene-inversa
'((lunes . 1) (martes . 2) (miercoles . 3))    ; ⇒ tiene-inversa
; Cada día tiene su número, y cada número su día: la tabla es inyectiva.
'((lunes . habil) (sabado . feriado) (martes . habil)) ; ⇒ no-tiene-inversa
; habil es el valor de dos claves: ¿la inversa le daría lunes o martes?
'((1 . 1) (2 . 4) (-2 . 4))                    ; ⇒ no-tiene-inversa
; Los cuadrados: el 2 y el -2 tienen el mismo cuadrado.
'((1 . 1) (2 . 4) (3 . 9))                     ; ⇒ tiene-inversa
; Los mismos cuadrados, sin negativos: la inversa es la raíz cuadrada.
'()                                            ; ⇒ tiene-inversa
; La tabla vacía es inyectiva, y su inversa es la vacía.
