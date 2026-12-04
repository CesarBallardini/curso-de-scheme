; fuentes: HtDP2e-ej-180
;;; propuesto
; Un editor de una línea guarda su texto en dos listas de caracteres: los
; que están antes del cursor, al revés (el más cercano al cursor primero), y
; los que están después, en orden. Con el cursor después de "hola":
; antes = (#\a #\l #\o #\h) y despues = (#\space #\m #\u #\n #\d #\o).
; cadena-de-caracteres: la cadena con los caracteres de la lista, en orden,
; sin list->string: con string, que arma una cadena de un carácter, y
; string-append.
; texto-del-editor: el texto completo, como una cadena. reversa y
; concatenada ya están escritas.
; (cadena-de-caracteres '(#\s #\o #\l)) ; ⇒ "sol"
; (texto-del-editor '(#\a #\l #\o #\h) '(#\space #\m #\u #\n #\d #\o)) ; ⇒ "hola mundo"

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (concatenada (reversa (cdr l)) (list (car l)))))

; firma: (lista-de caracter) -> cadena
(define (cadena-de-caracteres cs)
  ...)

; firma: (lista-de caracter) (lista-de caracter) -> cadena
(define (texto-del-editor antes despues)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (concatenada (reversa (cdr l)) (list (car l)))))

; firma: (lista-de caracter) -> cadena
(define (cadena-de-caracteres cs)
  (if (null? cs)
      ""
      (string-append (string (car cs)) (cadena-de-caracteres (cdr cs)))))

; firma: (lista-de caracter) (lista-de caracter) -> cadena
(define (texto-del-editor antes despues)
  (cadena-de-caracteres (concatenada (reversa antes) despues)))
;;; alternativa de-a-uno
; Sin dar vuelta antes: cada carácter de antes, el más cercano al cursor
; primero, pasa adelante de despues. Es mover el cursor al principio de la
; línea, carácter por carácter.
; firma: (lista-de caracter) -> cadena
(define (cadena-de-caracteres cs)
  (if (null? cs)
      ""
      (string-append (string (car cs)) (cadena-de-caracteres (cdr cs)))))

; firma: (lista-de caracter) (lista-de caracter) -> (lista-de caracter)
(define (pasados antes despues)
  (if (null? antes)
      despues
      (pasados (cdr antes) (cons (car antes) despues))))

; firma: (lista-de caracter) (lista-de caracter) -> cadena
(define (texto-del-editor antes despues)
  (cadena-de-caracteres (pasados antes despues)))
;;; alternativa con-primitivas
; firma: (lista-de caracter) -> cadena
(define (cadena-de-caracteres cs)
  (list->string cs))

; firma: (lista-de caracter) (lista-de caracter) -> cadena
(define (texto-del-editor antes despues)
  (list->string (append (reverse antes) despues)))
;;; pruebas
(probar "una cadena de tres" (cadena-de-caracteres '(#\s #\o #\l)) "sol")
(probar "la cadena vacía" (cadena-de-caracteres '()) "")
(probar "como list->string"
        (cadena-de-caracteres (string->list "mate amargo"))
        "mate amargo")
(probar "el cursor en el medio"
        (texto-del-editor '(#\a #\l #\o #\h) '(#\space #\m #\u #\n #\d #\o))
        "hola mundo")
(probar "el cursor al principio" (texto-del-editor '() '(#\s #\i)) "si")
(probar "el cursor al final" (texto-del-editor '(#\o #\n) '()) "no")
(probar "un editor vacío" (texto-del-editor '() '()) "")
