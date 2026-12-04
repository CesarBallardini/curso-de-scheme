; fuentes: ML-4.65
;;; propuesto
; Se cuentan los cons que arman la lista de pares del resultado. Los
; dos cons de cada par (x y), que arma list, son los mismos en las dos
; versiones, y no se cuentan.
; producto-cartesiano (3-6-20) concatena los pares de cada elemento con
; los del resto; producto-de-conjuntos (3-8-23) los pone directamente
; delante, con pares-delante. Las dos ya están escritas, y también
; cons-de-concatenada, del texto.
; cons-de-producto-cartesiano: cuántos cons hace (producto-cartesiano l1 l2).
; cons-de-producto-de-conjuntos: cuántos cons hace (producto-de-conjuntos a b).
; (cons-de-producto-cartesiano '(1 2 3) '(a b)) ; ⇒ 12
; (cons-de-producto-de-conjuntos '(1 2 3) '(a b)) ; ⇒ 6

; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (if (null? l)
      '()
      (cons (list x (car l))
            (distribuido-a-izquierda x (cdr l)))))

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

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  (if (null? l1)
      '()
      (concatenada (distribuido-a-izquierda (car l1) l2)
                   (producto-cartesiano (cdr l1) l2))))

; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  (if (null? b)
      resto
      (cons (list x (car b)) (pares-delante x (cdr b) resto))))

; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  (if (null? a)
      '()
      (pares-delante (car a) b (producto-de-conjuntos (cdr a) b))))

; firma: (lista-de a) (lista-de b) -> natural
(define (cons-de-producto-cartesiano l1 l2)
  ...)

; firma: (conjunto-de a) (conjunto-de b) -> natural
(define (cons-de-producto-de-conjuntos a b)
  ...)
;;; solucion
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (if (null? l)
      '()
      (cons (list x (car l))
            (distribuido-a-izquierda x (cdr l)))))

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

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  (if (null? l1)
      '()
      (concatenada (distribuido-a-izquierda (car l1) l2)
                   (producto-cartesiano (cdr l1) l2))))

; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  (if (null? b)
      resto
      (cons (list x (car b)) (pares-delante x (cdr b) resto))))

; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  (if (null? a)
      '()
      (pares-delante (car a) b (producto-de-conjuntos (cdr a) b))))

; Un cons de la lista por cada elemento de l; el (list x (car l)) es el
; par, que no se cuenta.
; firma: a (lista-de b) -> natural
(define (cons-de-distribuido-a-izquierda x l)
  (if (null? l)
      0
      (+ 1 (cons-de-distribuido-a-izquierda x (cdr l)))))

; Las del primero: distribuirlo sobre l2 y copiar esos pares al
; concatenar. La cuenta de concatenada solo depende de su primera lista:
; la segunda, el producto del resto, no se calcula.
; firma: (lista-de a) (lista-de b) -> natural
(define (cons-de-producto-cartesiano l1 l2)
  (if (null? l1)
      0
      (+ (cons-de-distribuido-a-izquierda (car l1) l2)
         (cons-de-concatenada (distribuido-a-izquierda (car l1) l2) '())
         (cons-de-producto-cartesiano (cdr l1) l2))))

; Un cons por cada elemento de b; resto no se recorre.
; firma: a (conjunto-de b) (lista-de (lista a b)) -> natural
(define (cons-de-pares-delante x b resto)
  (if (null? b)
      0
      (+ 1 (cons-de-pares-delante x (cdr b) resto))))

; firma: (conjunto-de a) (conjunto-de b) -> natural
(define (cons-de-producto-de-conjuntos a b)
  (if (null? a)
      0
      (+ (cons-de-pares-delante (car a) b '())
         (cons-de-producto-de-conjuntos (cdr a) b))))
;;; alternativa forma-cerrada
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (if (null? l)
      '()
      (cons (list x (car l))
            (distribuido-a-izquierda x (cdr l)))))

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

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (producto-cartesiano l1 l2)
  (if (null? l1)
      '()
      (concatenada (distribuido-a-izquierda (car l1) l2)
                   (producto-cartesiano (cdr l1) l2))))

; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  (if (null? b)
      resto
      (cons (list x (car b)) (pares-delante x (cdr b) resto))))

; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  (if (null? a)
      '()
      (pares-delante (car a) b (producto-de-conjuntos (cdr a) b))))

; Las recurrencias, resueltas: P(n) = P(n - 1) + 2m y Q(n) = Q(n - 1) + m,
; con P(0) = Q(0) = 0, dan 2nm y nm.
; firma: (lista-de a) (lista-de b) -> natural
(define (cons-de-producto-cartesiano l1 l2)
  (* 2 (length l1) (length l2)))

; firma: (conjunto-de a) (conjunto-de b) -> natural
(define (cons-de-producto-de-conjuntos a b)
  (* (length a) (length b)))
;;; pruebas
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(probar "del ejemplo, concatenando" (cons-de-producto-cartesiano '(1 2 3) '(a b)) 12)
(probar "del ejemplo, con pares-delante" (cons-de-producto-de-conjuntos '(1 2 3) '(a b)) 6)
(probar "concatenando: 2nm"
        (map (lambda (n) (cons-de-producto-cartesiano (intervalo 1 n) (intervalo 1 (+ n 3))))
             '(0 1 2 5 12))
        (map (lambda (n) (* 2 n (+ n 3))) '(0 1 2 5 12)))
(probar "con pares-delante: nm"
        (map (lambda (n) (cons-de-producto-de-conjuntos (intervalo 1 n) (intervalo 1 (+ n 3))))
             '(0 1 2 5 12))
        (map (lambda (n) (* n (+ n 3))) '(0 1 2 5 12)))
(probar "con el segundo vacío no hay pares"
        (list (cons-de-producto-cartesiano '(a b c) '())
              (cons-de-producto-de-conjuntos '(a b c) '()))
        '(0 0))
(probar "concatenando, el doble que con pares-delante"
        (cons-de-producto-cartesiano '(entrada principal postre) '(agua vino jugo gaseosa))
        (* 2 (cons-de-producto-de-conjuntos '(entrada principal postre)
                                            '(agua vino jugo gaseosa))))
(probar "con pares-delante, un cons por par del resultado"
        (cons-de-producto-de-conjuntos (intervalo 1 7) (intervalo 1 9))
        (length (producto-de-conjuntos (intervalo 1 7) (intervalo 1 9))))
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Los cons de producto-cartesiano (3-6-20), con dos conjuntos de n elementos." ; ⇒ cuadrático
; 2n · n = 2n²: la mitad arma los pares de cada elemento y la otra mitad los copia al concatenar.
"Los cons de producto-de-conjuntos (3-8-23), con dos conjuntos de n elementos." ; ⇒ cuadrático
; n · n: la mitad que la otra, del mismo orden.
"Los cons de producto-de-conjuntos, con un conjunto a de n elementos y b fijo, de tres." ; ⇒ lineal
; 3n: el producto crece como el conjunto que crece.
"La cantidad de pares del producto de dos conjuntos de n elementos." ; ⇒ cuadrático
; Son n² pares, y ninguna versión puede armarlos con menos de un cons cada uno.
