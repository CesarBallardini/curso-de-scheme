; fuentes: UA-P05-E2, FA02-P1-11, FA02-P1-12, FRSF-recup-2C2022-ej3, HtDP2e-ej-268, HtDP2e-ej-286, CS3-sp92-f-P5c, HtDP2e-ej-254
;;; propuesto
; A. insertado-en-orden-segun y ordenada-por-insercion-segun: las de
;    ejemplo 3-6-insercion, con el orden estricto menor? como primer
;    argumento en lugar de <=. Un elemento empatado con otros va delante
;    de ellos, para que el ordenamiento sea estable.
; B. Una carta española es un par (valor . palo), con el valor de 1 a 12
;    y el palo en la lista palos. carta-menor?: una carta va antes que
;    otra si su palo está antes en palos, o si tienen el mismo palo y su
;    valor es menor. mano-ordenada: la mano ordenada con A.
; C. valor-extremo: el elemento x de una lista no vacía tal que
;    (criterio x y) vale para cualquier otro y; ordenador-generico:
;    recibe criterio y devuelve la función que ordena una lista
;    sacando, una y otra vez, el valor extremo de lo que queda.
; D. ordenador-por: recibe una clave y un orden estricto menor? entre
;    claves, y devuelve la función que ordena una lista por esa clave,
;    con sort. inventario-por-ganancia: los artículos, de la mayor
;    ganancia (precio menos costo) a la menor, con ordenador-por.
; (ordenada-por-insercion-segun > '(3 9 1))     ; ⇒ (9 3 1)
; (mano-ordenada '((5 . copa) (2 . oro)))       ; ⇒ ((2 . oro) (5 . copa))
; (valor-extremo > '(2 3 1 0 9 7))              ; ⇒ 9
; ((ordenador-generico char<=?) '(#\h #\w #\p)) ; ⇒ (#\h #\p #\w)
; ((ordenador-por string-length <) '("pera" "uva")) ; ⇒ ("uva" "pera")

; posicion, del ejemplo 1-8-posicion: el índice, desde 0, de la
; primera aparición de buscado en l, o #f.
; firma: a (lista-de a) -> (o-falso natural)
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; sin-primero, de la sección 3.2: l sin la primera aparición de x.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; Los palos, en el orden en que se ordenan.
(define palos '(oro copa espada basto))

; Un artículo: (articulo nombre costo precio).
; firma: cadena numero numero -> articulo
(define (crea-articulo nombre costo precio)
  (list 'articulo nombre costo precio))

; firma: articulo -> cadena
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> numero
(define (articulo-costo a)
  (caddr a))

; firma: articulo -> numero
(define (articulo-precio a)
  (cadddr a))

; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  ...)

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-insercion-segun menor? l)
  ...)

; firma: carta carta -> booleano
(define (carta-menor? c d)
  ...)

; firma: (lista-de carta) -> (lista-de carta)
(define (mano-ordenada mano)
  ...)

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (valor-extremo criterio l)
  ...)

; firma: (a a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-generico criterio)
  ...)

; firma: (a -> b) (b b -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-por clave menor?)
  ...)

; firma: (lista-de articulo) -> (lista-de articulo)
(define (inventario-por-ganancia inventario)
  ...)
;;; solucion
; firma: a (lista-de a) -> (o-falso natural)
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define palos '(oro copa espada basto))

; firma: cadena numero numero -> articulo
(define (crea-articulo nombre costo precio)
  (list 'articulo nombre costo precio))

; firma: articulo -> cadena
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> numero
(define (articulo-costo a)
  (caddr a))

; firma: articulo -> numero
(define (articulo-precio a)
  (cadddr a))

; A. (<= x (car l)) de la sección 3.6 pasa a ser «(car l) no va antes
; que x»: x va delante del primero que no es menor que x, y por lo tanto
; delante de los empatados con x.
; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((not (menor? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

; El primero se inserta en el resto ya ordenado: queda delante de los
; que empatan con él, que en la lista venían después. Es estable.
; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-insercion-segun menor? l)
  (if (null? l)
      '()
      (insertado-en-orden-segun menor? (car l)
                                (ordenada-por-insercion-segun menor? (cdr l)))))

; B. Primero el palo; si es el mismo, el valor.
; firma: carta carta -> booleano
(define (carta-menor? c d)
  (let ((pc (posicion (cdr c) palos))
        (pd (posicion (cdr d) palos)))
    (or (< pc pd)
        (and (= pc pd) (< (car c) (car d))))))

; firma: (lista-de carta) -> (lista-de carta)
(define (mano-ordenada mano)
  (ordenada-por-insercion-segun carta-menor? mano))

; C. El extremo del resto compite con el primero: si el primero cumple
; el criterio frente a él, gana el primero.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (valor-extremo criterio l)
  (if (null? (cdr l))
      (car l)
      (let ((r (valor-extremo criterio (cdr l))))
        (if (criterio (car l) r)
            (car l)
            r))))

; El ordenamiento por selección: el extremo va primero, y detrás lo
; demás, ordenado igual. La recursión va en una función interna, que ve
; a criterio; la fábrica la devuelve.
; firma: (a a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-generico criterio)
  (define (ordenada l)
    (if (null? l)
        '()
        (let ((e (valor-extremo criterio l)))
          (cons e (ordenada (sin-primero e l))))))
  ordenada)

; D. El comparador de dos elementos compara sus claves.
; firma: (a -> b) (b b -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-por clave menor?)
  (lambda (l)
    (sort l (lambda (x y) (menor? (clave x) (clave y))))))

; La clave es la ganancia, con una lambda; el orden, > para que la
; mayor quede primero.
; firma: (lista-de articulo) -> (lista-de articulo)
(define (inventario-por-ganancia inventario)
  ((ordenador-por (lambda (a) (- (articulo-precio a) (articulo-costo a))) >)
   inventario))
;;; alternativa con-insercion
; Sin sort: ordenador-por y inventario-por-ganancia con el orden por
; inserción de A, que también es estable.
; firma: a (lista-de a) -> (o-falso natural)
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define palos '(oro copa espada basto))

; firma: cadena numero numero -> articulo
(define (crea-articulo nombre costo precio)
  (list 'articulo nombre costo precio))

; firma: articulo -> cadena
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> numero
(define (articulo-costo a)
  (caddr a))

; firma: articulo -> numero
(define (articulo-precio a)
  (cadddr a))

; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((not (menor? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-insercion-segun menor? l)
  (if (null? l)
      '()
      (insertado-en-orden-segun menor? (car l)
                                (ordenada-por-insercion-segun menor? (cdr l)))))

; firma: carta carta -> booleano
(define (carta-menor? c d)
  (let ((pc (posicion (cdr c) palos))
        (pd (posicion (cdr d) palos)))
    (or (< pc pd)
        (and (= pc pd) (< (car c) (car d))))))

; firma: (lista-de carta) -> (lista-de carta)
(define (mano-ordenada mano)
  (ordenada-por-insercion-segun carta-menor? mano))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (valor-extremo criterio l)
  (if (null? (cdr l))
      (car l)
      (let ((r (valor-extremo criterio (cdr l))))
        (if (criterio (car l) r)
            (car l)
            r))))

; firma: (a a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-generico criterio)
  (define (ordenada l)
    (if (null? l)
        '()
        (let ((e (valor-extremo criterio l)))
          (cons e (ordenada (sin-primero e l))))))
  ordenada)

; firma: (a -> b) (b b -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-por clave menor?)
  (lambda (l)
    (ordenada-por-insercion-segun (lambda (x y) (menor? (clave x) (clave y))) l)))

; firma: articulo -> numero
(define (ganancia a)
  (- (articulo-precio a) (articulo-costo a)))

; firma: (lista-de articulo) -> (lista-de articulo)
(define (inventario-por-ganancia inventario)
  ((ordenador-por ganancia >) inventario))
;;; alternativa decorada
; La clave de cada elemento se calcula una sola vez: cada uno se guarda
; en un par (clave . elemento), se ordenan los pares por su car y se les
; quita la clave, como en la alternativa decorada de 5-3-02.
; firma: a (lista-de a) -> (o-falso natural)
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define palos '(oro copa espada basto))

; firma: cadena numero numero -> articulo
(define (crea-articulo nombre costo precio)
  (list 'articulo nombre costo precio))

; firma: articulo -> cadena
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> numero
(define (articulo-costo a)
  (caddr a))

; firma: articulo -> numero
(define (articulo-precio a)
  (cadddr a))

; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((not (menor? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-insercion-segun menor? l)
  (if (null? l)
      '()
      (insertado-en-orden-segun menor? (car l)
                                (ordenada-por-insercion-segun menor? (cdr l)))))

; Cada carta se compara por un solo número: 12 valores por palo.
; firma: carta -> natural
(define (numero-de-carta c)
  (+ (* 12 (posicion (cdr c) palos)) (car c)))

; firma: carta carta -> booleano
(define (carta-menor? c d)
  (< (numero-de-carta c) (numero-de-carta d)))

; firma: (lista-de carta) -> (lista-de carta)
(define (mano-ordenada mano)
  (ordenada-por-insercion-segun carta-menor? mano))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (valor-extremo criterio l)
  (if (null? (cdr l))
      (car l)
      (let ((r (valor-extremo criterio (cdr l))))
        (if (criterio (car l) r)
            (car l)
            r))))

; firma: (a a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-generico criterio)
  (define (ordenada l)
    (if (null? l)
        '()
        (let ((e (valor-extremo criterio l)))
          (cons e (ordenada (sin-primero e l))))))
  ordenada)

; firma: (a -> b) (b b -> booleano) -> ((lista-de a) -> (lista-de a))
(define (ordenador-por clave menor?)
  (lambda (l)
    (map cdr
         (sort (map (lambda (x) (cons (clave x) x)) l)
               (lambda (p q) (menor? (car p) (car q)))))))

; firma: (lista-de articulo) -> (lista-de articulo)
(define (inventario-por-ganancia inventario)
  ((ordenador-por (lambda (a) (- (articulo-precio a) (articulo-costo a))) >)
   inventario))
;;; pruebas
(define almacen
  (list (crea-articulo "yerba" 1800 2500)
        (crea-articulo "azúcar" 900 1100)
        (crea-articulo "café" 4000 5200)
        (crea-articulo "galletitas" 700 1400)))

(probar "A: insertar en el medio" (insertado-en-orden-segun < 5 '(1 3 7)) '(1 3 5 7))
(probar "A: insertar de mayor a menor" (insertado-en-orden-segun > 5 '(9 4 1)) '(9 5 4 1))
(probar "A: delante de los empatados"
        (insertado-en-orden-segun (lambda (p q) (< (cdr p) (cdr q))) '(x . 2) '((a . 1) (b . 2) (c . 3)))
        '((a . 1) (x . 2) (b . 2) (c . 3)))
(probar "A: en la lista vacía" (insertado-en-orden-segun < 4 '()) '(4))
(probar "A: de mayor a menor" (ordenada-por-insercion-segun > '(3 9 1)) '(9 3 1))
(probar "A: cadenas por su largo"
        (ordenada-por-insercion-segun (lambda (a b) (< (string-length a) (string-length b)))
                                      '("mandarina" "ajo" "pera" "uva"))
        '("ajo" "uva" "pera" "mandarina"))
(probar "A: palabras en orden alfabético"
        (ordenada-por-insercion-segun string<? '("el" "gato" "come" "arroz"))
        '("arroz" "come" "el" "gato"))
(probar "A: una oración de símbolos"
        (ordenada-por-insercion-segun (lambda (a b) (string<? (symbol->string a) (symbol->string b)))
                                      '(la luna sale de noche))
        '(de la luna noche sale))
(probar "A: pares por su suma, estable"
        (ordenada-por-insercion-segun (lambda (p q) (< (+ (car p) (cdr p)) (+ (car q) (cdr q))))
                                      '((3 . 4) (1 . 1) (2 . 5) (0 . 2)))
        '((1 . 1) (0 . 2) (3 . 4) (2 . 5)))
(probar "A: la lista vacía" (ordenada-por-insercion-segun < '()) '())
(probar "B: el palo manda" (carta-menor? '(12 . oro) '(1 . copa)) #t)
(probar "B: mismo palo, el valor" (carta-menor? '(4 . copa) '(2 . copa)) #f)
(probar "B: una mano"
        (mano-ordenada '((7 . espada) (1 . oro) (12 . copa) (3 . oro) (1 . basto)))
        '((1 . oro) (3 . oro) (12 . copa) (7 . espada) (1 . basto)))
(probar "C: el menor" (valor-extremo < '(2 3 1 0 9 7 11 10)) 0)
(probar "C: el mayor" (valor-extremo > '(2 3 1 0 9 7 11 10)) 11)
(probar "C: caracteres" (valor-extremo char>=? '(#\h #\w #\p #\s)) #\w)
(probar "C: la lista más corta"
        (valor-extremo (lambda (a b) (<= (length a) (length b))) '((1 2) (1 2 3) (1) (1 2 3 4)))
        '(1))
(probar "C: un solo elemento" (valor-extremo < '(5)) 5)
(probar "C: de mayor a menor" ((ordenador-generico >) '(2 1 3 8 6 7)) '(8 7 6 3 2 1))
(probar "C: caracteres" ((ordenador-generico char<=?) '(#\h #\w #\p #\s)) '(#\h #\p #\s #\w))
(probar "C: con repetidos" ((ordenador-generico <=) '(4 1 4 2 1)) '(1 1 2 4 4))
(probar "C: la lista vacía" ((ordenador-generico <) '()) '())
(probar "C: dos ordenadores a la vez"
        (let ((f (ordenador-generico <)) (g (ordenador-generico >)))
          (list (f '(2 3 1)) (g '(2 3 1))))
        '((1 2 3) (3 2 1)))
(probar "D: cadenas por su largo" ((ordenador-por string-length <) '("sandía" "uva" "pera"))
        '("uva" "pera" "sandía"))
(probar "D: números por su valor absoluto" ((ordenador-por abs <) '(-5 2 -1 4)) '(-1 2 4 -5))
(probar "D: pares por su cdr, alfabético"
        ((ordenador-por cdr string<?) '((3 . "sol") (1 . "mar") (2 . "luna")))
        '((2 . "luna") (1 . "mar") (3 . "sol")))
(probar "D: dos ordenadores a la vez"
        (let ((f (ordenador-por car <)) (g (ordenador-por car >)))
          (list (f '((2 . a) (1 . b))) (g '((2 . a) (1 . b)))))
        '(((1 . b) (2 . a)) ((2 . a) (1 . b))))
(probar "D: el inventario, por ganancia"
        (map articulo-nombre (inventario-por-ganancia almacen))
        '("café" "yerba" "galletitas" "azúcar"))
(probar "D: un inventario vacío" (inventario-por-ganancia '()) '())
(probar-error "C: una lista vacía no tiene extremo" (valor-extremo < '()))
(probar-error "B: un palo que no está" (carta-menor? '(1 . oro) '(1 . diamante)))
;;; escribir
; Cada firma, como una lista citada, con el comparador primero, como en
; las funciones del curso. Las variables de tipo se llaman a, b… en el
; orden en que aparecen por primera vez, de izquierda a derecha.
; ? La firma de una función que ordena una lista de números con un
;   comparador de números.
'((numero numero -> booleano) (lista-de numero) -> (lista-de numero))
; El comparador recibe dos números y responde con un booleano; la lista y el resultado son listas de números.
; ? La de una que ordena una lista de cadenas con un comparador de
;   cadenas.
'((cadena cadena -> booleano) (lista-de cadena) -> (lista-de cadena))
; La misma forma, con cadena en cada lugar donde la anterior decía numero.
; ? La firma abstracta, la de ordenada-por-insercion-segun.
'((a a -> booleano) (lista-de a) -> (lista-de a))
; Las dos firmas anteriores difieren solo en el tipo de los elementos: se reemplaza por una variable de tipo, a. Los dos argumentos del comparador son del mismo tipo que los elementos, porque se comparan elementos de la lista.
; ? La firma de ordenador-por.
'((a -> b) (b b -> booleano) -> ((lista-de a) -> (lista-de a)))
; La clave va de los elementos, a, a otro tipo, b, y el comparador compara claves, de tipo b. El resultado es una función: de una lista a la lista ordenada.
