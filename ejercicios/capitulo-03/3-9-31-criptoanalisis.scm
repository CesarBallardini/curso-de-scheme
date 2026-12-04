; fuentes: FA02-P1-14
;;; propuesto
; Una clave de sustitución es una tabla de caracteres: a cada letra le
; asigna la letra que la reemplaza. La clave es inyectiva.
; cifrado: el texto con cada carácter cambiado por su valor en la clave;
; los que no son claves, como el espacio, quedan como están.
; descifrado: el texto original de un texto cifrado con la clave.
; letra-predominante: la letra que más aparece en el texto (los
; espacios y los signos no cuentan); si hay un empate, la primera en el
; alfabeto. El texto tiene al menos una letra.
; sustitucion-propuesta: una tabla con un solo par, que lleva la letra
; más frecuente del texto a la e.
; (cifrado clave "hola") ; ⇒ "igsq"
; (letra-predominante "banana") ; ⇒ #\a
; (sustitucion-propuesta "ab cb") ; ⇒ ((#\b . #\e))

; Ya están escritas: valor-de, sobrescrita, anotada y frecuencias, de
; 3-9-frecuencias, e inversa, de 3-9-relaciones.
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

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa rel)
  (if (null? rel)
      '()
      (cons (cons (cdr (car rel)) (car (car rel)))
            (inversa (cdr rel)))))

; pares-de-listas: el par de cada posición de dos listas del mismo largo.
; firma: (lista-de a) (lista-de b) -> (tabla-de a b)
(define (pares-de-listas claves valores)
  (if (null? claves)
      '()
      (cons (cons (car claves) (car valores))
            (pares-de-listas (cdr claves) (cdr valores)))))

; La clave del teclado: la a se cambia por la q, la b por la w, ...
(define clave
  (pares-de-listas (string->list "abcdefghijklmnopqrstuvwxyz")
                   (string->list "qwertyuiopasdfghjklzxcvbnm")))

; firma: (tabla-de caracter caracter) cadena -> cadena
(define (cifrado clave texto)
  ...)

; firma: (tabla-de caracter caracter) cadena -> cadena
(define (descifrado clave texto)
  ...)

; firma: cadena -> caracter
(define (letra-predominante texto)
  ...)

; firma: cadena -> (tabla-de caracter caracter)
(define (sustitucion-propuesta texto)
  ...)
;;; solucion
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

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa rel)
  (if (null? rel)
      '()
      (cons (cons (cdr (car rel)) (car (car rel)))
            (inversa (cdr rel)))))

; firma: (lista-de a) (lista-de b) -> (tabla-de a b)
(define (pares-de-listas claves valores)
  (if (null? claves)
      '()
      (cons (cons (car claves) (car valores))
            (pares-de-listas (cdr claves) (cdr valores)))))

(define clave
  (pares-de-listas (string->list "abcdefghijklmnopqrstuvwxyz")
                   (string->list "qwertyuiopasdfghjklzxcvbnm")))

; caracteres-cambiados: cada carácter por su valor en la clave, o por sí
; mismo si no es clave, como en el ejercicio 3-9-27.
; firma: (tabla-de caracter caracter) (lista-de caracter) -> (lista-de caracter)
(define (caracteres-cambiados clave caracteres)
  (if (null? caracteres)
      '()
      (cons (valor-de (car caracteres) clave (car caracteres))
            (caracteres-cambiados clave (cdr caracteres)))))

; firma: (tabla-de caracter caracter) cadena -> cadena
(define (cifrado clave texto)
  (list->string (caracteres-cambiados clave (string->list texto))))

; Descifrar es cifrar con la clave dada vuelta.
; firma: (tabla-de caracter caracter) cadena -> cadena
(define (descifrado clave texto)
  (cifrado (inversa clave) texto))

; solo-letras: el molde «filtrar», con char-alphabetic?.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (solo-letras caracteres)
  (cond ((null? caracteres) '())
        ((char-alphabetic? (car caracteres))
         (cons (car caracteres) (solo-letras (cdr caracteres))))
        (else (solo-letras (cdr caracteres)))))

; antes?: si el par a va antes que el b: más apariciones, o las mismas y
; una letra anterior. Es antes-por-cuenta? de 3-9-frecuencias, con
; caracteres.
; firma: (par-de caracter natural) (par-de caracter natural) -> booleano
(define (antes? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (char<? (car a) (car b)))))

; el-primero: el molde «máximo» de la sección 3.4, con antes?. La tabla
; no es vacía.
; firma: (tabla-de caracter natural) -> (par-de caracter natural)
(define (el-primero tabla)
  (if (null? (cdr tabla))
      (car tabla)
      (let ((del-resto (el-primero (cdr tabla))))
        (if (antes? (car tabla) del-resto)
            (car tabla)
            del-resto))))

; firma: cadena -> caracter
(define (letra-predominante texto)
  (car (el-primero (frecuencias (solo-letras (string->list texto))))))

; firma: cadena -> (tabla-de caracter caracter)
(define (sustitucion-propuesta texto)
  (list (cons (letra-predominante texto) #\e)))
;;; alternativa con-sort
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

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa rel)
  (if (null? rel)
      '()
      (cons (cons (cdr (car rel)) (car (car rel)))
            (inversa (cdr rel)))))

; firma: (lista-de a) (lista-de b) -> (tabla-de a b)
(define (pares-de-listas claves valores)
  (if (null? claves)
      '()
      (cons (cons (car claves) (car valores))
            (pares-de-listas (cdr claves) (cdr valores)))))

(define clave
  (pares-de-listas (string->list "abcdefghijklmnopqrstuvwxyz")
                   (string->list "qwertyuiopasdfghjklzxcvbnm")))

; Un carácter por vez, sobre la cadena: recorre los índices de i en
; adelante.
; firma: (tabla-de caracter caracter) cadena natural -> (lista-de caracter)
(define (cambiados-desde clave texto i)
  (if (= i (string-length texto))
      '()
      (cons (valor-de (string-ref texto i) clave (string-ref texto i))
            (cambiados-desde clave texto (+ i 1)))))

; firma: (tabla-de caracter caracter) cadena -> cadena
(define (cifrado clave texto)
  (list->string (cambiados-desde clave texto 0)))

; firma: (tabla-de caracter caracter) cadena -> cadena
(define (descifrado clave texto)
  (cifrado (inversa clave) texto))

; firma: (lista-de caracter) -> (lista-de caracter)
(define (solo-letras caracteres)
  (cond ((null? caracteres) '())
        ((char-alphabetic? (car caracteres))
         (cons (car caracteres) (solo-letras (cdr caracteres))))
        (else (solo-letras (cdr caracteres)))))

; firma: (par-de caracter natural) (par-de caracter natural) -> booleano
(define (antes? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (char<? (car a) (car b)))))

; Se ordena la tabla con antes?, que es total porque desempata por
; letra, y se toma el primer par.
; firma: cadena -> caracter
(define (letra-predominante texto)
  (car (car (sort (frecuencias (solo-letras (string->list texto))) antes?))))

; firma: cadena -> (tabla-de caracter caracter)
(define (sustitucion-propuesta texto)
  (list (cons (letra-predominante texto) #\e)))
;;; pruebas
(define mensaje "el tren de las nueve parte desde este puerto")
(probar "cifrar una palabra" (cifrado clave "hola") "igsq")
(probar "el espacio queda" (cifrado clave "te con pan") "zt egf hqf")
(probar "descifrar una palabra" (descifrado clave "igsq") "hola")
(probar "descifrar lo cifrado" (descifrado clave (cifrado clave mensaje)) mensaje)
(probar "con una clave vacía" (cifrado '() "abc") "abc")
(probar "la cadena vacía" (cifrado clave "") "")
(probar "con una clave de dos letras"
        (cifrado '((#\a . #\o) (#\o . #\a)) "la cosa")
        "lo caso")
(probar "la más frecuente" (letra-predominante "banana") #\a)
(probar "los espacios no cuentan" (letra-predominante "a   b b") #\b)
(probar "un empate" (letra-predominante "rosa sor") #\o)
(probar "la e del mensaje" (letra-predominante mensaje) #\e)
(probar "la más frecuente del cifrado" (letra-predominante (cifrado clave mensaje)) #\t)
(probar "la propuesta" (sustitucion-propuesta (cifrado clave mensaje)) '((#\t . #\e)))
(probar "la propuesta, con un texto corto"
        (cifrado (sustitucion-propuesta "zt egf hqf") "zt egf hqf")
        "zt ege hqe")
(probar-error "sin letras" (letra-predominante "  "))
