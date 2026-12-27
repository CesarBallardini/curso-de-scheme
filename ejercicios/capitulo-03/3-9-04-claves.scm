; fuentes: P2-1, USM-T4-10
;;; propuesto
; Dos comercios vecinos deciden, cada semana, si bajan el precio o lo
; mantienen. La tabla ganancias da lo que gana un comercio (en miles)
; según su jugada y la del vecino: la clave es la lista (mia otra).
; ganancia: lo que gana un comercio con la jugada mia si el vecino juega
; otra. Escribirla con assq, assv o assoc: ¿cuál sirve?
; costo: el costo de una expresión dada como lista de símbolos, sumando
; el costo de cada símbolo según la tabla; un símbolo que no está en la
; tabla cuesta 0. valor-de, de la sección, ya está escrita.
; (ganancia 'baja 'mantiene ganancias) ; ⇒ 6
; (costo '(x + y * z) costos) ; ⇒ 4

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define ganancias
  '(((baja baja) . 2)
    ((baja mantiene) . 6)
    ((mantiene baja) . 0)
    ((mantiene mantiene) . 4)))

(define costos '((+ . 1) (- . 1) (* . 3) (/ . 8)))

; firma: simbolo simbolo (tabla-de (lista simbolo simbolo) natural) -> natural
(define (ganancia mia otra tabla)
  ...)

; firma: (lista-de simbolo) (tabla-de simbolo natural) -> natural
(define (costo expresion tabla)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define ganancias
  '(((baja baja) . 2)
    ((baja mantiene) . 6)
    ((mantiene baja) . 0)
    ((mantiene mantiene) . 4)))

(define costos '((+ . 1) (- . 1) (* . 3) (/ . 8)))

; La clave es una lista nueva, armada con list: solo assoc, que compara
; con equal?, la encuentra.
; firma: simbolo simbolo (tabla-de (lista simbolo simbolo) natural) -> natural
(define (ganancia mia otra tabla)
  (cdr (assoc (list mia otra) tabla)))

; El molde «acumular»: el costo del primero, con 0 por omisión, más el
; costo del resto.
; firma: (lista-de simbolo) (tabla-de simbolo natural) -> natural
(define (costo expresion tabla)
  (if (null? expresion)
      0
      (+ (valor-de (car expresion) tabla 0)
         (costo (cdr expresion) tabla))))
;;; alternativa con-valor-de
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define ganancias
  '(((baja baja) . 2)
    ((baja mantiene) . 6)
    ((mantiene baja) . 0)
    ((mantiene mantiene) . 4)))

(define costos '((+ . 1) (- . 1) (* . 3) (/ . 8)))

; valor-de también compara con equal?. Con 0 por omisión, una jugada
; que no está en la tabla no da error.
; firma: simbolo simbolo (tabla-de (lista simbolo simbolo) natural) -> natural
(define (ganancia mia otra tabla)
  (valor-de (list mia otra) tabla 0))

; Con assq: los símbolos son únicos, y eq? alcanza para compararlos.
; firma: (lista-de simbolo) (tabla-de simbolo natural) -> natural
(define (costo expresion tabla)
  (cond ((null? expresion) 0)
        ((assq (car expresion) tabla)
         => (lambda (par) (+ (cdr par) (costo (cdr expresion) tabla))))
        (else (costo (cdr expresion) tabla))))
;;; pruebas
(probar "bajar si el otro mantiene" (ganancia 'baja 'mantiene ganancias) 6)
(probar "mantener si el otro baja" (ganancia 'mantiene 'baja ganancias) 0)
(probar "los dos bajan" (ganancia 'baja 'baja ganancias) 2)
(probar "los dos mantienen" (ganancia 'mantiene 'mantiene ganancias) 4)
(probar "otra tabla"
        (ganancia 'piedra 'tijera '(((piedra tijera) . 1) ((tijera piedra) . -1)))
        1)
(probar "una expresión" (costo '(x + y * z) costos) 4)
(probar "sin operaciones" (costo '(x) costos) 0)
(probar "la lista vacía" (costo '() costos) 0)
(probar "con todas" (costo '(a / b - c * d + e) costos) 13)
(probar "una tabla vacía" (costo '(+ +) '()) 0)
;;; contexto
(define ganancias
  '(((baja baja) . 2)
    ((baja mantiene) . 6)
    ((mantiene baja) . 0)
    ((mantiene mantiene) . 4)))
;;; predecir
(assoc (list 'baja 'mantiene) ganancias)       ; ⇒ ((baja mantiene) . 6)
; assoc compara con equal?, que mira las dos listas elemento por elemento.
(assq (list 'baja 'mantiene) ganancias)        ; ⇒ #f
; list arma una lista nueva: no es el mismo par que la clave de la tabla, y eq? responde #f.
(assv (list 'baja 'mantiene) ganancias)        ; ⇒ #f
; eqv? compara las listas como eq?: tampoco la encuentra.
(assq 'baja '((baja . 1) (mantiene . 2)))      ; ⇒ (baja . 1)
; Con símbolos como claves, assq alcanza: dos símbolos iguales son el mismo símbolo.
(cdr (assoc (list 'sube 'baja) ganancias))     ; ⇒ error
; La jugada sube no está: assoc da #f, y el cdr de #f es un error.
