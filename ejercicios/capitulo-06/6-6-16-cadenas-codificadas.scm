; fuentes: ML-8.50, MIC-ej-caracteres
;;; propuesto
; Una cadena codificada es una lista codificada (ejercicio 6-6-08) de
; caracteres, y cada carácter es su código, como natural de MacLennan
; (ejercicio 6-6-04): #\a es el 97. Escribir:
; - cadena-codificada, que recibe una cadena de Scheme y devuelve la
;   cadena codificada;
; - largo, que devuelve la cantidad de caracteres como natural
;   codificado;
; - concatenada, que recibe dos cadenas codificadas, sin currificar, y
;   devuelve la primera seguida de la segunda.
; largo y concatenada se escriben con si y las ramas demoradas en lambda
; sin parámetros, como la suma de los naturales: Scheme calcula las dos
; ramas de si.
;    (como-cadena (cadena-codificada "hola"))   ; ⇒ "hola"
;    (como-natural (largo (cadena-codificada "hola")))  ; ⇒ 4

; Del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; Del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Los naturales, del ejercicio 6-6-04.
; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; Las listas, del ejercicio 6-6-08.
; firma: (lista-codificada-de a)
(define lista-vacia
  ((par verdadero) verdadero))

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (izquierda l)))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par falso) ((par x) l)))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (derecha l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (derecha l))))

; Para ver una cadena codificada: sus caracteres, y la cadena de Scheme.
; firma: cadena-codificada -> (lista-de caracter)
(define (como-caracteres c)
  (if (como-booleano (vacia? c))
      '()
      (cons (integer->char (como-natural (primero c)))
            (como-caracteres (resto c)))))

; firma: cadena-codificada -> cadena
(define (como-cadena c)
  (list->string (como-caracteres c)))

; firma: cadena -> cadena-codificada
(define (cadena-codificada s)
  ...)

; firma: cadena-codificada -> natural-codificado
(define (largo c)
  ...)

; firma: cadena-codificada cadena-codificada -> cadena-codificada
(define (concatenada c d)
  ...)
;;; solucion
; Del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; Del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Los naturales, del ejercicio 6-6-04.
; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; Las listas, del ejercicio 6-6-08.
; firma: (lista-codificada-de a)
(define lista-vacia
  ((par verdadero) verdadero))

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (izquierda l)))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par falso) ((par x) l)))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (derecha l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (derecha l))))

; firma: cadena-codificada -> (lista-de caracter)
(define (como-caracteres c)
  (if (como-booleano (vacia? c))
      '()
      (cons (integer->char (como-natural (primero c)))
            (como-caracteres (resto c)))))

; firma: cadena-codificada -> cadena
(define (como-cadena c)
  (list->string (como-caracteres c)))

; La cadena se desarma en su lista de caracteres, y la recursión sobre
; esa lista arma la lista codificada: cada carácter, como el natural
; codificado de su código.
; firma: cadena -> cadena-codificada
(define (cadena-codificada s)
  (define (codificada caracteres)
    (if (null? caracteres)
        lista-vacia
        ((con-primero (natural-codificado (char->integer (car caracteres))))
         (codificada (cdr caracteres)))))
  (codificada (string->list s)))

; La vacía tiene largo cero; si no, uno más que el resto.
; firma: cadena-codificada -> natural-codificado
(define (largo c)
  ((((si (vacia? c))
     (lambda () cero))
    (lambda () (sucesor (largo (resto c)))))))

; Si la primera está vacía, la concatenada es la segunda; si no, el
; primero de la primera, delante de su resto concatenado con la segunda.
; firma: cadena-codificada cadena-codificada -> cadena-codificada
(define (concatenada c d)
  ((((si (vacia? c))
     (lambda () d))
    (lambda () ((con-primero (primero c)) (concatenada (resto c) d))))))
;;; alternativa por-posiciones
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; firma: (lista-codificada-de a)
(define lista-vacia
  ((par verdadero) verdadero))

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (izquierda l)))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par falso) ((par x) l)))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (derecha l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (derecha l))))

; firma: cadena-codificada -> (lista-de caracter)
(define (como-caracteres c)
  (if (como-booleano (vacia? c))
      '()
      (cons (integer->char (como-natural (primero c)))
            (como-caracteres (resto c)))))

; firma: cadena-codificada -> cadena
(define (como-cadena c)
  (list->string (como-caracteres c)))

; Sin pasar por la lista de caracteres: se recorren las posiciones de la
; cadena desde la última hacia la primera, y cada carácter se agrega
; adelante de lo ya codificado.
; firma: cadena -> cadena-codificada
(define (cadena-codificada s)
  (let codificada ((i (- (string-length s) 1))
                   (hecha lista-vacia))
    (if (< i 0)
        hecha
        (codificada (- i 1)
                    ((con-primero (natural-codificado (char->integer (string-ref s i))))
                     hecha)))))

; Con un acumulador que empieza en cero y gana un sucesor por cada
; carácter: la recursión es de cola.
; firma: cadena-codificada -> natural-codificado
(define (largo c)
  (let contado ((faltan c) (hasta-aqui cero))
    ((((si (vacia? faltan))
       (lambda () hasta-aqui))
      (lambda () (contado (resto faltan) (sucesor hasta-aqui)))))))

; firma: cadena-codificada cadena-codificada -> cadena-codificada
(define (concatenada c d)
  ((((si (vacia? c))
     (lambda () d))
    (lambda () ((con-primero (primero c)) (concatenada (resto c) d))))))
;;; pruebas
(probar "el código de la a es 97"
        (como-natural (primero (cadena-codificada "a")))
        97)
(probar "el segundo carácter de ok es la k"
        (como-natural (primero (resto (cadena-codificada "ok"))))
        107)
(probar "una cadena codificada y vuelta"
        (como-cadena (cadena-codificada "hola"))
        "hola")
(probar "la cadena vacía"
        (como-cadena (cadena-codificada ""))
        "")
(probar "mayúsculas, espacios y una eñe"
        (como-cadena (cadena-codificada "Un año"))
        "Un año")
(probar "el largo de hola"
        (como-natural (largo (cadena-codificada "hola")))
        4)
(probar "el largo de la cadena vacía"
        (como-natural (largo (cadena-codificada "")))
        0)
(probar "sol y es"
        (como-cadena (concatenada (cadena-codificada "sol") (cadena-codificada "es")))
        "soles")
(probar "la vacía adelante no cambia nada"
        (como-cadena (concatenada (cadena-codificada "") (cadena-codificada "mar")))
        "mar")
(probar "la vacía atrás no cambia nada"
        (como-cadena (concatenada (cadena-codificada "mar") (cadena-codificada "")))
        "mar")
(probar "el largo de la concatenada es la suma de los largos"
        (como-natural (largo (concatenada (cadena-codificada "ab") (cadena-codificada "cde"))))
        5)
