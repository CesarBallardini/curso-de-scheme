; fuentes: ML-3.90, ML-3.91, ML-3.92, ML-3.99, ML-3.100
;;; propuesto
; Cuatro cuentas de cons, gemelas de su función:
; cons-de-intervalo-al-final: los de (intervalo-al-final m n).
; cons-de-rotada-de-a-uno: los de (rotada-de-a-uno l k).
; cons-de-primeros-de-cola: los de (primeros-de-cola n l).
; cons-de-concatenada-iterativa: los de (concatenada-iterativa l1 l2).
; Y una de espacio:
; pares-descartados-de-reversa: cuántos de los pares que arma (reversa l)
; no quedan en el resultado.
; (cons-de-intervalo-al-final 1 4) ; ⇒ 10
; (cons-de-rotada-de-a-uno '(a b c d e) 2) ; ⇒ 10
; (cons-de-primeros-de-cola 4 '(a b c d e f)) ; ⇒ 10
; (cons-de-concatenada-iterativa '(a b c) '(d e)) ; ⇒ 6
; (pares-descartados-de-reversa '(a b c d)) ; ⇒ 6

; Ya están escritas, con sus cuentas cuando el texto las tiene:
; concatenada, con-ultimo, reversa e invertida, de la sección 3.10;
; intervalo-al-final (3-6-35), rotada-de-a-uno (3-7-29),
; primeros-de-cola (3-7-32) y concatenada-iterativa.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada l1 l2)
  (if (null? l1)
      0
      (+ 1 (cons-de-concatenada (cdr l1) l2))))

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) a -> natural
(define (cons-de-con-ultimo l x)
  (if (null? l)
      1
      (+ 1 (cons-de-con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-invertida-sobre l acumulada)
  (if (null? l)
      0
      (+ 1 (cons-de-invertida-sobre (cdr l) (cons (car l) acumulada)))))

; firma: (lista-de a) -> natural
(define (cons-de-invertida l)
  (cons-de-invertida-sobre l '()))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; intervalo-al-final (3-6-35): el intervalo de m a n - 1, con n al final.
; firma: entero entero -> (lista-de entero)
(define (intervalo-al-final m n)
  (if (> m n)
      '()
      (concatenada (intervalo-al-final m (- n 1)) (list n))))

; rotada-de-a-uno (3-7-29): k veces, el primero pasa al final.
; firma: (lista-de a) natural -> (lista-de a)
(define (rotada-de-a-uno l k)
  (if (or (= k 0) (null? l))
      l
      (rotada-de-a-uno (con-ultimo (cdr l) (car l)) (- k 1))))

; primeros-de-cola (3-7-32): los primeros n de l, cada uno al final de
; los ya tomados.
; firma: natural (lista-de a) (lista-de a) -> (lista-de a)
(define (primeros-sobre n l tomados)
  (if (or (= n 0) (null? l))
      tomados
      (primeros-sobre (- n 1) (cdr l) (con-ultimo tomados (car l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros-de-cola n l)
  (primeros-sobre n l '()))

; concatenada-iterativa: l1 dada vuelta, y después cada elemento pasa
; adelante de l2. Las dos llamadas recursivas están en cola.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada-iterativa l1 l2)
  (invertida-sobre (invertida l1) l2))

; firma: entero entero -> natural
(define (cons-de-intervalo-al-final m n)
  ...)

; firma: (lista-de a) natural -> natural
(define (cons-de-rotada-de-a-uno l k)
  ...)

; firma: natural (lista-de a) -> natural
(define (cons-de-primeros-de-cola n l)
  ...)

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada-iterativa l1 l2)
  ...)

; firma: (lista-de a) -> natural
(define (pares-descartados-de-reversa l)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada l1 l2)
  (if (null? l1)
      0
      (+ 1 (cons-de-concatenada (cdr l1) l2))))

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) a -> natural
(define (cons-de-con-ultimo l x)
  (if (null? l)
      1
      (+ 1 (cons-de-con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-invertida-sobre l acumulada)
  (if (null? l)
      0
      (+ 1 (cons-de-invertida-sobre (cdr l) (cons (car l) acumulada)))))

; firma: (lista-de a) -> natural
(define (cons-de-invertida l)
  (cons-de-invertida-sobre l '()))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; intervalo-al-final (3-6-35): el intervalo de m a n - 1, con n al final.
; firma: entero entero -> (lista-de entero)
(define (intervalo-al-final m n)
  (if (> m n)
      '()
      (concatenada (intervalo-al-final m (- n 1)) (list n))))

; rotada-de-a-uno (3-7-29): k veces, el primero pasa al final.
; firma: (lista-de a) natural -> (lista-de a)
(define (rotada-de-a-uno l k)
  (if (or (= k 0) (null? l))
      l
      (rotada-de-a-uno (con-ultimo (cdr l) (car l)) (- k 1))))

; primeros-de-cola (3-7-32): los primeros n de l, cada uno al final de
; los ya tomados.
; firma: natural (lista-de a) (lista-de a) -> (lista-de a)
(define (primeros-sobre n l tomados)
  (if (or (= n 0) (null? l))
      tomados
      (primeros-sobre (- n 1) (cdr l) (con-ultimo tomados (car l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros-de-cola n l)
  (primeros-sobre n l '()))

; concatenada-iterativa: l1 dada vuelta, y después cada elemento pasa
; adelante de l2. Las dos llamadas recursivas están en cola.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada-iterativa l1 l2)
  (invertida-sobre (invertida l1) l2))

; Los de armar el intervalo hasta n - 1, más los de concatenarle (list n):
; concatenada copia su primera lista, de n - m elementos (se le pasa otra
; del mismo largo), y list arma un par.
; firma: entero entero -> natural
(define (cons-de-intervalo-al-final m n)
  (if (> m n)
      0
      (+ (cons-de-intervalo-al-final m (- n 1))
         (cons-de-concatenada (intervalo m (- n 1)) (list n))
         1)))

; Cada paso copia el resto con con-ultimo y agrega el primero. La lista
; rotada tiene el mismo largo que l, y la cuenta solo depende del largo:
; se sigue con l.
; firma: (lista-de a) natural -> natural
(define (cons-de-rotada-de-a-uno l k)
  (if (or (= k 0) (null? l))
      0
      (+ (cons-de-con-ultimo (cdr l) (car l))
         (cons-de-rotada-de-a-uno l (- k 1)))))

; Cada paso copia los tomados con con-ultimo. Se sigue con una lista del
; largo que arma con-ultimo, uno más que tomados.
; firma: natural (lista-de a) (lista-de a) -> natural
(define (cons-de-primeros-sobre n l tomados)
  (if (or (= n 0) (null? l))
      0
      (+ (cons-de-con-ultimo tomados (car l))
         (cons-de-primeros-sobre (- n 1) (cdr l) (cons (car l) tomados)))))

; firma: natural (lista-de a) -> natural
(define (cons-de-primeros-de-cola n l)
  (cons-de-primeros-sobre n l '()))

; Los de dar vuelta l1, y los de pasar cada elemento de la vuelta
; adelante de l2.
; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada-iterativa l1 l2)
  (+ (cons-de-invertida l1)
     (cons-de-invertida-sobre (invertida l1) l2)))

; Los pares descartados: con-ultimo copia la reversa del resto, que tiene
; el largo del resto, y esa copia vieja ya no queda en el resultado.
; firma: (lista-de a) -> natural
(define (pares-descartados-de-reversa l)
  (if (null? l)
      0
      (+ (pares-descartados-de-reversa (cdr l))
         (length (cdr l)))))
;;; alternativa con-formulas
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada l1 l2)
  (if (null? l1)
      0
      (+ 1 (cons-de-concatenada (cdr l1) l2))))

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) a -> natural
(define (cons-de-con-ultimo l x)
  (if (null? l)
      1
      (+ 1 (cons-de-con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-invertida-sobre l acumulada)
  (if (null? l)
      0
      (+ 1 (cons-de-invertida-sobre (cdr l) (cons (car l) acumulada)))))

; firma: (lista-de a) -> natural
(define (cons-de-invertida l)
  (cons-de-invertida-sobre l '()))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; intervalo-al-final (3-6-35): el intervalo de m a n - 1, con n al final.
; firma: entero entero -> (lista-de entero)
(define (intervalo-al-final m n)
  (if (> m n)
      '()
      (concatenada (intervalo-al-final m (- n 1)) (list n))))

; rotada-de-a-uno (3-7-29): k veces, el primero pasa al final.
; firma: (lista-de a) natural -> (lista-de a)
(define (rotada-de-a-uno l k)
  (if (or (= k 0) (null? l))
      l
      (rotada-de-a-uno (con-ultimo (cdr l) (car l)) (- k 1))))

; primeros-de-cola (3-7-32): los primeros n de l, cada uno al final de
; los ya tomados.
; firma: natural (lista-de a) (lista-de a) -> (lista-de a)
(define (primeros-sobre n l tomados)
  (if (or (= n 0) (null? l))
      tomados
      (primeros-sobre (- n 1) (cdr l) (con-ultimo tomados (car l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros-de-cola n l)
  (primeros-sobre n l '()))

; concatenada-iterativa: l1 dada vuelta, y después cada elemento pasa
; adelante de l2. Las dos llamadas recursivas están en cola.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada-iterativa l1 l2)
  (invertida-sobre (invertida l1) l2))

; Las mismas cuentas, sumadas sin recorrer las listas: cada una es una
; fórmula del largo.
; firma: entero entero -> natural
(define (cons-de-intervalo-al-final m n)
  (if (> m n)
      0
      (let ((largo (+ (- n m) 1)))
        (quotient (* largo (+ largo 1)) 2))))

; firma: (lista-de a) natural -> natural
(define (cons-de-rotada-de-a-uno l k)
  (if (null? l)
      0
      (* k (length l))))

; firma: natural (lista-de a) -> natural
(define (cons-de-primeros-de-cola n l)
  (let ((tomados (min n (length l))))
    (quotient (* tomados (+ tomados 1)) 2)))

; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada-iterativa l1 l2)
  (* 2 (length l1)))

; firma: (lista-de a) -> natural
(define (pares-descartados-de-reversa l)
  (let ((n (length l)))
    (quotient (* n (- n 1)) 2)))
;;; pruebas
(define (triangular n)
  (quotient (* n (+ n 1)) 2))
(probar "cons-de-intervalo-al-final: de 1 a 4" (cons-de-intervalo-al-final 1 4) 10)
(probar "cons-de-intervalo-al-final: vacío" (cons-de-intervalo-al-final 5 4) 0)
(probar "cons-de-intervalo-al-final: el triangular del largo"
        (map (lambda (n) (cons-de-intervalo-al-final 1 n)) '(1 2 10 100))
        (map triangular '(1 2 10 100)))
(probar "cons-de-intervalo-al-final: no depende de dónde empieza"
        (cons-de-intervalo-al-final 51 60)
        55)
(probar "cons-de-rotada-de-a-uno: k pasos de n cons"
        (list (cons-de-rotada-de-a-uno '(a b c d e) 2)
              (cons-de-rotada-de-a-uno (intervalo 1 100) 100))
        '(10 10000))
(probar "cons-de-rotada-de-a-uno: k en 0 o lista vacía"
        (list (cons-de-rotada-de-a-uno '(a b c) 0) (cons-de-rotada-de-a-uno '() 7))
        '(0 0))
(probar "cons-de-primeros-de-cola: n(n + 1)/2"
        (map (lambda (n) (cons-de-primeros-de-cola n (intervalo 1 200))) '(0 1 4 10 100))
        (map triangular '(0 1 4 10 100)))
(probar "cons-de-primeros-de-cola: si l es más corta, se toman todos"
        (cons-de-primeros-de-cola 10 '(a b c))
        6)
(probar "concatenada-iterativa: da lo mismo que concatenada"
        (concatenada-iterativa '(a b c) '(d e))
        '(a b c d e))
(probar "cons-de-concatenada-iterativa: el doble que concatenada"
        (map (lambda (n) (list (cons-de-concatenada (intervalo 1 n) '(x y))
                               (cons-de-concatenada-iterativa (intervalo 1 n) '(x y))))
             '(0 3 50))
        '((0 0) (3 6) (50 100)))
(probar "pares-descartados-de-reversa: n(n - 1)/2"
        (map (lambda (n) (pares-descartados-de-reversa (intervalo 1 n))) '(0 1 4 10 100))
        '(0 0 6 45 4950))
(probar "pares-descartados-de-reversa: los cons menos los del resultado"
        (let ((l (intervalo 1 30)))
          (= (pares-descartados-de-reversa l) (- (triangular 30) 30)))
        #t)
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Los cons de (intervalo-al-final 1 n), según n" ; ⇒ cuadrático
; 1 + 2 + ... + n = n(n + 1)/2: cada paso concatena todo lo armado hasta ahí.
"Los cons de (rotada-de-a-uno l n), con n el largo de l" ; ⇒ cuadrático
; n pasos, y cada uno copia la lista entera: n · n.
"Los cons de (primeros-de-cola n l), según n" ; ⇒ cuadrático
; Cada con-ultimo copia los ya tomados: n(n + 1)/2, aunque el proceso sea iterativo.
"Los cons de (concatenada-iterativa l1 l2), según el largo n de l1" ; ⇒ lineal
; 2n: n para dar vuelta l1 y n para pasarla adelante de l2. El doble que concatenada, pero también lineal.
"Las operaciones pendientes de (concatenada l1 l2), en su momento de más, según el largo n de l1" ; ⇒ lineal
; Al llegar al final de l1 hay n cons esperando: uno por elemento.
"Las operaciones pendientes de (concatenada-iterativa l1 l2)" ; ⇒ constante
; Las dos llamadas recursivas están en cola: nunca queda nada esperando.
"Los pares que (concatenada-iterativa l1 l2) arma y no quedan en el resultado, según el largo n de l1" ; ⇒ lineal
; La vuelta de l1, n pares que solo sirven para recorrerla al revés.
"Las operaciones pendientes de (reversa l), en su momento de más, según el largo n de l" ; ⇒ lineal
; Al llegar a la vacía hay n con-ultimo esperando. Después, cada con-ultimo deja sus propios cons pendientes, pero las reversas que esperan son menos: el total no pasa de n.
"Los pares que (reversa l) arma y no quedan en el resultado, según el largo n de l" ; ⇒ cuadrático
; n(n - 1)/2: cada con-ultimo descarta la copia anterior.
"Las operaciones pendientes de (invertida l)" ; ⇒ constante
; invertida-sobre llama en cola, y cada par que arma queda en el resultado.
