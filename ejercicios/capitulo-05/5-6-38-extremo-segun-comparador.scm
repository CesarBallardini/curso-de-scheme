; fuentes: DP-6.1-2
;;; propuesto
; El ejercicio 5-2-12 escribió extremo-segun con recursión. Ahora sin
; ella: plegar-izquierda y reduccion-izquierda (del ejercicio 5-6-02) ya
; están escritas. Ninguna de las funciones pedidas se llama a sí misma.
; A. extremo-segun: el elemento de una lista no vacía que es mejor que
;    todos según mejor? (un orden estricto: mejor? de dos iguales da
;    #f); en un empate, el primero.
; B. extremos-segun: el par (mejor . peor) de una lista no vacía, con un
;    solo plegado; en un empate, el primero, para los dos.
; C. Con A: cerro-de-mayor-altura, el nombre del cerro más alto de una lista de
;    pares (nombre . altura), y palabra-de-menor-largo, la cadena más corta
;    de una lista no vacía de cadenas.
; (extremo-segun < '(3 1 2))                     ; ⇒ 1
; (extremos-segun > '(4 9 1 7))                  ; ⇒ (9 . 1)
; (cerro-de-mayor-altura '((domuyo . 4702) (tronador . 3478)))   ; ⇒ domuyo
; (palabra-de-menor-largo '("pera" "uva" "kiwi"))     ; ⇒ "uva"

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  ...)

; firma: (a a -> booleano) (lista-no-vacia-de a) -> (par-de a a)
(define (extremos-segun mejor? l)
  ...)

; firma: (lista-no-vacia-de (par-de simbolo numero)) -> simbolo
(define (cerro-de-mayor-altura cerros)
  ...)

; firma: (lista-no-vacia-de cadena) -> cadena
(define (palabra-de-menor-largo palabras)
  ...)
;;; solucion
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; De dos, el mejor; el que ya estaba gana los empates, porque el nuevo
; tiene que ser estrictamente mejor para reemplazarlo.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  ((reduccion-izquierda (lambda (actual x) (if (mejor? x actual) x actual))) l))

; Lo acumulado es el par (mejor . peor) de los ya vistos; el primero
; es los dos a la vez.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> (par-de a a)
(define (extremos-segun mejor? l)
  (plegar-izquierda (lambda (par x)
                      (cons (if (mejor? x (car par)) x (car par))
                            (if (mejor? (cdr par) x) x (cdr par))))
                    (cons (car l) (car l))
                    (cdr l)))

; firma: (lista-no-vacia-de (par-de simbolo numero)) -> simbolo
(define (cerro-de-mayor-altura cerros)
  (car (extremo-segun (lambda (a b) (> (cdr a) (cdr b))) cerros)))

; firma: (lista-no-vacia-de cadena) -> cadena
(define (palabra-de-menor-largo palabras)
  (extremo-segun (lambda (a b) (< (string-length a) (string-length b))) palabras))
;;; alternativa con-plegar-izquierda
; reduccion-izquierda es plegar-izquierda con el primero como valor de
; partida: se puede escribir así, directamente.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  (plegar-izquierda (lambda (actual x) (if (mejor? x actual) x actual))
                    (car l)
                    (cdr l)))

; Los dos extremos, cada uno con extremo-segun: el peor es el mejor
; según el comparador dado vuelta. Dos recorridos en lugar de uno.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> (par-de a a)
(define (extremos-segun mejor? l)
  (cons (extremo-segun mejor? l)
        (extremo-segun (lambda (a b) (mejor? b a)) l)))

; firma: (lista-no-vacia-de (par-de simbolo numero)) -> simbolo
(define (cerro-de-mayor-altura cerros)
  (car (extremo-segun (lambda (a b) (> (cdr a) (cdr b))) cerros)))

; firma: (lista-no-vacia-de cadena) -> cadena
(define (palabra-de-menor-largo palabras)
  (extremo-segun (lambda (a b) (< (string-length a) (string-length b))) palabras))
;;; alternativa ordenando
; Sin plegado: el primero de la lista ordenada con mejor?. sort es
; estable, y los empatados conservan su orden: el primero de ellos
; queda adelante. Cuesta más que un recorrido, porque ordena todo.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  (car (sort l mejor?)))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> (par-de a a)
(define (extremos-segun mejor? l)
  (cons (car (sort l mejor?))
        (car (sort l (lambda (a b) (mejor? b a))))))

; firma: (lista-no-vacia-de (par-de simbolo numero)) -> simbolo
(define (cerro-de-mayor-altura cerros)
  (car (extremo-segun (lambda (a b) (> (cdr a) (cdr b))) cerros)))

; firma: (lista-no-vacia-de cadena) -> cadena
(define (palabra-de-menor-largo palabras)
  (extremo-segun (lambda (a b) (< (string-length a) (string-length b))) palabras))
;;; alternativa con-recursion
; La del ejercicio 5-2-12: el extremo del resto compite con el primero.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  (if (null? (cdr l))
      (car l)
      (let ((r (extremo-segun mejor? (cdr l))))
        (if (mejor? r (car l))
            r
            (car l)))))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> (par-de a a)
(define (extremos-segun mejor? l)
  (if (null? (cdr l))
      (cons (car l) (car l))
      (let ((r (extremos-segun mejor? (cdr l))))
        (cons (if (mejor? (car r) (car l)) (car r) (car l))
              (if (mejor? (car l) (cdr r)) (cdr r) (car l))))))

; firma: (lista-no-vacia-de (par-de simbolo numero)) -> simbolo
(define (cerro-de-mayor-altura cerros)
  (car (extremo-segun (lambda (a b) (> (cdr a) (cdr b))) cerros)))

; firma: (lista-no-vacia-de cadena) -> cadena
(define (palabra-de-menor-largo palabras)
  (extremo-segun (lambda (a b) (< (string-length a) (string-length b))) palabras))
;;; pruebas
(probar "A: el menor" (extremo-segun < '(3 1 2)) 1)
(probar "A: el mayor" (extremo-segun > '(3 1 2)) 3)
(probar "A: cadenas" (extremo-segun string<? '("pera" "banana" "uva")) "banana")
(probar "A: un solo elemento" (extremo-segun > '(42)) 42)
(probar "A: en un empate, el primero"
        (extremo-segun (lambda (a b) (< (car a) (car b))) '((2 x) (1 y) (1 z)))
        '(1 y))
(probar "A: el primero es el mejor" (extremo-segun > '(9 4 9)) 9)
(probar-error "A: la lista vacía no tiene extremo" (extremo-segun < '()))

(probar "B: mayor y menor" (extremos-segun > '(4 9 1 7)) '(9 . 1))
(probar "B: menor y mayor" (extremos-segun < '(4 9 1 7)) '(1 . 9))
(probar "B: un solo elemento" (extremos-segun < '(5)) '(5 . 5))
(probar "B: empates en los dos extremos"
        (extremos-segun (lambda (a b) (< (car a) (car b))) '((2 a) (1 b) (3 c) (1 d) (3 e)))
        '((1 b) 3 c))
(probar "B: según el largo"
        (extremos-segun (lambda (a b) (> (length a) (length b))) '((x) (x y z) () (y)))
        '((x y z)))

(probar "C: el cerro más alto"
        (cerro-de-mayor-altura '((domuyo . 4702) (tronador . 3478) (aconcagua . 6961) (pissis . 6795)))
        'aconcagua)
(probar "C: un solo cerro" (cerro-de-mayor-altura '((uritorco . 1949))) 'uritorco)
(probar "C: el primero es el más alto" (cerro-de-mayor-altura '((domuyo . 4702) (tronador . 3478))) 'domuyo)
(probar "C: la palabra más corta" (palabra-de-menor-largo '("pera" "uva" "kiwi")) "uva")
(probar "C: empate en la más corta" (palabra-de-menor-largo '("sol" "mar" "a" "y")) "a")
(probar "C: una sola palabra" (palabra-de-menor-largo '("tilo")) "tilo")
