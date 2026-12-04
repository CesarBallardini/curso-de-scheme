; fuentes: UA-P06-E2, DP-5.1-3, DP-5.1-4
;;; propuesto
; expandida-sobre: los datos de una lista de pares (dato . n), cada uno
; repetido n veces, al revés, delante de hecha. La llamada recursiva tiene
; que estar en posición de cola: en cada paso pasa una sola copia, y el par
; vuelve con el número descontado.
; expandida-de-pares: los datos en orden, con expandida-sobre e invertida,
; que ya está escrita.
; rotada-de-a-uno: l rotada k lugares a la izquierda, pasando el primero
; al final k veces; la misma lista hace de acumulador. con-ultimo, de la
; sección 3.3, ya está escrita. k es natural, y si l es vacía, el
; resultado es la vacía.
; (expandida-de-pares '((a . 3) (b . 1) (c . 2))) ; ⇒ (a a a b c c)
; (rotada-de-a-uno '(a b c d e) 2) ; ⇒ (c d e a b)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de (par-de a natural)) (lista-de a) -> (lista-de a)
(define (expandida-sobre pares hecha)
  ...)

; firma: (lista-de (par-de a natural)) -> (lista-de a)
(define (expandida-de-pares pares)
  ...)

; firma: (lista-de a) natural -> (lista-de a)
(define (rotada-de-a-uno l k)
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

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; Invariante: el resultado es la expansión de pares, al revés, delante de
; hecha.
; firma: (lista-de (par-de a natural)) (lista-de a) -> (lista-de a)
(define (expandida-sobre pares hecha)
  (cond ((null? pares) hecha)
        ((= (cdr (car pares)) 0) (expandida-sobre (cdr pares) hecha))
        (else (expandida-sobre
               (cons (cons (car (car pares)) (- (cdr (car pares)) 1))
                     (cdr pares))
               (cons (car (car pares)) hecha)))))

; firma: (lista-de (par-de a natural)) -> (lista-de a)
(define (expandida-de-pares pares)
  (invertida (expandida-sobre pares '())))

; Invariante: l es la lista original rotada los lugares ya hechos, y
; faltan k.
; firma: (lista-de a) natural -> (lista-de a)
(define (rotada-de-a-uno l k)
  (if (or (= k 0) (null? l))
      l
      (rotada-de-a-uno (con-ultimo (cdr l) (car l)) (- k 1))))
;;; pruebas
(probar "expandir" (expandida-de-pares '((a . 3) (b . 1) (c . 2))) '(a a a b c c))
(probar "la vacía" (expandida-de-pares '()) '())
(probar "un cero" (expandida-de-pares '((x . 0) (y . 2))) '(y y))
(probar "cadenas" (expandida-de-pares '(("ja" . 2))) '("ja" "ja"))
(probar "expandida-sobre deja hecha al fondo"
        (expandida-sobre '((z . 2)) '(fin)) '(z z fin))
(probar "rotar dos" (rotada-de-a-uno '(a b c d e) 2) '(c d e a b))
(probar "rotar cero" (rotada-de-a-uno '(a b c) 0) '(a b c))
(probar "rotar el largo" (rotada-de-a-uno '(a b c) 3) '(a b c))
(probar "rotar más que el largo" (rotada-de-a-uno '(a b c) 4) '(b c a))
(probar "rotar la vacía" (rotada-de-a-uno '() 5) '())
;;; contexto
; Sumar uno a cada elemento, de dos maneras.
(define (sucesores l)
  (if (null? l)
      '()
      (cons (+ (car l) 1) (sucesores (cdr l)))))

(define (sucesores-invertidos-sobre l hechos)
  (if (null? l)
      hechos
      (sucesores-invertidos-sobre (cdr l) (cons (+ (car l) 1) hechos))))
;;; predecir
(sucesores '(4 7 1))                           ; ⇒ (5 8 2)
; La recursiva: cada elemento deja un cons pendiente.
(cons 5 (sucesores '(7 1)))                    ; ⇒ (5 8 2)
; Primer paso de su traza: el 5 espera a que vuelva la llamada.
(cons 5 (cons 8 (cons 2 (sucesores '()))))     ; ⇒ (5 8 2)
; Al final de la bajada, tres cons esperan: la traza es ancha.
(sucesores-invertidos-sobre '(4 7 1) '())      ; ⇒ (2 8 5)
; La de cola: el resultado sale al revés.
(sucesores-invertidos-sobre '(7 1) '(5))       ; ⇒ (2 8 5)
; Primer paso: nada queda pendiente, el 5 ya está en el acumulador.
(sucesores-invertidos-sobre '() '(2 8 5))      ; ⇒ (2 8 5)
; El último paso devuelve el acumulador: la traza tiene siempre el mismo ancho.
