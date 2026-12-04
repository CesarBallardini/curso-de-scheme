; fuentes: CA-ej-theta, CA-ej-ordenar-cartas, L4-ej2, C211-24-Lec30, CS017-F07-Lab11, PLLC-ej-llamadas-de-cola
; Cuántas comparaciones hacen los ordenamientos de la sección 3.6, con
; listas ordenadas, al revés y mezcladas: la inserción crece como n² en
; el peor caso, y la mezcla, como n log n en todos.

; insertado-en-orden y ordenada-por-insercion, de la sección 3.6.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; comparaciones-de-insertado-en-orden: cada <= es una comparación. Con la
; lista vacía no se compara nada; si x va adelante, una; si no, una más
; las del resto.
; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-insertado-en-orden x l)
  (cond ((null? l) 0)
        ((<= x (car l)) 1)
        (else (+ 1 (comparaciones-de-insertado-en-orden x (cdr l))))))

; Las de ordenar el resto, más las de insertar el primero en el resto ya
; ordenado.
; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-insercion l)
  (if (null? l)
      0
      (+ (comparaciones-de-ordenada-por-insercion (cdr l))
         (comparaciones-de-insertado-en-orden
          (car l) (ordenada-por-insercion (cdr l))))))

; mezcla, repartidas y ordenada-por-mezcla, de la sección 3.6.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (list (en-posiciones-impares l) (en-posiciones-pares l)))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((mitades (repartidas l)))
        (mezcla (ordenada-por-mezcla (car mitades))
                (ordenada-por-mezcla (car (cdr mitades)))))))

; comparaciones-de-mezcla: una por cada elemento que se elige comparando;
; cuando una lista se acaba, el resto de la otra pasa sin comparar.
; firma: (lista-de numero) (lista-de numero) -> natural
(define (comparaciones-de-mezcla a b)
  (cond ((null? a) 0)
        ((null? b) 0)
        ((<= (car a) (car b)) (+ 1 (comparaciones-de-mezcla (cdr a) b)))
        (else (+ 1 (comparaciones-de-mezcla a (cdr b))))))

; Las de ordenar cada mitad, más las de mezclar las dos mitades ya
; ordenadas.
; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      0
      (let ((mitades (repartidas l)))
        (+ (comparaciones-de-ordenada-por-mezcla (car mitades))
           (comparaciones-de-ordenada-por-mezcla (car (cdr mitades)))
           (comparaciones-de-mezcla
            (ordenada-por-mezcla (car mitades))
            (ordenada-por-mezcla (car (cdr mitades))))))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Ocho cartas, en tres órdenes.
(define ordenadas (intervalo 1 8))
(define al-reves (reverse (intervalo 1 8)))
(define mezcladas '(5 2 7 1 8 3 6 4))

(comparaciones-de-ordenada-por-insercion ordenadas) ; ⇒ 7
(comparaciones-de-ordenada-por-insercion al-reves)  ; ⇒ 28
(comparaciones-de-ordenada-por-insercion mezcladas) ; ⇒ 18
(comparaciones-de-ordenada-por-mezcla ordenadas)    ; ⇒ 17
(comparaciones-de-ordenada-por-mezcla al-reves)     ; ⇒ 17
(comparaciones-de-ordenada-por-mezcla mezcladas)    ; ⇒ 14

; La inserción, con la lista al revés: 0 + 1 + ... + (n - 1) = n(n - 1)/2.
(map (lambda (n) (comparaciones-de-ordenada-por-insercion (reverse (intervalo 1 n))))
     '(4 8 16 32 64))                          ; ⇒ (6 28 120 496 2016)
; Ya ordenada: n - 1, una por elemento salvo el último.
(map (lambda (n) (comparaciones-de-ordenada-por-insercion (intervalo 1 n)))
     '(4 8 16 32 64))                          ; ⇒ (3 7 15 31 63)
; La mezcla, con la lista al revés: menos de n log2 n.
(map (lambda (n) (comparaciones-de-ordenada-por-mezcla (reverse (intervalo 1 n))))
     '(4 8 16 32 64))                          ; ⇒ (5 17 49 129 321)
