; fuentes: FRSF-guia2-ej18, TLS-makeset, PDR-RES-008, 61A-L1b.4, PY-sp23-hw09.no-repeats, FRBA08-G3-1.10, NAV-9.2, UNAM-P3-E2, PY-fa19-hw06.unique, 6037-rec2
;;; propuesto
; sin-repetidos: los elementos de l, cada uno una sola vez, en el orden
; de su primera aparición.
; pertenece? (3.2) y sin-todos (3.5) ya están escritas.
; (sin-repetidos '(b a b c a)) ; ⇒ (b a c)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  ...)
;;; solucion
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; El primero se queda, y sus otras apariciones se quitan del resto antes
; de seguir.
; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))
;;; alternativa doble-invertida
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; ultimas-apariciones: cada elemento una vez, en el lugar de su última
; aparición. Un primero que vuelve a aparecer en el resto se descarta.
; firma: (lista-de a) -> (conjunto-de a)
(define (ultimas-apariciones l)
  (cond ((null? l) '())
        ((pertenece? (car l) (cdr l)) (ultimas-apariciones (cdr l)))
        (else (cons (car l) (ultimas-apariciones (cdr l))))))

; invertida, de la sección 3.7.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; La primera aparición en l es la última en la lista al revés.
; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (invertida (ultimas-apariciones (invertida l))))
;;; alternativa con-vistos
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; sin-repetidos-ni-vistos: los elementos de l que no están en vistos,
; cada uno una vez, en el orden de su primera aparición.
; firma: (lista-de a) (conjunto-de a) -> (conjunto-de a)
(define (sin-repetidos-ni-vistos l vistos)
  (cond ((null? l) '())
        ((pertenece? (car l) vistos) (sin-repetidos-ni-vistos (cdr l) vistos))
        (else (cons (car l)
                    (sin-repetidos-ni-vistos (cdr l) (cons (car l) vistos))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (sin-repetidos-ni-vistos l '()))
;;; pruebas
(probar "repetidos salteados" (sin-repetidos '(b a b c a)) '(b a c))
(probar "la primera aparición" (sin-repetidos '(1 2 3 1)) '(1 2 3))
(probar "la vacía" (sin-repetidos '()) '())
(probar "todos iguales" (sin-repetidos '(7 7 7)) '(7))
(probar "sin repetidos" (sin-repetidos '(3 1 2)) '(3 1 2))
(probar "cadenas" (sin-repetidos '("te" "mate" "te" "cafe" "mate")) '("te" "mate" "cafe"))
(probar "listas como elementos" (sin-repetidos '((1 2) (2 1) (1 2))) '((1 2) (2 1)))
