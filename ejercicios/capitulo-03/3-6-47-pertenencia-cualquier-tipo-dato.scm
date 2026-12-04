; fuentes: DP-3.2-4
;;; propuesto
; pertenece-simbolo? compara con eq?, y sirve para listas de símbolos.
; Escribir pertenece?, que sirve para listas de cualquier tipo de dato:
; números, cadenas, listas.
; (pertenece? '(1 2) (list (list 0 0) (list 1 2))) ; ⇒ #t

; firma: simbolo (lista-de simbolo) -> booleano
(define (pertenece-simbolo? x l)
  (cond ((null? l) #f)
        ((eq? (car l) x) #t)
        (else (pertenece-simbolo? x (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  ...)
;;; solucion
; firma: simbolo (lista-de simbolo) -> booleano
(define (pertenece-simbolo? x l)
  (cond ((null? l) #f)
        ((eq? (car l) x) #t)
        (else (pertenece-simbolo? x (cdr l)))))

; La misma recursión, con la igualdad general.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
;;; pruebas
(probar "una lista" (pertenece? (list 1 2) (list (list 0 0) (list 1 2))) #t)
(probar "una cadena" (pertenece? (string #\t #\e) (list "mate" "te")) #t)
(probar "un número inexacto" (pertenece? 2.5 '(1 2.5 3)) #t)
(probar "un símbolo" (pertenece? 'b '(a b c)) #t)
(probar "no está" (pertenece? (list 2 1) (list (list 1 2))) #f)
(probar "exacto contra inexacto" (pertenece? 2 '(1.0 2.0)) #f)
;;; contexto
(define (pertenece-simbolo? x l)
  (cond ((null? l) #f)
        ((eq? (car l) x) #t)
        (else (pertenece-simbolo? x (cdr l)))))
(define puntos (list (list 0 0) (list 1 2)))
;;; predecir
(pertenece-simbolo? 'te '(mate te cafe))       ; ⇒ #t
; Con símbolos, eq? alcanza: dos apariciones del mismo símbolo son el mismo objeto.
(pertenece-simbolo? (list 1 2) puntos)         ; ⇒ #f
; (list 1 2) arma cajas nuevas, distintas de las de puntos: eq? responde #f aunque el contenido sea el mismo.
(pertenece-simbolo? (car puntos) puntos)       ; ⇒ #t
; (car puntos) es la misma caja que el primer elemento de puntos.
