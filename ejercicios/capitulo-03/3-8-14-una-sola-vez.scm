; fuentes: NAV-9.3
;;; propuesto
; unicas: las cadenas de una lista que aparecen una sola vez, en el
; mismo orden.
; apariciones (3.4) ya está escrita.
; (unicas '("sol" "mar" "sol" "luna")) ; ⇒ ("mar" "luna")

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (unicas l)
  ...)
;;; solucion
; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; unicas-en: los candidatos que aparecen una sola vez en toda la lista l.
; La recursión va sobre los candidatos; l pasa entera, para contar.
; firma: (lista-de cadena) (lista-de cadena) -> (lista-de cadena)
(define (unicas-en candidatos l)
  (cond ((null? candidatos) '())
        ((= (apariciones (car candidatos) l) 1)
         (cons (car candidatos) (unicas-en (cdr candidatos) l)))
        (else (unicas-en (cdr candidatos) l))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (unicas l)
  (unicas-en l l))
;;; alternativa quitando-los-repetidos
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; repetidos: los elementos de l que vuelven a aparecer más adelante.
; firma: (lista-de a) -> (lista-de a)
(define (repetidos l)
  (cond ((null? l) '())
        ((pertenece? (car l) (cdr l)) (cons (car l) (repetidos (cdr l))))
        (else (repetidos (cdr l)))))

; sin-los-de: los elementos de l que no están en quitar.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (sin-los-de l quitar)
  (cond ((null? l) '())
        ((pertenece? (car l) quitar) (sin-los-de (cdr l) quitar))
        (else (cons (car l) (sin-los-de (cdr l) quitar)))))

; Un elemento aparece una sola vez si no está entre los repetidos.
; firma: (lista-de cadena) -> (lista-de cadena)
(define (unicas l)
  (sin-los-de l (repetidos l)))
;;; pruebas
(probar "dos únicas" (unicas '("sol" "mar" "sol" "luna")) '("mar" "luna"))
(probar "todas únicas" (unicas '("a" "b" "c")) '("a" "b" "c"))
(probar "ninguna" (unicas '("x" "y" "x" "y")) '())
(probar "la vacía" (unicas '()) '())
(probar "tres veces" (unicas '("eco" "eco" "eco" "voz")) '("voz"))
(probar "una sola" (unicas '("uno")) '("uno"))
