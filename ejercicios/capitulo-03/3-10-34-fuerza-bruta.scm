; fuentes: FA02-P1-5
;;; propuesto
; cifrada, del ejercicio 3-5-37, corre cada letra minúscula k lugares
; en el alfabeto; ya está escrita, con minuscula? y corrido.
; Se intercepta un mensaje y se conoce su original. Escribir:
; clave-por-fuerza-bruta: la primera clave k, de 0 a 25, con la que
; (cifrada k original) da el mensaje cifrado; #f si ninguna sirve.
; claves-probadas: cuántas claves prueba clave-por-fuerza-bruta.
; clave-de-un-par: la clave a partir de una sola letra original y su
; cifrada, sin probar ninguna.
; (clave-por-fuerza-bruta "hola" "krod") ; ⇒ 3
; (claves-probadas "hola" "krod") ; ⇒ 4
; (clave-de-un-par #\h #\k) ; ⇒ 3

; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; firma: cadena cadena -> natural o #f
(define (clave-por-fuerza-bruta original cifrado)
  ...)

; firma: cadena cadena -> natural
(define (claves-probadas original cifrado)
  ...)

; firma: caracter caracter -> natural
(define (clave-de-un-par letra-original letra-cifrada)
  ...)
;;; solucion
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; primera-clave-desde: la primera clave entre k y 25 que sirve, o #f.
; firma: natural cadena cadena -> natural o #f
(define (primera-clave-desde k original cifrado)
  (cond ((> k 25) #f)
        ((equal? (cifrada k original) cifrado) k)
        (else (primera-clave-desde (+ k 1) original cifrado))))

; firma: cadena cadena -> natural o #f
(define (clave-por-fuerza-bruta original cifrado)
  (primera-clave-desde 0 original cifrado))

; La gemela: pasadas las 25 no se prueba nada; la clave que sirve es la
; última probada; cualquier otra es una más.
; firma: natural cadena cadena -> natural
(define (claves-probadas-desde k original cifrado)
  (cond ((> k 25) 0)
        ((equal? (cifrada k original) cifrado) 1)
        (else (+ 1 (claves-probadas-desde (+ k 1) original cifrado)))))

; firma: cadena cadena -> natural
(define (claves-probadas original cifrado)
  (claves-probadas-desde 0 original cifrado))

; La letra cifrada está k lugares después de la original, dando la
; vuelta: la diferencia de sus códigos, módulo 26.
; firma: caracter caracter -> natural
(define (clave-de-un-par letra-original letra-cifrada)
  (modulo (- (char->integer letra-cifrada) (char->integer letra-original)) 26))
;;; alternativa descifrando
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; firma: numero cadena -> cadena
(define (descifrada k s)
  (cifrada (- k) s))

; Se descifra el mensaje con cada clave y se compara con el original:
; corrida k hacia atrás es la única cadena que corrida k da el cifrado.
; firma: natural cadena cadena -> natural o #f
(define (primera-clave-desde k original cifrado)
  (cond ((> k 25) #f)
        ((string=? (descifrada k cifrado) original) k)
        (else (primera-clave-desde (+ k 1) original cifrado))))

; firma: cadena cadena -> natural o #f
(define (clave-por-fuerza-bruta original cifrado)
  (primera-clave-desde 0 original cifrado))

; firma: natural cadena cadena -> natural
(define (claves-probadas-desde k original cifrado)
  (cond ((> k 25) 0)
        ((string=? (descifrada k cifrado) original) 1)
        (else (+ 1 (claves-probadas-desde (+ k 1) original cifrado)))))

; firma: cadena cadena -> natural
(define (claves-probadas original cifrado)
  (claves-probadas-desde 0 original cifrado))

; firma: caracter caracter -> natural
(define (clave-de-un-par letra-original letra-cifrada)
  (modulo (- (char->integer letra-cifrada) (char->integer letra-original)) 26))
;;; pruebas
(define mensaje "el envio sale el martes a las nueve, por el muelle sur")

(probar "del ejemplo" (clave-por-fuerza-bruta "hola" "krod") 3)
(probar "del ejemplo, cuatro claves" (claves-probadas "hola" "krod") 4)
(probar "la última clave" (clave-por-fuerza-bruta "zorro" (cifrada 25 "zorro")) 25)
(probar "la última clave, veintiséis pruebas" (claves-probadas "zorro" (cifrada 25 "zorro")) 26)
(probar "sin cifrar" (list (clave-por-fuerza-bruta "abc" "abc") (claves-probadas "abc" "abc")) '(0 1))
(probar "ninguna sirve" (clave-por-fuerza-bruta "hola" "chau") #f)
(probar "ninguna sirve, veintiséis pruebas" (claves-probadas "hola" "chau") 26)
(probar "un mensaje largo"
        (clave-por-fuerza-bruta mensaje (cifrada 17 mensaje))
        17)
(probar "las pruebas no dependen del largo"
        (list (claves-probadas "e" (cifrada 17 "e"))
              (claves-probadas mensaje (cifrada 17 mensaje)))
        '(18 18))
(probar "un par" (clave-de-un-par #\h #\k) 3)
(probar "un par que da la vuelta" (clave-de-un-par #\x #\a) 3)
(probar "un par igual" (clave-de-un-par #\m #\m) 0)
(probar "un par del mensaje largo"
        (clave-de-un-par (string-ref mensaje 0) (string-ref (cifrada 17 mensaje) 0))
        17)
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las claves que prueba clave-por-fuerza-bruta, según el largo del mensaje." ; ⇒ constante
; A lo sumo 26, sea cual sea el largo: las claves posibles son las 26 del alfabeto.
"Los caracteres que corre clave-por-fuerza-bruta, según el largo del mensaje." ; ⇒ lineal
; Cada clave probada cifra el original entero: hasta 26 veces el largo.
"Las claves posibles si la clave es una lista de m corrimientos, que se aplican por turno a las letras, según m." ; ⇒ exponencial
; 26 elecciones para cada uno de los m corrimientos: 26 elevado a la m. Con diez, unos 141 billones.
"Los pasos de clave-de-un-par, según el largo del mensaje." ; ⇒ constante
; Dos char->integer, una resta y un modulo: no mira el mensaje.
