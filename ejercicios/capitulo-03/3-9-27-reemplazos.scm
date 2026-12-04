; fuentes: ML-3.41, ML-3.42
;;; propuesto
; con-reemplazos: la lista l con cada elemento que es clave de la tabla
; cambiado por su valor; los demás quedan como están. Cada elemento se
; busca una sola vez en la tabla.
; con-reemplazos-paralelos: lo mismo, con los viejos y los nuevos en dos
; listas del mismo largo: el primer viejo se cambia por el primer nuevo,
; y así.
; (con-reemplazos '((x . zorro) (y . gallina)) '(el x come la y))
; ; ⇒ (el zorro come la gallina)
; (con-reemplazos-paralelos '(x y) '(zorro gallina) '(el x come la y))
; ; ⇒ (el zorro come la gallina)

; valor-de, del texto, ya está escrita.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  ...)

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; El molde «transformar»: cada elemento se cambia por su valor en la
; tabla, y si no es clave, por sí mismo, que es el valor por omisión.
; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  (if (null? l)
      '()
      (cons (valor-de (car l) tabla (car l))
            (con-reemplazos tabla (cdr l)))))

; pares-de-listas: la tabla con el par (viejo . nuevo) de cada posición.
; firma: (lista-de a) (lista-de b) -> (tabla-de a b)
(define (pares-de-listas viejos nuevos)
  (if (null? viejos)
      '()
      (cons (cons (car viejos) (car nuevos))
            (pares-de-listas (cdr viejos) (cdr nuevos)))))

; Las dos listas se juntan en una tabla, y se usa la primera función.
; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  (con-reemplazos (pares-de-listas viejos nuevos) l))
;;; alternativa en-las-dos-listas
; reemplazo-en-listas: el nuevo que está en la posición de x entre los
; viejos, o x si no es uno de los viejos. Recorre las dos listas a la par.
; firma: a (lista-de a) (lista-de a) -> a
(define (reemplazo-en-listas x viejos nuevos)
  (cond ((null? viejos) x)
        ((equal? (car viejos) x) (car nuevos))
        (else (reemplazo-en-listas x (cdr viejos) (cdr nuevos)))))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  (if (null? l)
      '()
      (cons (reemplazo-en-listas (car l) viejos nuevos)
            (con-reemplazos-paralelos viejos nuevos (cdr l)))))

; dominio, del texto, y segundos-de-cada-par, de 3-9-relaciones.
; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; firma: (lista-de (par-de a b)) -> (lista-de b)
(define (segundos-de-cada-par l)
  (if (null? l)
      '()
      (cons (cdr (car l))
            (segundos-de-cada-par (cdr l)))))

; La tabla se puede leer como dos listas paralelas: sus claves y sus
; valores.
; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  (con-reemplazos-paralelos (dominio tabla) (segundos-de-cada-par tabla) l))
;;; alternativa con-assoc
; Con assoc, que devuelve el par o #f, y cond con =>.
; firma: a (tabla-de a a) -> a
(define (reemplazo x tabla)
  (cond ((assoc x tabla) => cdr)
        (else x)))

; firma: (tabla-de a a) (lista-de a) -> (lista-de a)
(define (con-reemplazos tabla l)
  (if (null? l)
      '()
      (cons (reemplazo (car l) tabla)
            (con-reemplazos tabla (cdr l)))))

; firma: (lista-de a) (lista-de b) -> (tabla-de a b)
(define (pares-de-listas viejos nuevos)
  (if (null? viejos)
      '()
      (cons (cons (car viejos) (car nuevos))
            (pares-de-listas (cdr viejos) (cdr nuevos)))))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (con-reemplazos-paralelos viejos nuevos l)
  (con-reemplazos (pares-de-listas viejos nuevos) l))
;;; pruebas
(probar "dos reemplazos"
        (con-reemplazos '((x . zorro) (y . gallina)) '(el x come la y))
        '(el zorro come la gallina))
(probar "un intercambio, de una sola vez"
        (con-reemplazos '((a . b) (b . a)) '(a b c a))
        '(b a c b))
(probar "una tabla vacía no cambia nada" (con-reemplazos '() '(1 2 3)) '(1 2 3))
(probar "la lista vacía" (con-reemplazos '((x . 1)) '()) '())
(probar "números por palabras"
        (con-reemplazos '((1 . uno) (2 . dos)) '(1 2 3 2))
        '(uno dos 3 dos))
(probar "un valor que es #f" (con-reemplazos '((si . #f)) '(si no si)) '(#f no #f))
(probar "en paralelo"
        (con-reemplazos-paralelos '(x y) '(zorro gallina) '(el x come la y))
        '(el zorro come la gallina))
(probar "en paralelo, un intercambio"
        (con-reemplazos-paralelos '(a b) '(b a) '(a b c a))
        '(b a c b))
(probar "en paralelo, sin viejos" (con-reemplazos-paralelos '() '() '(p q)) '(p q))
(probar "en paralelo, cadenas"
        (con-reemplazos-paralelos '("te") '("mate") '("cafe" "te" "te"))
        '("cafe" "mate" "mate"))
;;; contexto
; reemplazados, del ejercicio 3-5-05: cambia un solo viejo por un nuevo.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo (reemplazados nuevo viejo (cdr l))))
        (else (cons (car l) (reemplazados nuevo viejo (cdr l))))))
;;; predecir
; Varios reemplazos, uno después del otro, con reemplazados.
(reemplazados 'zorro 'x '(el x come la y))     ; ⇒ (el zorro come la y)
; Se cambia la x; la y queda.
(reemplazados 'gallina 'y (reemplazados 'zorro 'x '(el x come la y))) ; ⇒ (el zorro come la gallina)
; Primero la x, después la y: con viejos y nuevos que no se cruzan, el orden no importa.
(reemplazados 'a 'b '(a b c a))                ; ⇒ (a a c a)
; La b pasa a ser a: ahora hay tres a.
(reemplazados 'b 'a (reemplazados 'a 'b '(a b c a))) ; ⇒ (b b c b)
; El segundo reemplazo cambia todas las a, también la que el primero acaba de poner: el intercambio falla.
(reemplazados 'a 'b (reemplazados 'b 'a '(a b c a))) ; ⇒ (a a c a)
; En el otro orden, falla igual: la b nueva también se cambia.
