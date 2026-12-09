; fuentes: CS017-F17-HW7-3, CS017-F07-Lab05
;;; propuesto
; subconjuntos, del ejercicio 5-2-18, y filtrar, de la sección 5.4, ya
; están escritas. El orden de los subconjuntos en cada resultado no
; importa; cada subconjunto conserva el orden de l.
; A. subconjuntos-que-suman: los subconjuntos de l cuyos elementos suman
;    objetivo, generando todos y filtrando.
; B. subconjuntos-de-cardinal: los subconjuntos de l con k elementos.
; C. subconjuntos-de-cardinal-que-suman: los de k elementos que suman
;    objetivo.
; D. subconjuntos-de-positivos-que-suman: el mismo valor que A cuando
;    todos los números de l son positivos, pero sin generar los
;    subconjuntos que ya se pasaron del objetivo.
; (subconjuntos-que-suman 10 '(2 8 3 5)) ; ⇒ ((2 3 5) (2 8)), en cualquier orden
; (subconjuntos-de-cardinal 2 '(a b c)) ; ⇒ ((b c) (a c) (a b)), en cualquier orden

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejercicio 5-2-18: primero los que no llevan al primero.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map (lambda (s) (cons (car l) s)) resto)))))

; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-que-suman objetivo l)
  ...)

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos-de-cardinal k l)
  ...)

; firma: natural numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-cardinal-que-suman k objetivo l)
  ...)

; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-positivos-que-suman objetivo l)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map (lambda (s) (cons (car l) s)) resto)))))

; Generar todos y quedarse con los que suman el objetivo.
; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-que-suman objetivo l)
  (filtrar (lambda (s) (= (apply + s) objetivo))
           (subconjuntos l)))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos-de-cardinal k l)
  (filtrar (lambda (s) (= (length s) k))
           (subconjuntos l)))

; Las dos pruebas en una sola.
; firma: natural numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-cardinal-que-suman k objetivo l)
  (filtrar (lambda (s) (and (= (length s) k) (= (apply + s) objetivo)))
           (subconjuntos l)))

; Podar: con números positivos, un subconjunto que ya se pasó del
; objetivo no vuelve a bajar, así que no se extiende. Cada llamada sabe
; cuánto falta. Si no falta nada, la única manera es no agregar nada más;
; si falta un número negativo (se pasó) o no quedan números, ninguna. Si
; no, los que no llevan al primero y los que lo llevan, con el primero
; delante de los que juntan lo que falta sin él.
; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-positivos-que-suman objetivo l)
  (cond ((= objetivo 0) (list '()))
        ((or (< objetivo 0) (null? l)) '())
        (else
         (append (subconjuntos-de-positivos-que-suman objetivo (cdr l))
                 (map (lambda (s) (cons (car l) s))
                      (subconjuntos-de-positivos-que-suman (- objetivo (car l))
                                                           (cdr l)))))))
;;; alternativa con-combinaciones
; Los de k elementos ya tienen nombre: son las combinaciones de k
; elementos, del ejemplo 5-2-combinaciones, que no generan los otros
; tamaños.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map (lambda (s) (cons (car l) s)) resto)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (lista-de numero) -> numero
(define (suma s)
  (apply + s))

; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-que-suman objetivo l)
  (filtrar (lambda (s) (= (suma s) objetivo))
           (subconjuntos l)))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos-de-cardinal k l)
  (combinaciones k l))

; firma: natural numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-cardinal-que-suman k objetivo l)
  (filtrar (lambda (s) (= (suma s) objetivo))
           (combinaciones k l)))

; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-positivos-que-suman objetivo l)
  (cond ((= objetivo 0) (list '()))
        ((or (< objetivo 0) (null? l)) '())
        (else
         (append (subconjuntos-de-positivos-que-suman objetivo (cdr l))
                 (antepuesto-a-cada-una
                  (car l)
                  (subconjuntos-de-positivos-que-suman (- objetivo (car l))
                                                       (cdr l)))))))
;;; alternativa podar-tambien-el-cardinal
; La poda también sirve para el cardinal: cada llamada sabe cuántos
; elementos faltan y cuánto falta sumar, y deja de extender un
; subconjunto que ya tiene k elementos. Esta versión de C no pide
; números positivos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map (lambda (s) (cons (car l) s)) resto)))))

; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-que-suman objetivo l)
  (filtrar (lambda (s) (= (apply + s) objetivo))
           (subconjuntos l)))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos-de-cardinal k l)
  (filtrar (lambda (s) (= (length s) k))
           (subconjuntos l)))

; Faltan k elementos que sumen objetivo.
; firma: natural numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-cardinal-que-suman k objetivo l)
  (cond ((= k 0) (if (= objetivo 0) (list '()) '()))
        ((null? l) '())
        (else
         (append (subconjuntos-de-cardinal-que-suman k objetivo (cdr l))
                 (map (lambda (s) (cons (car l) s))
                      (subconjuntos-de-cardinal-que-suman (- k 1)
                                                          (- objetivo (car l))
                                                          (cdr l)))))))

; firma: numero (lista-de numero) -> (lista-de (lista-de numero))
(define (subconjuntos-de-positivos-que-suman objetivo l)
  (cond ((= objetivo 0) (list '()))
        ((or (< objetivo 0) (null? l)) '())
        (else
         (append (subconjuntos-de-positivos-que-suman objetivo (cdr l))
                 (map (lambda (s) (cons (car l) s))
                      (subconjuntos-de-positivos-que-suman (- objetivo (car l))
                                                           (cdr l)))))))
;;; pruebas
(probar "A: los que suman 10, en cualquier orden"
        (let ((r (subconjuntos-que-suman 10 '(2 8 3 5))))
          (list (length r)
                (apply + (map (lambda (s) (if (member s r) 1 0))
                              '((2 8) (2 3 5))))))
        '(2 2))
(probar "A: ninguno suma 100" (subconjuntos-que-suman 100 '(2 8 3 5)) '())
(probar "A: el vacío suma 0" (subconjuntos-que-suman 0 '(4 6)) '(()))
(probar "A: con un cero y un negativo, en cualquier orden"
        (let ((r (subconjuntos-que-suman 3 '(3 -2 5 0))))
          (list (length r)
                (apply + (map (lambda (s) (if (member s r) 1 0))
                              '((3) (3 0) (-2 5) (-2 5 0))))))
        '(4 4))
(probar "A: diez números, cada uno suma el objetivo"
        (let ((r (subconjuntos-que-suman 15 '(1 2 3 4 5 6 7 8 9 10))))
          (list (length r)
                (filtrar (lambda (s) (not (= (apply + s) 15))) r)))
        '(20 ()))
(probar "B: los de dos, en cualquier orden"
        (let ((r (subconjuntos-de-cardinal 2 '(a b c))))
          (list (length r)
                (apply + (map (lambda (s) (if (member s r) 1 0))
                              '((a b) (a c) (b c))))))
        '(3 3))
(probar "B: de cero elementos, solo el vacío" (subconjuntos-de-cardinal 0 '(a b c)) '(()))
(probar "B: más que los que hay, ninguno" (subconjuntos-de-cardinal 4 '(a b c)) '())
(probar "B: de cuatro entre diez son 210"
        (length (subconjuntos-de-cardinal 4 '(1 2 3 4 5 6 7 8 9 10)))
        210)
(probar "C: de dos que suman 10, en cualquier orden"
        (let ((r (subconjuntos-de-cardinal-que-suman 2 10 '(2 8 3 5 7))))
          (list (length r)
                (apply + (map (lambda (s) (if (member s r) 1 0))
                              '((2 8) (3 7))))))
        '(2 2))
(probar "C: de tres que suman 10, en cualquier orden"
        (let ((r (subconjuntos-de-cardinal-que-suman 3 10 '(2 8 3 5 7))))
          (list (length r)
                (apply + (map (lambda (s) (if (member s r) 1 0))
                              '((2 3 5))))))
        '(1 1))
(probar "C: de cuatro que suman 20 entre diez"
        (let ((r (subconjuntos-de-cardinal-que-suman 4 20 '(1 2 3 4 5 6 7 8 9 10))))
          (list (length r)
                (filtrar (lambda (s) (not (and (= (length s) 4) (= (apply + s) 20)))) r)))
        '(16 ()))
(probar "D: los mismos que A, en cualquier orden"
        (let ((r (subconjuntos-de-positivos-que-suman 10 '(2 8 3 5))))
          (list (length r)
                (apply + (map (lambda (s) (if (member s r) 1 0))
                              '((2 8) (2 3 5))))))
        '(2 2))
(probar "D: ninguno" (subconjuntos-de-positivos-que-suman 1 '(2 8 3 5)) '())
(probar "D: diez números, cuántos y cada uno suma 15"
        (let ((r (subconjuntos-de-positivos-que-suman 15 '(1 2 3 4 5 6 7 8 9 10))))
          (list (length r)
                (filtrar (lambda (s) (not (= (apply + s) 15))) r)))
        '(20 ()))
(probar "D: doce números, cuántos suman 30"
        (length (subconjuntos-de-positivos-que-suman 30 '(1 2 3 4 5 6 7 8 9 10 11 12)))
        100)
