; fuentes: FRSF-parcial-1C2023-ej3, FRSF-parcial-1C2025-map-condicional-arbol
;;; propuesto
; Los árboles binarios de la sección 4.2, con su barrera: arbol-vacio,
; arbol-vacio?, crea-arbol, crea-hoja, arbol-raiz, arbol-izq, arbol-der.
; A. nodos-que-cumplen: recibe un predicado p y devuelve la función que,
;    aplicada a un árbol, da la lista de los valores de sus nodos que
;    cumplen p, en preorden: la raíz, después los del izquierdo, después
;    los del derecho.
; B. nodos-transformados-si: recibe un predicado p y una función f, y
;    devuelve la función que, aplicada a un árbol, da un árbol con la
;    misma forma, en el que cada valor que cumple p se cambió por el
;    resultado de aplicarle f; los demás quedan como estaban.
; El bloque trae también filtrar, de la sección 5.4, y preorden, de la
; sección 4.2, por si sirven.
; (define a (crea-arbol 8 (crea-arbol 15 (crea-hoja 2) (crea-hoja 9))
;                         (crea-arbol 6 arbol-vacio (crea-hoja 11))))
; ((nodos-que-cumplen odd?) a)                 ; ⇒ (15 9 11)
; ((nodos-que-cumplen even?) a)                ; ⇒ (8 2 6)
; ((nodos-transformados-si odd? -) a)
; ; ⇒ (8 (-15 (2 () ()) (-9 () ())) (6 () (-11 () ())))

(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; preorden, de la sección 4.2.
; firma: (arbol-de a) -> (lista-de a)
(define (preorden a)
  (if (arbol-vacio? a)
      '()
      (cons (arbol-raiz a)
            (append (preorden (arbol-izq a))
                    (preorden (arbol-der a))))))

; firma: (a -> booleano) -> ((arbol-de a) -> (lista-de a))
(define (nodos-que-cumplen p)
  ...)

; firma: (a -> booleano) (a -> a) -> ((arbol-de a) -> (arbol-de a))
(define (nodos-transformados-si p f)
  ...)
;;; solucion
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; La recursión va en una función interna, juntados, que ve a p: el
; molde «árbol» de la sección 4.2 con la pregunta adentro. La raíz va
; adelante si cumple p; después, lo del izquierdo y lo del derecho.
; firma: (a -> booleano) -> ((arbol-de a) -> (lista-de a))
(define (nodos-que-cumplen p)
  (define (juntados a)
    (if (arbol-vacio? a)
        '()
        (let ((de-los-hijos (append (juntados (arbol-izq a))
                                    (juntados (arbol-der a)))))
          (if (p (arbol-raiz a))
              (cons (arbol-raiz a) de-los-hijos)
              de-los-hijos))))
  juntados)

; Cada nodo se rehace con crea-arbol: el valor nuevo, si cumple p, y los
; dos hijos transformados. El vacío queda vacío.
; firma: (a -> booleano) (a -> a) -> ((arbol-de a) -> (arbol-de a))
(define (nodos-transformados-si p f)
  (define (transformado a)
    (if (arbol-vacio? a)
        arbol-vacio
        (crea-arbol (if (p (arbol-raiz a)) (f (arbol-raiz a)) (arbol-raiz a))
                    (transformado (arbol-izq a))
                    (transformado (arbol-der a)))))
  transformado)
;;; alternativa con-preorden
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (arbol-de a) -> (lista-de a)
(define (preorden a)
  (if (arbol-vacio? a)
      '()
      (cons (arbol-raiz a)
            (append (preorden (arbol-izq a))
                    (preorden (arbol-der a))))))

; Dos pasos encadenados: el preorden da todos los valores, en el orden
; pedido, y filtrar se queda con los que cumplen p.
; firma: (a -> booleano) -> ((arbol-de a) -> (lista-de a))
(define (nodos-que-cumplen p)
  (lambda (a)
    (filtrar p (preorden a))))

; La función devuelta se llama a sí misma pidiéndole a la fábrica otra
; igual: (nodos-transformados-si p f) es la misma función en cada nodo.
; firma: (a -> booleano) (a -> a) -> ((arbol-de a) -> (arbol-de a))
(define (nodos-transformados-si p f)
  (lambda (a)
    (if (arbol-vacio? a)
        arbol-vacio
        (crea-arbol (if (p (arbol-raiz a)) (f (arbol-raiz a)) (arbol-raiz a))
                    ((nodos-transformados-si p f) (arbol-izq a))
                    ((nodos-transformados-si p f) (arbol-der a))))))
;;; pruebas
(define a
  (crea-arbol 8
              (crea-arbol 15 (crea-hoja 2) (crea-hoja 9))
              (crea-arbol 6 arbol-vacio (crea-hoja 11))))

(define b
  (crea-arbol 30
              (crea-arbol 7 (crea-hoja 44) arbol-vacio)
              (crea-arbol 12 (crea-hoja 5) (crea-hoja 81))))

(probar "A: devuelve un procedimiento" (procedure? (nodos-que-cumplen odd?)) #t)
(probar "A: los impares" ((nodos-que-cumplen odd?) a) '(15 9 11))
(probar "A: los pares, en preorden" ((nodos-que-cumplen even?) a) '(8 2 6))
(probar "A: con una lambda" ((nodos-que-cumplen (lambda (x) (< x 10))) a) '(8 2 9 6))
(probar "A: ninguno cumple" ((nodos-que-cumplen (lambda (x) (> x 100))) b) '())
(probar "A: todos cumplen, es el preorden"
        ((nodos-que-cumplen (lambda (x) #t)) b)
        '(30 7 44 12 5 81))
(probar "A: el árbol vacío" ((nodos-que-cumplen odd?) arbol-vacio) '())
(probar "A: una hoja" ((nodos-que-cumplen negative?) (crea-hoja -3)) '(-3))
(probar "A: valores que no son números"
        ((nodos-que-cumplen symbol?) (crea-arbol 'raiz (crea-hoja 4) (crea-hoja 'hoja)))
        '(raiz hoja))
(probar "A: dos funciones a la vez"
        (let ((pares (nodos-que-cumplen even?)) (grandes (nodos-que-cumplen (lambda (x) (> x 20)))))
          (list (pares b) (grandes b)))
        '((30 44 12) (30 44 81)))
(probar-error "A: el predicado no sirve para los valores"
              ((nodos-que-cumplen odd?) (crea-hoja 'x)))

(probar "B: devuelve un procedimiento" (procedure? (nodos-transformados-si odd? -)) #t)
(probar "B: los impares cambian de signo"
        ((nodos-transformados-si odd? -) a)
        (crea-arbol 8
                    (crea-arbol -15 (crea-hoja 2) (crea-hoja -9))
                    (crea-arbol 6 arbol-vacio (crea-hoja -11))))
(probar "B: los pares, a la mitad"
        ((nodos-transformados-si even? (lambda (x) (/ x 2))) b)
        (crea-arbol 15
                    (crea-arbol 7 (crea-hoja 22) arbol-vacio)
                    (crea-arbol 6 (crea-hoja 5) (crea-hoja 81))))
(probar "B: ninguno cumple, el mismo árbol"
        ((nodos-transformados-si negative? (lambda (x) 0)) a)
        a)
(probar "B: todos cumplen"
        ((nodos-transformados-si (lambda (x) #t) (lambda (x) (* x x))) (crea-arbol 2 (crea-hoja 3) arbol-vacio))
        (crea-arbol 4 (crea-hoja 9) arbol-vacio))
(probar "B: el árbol vacío" ((nodos-transformados-si odd? -) arbol-vacio) arbol-vacio)
(probar "B: los que pasan de 10 se vuelven 10"
        ((nodos-transformados-si (lambda (x) (> x 10)) (lambda (x) 10)) b)
        (crea-arbol 10
                    (crea-arbol 7 (crea-hoja 10) arbol-vacio)
                    (crea-arbol 10 (crea-hoja 5) (crea-hoja 10))))
(probar "B: dos funciones a la vez"
        (let ((dobles (nodos-transformados-si odd? (lambda (x) (* 2 x))))
              (ceros (nodos-transformados-si even? (lambda (x) 0))))
          (list (dobles (crea-hoja 3)) (ceros (crea-hoja 4))))
        (list (crea-hoja 6) (crea-hoja 0)))
(probar "A y B: después de transformar, ya no hay impares"
        ((nodos-que-cumplen odd?) ((nodos-transformados-si odd? (lambda (x) (+ x 1))) b))
        '())
