; fuentes: HtDP2e-ej-293, HtDP2e-ej-294, HtDP2e-ej-295
;;; propuesto
; Una especificación dice qué resultados son correctos, sin calcularlos.
; Las tres de este ejercicio son fábricas: reciben los datos de una
; llamada y devuelven el predicado que dice si un resultado es una
; respuesta correcta para esa llamada. Ninguna llama a member ni a
; posicion: describen la respuesta con pertenece?, primeros,
; sin-los-primeros, length y list-ref.
; A. especificacion-de-busqueda: recibe x y l, y devuelve el predicado
;    «r es una respuesta correcta de (member x l)»: #f si x no está en
;    l, y si está, el sufijo de l que empieza con su primera aparición.
; B. especificacion-de-indice: recibe x y l, y devuelve el predicado
;    «i es una respuesta correcta de (posicion x l)»: #f si x no está, y
;    si está, la posición de su primera aparición, contando desde 0.
; C. especificacion-de-posiciones: recibe n, ancho y alto, y devuelve el
;    predicado «la lista tiene n posiciones, y cada una es un par
;    (x . y) de enteros con 0 <= x < ancho y 0 <= y < alto».
; D. posiciones-malas: recibe lo mismo que posiciones-al-azar y da una
;    lista que cumple la especificación de C sin ser al azar.
; ((especificacion-de-busqueda 'c '(a b c d)) '(c d))       ; ⇒ #t
; ((especificacion-de-indice 'b '(a b c b)) 3)              ; ⇒ #f
; ((especificacion-de-posiciones 2 10 5) '((9 . 0) (3 . 5))) ; ⇒ #f

; pertenece?, de la sección 3.2.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; primeros y sin-los-primeros, de la sección 3.3.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; posicion, de la sección 1.8: la posición desde 0 de la primera
; aparición de buscado en l, o #f.
; firma: a (lista-de a) -> (o-falso natural)
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; n posiciones al azar en un rectángulo de ancho por alto, con aleatorio
; de la biblioteca: cada sorteo deja la semilla del siguiente.
; firma: natural natural-positivo natural-positivo entero -> (lista-de (par-de natural natural))
(define (posiciones-al-azar n ancho alto semilla)
  (if (= n 0)
      '()
      (let* ((sorteo-x (aleatorio semilla ancho))
             (sorteo-y (aleatorio (cdr sorteo-x) alto)))
        (cons (cons (car sorteo-x) (car sorteo-y))
              (posiciones-al-azar (- n 1) ancho alto (cdr sorteo-y))))))

; firma: a (lista-de a) -> ((o-falso (lista-de a)) -> booleano)
(define (especificacion-de-busqueda x l)
  ...)

; firma: a (lista-de a) -> ((o-falso natural) -> booleano)
(define (especificacion-de-indice x l)
  ...)

; firma: natural natural-positivo natural-positivo -> ((lista-de (par-de entero entero)) -> booleano)
(define (especificacion-de-posiciones n ancho alto)
  ...)

; firma: natural natural-positivo natural-positivo entero -> (lista-de (par-de natural natural))
(define (posiciones-malas n ancho alto semilla)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: a (lista-de a) -> (o-falso natural)
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: natural natural-positivo natural-positivo entero -> (lista-de (par-de natural natural))
(define (posiciones-al-azar n ancho alto semilla)
  (if (= n 0)
      '()
      (let* ((sorteo-x (aleatorio semilla ancho))
             (sorteo-y (aleatorio (cdr sorteo-x) alto)))
        (cons (cons (car sorteo-x) (car sorteo-y))
              (posiciones-al-azar (- n 1) ancho alto (cdr sorteo-y))))))

; Si x está, r tiene que ser un par que empieza con x, igual a lo que
; queda de l después de sus k primeros elementos, y x no puede estar
; entre esos k. Si x no está, la única respuesta correcta es #f.
; firma: a (lista-de a) -> ((o-falso (lista-de a)) -> booleano)
(define (especificacion-de-busqueda x l)
  (lambda (r)
    (if (pertenece? x l)
        (and (pair? r)
             (equal? (car r) x)
             (let ((k (- (length l) (length r))))
               (and (>= k 0)
                    (equal? (sin-los-primeros k l) r)
                    (not (pertenece? x (primeros k l))))))
        (not r))))

; Si x está, i tiene que ser un entero exacto entre 0 y el largo menos
; uno, en esa posición tiene que estar x, y antes no.
; firma: a (lista-de a) -> ((o-falso natural) -> booleano)
(define (especificacion-de-indice x l)
  (lambda (i)
    (if (pertenece? x l)
        (and (integer? i)
             (exact? i)
             (<= 0 i)
             (< i (length l))
             (equal? (list-ref l i) x)
             (not (pertenece? x (primeros i l))))
        (not i))))

; firma: natural-positivo natural-positivo -> ((par-de entero entero) -> booleano)
(define (dentro-del-rectangulo ancho alto)
  (lambda (p)
    (and (pair? p)
         (integer? (car p))
         (integer? (cdr p))
         (<= 0 (car p))
         (< (car p) ancho)
         (<= 0 (cdr p))
         (< (cdr p) alto))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos-cumplen? p l)
  (cond ((null? l) #t)
        ((p (car l)) (todos-cumplen? p (cdr l)))
        (else #f)))

; firma: natural natural-positivo natural-positivo -> ((lista-de (par-de entero entero)) -> booleano)
(define (especificacion-de-posiciones n ancho alto)
  (lambda (posiciones)
    (and (= (length posiciones) n)
         (todos-cumplen? (dentro-del-rectangulo ancho alto) posiciones))))

; Todas en el rincón (0 . 0): siempre la misma lista, sea cual sea la
; semilla.
; firma: natural natural-positivo natural-positivo entero -> (lista-de (par-de natural natural))
(define (posiciones-malas n ancho alto semilla)
  (if (= n 0)
      '()
      (cons (cons 0 0) (posiciones-malas (- n 1) ancho alto semilla))))
;;; alternativa comparando
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: a (lista-de a) -> (o-falso natural)
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: natural natural-positivo natural-positivo entero -> (lista-de (par-de natural natural))
(define (posiciones-al-azar n ancho alto semilla)
  (if (= n 0)
      '()
      (let* ((sorteo-x (aleatorio semilla ancho))
             (sorteo-y (aleatorio (cdr sorteo-x) alto)))
        (cons (cons (car sorteo-x) (car sorteo-y))
              (posiciones-al-azar (- n 1) ancho alto (cdr sorteo-y))))))

; Correctas, pero no son especificaciones: calculan la respuesta con
; member y con posicion, y la comparan. Si member tuviera un error, la
; especificación lo tendría también.
; firma: a (lista-de a) -> ((o-falso (lista-de a)) -> booleano)
(define (especificacion-de-busqueda x l)
  (lambda (r) (equal? r (member x l))))

; firma: a (lista-de a) -> ((o-falso natural) -> booleano)
(define (especificacion-de-indice x l)
  (lambda (i) (eqv? i (posicion x l))))

; Sin recursión propia: cuántas posiciones están dentro, con map y
; apply +, tiene que ser n, igual que el largo.
; firma: natural natural-positivo natural-positivo -> ((lista-de (par-de entero entero)) -> booleano)
(define (especificacion-de-posiciones n ancho alto)
  (lambda (posiciones)
    (and (= (length posiciones) n)
         (= n (apply + (map (lambda (p)
                              (if (and (pair? p)
                                       (integer? (car p))
                                       (integer? (cdr p))
                                       (<= 0 (car p) (- ancho 1))
                                       (<= 0 (cdr p) (- alto 1)))
                                  1
                                  0))
                            posiciones))))))

; Al azar solo en una fila: todas con y = 0.
; firma: natural natural-positivo natural-positivo entero -> (lista-de (par-de natural natural))
(define (posiciones-malas n ancho alto semilla)
  (map (lambda (p) (cons (car p) 0))
       (posiciones-al-azar n ancho alto semilla)))
;;; pruebas
; Una comprobación propia de las pruebas, para D: no depende de C.
(define (posiciones-buenas? posiciones n ancho alto)
  (and (= (length posiciones) n)
       (null? (apply append
                     (map (lambda (p)
                            (if (and (pair? p)
                                     (integer? (car p))
                                     (integer? (cdr p))
                                     (<= 0 (car p) (- ancho 1))
                                     (<= 0 (cdr p) (- alto 1)))
                                '()
                                (list p)))
                          posiciones)))))

(probar "A: el sufijo de la primera aparición" ((especificacion-de-busqueda 'c '(a b c d)) '(c d)) #t)
(probar "A: lo que da member" ((especificacion-de-busqueda 'c '(a b c d)) (member 'c '(a b c d))) #t)
(probar "A: la lista entera, si x es el primero" ((especificacion-de-busqueda 'a '(a b)) '(a b)) #t)
(probar "A: no es un sufijo" ((especificacion-de-busqueda 'c '(a b c d)) '(c)) #f)
(probar "A: el sufijo después de x" ((especificacion-de-busqueda 'c '(a b c d)) '(d)) #f)
(probar "A: la segunda aparición no" ((especificacion-de-busqueda 'b '(a b c b)) '(b)) #f)
(probar "A: la primera sí" ((especificacion-de-busqueda 'b '(a b c b)) '(b c b)) #t)
(probar "A: x está y la respuesta es #f" ((especificacion-de-busqueda 'b '(a b)) #f) #f)
(probar "A: x no está: #f" ((especificacion-de-busqueda 'z '(a b)) #f) #t)
(probar "A: x no está: la vacía no sirve" ((especificacion-de-busqueda 'z '(a b)) '()) #f)
(probar "A: la lista vacía" ((especificacion-de-busqueda 'a '()) #f) #t)
(probar "A: listas comparadas con equal?" ((especificacion-de-busqueda '(1) '((0) (1) (2))) '((1) (2))) #t)
(probar "A: member cumple con todas"
        (map (lambda (x) ((especificacion-de-busqueda x '(a b a c)) (member x '(a b a c))))
             '(a b c z))
        '(#t #t #t #t))
(probar "A: dos especificaciones a la vez"
        (let ((f (especificacion-de-busqueda 'a '(b a)))
              (g (especificacion-de-busqueda 'b '(b a))))
          (list (f '(a)) (g '(a))))
        '(#t #f))
(probar "B: la primera aparición" ((especificacion-de-indice 'c '(a b c d)) 2) #t)
(probar "B: otra posición" ((especificacion-de-indice 'c '(a b c d)) 3) #f)
(probar "B: la segunda aparición no" ((especificacion-de-indice 'b '(a b c b)) 3) #f)
(probar "B: la primera sí" ((especificacion-de-indice 'b '(a b c b)) 1) #t)
(probar "B: x no está: #f" ((especificacion-de-indice 'z '(a b)) #f) #t)
(probar "B: x no está: 0 no sirve" ((especificacion-de-indice 'z '(a b)) 0) #f)
(probar "B: x está y la respuesta es #f" ((especificacion-de-indice 'a '(a)) #f) #f)
(probar "B: fuera de la lista" ((especificacion-de-indice 'a '(a)) 5) #f)
(probar "B: negativa" ((especificacion-de-indice 'a '(a)) -1) #f)
(probar "B: inexacta" ((especificacion-de-indice 'c '(a b c)) 2.0) #f)
(probar "B: posicion cumple con todas"
        (map (lambda (x) ((especificacion-de-indice x '(a b a c)) (posicion x '(a b a c))))
             '(a b c z))
        '(#t #t #t #t))
(probar "B: dos especificaciones a la vez"
        (let ((f (especificacion-de-indice 'a '(b a)))
              (g (especificacion-de-indice 'b '(b a))))
          (list (f 1) (g 1)))
        '(#t #f))
(probar "C: tres posiciones dentro" ((especificacion-de-posiciones 3 10 20) '((0 . 0) (9 . 19) (5 . 7))) #t)
(probar "C: x igual al ancho" ((especificacion-de-posiciones 2 10 20) '((10 . 0) (1 . 1))) #f)
(probar "C: y igual al alto" ((especificacion-de-posiciones 1 10 20) '((0 . 20))) #f)
(probar "C: y negativa" ((especificacion-de-posiciones 1 10 20) '((3 . -1))) #f)
(probar "C: no es entera" ((especificacion-de-posiciones 1 10 20) '((1/2 . 3))) #f)
(probar "C: una de menos" ((especificacion-de-posiciones 3 10 20) '((0 . 0) (1 . 1))) #f)
(probar "C: ninguna" ((especificacion-de-posiciones 0 10 20) '()) #t)
(probar "C: cincuenta al azar" ((especificacion-de-posiciones 50 30 8) (posiciones-al-azar 50 30 8 2026)) #t)
(probar "C: dos especificaciones a la vez"
        (let ((chica (especificacion-de-posiciones 1 2 2))
              (grande (especificacion-de-posiciones 1 100 100)))
          (list (chica '((50 . 50))) (grande '((50 . 50)))))
        '(#f #t))
(probar "D: cumple la especificación" (posiciones-buenas? (posiciones-malas 5 10 20 7) 5 10 20) #t)
(probar "D: con otra semilla y otro rectángulo" (posiciones-buenas? (posiciones-malas 8 3 2 41) 8 3 2) #t)
(probar "D: ninguna" (posiciones-malas 0 10 20 7) '())
(probar "D: también para C" ((especificacion-de-posiciones 6 4 4) (posiciones-malas 6 4 4 13)) #t)
