; fuentes: TSPL-12.2-ej1
; mezcla-segun: la mezcla de la sección 3.6, con el orden como
; argumento. menor? es un orden estricto, como < o string<?. Ante un
; empate va primero el elemento de a.
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

(mezcla-segun < '(1 4 6) '(2 3 7))             ; ⇒ (1 2 3 4 6 7)
(mezcla-segun > '(6 4 1) '(7 3 2))             ; ⇒ (7 6 4 3 2 1)
(mezcla-segun string<? '("ana" "eva") '("bruno"))
                                               ; ⇒ ("ana" "bruno" "eva")

; primeros y sin-los-primeros, de la sección 3.3: los primeros n
; elementos de l, y lo que queda después de ellos.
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

; ordenada-por-mezcla-segun: la lista se parte en su primera mitad y su
; segunda mitad, cada mitad se ordena y las dos se mezclan. El orden es
; el argumento menor?, que se pasa sin cambios en cada llamada.
; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-mezcla-segun menor? l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((n (quotient (length l) 2)))
        (mezcla-segun menor?
                      (ordenada-por-mezcla-segun menor? (primeros n l))
                      (ordenada-por-mezcla-segun menor? (sin-los-primeros n l))))))

(ordenada-por-mezcla-segun < '(5 2 8 1 9 3))   ; ⇒ (1 2 3 5 8 9)
(ordenada-por-mezcla-segun > '(5 2 8 1 9 3))   ; ⇒ (9 8 5 3 2 1)
(ordenada-por-mezcla-segun string<? '("pera" "kiwi" "banana"))
                                               ; ⇒ ("banana" "kiwi" "pera")

; Un comparador hecho en el lugar, con lambda: las cadenas por su largo.
; Las de largo 4 quedan en el orden en que venían: el ordenamiento es
; estable.
(ordenada-por-mezcla-segun
 (lambda (a b) (< (string-length a) (string-length b)))
 '("sandía" "pera" "uva" "higo" "kiwi"))       ; ⇒ ("uva" "pera" "higo" "kiwi" "sandía")

; Pares (nombre . nota), de la nota más alta a la más baja.
(ordenada-por-mezcla-segun (lambda (p q) (> (cdr p) (cdr q)))
                           '((ana . 7) (luis . 9) (eva . 7) (sol . 10)))
                                               ; ⇒ ((sol . 10) (luis . 9) (ana . 7) (eva . 7))

; El sort de la biblioteca del curso hace lo mismo, con los argumentos
; al revés: primero la lista, después el comparador.
(sort '(5 2 8 1 9 3) <)                        ; ⇒ (1 2 3 5 8 9)
(sort '("pera" "kiwi" "banana") string<?)      ; ⇒ ("banana" "kiwi" "pera")
(sort '((ana . 7) (luis . 9) (eva . 7) (sol . 10))
      (lambda (p q) (> (cdr p) (cdr q))))      ; ⇒ ((sol . 10) (luis . 9) (ana . 7) (eva . 7))

; Con el comparador fijo, sort se vuelve un ordenador de un argumento:
; una sección derecha.
; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

(define en-orden-alfabetico (seccion-derecha sort string<?))
(en-orden-alfabetico '("uva" "ajo" "té"))      ; ⇒ ("ajo" "té" "uva")
(map (seccion-derecha sort <) '((3 1 2) (9 7) ()))
                                               ; ⇒ ((1 2 3) (7 9) ())
