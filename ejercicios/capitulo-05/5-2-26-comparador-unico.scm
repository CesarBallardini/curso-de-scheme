; fuentes: DP-6.1-7
;;; propuesto
; Los talles de una prenda son los símbolos s, m, l y xl, en ese orden.
; A. menor?: si x va antes que y, para dos números, dos caracteres, dos
;    cadenas o dos talles. Los dos son del mismo tipo.
; B. ordenada: la lista, de números, caracteres, cadenas o talles,
;    ordenada de menor a mayor, con sort y menor?.
; C. mayor?, con menor?, y ordenada-al-reves: de mayor a menor.
; (menor? 'm 'xl)                ; ⇒ #t
; (ordenada '("pera" "kiwi"))     ; ⇒ ("kiwi" "pera")

; Los talles, de menor a mayor.
(define talles '(s m l xl))

; posicion, del ejemplo 1-8-posicion: el índice, desde 0, de la
; primera aparición de buscado en l, o #f.
; firma: a (lista-de a) -> natural
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: a a -> booleano
(define (menor? x y)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (ordenada l)
  ...)

; firma: a a -> booleano
(define (mayor? x y)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (ordenada-al-reves l)
  ...)
;;; solucion
(define talles '(s m l xl))

; firma: a (lista-de a) -> natural
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; Un talle va antes que otro si está antes en la lista talles.
; firma: simbolo simbolo -> booleano
(define (talle-menor? t u)
  (< (posicion t talles) (posicion u talles)))

; A. Una pregunta por el tipo de x elige la comparación de ese tipo.
; firma: a a -> booleano
(define (menor? x y)
  (cond ((number? x) (< x y))
        ((char? x) (char<? x y))
        ((string? x) (string<? x y))
        (else (talle-menor? x y))))

; B. sort recibe la comparación como argumento: menor?, sin aplicarla.
; firma: (lista-de a) -> (lista-de a)
(define (ordenada l)
  (sort l menor?))

; C. y es menor que x: los argumentos, dados vuelta.
; firma: a a -> booleano
(define (mayor? x y)
  (menor? y x))

; firma: (lista-de a) -> (lista-de a)
(define (ordenada-al-reves l)
  (sort l mayor?))
;;; alternativa con-insercion
(define talles '(s m l xl))

; firma: a (lista-de a) -> natural
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: simbolo simbolo -> booleano
(define (talle-menor? t u)
  (< (posicion t talles) (posicion u talles)))

; firma: a a -> booleano
(define (menor? x y)
  (cond ((number? x) (< x y))
        ((char? x) (char<? x y))
        ((string? x) (string<? x y))
        (else (talle-menor? x y))))

; firma: a a -> booleano
(define (mayor? x y)
  (menor? y x))

; El orden por inserción de la sección 3.6, con la comparación como
; parámetro en lugar de <=: x va delante del primero que no es menor
; que x.
; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun antes? x l)
  (cond ((null? l) (list x))
        ((not (antes? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun antes? x (cdr l))))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-insercion-segun antes? l)
  (if (null? l)
      '()
      (insertado-en-orden-segun antes? (car l) (ordenada-por-insercion-segun antes? (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (ordenada l)
  (ordenada-por-insercion-segun menor? l))

; firma: (lista-de a) -> (lista-de a)
(define (ordenada-al-reves l)
  (ordenada-por-insercion-segun mayor? l))
;;; pruebas
(probar "A: números" (menor? 3 7) #t)
(probar "A: números iguales" (menor? 5 5) #f)
(probar "A: racionales y negativos" (menor? -1/2 -1/3) #t)
(probar "A: caracteres" (menor? #\b #\a) #f)
(probar "A: cadenas" (menor? "mate" "matear") #t)
(probar "A: cadenas, la segunda letra" (menor? "pera" "palta") #f)
(probar "A: talles" (menor? 'm 'xl) #t)
(probar "A: talles, al revés" (menor? 'l 's) #f)
(probar "A: el mismo talle" (menor? 'm 'm) #f)
(probar "B: números" (ordenada '(10 -2 7/2 0 3)) '(-2 0 3 7/2 10))
(probar "B: caracteres" (ordenada '(#\t #\a #\n #\g #\o)) '(#\a #\g #\n #\o #\t))
(probar "B: cadenas" (ordenada '("pera" "kiwi" "banana" "uva")) '("banana" "kiwi" "pera" "uva"))
(probar "B: talles" (ordenada '(xl s l m s)) '(s s m l xl))
(probar "B: la lista vacía" (ordenada '()) '())
(probar "C: mayor? de talles" (mayor? 'xl 'l) #t)
(probar "C: mayor? de cadenas" (mayor? "ala" "alas") #f)
(probar "C: talles de mayor a menor" (ordenada-al-reves '(m xl s l)) '(xl l m s))
(probar "C: números de mayor a menor" (ordenada-al-reves '(1 5 3)) '(5 3 1))
(probar-error "A: un número con una cadena" (menor? 3 "tres"))
(probar-error "A: algo que no es un talle" (menor? 'xxl 's))
