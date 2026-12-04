; fuentes: HtDP2e-ej-207, HtDP2e-ej-208
;;; propuesto
; Una pista de música es una tabla de atributos: titulo y artista
; (cadenas), segundos (su duración, un natural) y favorita (un
; booleano), y a veces otros, como en-vivo.
; tiempo-total: la suma de los segundos de una lista de pistas; una
; pista sin el atributo segundos suma 0.
; atributos-booleanos: los nombres de los atributos que tienen un valor
; booleano en alguna pista, sin repetir y en cualquier orden.
; (tiempo-total mis-pistas) ; ⇒ 652
; (atributos-booleanos mis-pistas) ; ⇒ (favorita en-vivo), en algún orden

; valor-de, del texto, y sin-repetidos, del ejercicio 3-8-01, ya están
; escritas.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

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

(define mis-pistas
  '(((titulo . "Zamba del rio") (artista . "Las Cumbres")
     (segundos . 214) (favorita . #t))
    ((titulo . "Chacarera del alba") (artista . "Rita Soria")
     (segundos . 187) (favorita . #f) (en-vivo . #t))
    ((titulo . "Milonga gris") (artista . "Rita Soria")
     (segundos . 251) (favorita . #f) (orden . 3))))

; firma: (lista-de (tabla-de simbolo v)) -> natural
(define (tiempo-total pistas)
  ...)

; firma: (lista-de (tabla-de simbolo v)) -> (conjunto-de simbolo)
(define (atributos-booleanos pistas)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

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

(define mis-pistas
  '(((titulo . "Zamba del rio") (artista . "Las Cumbres")
     (segundos . 214) (favorita . #t))
    ((titulo . "Chacarera del alba") (artista . "Rita Soria")
     (segundos . 187) (favorita . #f) (en-vivo . #t))
    ((titulo . "Milonga gris") (artista . "Rita Soria")
     (segundos . 251) (favorita . #f) (orden . 3))))

; El molde «acumular»: los segundos de la primera, con 0 por omisión,
; más el total del resto.
; firma: (lista-de (tabla-de simbolo v)) -> natural
(define (tiempo-total pistas)
  (if (null? pistas)
      0
      (+ (valor-de 'segundos (car pistas) 0)
         (tiempo-total (cdr pistas)))))

; booleanos-de: las claves de una tabla cuyo valor es un booleano. El
; molde «filtrar» sobre los pares, y de cada uno queda la clave.
; firma: (tabla-de simbolo v) -> (lista-de simbolo)
(define (booleanos-de pista)
  (cond ((null? pista) '())
        ((boolean? (cdr (car pista)))
         (cons (car (car pista)) (booleanos-de (cdr pista))))
        (else (booleanos-de (cdr pista)))))

; todos-los-booleanos: los de cada pista, uno detrás de otro, con
; repetidos.
; firma: (lista-de (tabla-de simbolo v)) -> (lista-de simbolo)
(define (todos-los-booleanos pistas)
  (if (null? pistas)
      '()
      (append (booleanos-de (car pistas))
              (todos-los-booleanos (cdr pistas)))))

; firma: (lista-de (tabla-de simbolo v)) -> (conjunto-de simbolo)
(define (atributos-booleanos pistas)
  (sin-repetidos (todos-los-booleanos pistas)))
;;; alternativa con-union
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; pertenece? (3.2) y union (3.8).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

(define mis-pistas
  '(((titulo . "Zamba del rio") (artista . "Las Cumbres")
     (segundos . 214) (favorita . #t))
    ((titulo . "Chacarera del alba") (artista . "Rita Soria")
     (segundos . 187) (favorita . #f) (en-vivo . #t))
    ((titulo . "Milonga gris") (artista . "Rita Soria")
     (segundos . 251) (favorita . #f) (orden . 3))))

; Con assq y cond con =>: el par de segundos, si lo hay, da su cdr.
; firma: (tabla-de simbolo v) -> natural
(define (segundos-de pista)
  (cond ((assq 'segundos pista) => cdr)
        (else 0)))

; firma: (lista-de (tabla-de simbolo v)) -> natural
(define (tiempo-total pistas)
  (if (null? pistas)
      0
      (+ (segundos-de (car pistas)) (tiempo-total (cdr pistas)))))

; firma: (tabla-de simbolo v) -> (lista-de simbolo)
(define (booleanos-de pista)
  (cond ((null? pista) '())
        ((boolean? (cdr (car pista)))
         (cons (car (car pista)) (booleanos-de (cdr pista))))
        (else (booleanos-de (cdr pista)))))

; Sin repetidos en cada paso: el resultado del resto ya es un conjunto,
; y la unión con los booleanos de la primera lo sigue siendo. Una pista
; no repite claves, así que booleanos-de da un conjunto.
; firma: (lista-de (tabla-de simbolo v)) -> (conjunto-de simbolo)
(define (atributos-booleanos pistas)
  (if (null? pistas)
      '()
      (union (booleanos-de (car pistas))
             (atributos-booleanos (cdr pistas)))))
;;; pruebas
; Los conjuntos no tienen un orden fijo: se ordenan antes de compararlos.
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))
(define ensayo
  '((titulo . "Ensayo") (artista . "Las Cumbres") (favorita . #t) (en-vivo . #t)))
(define remasterizada
  '((titulo . "Gato") (artista . "Duo Sur") (segundos . 140) (favorita . #t)
    (remasterizada . #f)))
(probar "el tiempo total" (tiempo-total mis-pistas) 652)
(probar "sin pistas" (tiempo-total '()) 0)
(probar "una pista" (tiempo-total (list remasterizada)) 140)
(probar "una pista sin segundos suma 0" (tiempo-total (cons ensayo mis-pistas)) 652)
(probar "los atributos booleanos"
        (sort (atributos-booleanos mis-pistas) nombre-anterior?)
        '(en-vivo favorita))
(probar "sin repetir" (length (atributos-booleanos mis-pistas)) 2)
(probar "sin pistas, ninguno" (atributos-booleanos '()) '())
(probar "un valor #f también es booleano"
        (sort (atributos-booleanos (list remasterizada)) nombre-anterior?)
        '(favorita remasterizada))
(probar "de varias pistas"
        (sort (atributos-booleanos (list ensayo remasterizada (car mis-pistas)))
              nombre-anterior?)
        '(en-vivo favorita remasterizada))
(probar "el número no es booleano"
        (atributos-booleanos (list (car (cdr (cdr mis-pistas)))))
        '(favorita))
