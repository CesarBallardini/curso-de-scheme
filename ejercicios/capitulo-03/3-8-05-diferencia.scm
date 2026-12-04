; fuentes: TLS-xxx, ML-4.25, ML-4.28, UCO13-P4-E17, C311-a1-16
;;; propuesto
; diferencia: los elementos de a que no están en b, en el orden de a.
; Esta vez, la recursión va sobre b: se quitan de a, uno por uno, los
; elementos de b. a y b no tienen repetidos.
; sin-primero (3.2) ya está escrita.
; (diferencia '(1 2 3 4) '(4 2 7)) ; ⇒ (1 3)

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  ...)
;;; solucion
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; Si b es vacío, no hay nada que quitar. Si no, se quita de a el primero
; de b, y del resultado, el resto de b. Como a no tiene repetidos, quitar
; la primera aparición es quitarlas todas.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (if (null? b)
      a
      (diferencia (sin-primero (car b) a) (cdr b))))
;;; alternativa sobre-el-primero
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; La función sin nombre, con su nombre: la recursión va sobre a, y se
; descartan los que pertenecen a b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))
;;; pruebas
(probar "quitar dos" (diferencia '(1 2 3 4) '(4 2 7)) '(1 3))
(probar "nada que quitar" (diferencia '(a b) '()) '(a b))
(probar "de la vacía" (diferencia '() '(1 2)) '())
(probar "quitar todo" (diferencia '(1 2) '(2 1 3)) '())
(probar "sin elementos comunes" (diferencia '(x y) '(z)) '(x y))
(probar "no es conmutativa" (diferencia '(2 4 6) '(1 2 3 4)) '(6))
(probar "cadenas" (diferencia '("te" "mate" "cafe") '("mate")) '("te" "cafe"))
;;; contexto
; Una función sin nombre, escrita como en The Little Schemer.
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define (misterio a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (misterio (cdr a) b))
        (else (cons (car a) (misterio (cdr a) b)))))
;;; predecir
(misterio '(1 2 3 4) '(2 4))                   ; ⇒ (1 3)
; El 2 y el 4 pertenecen al segundo conjunto, y se descartan; el 1 y el 3 se quedan.
(misterio '(a b) '())                          ; ⇒ (a b)
; Nada pertenece al vacío: no se descarta ninguno.
(misterio '() '(1))                            ; ⇒ ()
; El primer conjunto es vacío: no hay nada que recorrer.
(misterio '(1 2) '(3 1 2))                     ; ⇒ ()
; Los dos elementos del primero están en el segundo.
(misterio '(2 4 6) '(1 2 3 4))                 ; ⇒ (6)
(misterio '(1 2 3 4) '(2 4 6))                 ; ⇒ (1 3)
; Con los argumentos cambiados, el resultado cambia: la operación no es conmutativa, como la resta.
;;; clasificar
; opciones: union, interseccion, diferencia, sin-repetidos
"¿Qué nombre le corresponde a misterio?"       ; ⇒ diferencia
; Devuelve los elementos del primer conjunto que no están en el segundo: la diferencia A − B. Es el molde «filtrar» con la pregunta de interseccion negada.
