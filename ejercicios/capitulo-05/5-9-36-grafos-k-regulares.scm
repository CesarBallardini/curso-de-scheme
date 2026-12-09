; fuentes: L99-P94
;;; propuesto
; Un grafo es k-regular si todos sus nodos tienen grado k: cada nodo
; está en exactamente k aristas. Los grafos son simples (sin aristas de
; un nodo a sí mismo, ni dos aristas entre los mismos nodos) y se
; escriben como en el ejercicio 5-9-12: (nodos aristas). Los nodos de
; un grafo de n nodos son (primeros n nodos-disponibles).
;
; A. aristas-del-completo: todas las aristas posibles entre los nodos
;    de ns, una por cada par, en el orden de ns.
;    (aristas-del-completo '(a b c)) ; ⇒ ((a b) (a c) (b c))
;    grado-en-aristas: en cuántas aristas de as está el nodo v.
; B. grafos-regulares: todos los grafos k-regulares de n nodos, como
;    (nodos aristas). La suma de los grados es el doble de la cantidad
;    de aristas, así que tienen n·k/2 aristas: generar las combinaciones
;    de n·k/2 aristas del completo y filtrar. Si n·k es impar, no hay
;    ninguno. Su orden no importa.
; C. sin-isomorfos: de una lista de grafos, uno de cada clase de grafos
;    isomorfos: el primero de cada clase, en el orden de la lista. Cada
;    grafo se compara con los ya guardados, con isomorfos? de 5-9-12.
; D. regulares-distintos: los grafos k-regulares de n nodos, sin
;    repetir isomorfos.

; Del ★ 5-9-01: permutaciones, con mapeo-aplanado (sección 5.2) y
; sin-primero (sección 3.2).
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; Del ejemplo 5-2-combinaciones.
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

; Del ejercicio 3-2-08: los primeros n elementos de l.
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; De la sección 5.4: filtrar, todos? y alguno?.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Del ejercicio 5-9-12: aristas iguales como pares sin orden, y la
; búsqueda de una correspondencia entre los nodos de dos grafos.
; firma: (lista-de nodo) (lista-de nodo) -> booleano
(define (misma-arista? a b)
  (or (equal? a b)
      (equal? a (list (cadr b) (car b)))))

; firma: (lista-de (lista-de nodo)) (lista-de (lista-de nodo)) -> booleano
(define (mismas-aristas? as bs)
  (and (= (length as) (length bs))
       (todos? (lambda (a) (alguno? (lambda (b) (misma-arista? a b)) bs))
               as)))

; firma: (tabla-de nodo nodo) (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (renombradas f as)
  (map (lambda (a) (list (cdr (assq (car a) f)) (cdr (assq (cadr a) f))))
       as))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (o-falso (tabla-de nodo nodo))
(define (isomorfismo g1 g2)
  (if (= (length (car g1)) (length (car g2)))
      (let probada ((ps (permutaciones (car g2))))
        (cond ((null? ps) #f)
              ((mismas-aristas? (renombradas (map cons (car g1) (car ps)) (cadr g1))
                                (cadr g2))
               (map cons (car g1) (car ps)))
              (else (probada (cdr ps)))))
      #f))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (isomorfos? g1 g2)
  (if (isomorfismo g1 g2) #t #f))

; Los nodos de un grafo de n nodos son los n primeros de esta lista.
(define nodos-disponibles '(a b c d e f g h))

; A.
; firma: (lista-de nodo) -> (lista-de (lista-de nodo))
(define (aristas-del-completo ns)
  ...)

; firma: nodo (lista-de (lista-de nodo)) -> natural
(define (grado-en-aristas v as)
  ...)

; B.
; firma: natural natural -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (grafos-regulares n k)
  ...)

; C.
; firma: (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo)))) -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (sin-isomorfos grafos)
  ...)

; D.
; firma: natural natural -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (regulares-distintos n k)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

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

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (lista-de nodo) (lista-de nodo) -> booleano
(define (misma-arista? a b)
  (or (equal? a b)
      (equal? a (list (cadr b) (car b)))))

; firma: (lista-de (lista-de nodo)) (lista-de (lista-de nodo)) -> booleano
(define (mismas-aristas? as bs)
  (and (= (length as) (length bs))
       (todos? (lambda (a) (alguno? (lambda (b) (misma-arista? a b)) bs))
               as)))

; firma: (tabla-de nodo nodo) (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (renombradas f as)
  (map (lambda (a) (list (cdr (assq (car a) f)) (cdr (assq (cadr a) f))))
       as))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (o-falso (tabla-de nodo nodo))
(define (isomorfismo g1 g2)
  (if (= (length (car g1)) (length (car g2)))
      (let probada ((ps (permutaciones (car g2))))
        (cond ((null? ps) #f)
              ((mismas-aristas? (renombradas (map cons (car g1) (car ps)) (cadr g1))
                                (cadr g2))
               (map cons (car g1) (car ps)))
              (else (probada (cdr ps)))))
      #f))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (isomorfos? g1 g2)
  (if (isomorfismo g1 g2) #t #f))

(define nodos-disponibles '(a b c d e f g h))

; Una arista por cada par de nodos distintos: las combinaciones de 2.
; firma: (lista-de nodo) -> (lista-de (lista-de nodo))
(define (aristas-del-completo ns)
  (combinaciones 2 ns))

; firma: nodo (lista-de (lista-de nodo)) -> natural
(define (grado-en-aristas v as)
  (length (filtrar (lambda (a) (or (eq? (car a) v) (eq? (cadr a) v))) as)))

; Generar: las combinaciones de n·k/2 aristas. Probar: el grado de cada
; nodo. Cada lista de aristas que pasa se arma como grafo.
; firma: natural natural -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (grafos-regulares n k)
  (let ((ns (primeros n nodos-disponibles)))
    (if (odd? (* n k))
        '()
        (map (lambda (as) (list ns as))
             (filtrar (lambda (as)
                        (todos? (lambda (v) (= (grado-en-aristas v as) k)) ns))
                      (combinaciones (quotient (* n k) 2)
                                     (aristas-del-completo ns)))))))

; Los guardados van al revés, el último adelante; al final se dan vuelta
; para que queden en el orden de la lista.
; firma: (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo)))) -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (sin-isomorfos grafos)
  (let guardados ((resto grafos) (vistos '()))
    (cond ((null? resto) (reverse vistos))
          ((alguno? (lambda (h) (isomorfos? (car resto) h)) vistos)
           (guardados (cdr resto) vistos))
          (else (guardados (cdr resto) (cons (car resto) vistos))))))

; firma: natural natural -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (regulares-distintos n k)
  (sin-isomorfos (grafos-regulares n k)))
;;; alternativa podando
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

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

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (lista-de nodo) (lista-de nodo) -> booleano
(define (misma-arista? a b)
  (or (equal? a b)
      (equal? a (list (cadr b) (car b)))))

; firma: (lista-de (lista-de nodo)) (lista-de (lista-de nodo)) -> booleano
(define (mismas-aristas? as bs)
  (and (= (length as) (length bs))
       (todos? (lambda (a) (alguno? (lambda (b) (misma-arista? a b)) bs))
               as)))

; firma: (tabla-de nodo nodo) (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (renombradas f as)
  (map (lambda (a) (list (cdr (assq (car a) f)) (cdr (assq (cadr a) f))))
       as))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> (o-falso (tabla-de nodo nodo))
(define (isomorfismo g1 g2)
  (if (= (length (car g1)) (length (car g2)))
      (let probada ((ps (permutaciones (car g2))))
        (cond ((null? ps) #f)
              ((mismas-aristas? (renombradas (map cons (car g1) (car ps)) (cadr g1))
                                (cadr g2))
               (map cons (car g1) (car ps)))
              (else (probada (cdr ps)))))
      #f))

; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) (lista (lista-de nodo) (lista-de (lista-de nodo))) -> booleano
(define (isomorfos? g1 g2)
  (if (isomorfismo g1 g2) #t #f))

(define nodos-disponibles '(a b c d e f g h))

; Una arista por cada par de nodos distintos: las combinaciones de 2.
; firma: (lista-de nodo) -> (lista-de (lista-de nodo))
(define (aristas-del-completo ns)
  (combinaciones 2 ns))

; firma: nodo (lista-de (lista-de nodo)) -> natural
(define (grado-en-aristas v as)
  (length (filtrar (lambda (a) (or (eq? (car a) v) (eq? (cadr a) v))) as)))

; Podar: las aristas se eligen de a una, en orden, y una arista solo se
; agrega si sus dos extremos tienen todavía grado menor que k. Al juntar
; n·k/2 aristas así, la suma de los grados es n·k y ninguno pasa de k:
; todos son exactamente k, y no hace falta probar nada al final.
; firma: natural (lista-de (lista-de nodo)) (lista-de (lista-de nodo)) natural -> (lista-de (lista-de (lista-de nodo)))
(define (elegidas k candidatas puestas faltan)
  (cond ((= faltan 0) (list (reverse puestas)))
        ((null? candidatas) '())
        (else
         (let ((a (car candidatas)))
           (append (if (and (< (grado-en-aristas (car a) puestas) k)
                            (< (grado-en-aristas (cadr a) puestas) k))
                       (elegidas k (cdr candidatas) (cons a puestas) (- faltan 1))
                       '())
                   (elegidas k (cdr candidatas) puestas faltan))))))

; firma: natural natural -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (grafos-regulares n k)
  (let ((ns (primeros n nodos-disponibles)))
    (if (odd? (* n k))
        '()
        (map (lambda (as) (list ns as))
             (elegidas k (aristas-del-completo ns) '() (quotient (* n k) 2))))))

; Los guardados van al revés, el último adelante; al final se dan vuelta
; para que queden en el orden de la lista.
; firma: (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo)))) -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (sin-isomorfos grafos)
  (let guardados ((resto grafos) (vistos '()))
    (cond ((null? resto) (reverse vistos))
          ((alguno? (lambda (h) (isomorfos? (car resto) h)) vistos)
           (guardados (cdr resto) vistos))
          (else (guardados (cdr resto) (cons (car resto) vistos))))))

; firma: natural natural -> (lista-de (lista (lista-de nodo) (lista-de (lista-de nodo))))
(define (regulares-distintos n k)
  (sin-isomorfos (grafos-regulares n k)))
;;; pruebas
(probar "A. las aristas del completo de tres" (aristas-del-completo '(a b c))
        '((a b) (a c) (b c)))
(probar "A. un nodo solo no tiene aristas" (aristas-del-completo '(a)) '())
(probar "A. el completo de cinco tiene diez"
        (length (aristas-del-completo '(a b c d e))) 10)
(probar "A. el grado de a en un triángulo"
        (grado-en-aristas 'a '((a b) (c a) (b c))) 2)
(probar "A. un nodo que no está en ninguna arista"
        (grado-en-aristas 'd '((a b) (c a) (b c))) 0)
(probar "A. el centro de una estrella"
        (grado-en-aristas 'b '((a b) (b c) (d b) (e b))) 4)
(probar "B. de cuatro nodos y grado 1: las tres parejas"
        (let ((gs (grafos-regulares 4 1)))
          (list (length gs)
                (apply + (map (lambda (as) (if (member (list '(a b c d) as) gs) 1 0))
                              '(((a b) (c d)) ((a c) (b d)) ((a d) (b c)))))))
        '(3 3))
(probar "B. de cuatro nodos y grado 3: el completo"
        (grafos-regulares 4 3) '(((a b c d) ((a b) (a c) (a d) (b c) (b d) (c d)))))
(probar "B. de cinco nodos y grado 3 no hay: 5·3 es impar"
        (grafos-regulares 5 3) '())
(probar "B. de cinco nodos y grado 2: doce ciclos, todos con grado 2"
        (let ((gs (grafos-regulares 5 2)))
          (list (length gs)
                (apply + (map (lambda (g)
                                (apply + (map (lambda (v)
                                                (if (= 2 (apply + (map (lambda (a)
                                                                         (if (or (eq? (car a) v)
                                                                                 (eq? (cadr a) v))
                                                                             1
                                                                             0))
                                                                       (cadr g))))
                                                    1
                                                    0))
                                              '(a b c d e))))
                              gs))))
        '(12 60))
(probar "C. dos caminos y un triángulo: dos clases"
        (sin-isomorfos '(((a b c) ((a b) (b c)))
                         ((a b c) ((a c) (c b)))
                         ((a b c) ((a b) (b c) (a c)))
                         ((a b c) ((b a) (a c)))))
        '(((a b c) ((a b) (b c))) ((a b c) ((a b) (b c) (a c)))))
(probar "C. sin grafos" (sin-isomorfos '()) '())
(probar "C. todos distintos"
        (length (sin-isomorfos '(((a b c d) ())
                                 ((a b c d) ((a b)))
                                 ((a b c d) ((a b) (c d)))
                                 ((a b c d) ((a b) (b c))))))
        4)
(probar "D. de cuatro nodos: una clase para cada grado de 1 a 3"
        (map (lambda (k) (length (regulares-distintos 4 k))) '(1 2 3))
        '(1 1 1))
(probar "D. de cinco nodos y grado 2: el ciclo"
        (let ((gs (regulares-distintos 5 2)))
          (list (length gs) (length (cadr (car gs)))))
        '(1 5))
(probar "D. de cinco nodos y grado 3: ninguno" (regulares-distintos 5 3) '())
(probar "D. de seis nodos y grado 1: tres parejas, una sola clase"
        (regulares-distintos 6 1) '(((a b c d e f) ((a b) (c d) (e f)))))
