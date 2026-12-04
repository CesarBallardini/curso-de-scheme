; fuentes: NAV-12.4, TEC-T1-2.6, HtDP2e-ej-205, NAV-12.6
;;; propuesto
; asociadas: la tabla que asocia cada clave de claves con el valor que
; está en la misma posición de valores, con pares (clave . valor). Si
; una lista es más larga, lo que le sobra se descarta.
; cremallera (3-5-04) ya está escrita: da listas (a b), no pares.
; pista: la tabla de una pista de música, con las claves titulo, artista,
; segundos y favorita, en ese orden.
; persona: la tabla de una persona, con las claves nombre, edad y
; ciudad, o #f si la edad no es un número.
; (asociadas '(marca modelo puertas) '("Rayo" "Turbo" 5))
; ; ⇒ ((marca . "Rayo") (modelo . "Turbo") (puertas . 5))
; (persona "Ana" 'veinte "Rosario") ; ⇒ #f

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (list (car l1) (car l2))
            (cremallera (cdr l1) (cdr l2)))))

; firma: (lista-de c) (lista-de v) -> (tabla-de c v)
(define (asociadas claves valores)
  ...)

; firma: cadena cadena natural booleano -> (tabla-de simbolo v)
(define (pista titulo artista segundos favorita)
  ...)

; firma: cadena a cadena -> (tabla-de simbolo v) o #f
(define (persona nombre edad ciudad)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (list (car l1) (car l2))
            (cremallera (cdr l1) (cdr l2)))))

; cremallera con cons en lugar de list: cada clave con su valor en un
; par con punto.
; firma: (lista-de c) (lista-de v) -> (tabla-de c v)
(define (asociadas claves valores)
  (if (or (null? claves) (null? valores))
      '()
      (cons (cons (car claves) (car valores))
            (asociadas (cdr claves) (cdr valores)))))

; firma: cadena cadena natural booleano -> (tabla-de simbolo v)
(define (pista titulo artista segundos favorita)
  (asociadas '(titulo artista segundos favorita)
             (list titulo artista segundos favorita)))

; firma: cadena a cadena -> (tabla-de simbolo v) o #f
(define (persona nombre edad ciudad)
  (if (number? edad)
      (asociadas '(nombre edad ciudad) (list nombre edad ciudad))
      #f))
;;; alternativa desde-cremallera
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (list (car l1) (car l2))
            (cremallera (cdr l1) (cdr l2)))))

; par-de-lista: el par (a . b) de la lista (a b).
; firma: (lista a b) -> (par-de a b)
(define (par-de-lista l)
  (cons (car l) (car (cdr l))))

; Las listas de dos que da cremallera, cada una convertida en un par.
; firma: (lista-de c) (lista-de v) -> (tabla-de c v)
(define (asociadas claves valores)
  (map par-de-lista (cremallera claves valores)))

; firma: cadena cadena natural booleano -> (tabla-de simbolo v)
(define (pista titulo artista segundos favorita)
  (asociadas '(titulo artista segundos favorita)
             (list titulo artista segundos favorita)))

; firma: cadena a cadena -> (tabla-de simbolo v) o #f
(define (persona nombre edad ciudad)
  (and (number? edad)
       (asociadas '(nombre edad ciudad) (list nombre edad ciudad))))
;;; pruebas
(probar "un automóvil"
        (asociadas '(marca modelo puertas color) '("Rayo" "Turbo" 5 gris))
        '((marca . "Rayo") (modelo . "Turbo") (puertas . 5) (color . gris)))
(probar "sobran valores"
        (asociadas '(marca modelo) '("Rayo" "Turbo" 5))
        '((marca . "Rayo") (modelo . "Turbo")))
(probar "sobran claves" (asociadas '(marca modelo puertas) '("Rayo")) '((marca . "Rayo")))
(probar "sin claves" (asociadas '() '(1 2)) '())
(probar "claves que son números" (asociadas '(1 2 3) '(uno dos tres)) '((1 . uno) (2 . dos) (3 . tres)))
(probar "un valor que es una lista"
        (asociadas '(horarios) '((8 14)))
        '((horarios 8 14)))
(probar "una pista"
        (pista "Rio abajo" "Ana Sur" 184 #t)
        '((titulo . "Rio abajo") (artista . "Ana Sur") (segundos . 184) (favorita . #t)))
(probar "los segundos de una pista"
        (cdr (assq 'segundos (pista "Brasa" "Trio Cardenal" 201 #f)))
        201)
(probar "una persona"
        (persona "Bruno" 31 "Parana")
        '((nombre . "Bruno") (edad . 31) (ciudad . "Parana")))
(probar "una edad en palabras" (persona "Ana" 'veinte "Rosario") #f)
(probar "una edad como cadena" (persona "Ana" "20" "Rosario") #f)
;;; contexto
(define p
  '((titulo . "Rio abajo") (artista . "Ana Sur") (segundos . 184) (favorita . #t)))
;;; escribir
; ? La pista «Luna de agosto», del Trio Cardenal, de 215 segundos, que no es favorita: una lista de asociación escrita con quote, con las claves titulo, artista, segundos y favorita, en ese orden.
'((titulo . "Luna de agosto") (artista . "Trio Cardenal") (segundos . 215) (favorita . #f))
; Cada par lleva el símbolo de la clave en el car y el dato en el cdr; las cadenas van entre comillas dentro del quote, y el booleano es #f.
; ? Los segundos de la pista p, con assq y cdr.
(cdr (assq 'segundos p))
; assq encuentra el par (segundos . 184), y cdr le saca el valor.
; ? El artista de p, seguido del título, en una lista de dos cadenas.
(list (cdr (assq 'artista p)) (cdr (assq 'titulo p)))
; Dos búsquedas en la misma tabla; el orden de los pares en p no importa.
