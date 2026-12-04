; fuentes: ML-4-ej9, CHI-T11-1, UA06-C4-E4, FA02-P1-9, PY-fa17-lab13.tally, TSPL-3.6.2, C211-24-ps7a
; Una tabla de frecuencias dice cuántas veces aparece cada elemento de
; una lista: ((palabra . veces) ...). Se arma con las operaciones de
; tablas: valor-de con 0 por omisión, y sobrescrita.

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

; anotada: la tabla con una aparición más de x. Si x no estaba, su
; cuenta por omisión es 0, y queda en 1.
; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

(anotada 'gato '((el . 2) (gato . 1)))         ; ⇒ ((el . 2) (gato . 2))
(anotada 'perro '((el . 2) (gato . 1)))        ; ⇒ ((el . 2) (gato . 1) (perro . 1))

; frecuencias: la tabla de frecuencias de l. Si ya se tiene la del
; resto, falta anotar el primero.
; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

(define cuento '(el gato mira y el perro come lo que el gato deja))

(frecuencias cuento)                           ; ⇒ ((deja . 1) (gato . 2) (el . 3) (que . 1) (lo . 1) (come . 1) (perro . 1) (y . 1) (mira . 1))
(frecuencias '())                              ; ⇒ ()

; La traza de (frecuencias '(a b a)): la tabla se arma desde el final.
(anotada 'a (anotada 'b (frecuencias '(a))))   ; ⇒ ((a . 2) (b . 1))
(anotada 'a (anotada 'b '((a . 1))))           ; ⇒ ((a . 2) (b . 1))
(anotada 'a '((a . 1) (b . 1)))                ; ⇒ ((a . 2) (b . 1))

; La misma función cuenta números (las notas de un curso) y caracteres
; (las letras de un mensaje), porque valor-de compara con equal?.
(frecuencias '(7 9 7 10 4 9 7))                ; ⇒ ((7 . 3) (9 . 2) (4 . 1) (10 . 1))
(frecuencias (string->list "banana"))          ; ⇒ ((#\a . 3) (#\n . 2) (#\b . 1))

; En orden alfabético, como el índice de un libro.
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

(sort (frecuencias cuento) palabra-anterior?)  ; ⇒ ((come . 1) (deja . 1) (el . 3) (gato . 2) (lo . 1) (mira . 1) (perro . 1) (que . 1) (y . 1))

; De la más frecuente a la menos frecuente; entre las de igual cuenta,
; en orden alfabético. Sin el desempate, el orden de las palabras que
; aparecen una vez quedaría librado a cómo trabaja sort.
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

(sort (frecuencias cuento) antes-por-cuenta?)  ; ⇒ ((el . 3) (gato . 2) (come . 1) (deja . 1) (lo . 1) (mira . 1) (perro . 1) (que . 1) (y . 1))

; Otra manera: primero los elementos distintos, y después cuántas veces
; aparece cada uno. apariciones es de la sección 3.4; sin-todos, de la
; 3.5, y sin-repetidos, del ejercicio 3-8-01.
; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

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

; cuentas: el par (x . apariciones de x en l) de cada x de distintos.
; firma: (conjunto-de a) (lista-de a) -> (tabla-de a natural)
(define (cuentas distintos l)
  (if (null? distintos)
      '()
      (cons (cons (car distintos) (apariciones (car distintos) l))
            (cuentas (cdr distintos) l))))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias-por-conteo l)
  (cuentas (sin-repetidos l) l))

(frecuencias-por-conteo '(ana luis ana eva luis ana)) ; ⇒ ((ana . 3) (luis . 2) (eva . 1))
(frecuencias '(ana luis ana eva luis ana))     ; ⇒ ((ana . 3) (luis . 2) (eva . 1))
