; fuentes: CS3-sp92-f-P5b, ML-4.52, CA-13.18, CA-13.19
;;; propuesto
; antes-en-el-diccionario?: si la palabra p1, dada como lista de letras
; (caracteres en minúscula), va antes que p2 en el diccionario. Un prefijo
; va antes que la palabra entera.
; lexicograficamente-menor?: lo mismo, para listas de números.
; comparacion-de-simbolos: menor, igual o mayor, según el orden
; alfabético de los nombres de dos símbolos.
; comparacion-de-listas: menor, igual o mayor, para dos listas de símbolos
; en orden lexicográfico.
; (antes-en-el-diccionario? '(#\s #\o #\l) '(#\s #\o #\l #\a)) ; ⇒ #t
; (lexicograficamente-menor? '(1 9) '(2 0)) ; ⇒ #t
; (comparacion-de-simbolos 'pera 'kiwi) ; ⇒ mayor
; (comparacion-de-listas '(la casa) '(la caza)) ; ⇒ menor

; firma: (lista-de caracter) (lista-de caracter) -> booleano
(define (antes-en-el-diccionario? p1 p2)
  ...)

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (lexicograficamente-menor? a b)
  ...)

; firma: simbolo simbolo -> simbolo
(define (comparacion-de-simbolos s1 s2)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> simbolo
(define (comparacion-de-listas l1 l2)
  ...)
;;; solucion
; Se busca la primera posición distinta. Si una palabra se termina antes,
; es prefijo de la otra y va primero; la vacía no va antes que la vacía.
; firma: (lista-de caracter) (lista-de caracter) -> booleano
(define (antes-en-el-diccionario? p1 p2)
  (cond ((null? p2) #f)
        ((null? p1) #t)
        ((char<? (car p1) (car p2)) #t)
        ((char<? (car p2) (car p1)) #f)
        (else (antes-en-el-diccionario? (cdr p1) (cdr p2)))))

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (lexicograficamente-menor? a b)
  (cond ((null? b) #f)
        ((null? a) #t)
        ((< (car a) (car b)) #t)
        ((> (car a) (car b)) #f)
        (else (lexicograficamente-menor? (cdr a) (cdr b)))))

; firma: simbolo simbolo -> simbolo
(define (comparacion-de-simbolos s1 s2)
  (let ((n1 (symbol->string s1))
        (n2 (symbol->string s2)))
    (cond ((string<? n1 n2) 'menor)
          ((string=? n1 n2) 'igual)
          (else 'mayor))))

; firma: (lista-de simbolo) (lista-de simbolo) -> simbolo
(define (comparacion-de-listas l1 l2)
  (cond ((and (null? l1) (null? l2)) 'igual)
        ((null? l1) 'menor)
        ((null? l2) 'mayor)
        (else (let ((primeros (comparacion-de-simbolos (car l1) (car l2))))
                (if (eq? primeros 'igual)
                    (comparacion-de-listas (cdr l1) (cdr l2))
                    primeros)))))
;;; pruebas
(probar "prefijo" (antes-en-el-diccionario? '(#\s #\o #\l) '(#\s #\o #\l #\a)) #t)
(probar "la entera después" (antes-en-el-diccionario? '(#\s #\o #\l #\a) '(#\s #\o #\l)) #f)
(probar "difieren en la segunda" (antes-en-el-diccionario? '(#\s #\a #\l) '(#\s #\o #\l)) #t)
(probar "iguales" (antes-en-el-diccionario? '(#\m #\a #\r) '(#\m #\a #\r)) #f)
(probar "la vacía primero" (antes-en-el-diccionario? '() '(#\a)) #t)
(probar "números" (lexicograficamente-menor? '(1 9) '(2 0)) #t)
(probar "números iguales al principio" (lexicograficamente-menor? '(2 0 5) '(2 0 3)) #f)
(probar "un prefijo de números" (lexicograficamente-menor? '(2 0) '(2 0 3)) #t)
(probar "símbolos, mayor" (comparacion-de-simbolos 'pera 'kiwi) 'mayor)
(probar "símbolos, igual" (comparacion-de-simbolos 'uva 'uva) 'igual)
(probar "símbolos, prefijo" (comparacion-de-simbolos 'sol 'sola) 'menor)
(probar "listas, menor" (comparacion-de-listas '(la casa) '(la caza)) 'menor)
(probar "listas, igual" (comparacion-de-listas '(un dia) '(un dia)) 'igual)
(probar "listas, prefijo" (comparacion-de-listas '(la casa azul) '(la casa)) 'mayor)
