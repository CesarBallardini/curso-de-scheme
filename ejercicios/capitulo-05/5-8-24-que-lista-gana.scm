; fuentes: FRBA08-G4-1.4
;;; propuesto
; Dos listas se enfrentan posición por posición: en cada una gana el
; elemento con el mayor (f x), y si dan lo mismo hay empate. Si los
; largos difieren, se comparan solo las posiciones de la más corta.
; (resultados-por-posicion abs '(4 -9 2) '(-5 3 2 8))
;                                    ; ⇒ (segunda primera empate)
; (lista-ganadora abs '(4 -9 2) '(-5 3 2 8))   ; ⇒ (4 -9 2)

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 3.3: los primeros n elementos de l.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Piedra, papel o tijera: ¿le gana a a b?
; firma: simbolo simbolo -> booleano
(define (le-gana? a b)
  (if (member (list a b) '((piedra tijera) (tijera papel) (papel piedra)))
      #t
      #f))

; A. Por cada posición, primera, segunda o empate. Con map de dos listas.
; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de simbolo)
(define (resultados-por-posicion f l1 l2)
  ...)

; B. La lista que gana más posiciones; con tantas ganadas como la otra,
;    la primera. Con filtrar y length.
; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora f l1 l2)
  ...)

; C. Lo mismo, cuando quién gana lo dice un predicado de dos argumentos:
;    (gana? a b) dice si a le gana a b.
; (lista-ganadora-segun le-gana? '(piedra papel) '(papel tijera))
;                                    ; ⇒ (papel tijera)
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora-segun gana? l1 l2)
  ...)
;;; solucion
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

; firma: simbolo simbolo -> booleano
(define (le-gana? a b)
  (if (member (list a b) '((piedra tijera) (tijera papel) (papel piedra)))
      #t
      #f))

; El map de R5RS pide listas del mismo largo: las dos se recortan al
; largo de la más corta.
; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de simbolo)
(define (resultados-por-posicion f l1 l2)
  (let ((n (min (length l1) (length l2))))
    (map (lambda (a b)
           (cond ((> (f a) (f b)) 'primera)
                 ((< (f a) (f b)) 'segunda)
                 (else 'empate)))
         (primeros n l1)
         (primeros n l2))))

; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora f l1 l2)
  (let ((resultados (resultados-por-posicion f l1 l2)))
    (if (>= (length (filtrar (lambda (r) (eq? r 'primera)) resultados))
            (length (filtrar (lambda (r) (eq? r 'segunda)) resultados)))
        l1
        l2)))

; La misma cuenta, con la pregunta de C en lugar de comparar (f a) y
; (f b).
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora-segun gana? l1 l2)
  (let* ((n (min (length l1) (length l2)))
         (resultados (map (lambda (a b)
                            (cond ((gana? a b) 'primera)
                                  ((gana? b a) 'segunda)
                                  (else 'empate)))
                          (primeros n l1)
                          (primeros n l2))))
    (if (>= (length (filtrar (lambda (r) (eq? r 'primera)) resultados))
            (length (filtrar (lambda (r) (eq? r 'segunda)) resultados)))
        l1
        l2)))
;;; alternativa desde-la-general
; C primero, y A y B como casos particulares: «a gana» es «(f a) es
; mayor que (f b)».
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

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de simbolo)
(define (resultados-segun gana? l1 l2)
  (let ((n (min (length l1) (length l2))))
    (map (lambda (a b)
           (cond ((gana? a b) 'primera)
                 ((gana? b a) 'segunda)
                 (else 'empate)))
         (primeros n l1)
         (primeros n l2))))

; firma: (a -> numero) -> (a a -> booleano)
(define (mayor-segun f)
  (lambda (a b) (> (f a) (f b))))

; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de simbolo)
(define (resultados-por-posicion f l1 l2)
  (resultados-segun (mayor-segun f) l1 l2))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora-segun gana? l1 l2)
  (let ((resultados (resultados-segun gana? l1 l2)))
    (if (>= (length (filtrar (lambda (r) (eq? r 'primera)) resultados))
            (length (filtrar (lambda (r) (eq? r 'segunda)) resultados)))
        l1
        l2)))

; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora f l1 l2)
  (lista-ganadora-segun (mayor-segun f) l1 l2))
;;; alternativa primer-orden
; Sin map ni filtrar: una recursión recorre las dos listas a la vez y
; lleva la ventaja de la primera (ganadas menos perdidas). Termina cuando
; se acaba cualquiera de las dos, así que no hace falta recortarlas.
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> entero
(define (ventaja gana? l1 l2)
  (cond ((or (null? l1) (null? l2)) 0)
        ((gana? (car l1) (car l2)) (+ 1 (ventaja gana? (cdr l1) (cdr l2))))
        ((gana? (car l2) (car l1)) (- (ventaja gana? (cdr l1) (cdr l2)) 1))
        (else (ventaja gana? (cdr l1) (cdr l2)))))

; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de simbolo)
(define (resultados-por-posicion f l1 l2)
  (cond ((or (null? l1) (null? l2)) '())
        ((> (f (car l1)) (f (car l2)))
         (cons 'primera (resultados-por-posicion f (cdr l1) (cdr l2))))
        ((< (f (car l1)) (f (car l2)))
         (cons 'segunda (resultados-por-posicion f (cdr l1) (cdr l2))))
        (else (cons 'empate (resultados-por-posicion f (cdr l1) (cdr l2))))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora-segun gana? l1 l2)
  (if (>= (ventaja gana? l1 l2) 0)
      l1
      l2))

; firma: (a -> numero) (lista-de a) (lista-de a) -> (lista-de a)
(define (lista-ganadora f l1 l2)
  (lista-ganadora-segun (lambda (a b) (> (f a) (f b))) l1 l2))
;;; pruebas
(probar "A: el ejemplo" (resultados-por-posicion abs '(4 -9 2) '(-5 3 2 8))
        '(segunda primera empate))
(probar "A: con el cuadrado" (resultados-por-posicion (lambda (x) (* x x)) '(2 -5 1) '(-3 0 4))
        '(segunda primera segunda))
(probar "A: la primera más corta" (resultados-por-posicion string-length '("sol") '("luna" "mar"))
        '(segunda))
(probar "A: una vacía" (resultados-por-posicion abs '() '(1 2)) '())
(probar "B: el ejemplo" (lista-ganadora abs '(4 -9 2) '(-5 3 2 8)) '(4 -9 2))
(probar "B: gana la segunda" (lista-ganadora (lambda (x) (* x x)) '(2 -5 1) '(-3 0 4)) '(-3 0 4))
(probar "B: con -, gana el menor" (lista-ganadora - '(2 -5 1) '(-3 0 4)) '(2 -5 1))
(probar "B: empate en la cuenta, la primera"
        (lista-ganadora string-length '("tren" "barco") '("avion" "a")) '("tren" "barco"))
(probar "B: solo cuentan las posiciones de la más corta"
        (lista-ganadora car '((1 a) (2 b) (9 c) (9 d)) '((3 x) (5 y)))
        '((3 x) (5 y)))
(probar "B: dos vacías, la primera" (lista-ganadora abs '() '()) '())
(probar "C: piedra, papel o tijera"
        (lista-ganadora-segun
         (lambda (a b) (if (member (list a b) '((piedra tijera) (tijera papel) (papel piedra))) #t #f))
         '(piedra papel tijera)
         '(tijera tijera piedra))
        '(tijera tijera piedra))
(probar "C: con un empate en una posición"
        (lista-ganadora-segun
         (lambda (a b) (if (member (list a b) '((piedra tijera) (tijera papel) (papel piedra))) #t #f))
         '(papel piedra papel)
         '(piedra piedra tijera))
        '(papel piedra papel))
(probar "C: cadenas por orden alfabético"
        (lista-ganadora-segun string<? '("ana" "zoe" "eva") '("bea" "ada" "flor")) '("ana" "zoe" "eva"))
(probar "C: con >, la misma que B con la identidad"
        (list (lista-ganadora-segun > '(1 8 3) '(2 2 2)) (lista-ganadora (lambda (x) x) '(1 8 3) '(2 2 2)))
        '((1 8 3) (1 8 3)))
(probar-error "B: f que no se aplica a los elementos" (lista-ganadora abs '(a b) '(c d)))
