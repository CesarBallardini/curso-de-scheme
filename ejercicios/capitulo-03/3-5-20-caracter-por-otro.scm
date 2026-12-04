; fuentes: FA02-P1-13
;;; propuesto
; cadena-reemplazada: la cadena s con cada aparición del carácter viejo
; cambiada por el carácter nuevo. Pasar por la lista de caracteres y usar
; reemplazados, del ejercicio 3-5-05, ya escrita.
; (cadena-reemplazada #\o #\a "banana") ; ⇒ "bonono"

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons nuevo (reemplazados nuevo viejo (cdr l))))
        (else (cons (car l) (reemplazados nuevo viejo (cdr l))))))

; firma: caracter caracter cadena -> cadena
(define (cadena-reemplazada nuevo viejo s)
  ...)
;;; solucion
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons nuevo (reemplazados nuevo viejo (cdr l))))
        (else (cons (car l) (reemplazados nuevo viejo (cdr l))))))

; firma: caracter caracter cadena -> cadena
(define (cadena-reemplazada nuevo viejo s)
  (list->string (reemplazados nuevo viejo (string->list s))))
;;; pruebas
(probar "banana" (cadena-reemplazada #\o #\a "banana") "bonono")
(probar "no aparece" (cadena-reemplazada #\x #\z "pan") "pan")
(probar "la vacía" (cadena-reemplazada #\x #\z "") "")
(probar "espacios" (cadena-reemplazada #\- #\space "buen dia") "buen-dia")
(probar "una vocal" (cadena-reemplazada #\a #\e "mesa") "masa")
