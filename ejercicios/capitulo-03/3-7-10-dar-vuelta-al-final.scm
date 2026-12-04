; fuentes: UA06-C3-E2, CA-7.48
;;; propuesto
; iniciales: la primera letra de cada palabra de una lista de cadenas no
; vacías, en el mismo orden, con un proceso recursivo.
; iniciales-invertidas-sobre: las iniciales de las palabras de l, al revés,
; delante de hechas, con un proceso iterativo.
; Invariante: (iniciales-invertidas-sobre l hechas) =
;             (append (reverse (iniciales l)) hechas)
; iniciales-de-cola: las iniciales en el mismo orden, con
; iniciales-invertidas-sobre e invertida (★ 3-7-01), que ya está escrita.
; (iniciales '("rio" "de" "la" "plata")) ; ⇒ (#\r #\d #\l #\p)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales l)
  ...)

; firma: (lista-de cadena) (lista-de caracter) -> (lista-de caracter)
(define (iniciales-invertidas-sobre l hechas)
  ...)

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales-de-cola l)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales l)
  (if (null? l)
      '()
      (cons (string-ref (car l) 0) (iniciales (cdr l)))))

; Invariante: (iniciales-invertidas-sobre l hechas) =
;             (append (reverse (iniciales l)) hechas)
; firma: (lista-de cadena) (lista-de caracter) -> (lista-de caracter)
(define (iniciales-invertidas-sobre l hechas)
  (if (null? l)
      hechas
      (iniciales-invertidas-sobre (cdr l)
                                  (cons (string-ref (car l) 0) hechas))))

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales-de-cola l)
  (invertida (iniciales-invertidas-sobre l '())))
;;; pruebas
(probar "cuatro palabras" (iniciales '("rio" "de" "la" "plata")) '(#\r #\d #\l #\p))
(probar "la vacía" (iniciales '()) '())
(probar "una palabra de una letra" (iniciales '("a")) '(#\a))
(probar "de cola, cuatro palabras" (iniciales-de-cola '("rio" "de" "la" "plata"))
        '(#\r #\d #\l #\p))
(probar "de cola, la vacía" (iniciales-de-cola '()) '())
(probar "al revés, delante de hechas"
        (iniciales-invertidas-sobre '("sol" "mar") '(#\x)) '(#\m #\s #\x))
(probar "las dos dan lo mismo" (iniciales-de-cola '("Buenos" "Aires")) (iniciales '("Buenos" "Aires")))
;;; contexto
; decrementados: cada número de l menos uno, con un acumulador y una
; reversa al final.
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

(define (invertida l)
  (invertida-sobre l '()))

(define (decrementados-invertidos-sobre l hechos)
  (if (null? l)
      hechos
      (decrementados-invertidos-sobre (cdr l) (cons (- (car l) 1) hechos))))

(define (decrementados l)
  (invertida (decrementados-invertidos-sobre l '())))
;;; predecir
(decrementados '(5 3 8))                       ; ⇒ (4 2 7)
; El valor de toda la evaluación.
(invertida (decrementados-invertidos-sobre '(5 3 8) '())) ; ⇒ (4 2 7)
; Se reemplaza la llamada por el cuerpo de decrementados.
(invertida (decrementados-invertidos-sobre '(3 8) '(4))) ; ⇒ (4 2 7)
; El 5 menos uno entra al acumulador.
(invertida (decrementados-invertidos-sobre '(8) '(2 4))) ; ⇒ (4 2 7)
; El 2 entra delante del 4: el acumulador queda al revés.
(invertida (decrementados-invertidos-sobre '() '(7 2 4))) ; ⇒ (4 2 7)
; El último, 7, queda adelante.
(invertida '(7 2 4))                           ; ⇒ (4 2 7)
; Con la vacía, el acumulador es el valor del auxiliar, e invertida lo pone en orden.
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera decrementados?"           ; ⇒ iterativo
; Los dos recorridos, el del acumulador y el de invertida, tienen la llamada en cola: ninguno deja nada pendiente. Se recorre la lista dos veces, pero el proceso no crece.
"¿Qué proceso genera iniciales?"               ; ⇒ recursivo
; Cada inicial espera, como primer argumento de cons, la lista de las que siguen.
