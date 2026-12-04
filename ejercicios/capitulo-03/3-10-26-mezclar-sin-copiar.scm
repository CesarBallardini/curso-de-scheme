; fuentes: TSPL-12.2.1, TSPL-12.2.2, COMP210-S03-HW7-1, C211-24-Lec22
;;; propuesto
; cons-de-mezcla: cuántos cons hace (mezcla a b).
; cons-de-ordenada-por-mezcla: cuántos cons hace (ordenada-por-mezcla l):
; los de repartidas, los de ordenar cada mitad y los de mezclarlas.
; primeros-ordenados: los primeros n elementos de l, ordenados, con n
; entre 1 y el largo de l. No copia las mitades: la primera son los
; primeros (quotient n 2) de la misma l, y la segunda, los que siguen,
; desde (list-tail l (quotient n 2)).
; ordenada-por-mezcla-sin-copiar: l ordenada con primeros-ordenados,
; calculando el largo una sola vez.
; cons-de-primeros-ordenados: cuántos cons hace (primeros-ordenados l n).
; (primeros-ordenados '(5 2 8 1 9 3 7) 4) ; ⇒ (1 2 5 8)
; (ordenada-por-mezcla-sin-copiar '(5 2 8 1 9 3 7)) ; ⇒ (1 2 3 5 7 8 9)
; (cons-de-ordenada-por-mezcla '(5 2 8 1 9 3 7)) ; ⇒ 42
; (cons-de-primeros-ordenados '(5 2 8 1 9 3 7) 7) ; ⇒ 21

; Ya están escritas: mezcla, repartidas y ordenada-por-mezcla, de la
; sección 3.6; cons-de-repartidas e intervalo.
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


; cons-de-repartidas: un cons por elemento, entre las dos listas, y los
; dos pares de la lista de dos elementos que arma list.
; firma: (lista-de a) -> natural
(define (cons-de-repartidas l)
  (+ (length l) 2))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (lista-de numero) (lista-de numero) -> natural
(define (cons-de-mezcla a b)
  ...)

; firma: (lista-de numero) -> natural
(define (cons-de-ordenada-por-mezcla l)
  ...)

; firma: (lista-de numero) natural -> (lista-de numero)
(define (primeros-ordenados l n)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla-sin-copiar l)
  ...)

; firma: (lista-de numero) natural -> natural
(define (cons-de-primeros-ordenados l n)
  ...)
;;; solucion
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


; cons-de-repartidas: un cons por elemento, entre las dos listas, y los
; dos pares de la lista de dos elementos que arma list.
; firma: (lista-de a) -> natural
(define (cons-de-repartidas l)
  (+ (length l) 2))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Un cons por cada elemento que se elige comparando; cuando una lista se
; acaba, la otra queda compartida al final, sin copiarse.
; firma: (lista-de numero) (lista-de numero) -> natural
(define (cons-de-mezcla a b)
  (cond ((null? a) 0)
        ((null? b) 0)
        ((<= (car a) (car b)) (+ 1 (cons-de-mezcla (cdr a) b)))
        (else (+ 1 (cons-de-mezcla a (cdr b))))))

; Con cero o un elemento, ordenada-por-mezcla devuelve l: ningún cons.
; Si no, los de repartir, los de ordenar cada mitad y los de mezclar las
; mitades ya ordenadas, que se piden a ordenada-por-mezcla.
; firma: (lista-de numero) -> natural
(define (cons-de-ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      0
      (let ((mitades (repartidas l)))
        (+ (cons-de-repartidas l)
           (cons-de-ordenada-por-mezcla (car mitades))
           (cons-de-ordenada-por-mezcla (car (cdr mitades)))
           (cons-de-mezcla (ordenada-por-mezcla (car mitades))
                           (ordenada-por-mezcla (car (cdr mitades))))))))

; Con n = 1, l puede seguir después del primero: hay que armar la lista
; de un elemento. Si no, las dos mitades son tramos de la misma l.
; firma: (lista-de numero) natural -> (lista-de numero)
(define (primeros-ordenados l n)
  (if (= n 1)
      (list (car l))
      (let ((mitad (quotient n 2)))
        (mezcla (primeros-ordenados l mitad)
                (primeros-ordenados (list-tail l mitad) (- n mitad))))))

; El largo, una sola vez, aquí; primeros-ordenados solo lo parte.
; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla-sin-copiar l)
  (if (null? l)
      '()
      (primeros-ordenados l (length l))))

; El caso n = 1 arma un par; el otro, los de cada mitad y los de mezclar.
; firma: (lista-de numero) natural -> natural
(define (cons-de-primeros-ordenados l n)
  (if (= n 1)
      1
      (let ((mitad (quotient n 2)))
        (+ (cons-de-primeros-ordenados l mitad)
           (cons-de-primeros-ordenados (list-tail l mitad) (- n mitad))
           (cons-de-mezcla (primeros-ordenados l mitad)
                           (primeros-ordenados (list-tail l mitad)
                                               (- n mitad)))))))
;;; pruebas
; comparaciones-de-mezcla, del texto, para comparar.
(define (comparaciones-de-mezcla a b)
  (cond ((null? a) 0)
        ((null? b) 0)
        ((<= (car a) (car b)) (+ 1 (comparaciones-de-mezcla (cdr a) b)))
        (else (+ 1 (comparaciones-de-mezcla a (cdr b))))))
(define siete '(5 2 8 1 9 3 7))
(probar "cons-de-mezcla: una lista se acaba enseguida"
        (cons-de-mezcla '(1 2) '(5 6 7))
        2)
(probar "cons-de-mezcla: intercaladas"
        (cons-de-mezcla '(1 3 5) '(2 4 6))
        5)
(probar "cons-de-mezcla: con la vacía" (cons-de-mezcla '() '(4 5)) 0)
(probar "cons-de-mezcla: tantos como comparaciones"
        (map (lambda (par) (= (cons-de-mezcla (car par) (cdr par))
                              (comparaciones-de-mezcla (car par) (cdr par))))
             '(((1 4 9) . (2 3)) ((7) . (1 2 3)) ((2 2) . (2 2))))
        '(#t #t #t))
(probar "cons-de-ordenada-por-mezcla: siete números"
        (cons-de-ordenada-por-mezcla siete)
        42)
(probar "cons-de-ordenada-por-mezcla: cero o un elemento"
        (list (cons-de-ordenada-por-mezcla '()) (cons-de-ordenada-por-mezcla '(4)))
        '(0 0))
(probar "cons-de-ordenada-por-mezcla: 2, 4, ..., 64 ordenados"
        (map (lambda (n) (cons-de-ordenada-por-mezcla (intervalo 1 n))) '(2 4 8 16 32 64))
        '(5 19 55 143 351 831))
(probar "primeros-ordenados: los cuatro primeros"
        (primeros-ordenados siete 4)
        '(1 2 5 8))
(probar "primeros-ordenados: uno" (primeros-ordenados siete 1) '(5))
(probar "primeros-ordenados: todos" (primeros-ordenados siete 7) '(1 2 3 5 7 8 9))
(probar "ordenada-por-mezcla-sin-copiar: siete números"
        (ordenada-por-mezcla-sin-copiar siete)
        '(1 2 3 5 7 8 9))
(probar "ordenada-por-mezcla-sin-copiar: la vacía" (ordenada-por-mezcla-sin-copiar '()) '())
(probar "ordenada-por-mezcla-sin-copiar: con repetidos"
        (ordenada-por-mezcla-sin-copiar '(4 1 4 0 4))
        '(0 1 4 4 4))
(probar "ordenada-por-mezcla-sin-copiar: como ordenada-por-mezcla"
        (equal? (ordenada-por-mezcla-sin-copiar (reverse (intervalo 1 50)))
                (ordenada-por-mezcla (reverse (intervalo 1 50))))
        #t)
(probar "ordenada-por-mezcla-sin-copiar: no cambia l"
        (let ((l (list 3 1 2)))
          (let ((ordenada (ordenada-por-mezcla-sin-copiar l)))
            (list ordenada l)))
        '((1 2 3) (3 1 2)))
(probar "cons-de-primeros-ordenados: siete números"
        (cons-de-primeros-ordenados siete 7)
        21)
(probar "cons-de-primeros-ordenados: uno por elemento, más la mitad por nivel"
        (map (lambda (n) (cons-de-primeros-ordenados (intervalo 1 n) n)) '(1 2 4 8 16 32 64))
        '(1 3 8 20 48 112 256))
(probar "cons-de-primeros-ordenados: n + (n/2) log2 n, ordenados"
        (map (lambda (n) (cons-de-primeros-ordenados (intervalo 1 n) n)) '(16 32 64))
        (map (lambda (k) (let ((n (expt 2 k))) (+ n (* (quotient n 2) k)))) '(4 5 6)))
;;; contexto
(define cartas '(7 3 9 4 1 8))
(define tres '(5 6 7))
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

;;; predecir
; Qué se copia y qué se comparte.
(repartidas cartas) ; ⇒ ((7 9 1) (3 4 8))
; Dos listas nuevas, con seis pares entre las dos, más los dos de list: cons-de-repartidas da 8.
(list-tail cartas 2) ; ⇒ (9 4 1 8)
; list-tail solo hace cdr: no arma ningún par.
(eq? (list-tail cartas 2) (cdr (cdr cartas))) ; ⇒ #t
; Es la misma cola de cartas, no una copia: tomar una mitad «sin copiar» es esto.
(list (car (list-tail cartas 2))) ; ⇒ (9)
; Si primeros-ordenados recibe esa cola con n = 1, representa solo el 9, pero la lista sigue con 4, 1 y 8: devolverla tal cual metería tres elementos de más. Por eso arma la lista de un elemento.
(list-tail cartas 5) ; ⇒ (8)
; La última carta: su cola ya es una lista de un elemento.
(null? (cdr (list-tail cartas 5))) ; ⇒ #t
; Solo en este caso se podría devolver la cola sin armar nada: de los seis casos base, uno. Es todo lo que ahorra la mejora que propone TSPL.
(eq? (cdr (cdr (mezcla '(1 2) tres))) tres) ; ⇒ #t
; Cuando una lista se acaba, mezcla devuelve la otra tal cual: queda compartida, y no se cuenta ningún cons por ella.
