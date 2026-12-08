; fuentes: MK-R-extra
;;; propuesto
; Cinco funciones de biblioteca, todas con recursión explícita, sin map,
; append ni plegados.
; A. mapeo-2: f de dos argumentos aplicada a los elementos de la misma
;    posición de l1 y l2, hasta que la más corta se acaba.
; B. filtrar: los elementos de l que cumplen p, en su orden.
; C. maximo-segun: el elemento de una lista no vacía con el mayor valor
;    de f; si hay empate, el primero.
; D. aplanada-un-nivel: la concatenación de las listas de una lista, en
;    orden, con concatenada.
; E. intercalada: los elementos de l con s entre cada uno y el
;    siguiente.
; (mapeo-2 + '(1 2 3) '(10 20))                ; ⇒ (11 22)
; (filtrar odd? '(4 7 1 8))                    ; ⇒ (7 1)
; (maximo-segun abs '(3 -8 5))                 ; ⇒ -8
; (aplanada-un-nivel '((a) () (b c)))          ; ⇒ (a b c)
; (intercalada 0 '(1 2 3))                     ; ⇒ (1 0 2 0 3)

; Del ejemplo 3-3-concatenada.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (mapeo-2 f l1 l2)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  ...)

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  ...)

; firma: a (lista-de a) -> (lista-de a)
(define (intercalada s l)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; A. Si alguna es vacía, no hay más pares de la misma posición.
; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (mapeo-2 f l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (f (car l1) (car l2))
            (mapeo-2 f (cdr l1) (cdr l2)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; C. Como argumento-minimo de 5-2-08, con >= en lugar de <=: el primero
; gana los empates.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (maximo-segun f (cdr l))))
        (if (>= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  (if (null? ll)
      '()
      (concatenada (car ll) (aplanada-un-nivel (cdr ll)))))

; E. El último elemento no lleva separador después.
; firma: a (lista-de a) -> (lista-de a)
(define (intercalada s l)
  (cond ((null? l) '())
        ((null? (cdr l)) l)
        (else (cons (car l) (cons s (intercalada s (cdr l)))))))
;;; alternativa con-acumulador
; Con recursión de cola: mapeo-2 y filtrar juntan el resultado al revés
; y lo dan vuelta al final; maximo-segun lleva el mejor y su valor, y
; aplica f una sola vez por elemento.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (mapeo-2 f l1 l2)
  (let recorrido ((a l1) (b l2) (hechos '()))
    (if (or (null? a) (null? b))
        (reverse hechos)
        (recorrido (cdr a) (cdr b) (cons (f (car a) (car b)) hechos)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (let recorrido ((resto l) (elegidos '()))
    (cond ((null? resto) (reverse elegidos))
          ((p (car resto)) (recorrido (cdr resto) (cons (car resto) elegidos)))
          (else (recorrido (cdr resto) elegidos)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  (let recorrido ((resto (cdr l)) (mejor (car l)) (valor (f (car l))))
    (cond ((null? resto) mejor)
          ((> (f (car resto)) valor)
           (recorrido (cdr resto) (car resto) (f (car resto))))
          (else (recorrido (cdr resto) mejor valor)))))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  (let recorrido ((resto (reverse ll)) (hecho '()))
    (if (null? resto)
        hecho
        (recorrido (cdr resto) (concatenada (car resto) hecho)))))

; firma: a (lista-de a) -> (lista-de a)
(define (intercalada s l)
  (if (null? l)
      '()
      (let recorrido ((resto (cdr l)) (hecho (list (car l))))
        (if (null? resto)
            (reverse hecho)
            (recorrido (cdr resto) (cons (car resto) (cons s hecho)))))))
;;; alternativa con-plegados
; Las mismas funciones con los plegados de la sección 5.6: el caso de la
; vacía es el valor de partida, y la cuenta con el primero es f.
; mapeo-2 queda recursiva: recorre dos listas a la vez.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (plegar-derecha cons l2 l1))

; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (mapeo-2 f l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (f (car l1) (car l2))
            (mapeo-2 f (cdr l1) (cdr l2)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (plegar-derecha (lambda (x elegidos)
                    (if (p x) (cons x elegidos) elegidos))
                  '()
                  l))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  (plegar-izquierda (lambda (mejor x) (if (> (f x) (f mejor)) x mejor))
                    (car l)
                    (cdr l)))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  (plegar-derecha concatenada '() ll))

; firma: a (lista-de a) -> (lista-de a)
(define (intercalada s l)
  (plegar-derecha (lambda (x resto)
                    (if (null? resto)
                        (list x)
                        (cons x (cons s resto))))
                  '()
                  l))
;;; pruebas
(probar "A: del mismo largo" (mapeo-2 + '(1 2 3) '(10 20 30)) '(11 22 33))
(probar "A: la segunda más corta" (mapeo-2 + '(1 2 3) '(10 20)) '(11 22))
(probar "A: la primera más corta" (mapeo-2 - '(9) '(1 2 3)) '(8))
(probar "A: una vacía" (mapeo-2 * '() '(1 2)) '())
(probar "A: cadenas"
        (mapeo-2 string-append '("buen" "mal") '("os días" "a racha"))
        '("buenos días" "mala racha"))
(probar "A: pares" (mapeo-2 cons '(a b) '(1 2)) '((a . 1) (b . 2)))
(probar "A: una lambda"
        (mapeo-2 (lambda (x y) (if (> x y) x y)) '(3 9 2) '(5 1 2))
        '(5 9 2))
(probar "B: los impares" (filtrar odd? '(4 7 1 8)) '(7 1))
(probar "B: una sección" (filtrar (lambda (x) (>= x 3)) '(5 1 3 2 4)) '(5 3 4))
(probar "B: ninguno" (filtrar symbol? '(1 "a" #t)) '())
(probar "B: la vacía" (filtrar even? '()) '())
(probar "C: el de mayor valor absoluto" (maximo-segun abs '(3 -8 5)) -8)
(probar "C: el negado da el menor" (maximo-segun - '(4 2 9)) 2)
(probar "C: el más largo"
        (maximo-segun string-length '("sol" "paradigma" "mar"))
        "paradigma")
(probar "C: el primero gana los empates" (maximo-segun abs '(3 -5 5 2)) -5)
(probar "C: todos empatan" (maximo-segun (lambda (x) 0) '(a b c)) 'a)
(probar "C: uno solo" (maximo-segun car '((1 sol))) '(1 sol))
(probar "C: el registro de más puntos"
        (maximo-segun cadr '((ana 7) (luis 9) (eva 9) (teo 4)))
        '(luis 9))
(probar "D: listas y vacías" (aplanada-un-nivel '((a) () (b c))) '(a b c))
(probar "D: un nivel solo" (aplanada-un-nivel '((1 (2)) ((3)))) '(1 (2) (3)))
(probar "D: la vacía" (aplanada-un-nivel '()) '())
(probar "D: todas vacías" (aplanada-un-nivel '(() ())) '())
(probar "E: números" (intercalada 0 '(1 2 3)) '(1 0 2 0 3))
(probar "E: uno solo" (intercalada 'y '(pan)) '(pan))
(probar "E: la vacía" (intercalada 0 '()) '())
(probar "E: en una cadena"
        (list->string (intercalada #\- (string->list "UTN")))
        "U-T-N")
(probar "E: listas como separador" (intercalada '() '(a b)) '(a () b))
(probar-error "C: la vacía no tiene máximo" (maximo-segun abs '()))
