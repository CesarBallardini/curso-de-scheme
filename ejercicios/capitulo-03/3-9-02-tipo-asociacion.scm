; fuentes: 61A-MT1-3.P7a, L11-ej6
;;; propuesto
; Una asociación es un tipo abstracto: se arma con el constructor
; asociacion y se lee con los selectores asociacion-clave y
; asociacion-valor. Ya están escritos, con pares con punto.
; valor-de: el valor de la clave en la tabla, o por-omision si no está.
; extendida: la tabla con la asociación de clave y valor adelante.
; Escribir las dos usando solo el constructor y los selectores para tocar
; una asociación: ni car ni cdr sobre ella (sobre la tabla, que es una
; lista, sí). El botón Verificar las prueba con esta representación y
; con otra, en la que cada asociación es una lista (clave valor).
; (valor-de 'azucar precios 0) ; ⇒ 1200
; (valor-de 'te precios 0) ; ⇒ 0

; firma: c v -> (asociacion-de c v)
(define (asociacion clave valor)
  (cons clave valor))

; firma: (asociacion-de c v) -> c
(define (asociacion-clave a)
  (car a))

; firma: (asociacion-de c v) -> v
(define (asociacion-valor a)
  (cdr a))

(define precios
  (list (asociacion 'yerba 3000)
        (asociacion 'azucar 1200)
        (asociacion 'cafe 5000)))

; firma: c (lista-de (asociacion-de c v)) v -> v
(define (valor-de clave tabla por-omision)
  ...)

; firma: c v (lista-de (asociacion-de c v)) -> (lista-de (asociacion-de c v))
(define (extendida clave valor tabla)
  ...)
;;; solucion
; firma: c v -> (asociacion-de c v)
(define (asociacion clave valor)
  (cons clave valor))

; firma: (asociacion-de c v) -> c
(define (asociacion-clave a)
  (car a))

; firma: (asociacion-de c v) -> v
(define (asociacion-valor a)
  (cdr a))

(define precios
  (list (asociacion 'yerba 3000)
        (asociacion 'azucar 1200)
        (asociacion 'cafe 5000)))

; La de la sección, con los selectores en lugar de car y cdr sobre la
; asociación. car y cdr sobre la tabla siguen: la tabla es una lista.
; firma: c (lista-de (asociacion-de c v)) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (asociacion-clave (car tabla)) clave)
         (asociacion-valor (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (lista-de (asociacion-de c v)) -> (lista-de (asociacion-de c v))
(define (extendida clave valor tabla)
  (cons (asociacion clave valor) tabla))
;;; alternativa con-asociacion-de
; firma: c v -> (asociacion-de c v)
(define (asociacion clave valor)
  (cons clave valor))

; firma: (asociacion-de c v) -> c
(define (asociacion-clave a)
  (car a))

; firma: (asociacion-de c v) -> v
(define (asociacion-valor a)
  (cdr a))

(define precios
  (list (asociacion 'yerba 3000)
        (asociacion 'azucar 1200)
        (asociacion 'cafe 5000)))

; asociacion-de: la primera asociación de la clave, o #f. Es assoc,
; escrita con el selector.
; firma: c (lista-de (asociacion-de c v)) -> (asociacion-de c v) o #f
(define (asociacion-de clave tabla)
  (cond ((null? tabla) #f)
        ((equal? (asociacion-clave (car tabla)) clave) (car tabla))
        (else (asociacion-de clave (cdr tabla)))))

; firma: c (lista-de (asociacion-de c v)) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((asociacion-de clave tabla) => asociacion-valor)
        (else por-omision)))

; firma: c v (lista-de (asociacion-de c v)) -> (lista-de (asociacion-de c v))
(define (extendida clave valor tabla)
  (cons (asociacion clave valor) tabla))
;;; pruebas
(define almacen
  (list (asociacion 'yerba 3000)
        (asociacion 'azucar 1200)
        (asociacion 'cafe 5000)))
(define asistencia
  (list (asociacion 'ana #t) (asociacion 'bruno #f)))

(probar "un valor" (valor-de 'azucar almacen 0) 1200)
(probar "el primero" (valor-de 'yerba almacen 0) 3000)
(probar "una clave que no está" (valor-de 'te almacen 0) 0)
(probar "la tabla vacía" (valor-de 'te '() 'sin-precio) 'sin-precio)
(probar "un valor #f" (valor-de 'bruno asistencia 'no-figura) #f)
(probar "extendida pone la asociación adelante"
        (extendida 'te 800 almacen)
        (cons (asociacion 'te 800) almacen))
(probar "lo que se extiende se encuentra" (valor-de 'te (extendida 'te 800 almacen) 0) 800)
(probar "extender tapa la vieja" (valor-de 'yerba (extendida 'yerba 3300 almacen) 0) 3300)
(probar "extender no cambia las otras" (valor-de 'cafe (extendida 'te 800 almacen) 0) 5000)

; La otra representación: cada asociación es una lista (clave valor).
; valor-de y extendida, escritas con el constructor y los selectores,
; tienen que seguir andando sin cambiar una letra.
(define (asociacion clave valor)
  (list clave valor))
(define (asociacion-clave a)
  (car a))
(define (asociacion-valor a)
  (car (cdr a)))

(define almacen-en-listas
  (list (asociacion 'yerba 3000)
        (asociacion 'azucar 1200)
        (asociacion 'cafe 5000)))

(probar "con listas: la representación cambió"
        almacen-en-listas
        '((yerba 3000) (azucar 1200) (cafe 5000)))
(probar "con listas: un valor" (valor-de 'azucar almacen-en-listas 0) 1200)
(probar "con listas: una clave que no está" (valor-de 'te almacen-en-listas 0) 0)
(probar "con listas: extendida"
        (extendida 'te 800 almacen-en-listas)
        '((te 800) (yerba 3000) (azucar 1200) (cafe 5000)))
(probar "con listas: extender tapa la vieja"
        (valor-de 'yerba (extendida 'yerba 3300 almacen-en-listas) 0)
        3300)
(probar "con listas: un valor que es una lista"
        (valor-de 'bruno (extendida 'bruno '(7 9) '()) '())
        '(7 9))
;;; contexto
; La segunda representación: cada asociación es una lista (clave valor).
(define (asociacion clave valor)
  (list clave valor))

(define (asociacion-clave a)
  (car a))

(define (asociacion-valor a)
  (car (cdr a)))

(define notas (list (asociacion 'ana 9) (asociacion 'bruno 7)))

; valor-de-con-cdr: la valor-de del texto, que mira cada par por dentro
; con car y cdr, sin los selectores.
; firma: c (tabla-de c v) v -> v
(define (valor-de-con-cdr clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de-con-cdr clave (cdr tabla) por-omision))))
;;; predecir
notas                                          ; ⇒ ((ana 9) (bruno 7))
; Cada asociación es ahora una lista de dos elementos, no un par con punto.
(valor-de-con-cdr 'bruno notas 0)              ; ⇒ (7)
; El cdr de (bruno 7) es la lista (7), no el número: la función supone la otra representación.
(valor-de-con-cdr 'carla notas 0)              ; ⇒ 0
; Si la clave no está, el error no se ve: nunca llega a tomar un cdr.
(+ 1 (valor-de-con-cdr 'ana notas 0))          ; ⇒ error
; El error aparece lejos de su causa: en la suma, al recibir (9) en lugar de 9.
(assoc 'bruno notas)                           ; ⇒ (bruno 7)
; assoc solo mira el car de cada elemento: sirve con las dos representaciones.
(asociacion-valor (assoc 'bruno notas))        ; ⇒ 7
; Con el selector, el valor sale bien.
