; fuentes: HtDP2e-ej-430, COMP210-S03-HW7-2
;;; propuesto
; Este ejercicio se hace después de la sección 5.4: usa filtrar, que el
; bloque trae escrito con recursión, como en esa sección. Trae también
; mezcla-segun, primeros y sin-los-primeros, del ejemplo
; 5-3-ordenar-con-comparador, e insertado-en-orden-segun, del ejercicio
; 5-3-18. menor? es un orden estricto.
; A. ordenada-rapida-segun: el ordenamiento rápido con menor?, en una
;    sola función: el primero es el pivote; los del resto que van antes
;    que él se ordenan y van delante, y los que no, ordenados, detrás.
; B. ordenador-por-partes: la plantilla de todo ordenamiento que parte
;    la lista, ordena las partes y las une. Recibe partida, que da un
;    par (parte1 . parte2) con los elementos de una lista de dos o más,
;    las dos partes más cortas que la lista; y unidas, que junta dos
;    listas ordenadas en una. Las dos reciben menor? primero. Devuelve
;    la función de menor? y una lista que la ordena: una lista de cero
;    o un elemento ya está ordenada.
; C. Con B, sin otra recursión: partida-primero-y-resto, unidas-insertando
;    (la primera parte tiene un solo elemento), partida-en-mitades (la
;    primera mitad tiene la mitad de los elementos, redondeada hacia
;    abajo) y unidas-mezclando; y con ellas, ordenada-por-insercion-segun
;    y ordenada-por-mezcla-segun.
; (ordenada-rapida-segun > '(5 2 8 1))          ; ⇒ (8 5 2 1)
; (partida-en-mitades < '(1 2 3 4 5))           ; ⇒ ((1 2) 3 4 5)
; (ordenada-por-mezcla-segun string<? '("uva" "ajo" "té")) ; ⇒ ("ajo" "té" "uva")

; filtrar, de la sección 5.4: los elementos de l que cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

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

; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((not (menor? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-rapida-segun menor? l)
  ...)

; firma: ((a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a)))
;        ((a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a))
;        -> ((a a -> booleano) (lista-de a) -> (lista-de a))
(define (ordenador-por-partes partida unidas)
  ...)

; firma: (a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-primero-y-resto menor? l)
  ...)

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (unidas-insertando menor? a b)
  ...)

; firma: (a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-en-mitades menor? l)
  ...)

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (unidas-mezclando menor? a b)
  ...)

(define ordenada-por-insercion-segun
  ...)

(define ordenada-por-mezcla-segun
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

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

; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((not (menor? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

; A. Las dos partes salen de filtrar con dos preguntas opuestas sobre
; el mismo menor?. Los empatados con el pivote van detrás de él, como
; en la lista: el orden es estable.
; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-rapida-segun menor? l)
  (if (null? l)
      '()
      (let ((pivote (car l))
            (resto (cdr l)))
        (append (ordenada-rapida-segun menor?
                                       (filtrar (lambda (x) (menor? x pivote)) resto))
                (cons pivote
                      (ordenada-rapida-segun menor?
                                             (filtrar (lambda (x) (not (menor? x pivote)))
                                                      resto)))))))

; B. La recursión va en una función interna, que ve a partida y a
; unidas; la plantilla la devuelve.
; firma: ((a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a)))
;        ((a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a))
;        -> ((a a -> booleano) (lista-de a) -> (lista-de a))
(define (ordenador-por-partes partida unidas)
  (define (ordenada menor? l)
    (if (or (null? l) (null? (cdr l)))
        l
        (let ((partes (partida menor? l)))
          (unidas menor?
                  (ordenada menor? (car partes))
                  (ordenada menor? (cdr partes))))))
  ordenada)

; C. Inserción: una parte de un elemento y el resto; se une insertando
; ese elemento en el resto ordenado.
; firma: (a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-primero-y-resto menor? l)
  (cons (list (car l)) (cdr l)))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (unidas-insertando menor? a b)
  (insertado-en-orden-segun menor? (car a) b))

; Mezcla: dos mitades; se unen mezclando.
; firma: (a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-en-mitades menor? l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (unidas-mezclando menor? a b)
  (mezcla-segun menor? a b))

(define ordenada-por-insercion-segun
  (ordenador-por-partes partida-primero-y-resto unidas-insertando))

(define ordenada-por-mezcla-segun
  (ordenador-por-partes partida-en-mitades unidas-mezclando))
;;; alternativa con-particion
; A, con una sola pasada por el resto: un let con nombre lleva las dos
; partes a la vez y pregunta menor? una vez por elemento. Las partes se
; arman al revés y se dan vuelta al final, para conservar el orden.
; C, con las uniones escritas en una línea: unidas-mezclando es
; mezcla-segun, sin lambda que la envuelva.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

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

; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((not (menor? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-rapida-segun menor? l)
  (if (null? l)
      '()
      (let ((pivote (car l)))
        (let partir ((resto (cdr l)) (antes '()) (despues '()))
          (cond ((null? resto)
                 (append (ordenada-rapida-segun menor? (reverse antes))
                         (cons pivote
                               (ordenada-rapida-segun menor? (reverse despues)))))
                ((menor? (car resto) pivote)
                 (partir (cdr resto) (cons (car resto) antes) despues))
                (else (partir (cdr resto) antes (cons (car resto) despues))))))))

; firma: ((a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a)))
;        ((a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a))
;        -> ((a a -> booleano) (lista-de a) -> (lista-de a))
(define (ordenador-por-partes partida unidas)
  (define (ordenada menor? l)
    (if (or (null? l) (null? (cdr l)))
        l
        (let ((partes (partida menor? l)))
          (unidas menor?
                  (ordenada menor? (car partes))
                  (ordenada menor? (cdr partes))))))
  ordenada)

; firma: (a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-primero-y-resto menor? l)
  (cons (list (car l)) (cdr l)))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (unidas-insertando menor? a b)
  (insertado-en-orden-segun menor? (car a) b))

; firma: (a a -> booleano) (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-en-mitades menor? l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

(define unidas-mezclando mezcla-segun)

(define ordenada-por-insercion-segun
  (ordenador-por-partes partida-primero-y-resto unidas-insertando))

(define ordenada-por-mezcla-segun
  (ordenador-por-partes partida-en-mitades unidas-mezclando))
;;; pruebas
(define por-cdr (lambda (p q) (< (cdr p) (cdr q))))
(define por-largo (lambda (a b) (< (string-length a) (string-length b))))

(probar "A: números" (ordenada-rapida-segun < '(5 2 8 1 9 3 7)) '(1 2 3 5 7 8 9))
(probar "A: de mayor a menor" (ordenada-rapida-segun > '(5 2 8 1)) '(8 5 2 1))
(probar "A: con repetidos" (ordenada-rapida-segun < '(4 4 1 4)) '(1 4 4 4))
(probar "A: cadenas" (ordenada-rapida-segun string<? '("pera" "ajo" "té" "uva")) '("ajo" "pera" "té" "uva"))
(probar "A: estable"
        (ordenada-rapida-segun por-cdr '((a . 2) (b . 1) (c . 2) (d . 1)))
        '((b . 1) (d . 1) (a . 2) (c . 2)))
(probar "A: la lista vacía" (ordenada-rapida-segun < '()) '())
(probar "B: una plantilla aplicada"
        ((ordenador-por-partes partida-primero-y-resto unidas-insertando) < '(3 1 2))
        '(1 2 3))
(probar "B: primero y resto, unidas mezclando: también es inserción"
        ((ordenador-por-partes partida-primero-y-resto unidas-mezclando) < '(3 1 2 1))
        '(1 1 2 3))
(probar "B: dos ordenadores a la vez"
        (let ((f (ordenador-por-partes partida-primero-y-resto unidas-insertando))
              (g (ordenador-por-partes partida-en-mitades unidas-mezclando)))
          (list (f > '(1 3 2)) (g < '(3 1 2))))
        '((3 2 1) (1 2 3)))
(probar "C: partir en primero y resto" (partida-primero-y-resto < '(7 8 9)) '((7) 8 9))
(probar "C: partir en mitades, impar" (partida-en-mitades < '(1 2 3 4 5)) '((1 2) 3 4 5))
(probar "C: partir en mitades, par" (partida-en-mitades < '(1 2 3 4)) '((1 2) 3 4))
(probar "C: unir insertando" (unidas-insertando < '(5) '(1 3 7)) '(1 3 5 7))
(probar "C: unir mezclando" (unidas-mezclando < '(1 4) '(2 3)) '(1 2 3 4))
(probar "C: inserción, cadenas"
        (ordenada-por-insercion-segun string<? '("pera" "ajo" "té" "uva"))
        '("ajo" "pera" "té" "uva"))
(probar "C: mezcla, cadenas"
        (ordenada-por-mezcla-segun string<? '("pera" "ajo" "té" "uva"))
        '("ajo" "pera" "té" "uva"))
(probar "C: las mayúsculas van antes"
        (ordenada-por-mezcla-segun string<? '("pera" "Kiwi" "banana"))
        '("Kiwi" "banana" "pera"))
(probar "C: sin distinguir mayúsculas"
        (ordenada-por-insercion-segun string-ci<? '("pera" "Kiwi" "banana"))
        '("banana" "Kiwi" "pera"))
(probar "C: inserción, estable por largo"
        (ordenada-por-insercion-segun por-largo '("sandía" "pera" "uva" "higo" "kiwi"))
        '("uva" "pera" "higo" "kiwi" "sandía"))
(probar "C: mezcla, estable por largo"
        (ordenada-por-mezcla-segun por-largo '("sandía" "pera" "uva" "higo" "kiwi"))
        '("uva" "pera" "higo" "kiwi" "sandía"))
(probar "C: inserción, de mayor a menor" (ordenada-por-insercion-segun > '(2 9 4)) '(9 4 2))
(probar "C: mezcla, la lista vacía" (ordenada-por-mezcla-segun < '()) '())
(probar "C: inserción, un elemento" (ordenada-por-insercion-segun < '(6)) '(6))
(probar "C: los tres dan lo mismo"
        (let ((l '((x . 3) (y . 1) (z . 3) (w . 2) (v . 1))))
          (list (equal? (ordenada-rapida-segun por-cdr l) (ordenada-por-insercion-segun por-cdr l))
                (equal? (ordenada-rapida-segun por-cdr l) (ordenada-por-mezcla-segun por-cdr l))
                (equal? (ordenada-rapida-segun por-cdr l) (sort l por-cdr))))
        '(#t #t #t))
(probar-error "A: un número con una cadena" (ordenada-rapida-segun < '(1 "dos")))
(probar-error "C: un número con una cadena" (ordenada-por-mezcla-segun < '(1 "dos")))
