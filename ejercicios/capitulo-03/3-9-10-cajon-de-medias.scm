; fuentes: 61A-MT1-2.P6a, 61A-MT1-2.P6b
;;; propuesto
; Un cajón de medias se usa solo a través de su interfaz:
;   cajon-vacio                  el cajón sin medias
;   (con-una-media color cajon)  el cajón con una media más de ese color
;   (colores cajon)              el conjunto de los colores del cajón
;   (cantidad color cajon)       cuántas medias de ese color hay (0 si no hay)
; Aquí la interfaz está escrita con el cajón como lista de colores, una
; entrada por media: (gris negro gris).
; 1. hay-media-sin-par?: si algún color tiene una cantidad impar de
;    medias. Usar solo la interfaz.
; 2. Cambiar la representación: reemplazar las cuatro definiciones de la
;    interfaz por otras en las que el cajón es una tabla color-cantidad,
;    con un par por color, sin tocar hay-media-sin-par?. Con la tabla,
;    (con-una-media 'gris (con-una-media 'gris cajon-vacio)) es ((gris . 2)).
; sin-repetidos, apariciones, valor-de y sobrescrita ya están escritas.
; (hay-media-sin-par? (con-una-media 'gris (con-una-media 'negro cajon-vacio))) ; ⇒ #t

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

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

; La interfaz, con el cajón como lista de colores.
(define cajon-vacio '())

; firma: simbolo cajon -> cajon
(define (con-una-media color cajon)
  (cons color cajon))

; firma: cajon -> (conjunto-de simbolo)
(define (colores cajon)
  (sin-repetidos cajon))

; firma: simbolo cajon -> natural
(define (cantidad color cajon)
  (apariciones color cajon))

; firma: cajon -> booleano
(define (hay-media-sin-par? cajon)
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
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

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

; La interfaz, con el cajón como tabla color-cantidad. Una media más es
; la cuenta de su color sobrescrita con uno más, como anotada en la
; tabla de frecuencias de la sección.
(define cajon-vacio '())

; firma: simbolo cajon -> cajon
(define (con-una-media color cajon)
  (sobrescrita color (+ 1 (valor-de color cajon 0)) cajon))

; Los colores son el dominio: sin pares tapados, ya es un conjunto.
; firma: cajon -> (conjunto-de simbolo)
(define (colores cajon)
  (if (null? cajon)
      '()
      (cons (car (car cajon)) (colores (cdr cajon)))))

; firma: simbolo cajon -> natural
(define (cantidad color cajon)
  (valor-de color cajon 0))

; alguno-impar?: si alguno de los colores de la lista tiene una cantidad
; impar en el cajón. El molde «buscar» sobre la lista de colores.
; firma: (lista-de simbolo) cajon -> booleano
(define (alguno-impar? lista-de-colores cajon)
  (and (not (null? lista-de-colores))
       (or (odd? (cantidad (car lista-de-colores) cajon))
           (alguno-impar? (cdr lista-de-colores) cajon))))

; firma: cajon -> booleano
(define (hay-media-sin-par? cajon)
  (alguno-impar? (colores cajon) cajon))
;;; alternativa con-los-impares
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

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

(define cajon-vacio '())

; firma: simbolo cajon -> cajon
(define (con-una-media color cajon)
  (sobrescrita color (+ 1 (valor-de color cajon 0)) cajon))

; firma: cajon -> (conjunto-de simbolo)
(define (colores cajon)
  (if (null? cajon)
      '()
      (cons (car (car cajon)) (colores (cdr cajon)))))

; firma: simbolo cajon -> natural
(define (cantidad color cajon)
  (valor-de color cajon 0))

; colores-impares: los colores de la lista con una cantidad impar. El
; molde «filtrar».
; firma: (lista-de simbolo) cajon -> (lista-de simbolo)
(define (colores-impares lista-de-colores cajon)
  (cond ((null? lista-de-colores) '())
        ((odd? (cantidad (car lista-de-colores) cajon))
         (cons (car lista-de-colores)
               (colores-impares (cdr lista-de-colores) cajon)))
        (else (colores-impares (cdr lista-de-colores) cajon))))

; firma: cajon -> booleano
(define (hay-media-sin-par? cajon)
  (not (null? (colores-impares (colores cajon) cajon))))
;;; pruebas
; armado: el cajón con una media de cada color de la lista.
(define (armado lista-de-colores)
  (if (null? lista-de-colores)
      cajon-vacio
      (con-una-media (car lista-de-colores) (armado (cdr lista-de-colores)))))

(probar "el cajón es una tabla con un par por color"
        (con-una-media 'gris (con-una-media 'gris cajon-vacio))
        '((gris . 2)))
(probar "la cantidad de un color" (cantidad 'gris (armado '(gris negro gris azul gris))) 3)
(probar "un color que no está" (cantidad 'rojo (armado '(gris negro))) 0)
(probar "los colores, sin repetir"
        (length (colores (armado '(gris negro gris azul negro gris))))
        3)
(probar "una media sola" (hay-media-sin-par? (armado '(gris))) #t)
(probar "todas de a pares" (hay-media-sin-par? (armado '(gris negro negro gris))) #f)
(probar "tres del mismo color" (hay-media-sin-par? (armado '(azul gris azul gris azul))) #t)
(probar "el cajón vacío" (hay-media-sin-par? cajon-vacio) #f)
(probar "par la suma, impares dos colores" (hay-media-sin-par? (armado '(gris negro))) #t)

; La otra representación: la lista de colores. hay-media-sin-par?, escrita
; con la interfaz, tiene que seguir andando.
(define cajon-vacio '())
(define (con-una-media color cajon) (cons color cajon))
(define (colores cajon) (sin-repetidos cajon))
(define (cantidad color cajon) (apariciones color cajon))

(probar "con la lista de colores: una media sola" (hay-media-sin-par? '(gris)) #t)
(probar "con la lista de colores: todas de a pares"
        (hay-media-sin-par? '(gris negro negro gris)) #f)
(probar "con la lista de colores: una impar al final"
        (hay-media-sin-par? '(gris negro negro gris azul negro)) #t)
(probar "con la lista de colores: el cajón vacío" (hay-media-sin-par? '()) #f)
