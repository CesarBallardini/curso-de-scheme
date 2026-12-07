; fuentes: CA-10.31
;;; propuesto
; Una secuencia de cifras es una lista de números del 0 al 9.
; firma: a -> booleano
(define (cifra-par? x)
  (and (memv x '(0 2 4 6 8)) #t))

; firma: a -> booleano
(define (cifra-impar? x)
  (and (memv x '(1 3 5 7 9)) #t))

; ultimo y sin-ultimo, de la sección 3.2, para listas no vacías.
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; capicua-alternada?: ¿es l una secuencia de una o más cifras que
; alternan par e impar y se lee igual en los dos sentidos? Escribir una
; función por cada categoría de la gramática.
; (capicua-alternada? '(4 7 0 7 4))   ; ⇒ #t
; (capicua-alternada? '(1 3 1))       ; ⇒ #f
; firma: (lista-de a) -> booleano
(define (capicua-alternada? l)
  ...)
;;; solucion
; firma: a -> booleano
(define (cifra-par? x)
  (and (memv x '(0 2 4 6 8)) #t))

; firma: a -> booleano
(define (cifra-impar? x)
  (and (memv x '(1 3 5 7 9)) #t))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; Lo que queda entre la primera cifra y la última, para listas de dos
; elementos o más.
; firma: (lista-de a) -> (lista-de a)
(define (sin-extremos l)
  (sin-ultimo (cdr l)))

; empieza-par = cifra-par | d empieza-impar d, con d la misma cifra par
; a los dos lados.
; firma: (lista-de a) -> booleano
(define (empieza-par? l)
  (and (pair? l)
       (cifra-par? (car l))
       (or (null? (cdr l))
           (and (eqv? (car l) (ultimo l))
                (empieza-impar? (sin-extremos l))))))

; empieza-impar = cifra-impar | d empieza-par d, con d la misma cifra
; impar a los dos lados.
; firma: (lista-de a) -> booleano
(define (empieza-impar? l)
  (and (pair? l)
       (cifra-impar? (car l))
       (or (null? (cdr l))
           (and (eqv? (car l) (ultimo l))
                (empieza-par? (sin-extremos l))))))

; capicua-alternada = empieza-par | empieza-impar
; firma: (lista-de a) -> booleano
(define (capicua-alternada? l)
  (or (empieza-par? l)
      (empieza-impar? l)))
;;; alternativa dos-condiciones
; firma: a -> booleano
(define (cifra-par? x)
  (and (memv x '(0 2 4 6 8)) #t))

; firma: a -> booleano
(define (cifra-impar? x)
  (and (memv x '(1 3 5 7 9)) #t))

; firma: a -> booleano
(define (cifra? x)
  (or (cifra-par? x) (cifra-impar? x)))

; ¿Es b una cifra de la otra paridad que la cifra a?
; firma: a a -> booleano
(define (paridad-cambiada? a b)
  (if (cifra-par? a)
      (cifra-impar? b)
      (cifra-par? b)))

; Todas son cifras, y cada una cambia de paridad respecto de la anterior.
; firma: (lista-de a) -> booleano
(define (alternada? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) (cifra? (car l)))
        (else (and (cifra? (car l))
                   (paridad-cambiada? (car l) (cadr l))
                   (alternada? (cdr l))))))

; La capicúa del ejercicio 3-3-02, con reverse.
; firma: (lista-de a) -> booleano
(define (capicua? l)
  (equal? l (reverse l)))

; firma: (lista-de a) -> booleano
(define (capicua-alternada? l)
  (and (pair? l)
       (alternada? l)
       (capicua? l)))
;;; pruebas
(probar "una cifra par" (capicua-alternada? '(0)) #t)
(probar "una cifra impar" (capicua-alternada? '(5)) #t)
(probar "la secuencia vacía no cuenta" (capicua-alternada? '()) #f)
(probar "tres cifras, impar afuera" (capicua-alternada? '(1 2 1)) #t)
(probar "tres cifras, par afuera" (capicua-alternada? '(2 1 2)) #t)
(probar "cinco cifras" (capicua-alternada? '(4 7 0 7 4)) #t)
(probar "cinco cifras, impar afuera" (capicua-alternada? '(9 8 7 8 9)) #t)
(probar "siete cifras" (capicua-alternada? '(2 5 8 3 8 5 2)) #t)
(probar "siete cifras con repetidas" (capicua-alternada? '(1 2 1 4 1 2 1)) #t)
(probar "capicúa que no alterna" (capicua-alternada? '(1 3 1)) #f)
(probar "dos cifras iguales" (capicua-alternada? '(6 6)) #f)
(probar "capicúa de largo par" (capicua-alternada? '(1 2 2 1)) #f)
(probar "alterna pero no es capicúa" (capicua-alternada? '(1 2 3 4 5)) #f)
(probar "alterna, de largo par" (capicua-alternada? '(1 2 1 2)) #f)
(probar "los extremos tienen la misma paridad pero no son iguales" (capicua-alternada? '(3 4 5)) #f)
(probar "un número que no es una cifra" (capicua-alternada? '(1 10 1)) #f)
(probar "un símbolo en el medio" (capicua-alternada? '(1 a 1)) #f)
(probar "un símbolo en un extremo" (capicua-alternada? '(1 2 a)) #f)
(probar "un número solo que no es una cifra" (capicua-alternada? '(12)) #f)
