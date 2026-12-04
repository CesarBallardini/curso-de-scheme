; fuentes: CA-12.20, HtDP2e-ej-210, NAV-9.15, CA-8.22
;;; propuesto
; anchos: el largo de cada cadena de una lista.
; como-cadenas: cada palabra, dada como lista de caracteres, convertida
; en cadena.
; sin-vocales: cada cadena sin sus vocales minúsculas sin tilde.
; digitos-del-nombre: las teclas de teléfono que escriben un nombre
; (símbolo en minúsculas, sin tildes): abc es 2, def 3, ghi 4, jkl 5,
; mno 6, pqrs 7, tuv 8 y wxyz 9.
; (anchos '("sol" "luna")) ; ⇒ (3 4)
; (como-cadenas '((#\s #\i) (#\n #\o))) ; ⇒ ("si" "no")
; (sin-vocales '("murcielago" "pan")) ; ⇒ ("mrclg" "pn")
; (digitos-del-nombre 'ana) ; ⇒ (2 6 2)

; firma: (lista-de cadena) -> (lista-de numero)
(define (anchos l)
  ...)

; firma: (lista-de (lista-de caracter)) -> (lista-de cadena)
(define (como-cadenas l)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (sin-vocales l)
  ...)

; firma: simbolo -> (lista-de numero)
(define (digitos-del-nombre nombre)
  ...)
;;; solucion
; firma: (lista-de cadena) -> (lista-de numero)
(define (anchos l)
  (if (null? l)
      '()
      (cons (string-length (car l)) (anchos (cdr l)))))

; firma: (lista-de (lista-de caracter)) -> (lista-de cadena)
(define (como-cadenas l)
  (if (null? l)
      '()
      (cons (list->string (car l)) (como-cadenas (cdr l)))))

; firma: caracter -> booleano
(define (vocal? c)
  (and (memv c '(#\a #\e #\i #\o #\u)) #t))

; consonantes-de: los caracteres de cs que no son vocales (filtrar).
; firma: (lista-de caracter) -> (lista-de caracter)
(define (consonantes-de cs)
  (cond ((null? cs) '())
        ((vocal? (car cs)) (consonantes-de (cdr cs)))
        (else (cons (car cs) (consonantes-de (cdr cs))))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (sin-vocales l)
  (if (null? l)
      '()
      (cons (list->string (consonantes-de (string->list (car l))))
            (sin-vocales (cdr l)))))

; tecla: el dígito de la tecla de una letra minúscula.
; firma: caracter -> numero
(define (tecla c)
  (cond ((memv c '(#\a #\b #\c)) 2)
        ((memv c '(#\d #\e #\f)) 3)
        ((memv c '(#\g #\h #\i)) 4)
        ((memv c '(#\j #\k #\l)) 5)
        ((memv c '(#\m #\n #\o)) 6)
        ((memv c '(#\p #\q #\r #\s)) 7)
        ((memv c '(#\t #\u #\v)) 8)
        (else 9)))

; teclas: la tecla de cada carácter (transformar).
; firma: (lista-de caracter) -> (lista-de numero)
(define (teclas cs)
  (if (null? cs)
      '()
      (cons (tecla (car cs)) (teclas (cdr cs)))))

; firma: simbolo -> (lista-de numero)
(define (digitos-del-nombre nombre)
  (teclas (string->list (symbol->string nombre))))
;;; pruebas
(probar "anchos" (anchos '("sol" "luna")) '(3 4))
(probar "anchos con la vacía" (anchos '("" "a")) '(0 1))
(probar "anchos de ninguna" (anchos '()) '())
(probar "como cadenas" (como-cadenas '((#\s #\i) (#\n #\o))) '("si" "no"))
(probar "como cadenas, una vacía" (como-cadenas '(())) '(""))
(probar "sin vocales" (sin-vocales '("murcielago" "pan")) '("mrclg" "pn"))
(probar "sin vocales, solo vocales" (sin-vocales '("aeiou" "")) '("" ""))
(probar "dígitos" (digitos-del-nombre 'ana) '(2 6 2))
(probar "dígitos de todas" (digitos-del-nombre 'adgjmptw) '(2 3 4 5 6 7 8 9))
(probar "dígitos de las últimas" (digitos-del-nombre 'cfilosvz) '(2 3 4 5 6 7 8 9))
