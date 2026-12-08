; fuentes: ML-6.110, ML-6.111, ML-6.112, ML-6.113
;;; propuesto
; Ninguna de las funciones pedidas se llama a sí misma: cada una usa las
; piezas que ya están escritas. Una tabla de reemplazos es una lista de
; pares (viejo . nuevo), como en el ejercicio 3-9-27.
; A. injertada: la lista l con cada aparición de viejo cambiada por los
;    elementos de la lista nueva, injertados en su lugar.
; B. con-reemplazos-sucesivos: los reemplazos de la tabla hechos uno
;    después del otro, en el orden de la tabla: primero el del primer
;    par en toda la lista, después el del segundo en lo que quedó, y así.
; C. con-reemplazos, del ejercicio 3-9-27: cada elemento de l que es
;    viejo en algún par se cambia, una sola vez, por el nuevo del primer
;    par que lo tiene; los demás quedan como están.
; D. con-reemplazos-sucesivos-paralelos y con-reemplazos-paralelos: B y
;    C con los viejos y los nuevos en dos listas del mismo largo.
; (injertada '(la reina) 'r '(r ha muerto viva r))
; ; ⇒ (la reina ha muerto viva la reina)
; (con-reemplazos-sucesivos '((x . y) (y . z)) '(x y w))  ; ⇒ (z z w)
; (con-reemplazos '((x . y) (y . z)) '(x y w))            ; ⇒ (y z w)

; Las piezas de la sección 5.7.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; De la sección 5.3.
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; Del ejemplo 5-7-construccion-condicional: cada viejo cambiado por nuevo.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado nuevo viejo l)
  (map (condicional (igual-a viejo) (constante nuevo) identidad) l))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (lista-de a) a (lista-de a) -> (lista-de a)
(define (injertada nueva viejo l)
  ...)

; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos tabla l)
  ...)

; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  ...)

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos-paralelos viejos nuevos l)
  ...)

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  ...)
;;; solucion
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado nuevo viejo l)
  (map (condicional (igual-a viejo) (constante nuevo) identidad) l))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; A. Cada elemento pasa a ser una lista: la nueva si es viejo, y la
; lista de un elemento, (list x), si no. mapeo-aplanado las pega.
; firma: (lista-de a) a (lista-de a) -> (lista-de a)
(define (injertada nueva viejo l)
  (mapeo-aplanado (condicional (igual-a viejo) (constante nueva) list) l))

; B. Lo acumulado es la lista con los reemplazos hechos hasta ahí; cada
; par de la tabla, de izquierda a derecha, hace el suyo.
; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos tabla l)
  (plegar-izquierda (lambda (lista par) (reemplazado (cdr par) (car par) lista))
                    l
                    tabla))

; C. Una sola función para cada elemento: una cadena de condicionales,
; una por par, que termina en la identidad. Se arma plegando la tabla
; por la derecha, y después se aplica con un solo map.
; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  (map (plegar-derecha (lambda (par resto)
                         (condicional (igual-a (car par)) (constante (cdr par)) resto))
                       identidad
                       tabla)
       l))

; D. map con dos listas arma la tabla: un par (viejo . nuevo) por lugar.
; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos-paralelos viejos nuevos l)
  (con-reemplazos-sucesivos (map cons viejos nuevos) l))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  (con-reemplazos (map cons viejos nuevos) l))
;;; alternativa con-apply-append
; A como la escribe MacLennan: map y después pegar todas las listas.
; (apply append listas) es (append lista1 lista2 ...).
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado nuevo viejo l)
  (map (condicional (igual-a viejo) (constante nuevo) identidad) l))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (lista-de a) a (lista-de a) -> (lista-de a)
(define (injertada nueva viejo l)
  (apply append (map (condicional (igual-a viejo) (constante nueva) list) l)))

; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos tabla l)
  (plegar-izquierda (lambda (lista par) (reemplazado (cdr par) (car par) lista))
                    l
                    tabla))

; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  (map (plegar-derecha (lambda (par resto)
                         (condicional (igual-a (car par)) (constante (cdr par)) resto))
                       identidad
                       tabla)
       l))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos-paralelos viejos nuevos l)
  (con-reemplazos-sucesivos (map cons viejos nuevos) l))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  (con-reemplazos (map cons viejos nuevos) l))
;;; alternativa con-funciones-compuestas
; B con plegar-derecha, como la acumulación de MacLennan: cada par da la
; función que hace su reemplazo, y el plegado las compone, la del primer
; par primero, desde la identidad, que no reemplaza nada.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado nuevo viejo l)
  (map (condicional (igual-a viejo) (constante nuevo) identidad) l))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (lista-de a) a (lista-de a) -> (lista-de a)
(define (injertada nueva viejo l)
  (mapeo-aplanado (condicional (igual-a viejo) (constante nueva) list) l))

; El reemplazo del par va primero, y los de los pares que siguen, después.
; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos tabla l)
  ((plegar-derecha (lambda (par resto)
                     (componer resto
                               (lambda (lista) (reemplazado (cdr par) (car par) lista))))
                   identidad
                   tabla)
   l))

; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  (map (plegar-derecha (lambda (par resto)
                         (condicional (igual-a (car par)) (constante (cdr par)) resto))
                       identidad
                       tabla)
       l))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-sucesivos-paralelos viejos nuevos l)
  (con-reemplazos-sucesivos (map cons viejos nuevos) l))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  (con-reemplazos (map cons viejos nuevos) l))
;;; pruebas
(probar "A: el ejemplo del enunciado"
        (injertada '(la reina) 'r '(r ha muerto viva r))
        '(la reina ha muerto viva la reina))
(probar "A: injertar la vacía es quitar" (injertada '() 'b '(a b c b)) '(a c))
(probar "A: injertar una lista de uno es reemplazar" (injertada '(z) 'b '(a b c)) '(a z c))
(probar "A: no aparece" (injertada '(1 2) 'x '(a b)) '(a b))
(probar "A: la lista vacía" (injertada '(1 2) 'x '()) '())
(probar "A: una lista como viejo" (injertada '(x y) '(1) '(a (1) b)) '(a x y b))
(probar "B: el segundo reemplazo cambia lo que puso el primero"
        (con-reemplazos-sucesivos '((x . y) (y . z)) '(x y w))
        '(z z w))
(probar "B: en el otro orden, no"
        (con-reemplazos-sucesivos '((y . z) (x . y)) '(x y w))
        '(y z w))
(probar "B: el intercambio falla"
        (con-reemplazos-sucesivos '((a . b) (b . a)) '(a b c a))
        '(a a c a))
(probar "B: dos reemplazos que no se cruzan"
        (con-reemplazos-sucesivos '((zorro . perro) (gallina . oveja)) '(el zorro y la gallina))
        '(el perro y la oveja))
(probar "B: una tabla vacía no cambia nada" (con-reemplazos-sucesivos '() '(1 2 3)) '(1 2 3))
(probar "C: cada elemento se cambia una sola vez"
        (con-reemplazos '((x . y) (y . z)) '(x y w))
        '(y z w))
(probar "C: el intercambio sale bien"
        (con-reemplazos '((a . b) (b . a)) '(a b c a))
        '(b a c b))
(probar "C: si un viejo se repite, vale el primer par"
        (con-reemplazos '((a . 1) (a . 2)) '(a b a))
        '(1 b 1))
(probar "C: un nuevo que es #f" (con-reemplazos '((si . #f)) '(si no si)) '(#f no #f))
(probar "C: una tabla vacía no cambia nada" (con-reemplazos '() '(1 2 3)) '(1 2 3))
(probar "C: la lista vacía" (con-reemplazos '((x . 1)) '()) '())
(probar "D: en paralelo, sucesivos"
        (con-reemplazos-sucesivos-paralelos '(a b) '(b a) '(a b c a))
        '(a a c a))
(probar "D: en paralelo, de una sola vez"
        (con-reemplazos-paralelos '(a b) '(b a) '(a b c a))
        '(b a c b))
(probar "D: cadenas"
        (con-reemplazos-paralelos '("te") '("mate") '("cafe" "te" "te"))
        '("cafe" "mate" "mate"))
(probar "D: sin viejos" (con-reemplazos-sucesivos-paralelos '() '() '(p q)) '(p q))
(probar-error "B: la tabla tiene que tener pares"
              (con-reemplazos-sucesivos '(x y) '(x y w)))
