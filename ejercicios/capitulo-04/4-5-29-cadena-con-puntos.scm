; fuentes: L99-P69
;;; propuesto
; Un árbol binario de símbolos de una letra, escrito en preorden con un
; punto por cada árbol vacío: el vacío es ".", y otro nodo es su valor
; seguido del izquierdo y del derecho.
; (cadena-con-puntos (crea-arbol 'a (crea-hoja 'b) arbol-vacio)) ; ⇒ "ab..."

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

; firma: (arbol-de simbolo) -> cadena
(define (cadena-con-puntos a)
  ...)

; El árbol escrito al principio de una lista de caracteres, y lo que
; sigue, como un par.
; firma: (lista-de caracter) -> (par-de (arbol-de simbolo) (lista-de caracter))
(define (arbol-con-puntos-y-resto cs)
  ...)

; firma: cadena -> (arbol-de simbolo)
(define (arbol-de-cadena-con-puntos s)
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

; Dos casos: el vacío es un punto, y un nodo es su valor y sus dos
; subárboles, en preorden.
; firma: (arbol-de simbolo) -> cadena
(define (cadena-con-puntos a)
  (if (arbol-vacio? a)
      "."
      (string-append (symbol->string (arbol-raiz a))
                     (cadena-con-puntos (arbol-izq a))
                     (cadena-con-puntos (arbol-der a)))))

; firma: caracter -> simbolo
(define (simbolo-del-caracter c)
  (string->symbol (string c)))

; Un punto es un árbol vacío. Una letra es un nodo: el izquierdo se lee
; desde lo que sigue, y el derecho, desde lo que dejó el izquierdo.
; firma: (lista-de caracter) -> (par-de (arbol-de simbolo) (lista-de caracter))
(define (arbol-con-puntos-y-resto cs)
  (if (char=? (car cs) #\.)
      (cons arbol-vacio (cdr cs))
      (let* ((izq (arbol-con-puntos-y-resto (cdr cs)))
             (der (arbol-con-puntos-y-resto (cdr izq))))
        (cons (crea-arbol (simbolo-del-caracter (car cs)) (car izq) (car der))
              (cdr der)))))

; firma: cadena -> (arbol-de simbolo)
(define (arbol-de-cadena-con-puntos s)
  (car (arbol-con-puntos-y-resto (string->list s))))
;;; alternativa con-indice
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

; firma: (arbol-de simbolo) -> cadena
(define (cadena-con-puntos a)
  (if (arbol-vacio? a)
      "."
      (string-append (symbol->string (arbol-raiz a))
                     (cadena-con-puntos (arbol-izq a))
                     (cadena-con-puntos (arbol-der a)))))

; firma: caracter -> simbolo
(define (simbolo-del-caracter c)
  (string->symbol (string c)))

; En lugar de la lista de caracteres que queda, la posición del
; siguiente carácter de s: el par es el árbol y esa posición.
; firma: cadena natural -> (par-de (arbol-de simbolo) natural)
(define (arbol-y-posicion s i)
  (if (char=? (string-ref s i) #\.)
      (cons arbol-vacio (+ i 1))
      (let* ((izq (arbol-y-posicion s (+ i 1)))
             (der (arbol-y-posicion s (cdr izq))))
        (cons (crea-arbol (simbolo-del-caracter (string-ref s i)) (car izq) (car der))
              (cdr der)))))

; Para las pruebas que la usan, con la lista de caracteres.
; firma: (lista-de caracter) -> (par-de (arbol-de simbolo) (lista-de caracter))
(define (arbol-con-puntos-y-resto cs)
  (let ((leido (arbol-y-posicion (list->string cs) 0)))
    (cons (car leido) (list-tail cs (cdr leido)))))

; firma: cadena -> (arbol-de simbolo)
(define (arbol-de-cadena-con-puntos s)
  (car (arbol-y-posicion s 0)))
;;; pruebas
(define arbol-l99
  (crea-arbol 'a
              (crea-arbol 'b (crea-hoja 'd) (crea-hoja 'e))
              (crea-arbol 'c
                          arbol-vacio
                          (crea-arbol 'f (crea-hoja 'g) arbol-vacio))))
(probar "el árbol de L-99, con puntos"
        (cadena-con-puntos arbol-l99)
        "abd..e..c.fg...")
(probar "el árbol de L-99, leído"
        (arbol-de-cadena-con-puntos "abd..e..c.fg...")
        arbol-l99)
(probar "el árbol vacío es un punto" (cadena-con-puntos arbol-vacio) ".")
(probar "un punto es el árbol vacío" (arbol-de-cadena-con-puntos ".") arbol-vacio)
(probar "una hoja" (cadena-con-puntos (crea-hoja 'x)) "x..")
(probar "una hoja, leída" (arbol-de-cadena-con-puntos "x..") (crea-hoja 'x))
(probar "solo el izquierdo"
        (cadena-con-puntos (crea-arbol 'a (crea-hoja 'b) arbol-vacio))
        "ab...")
(probar "solo el derecho, leído"
        (arbol-de-cadena-con-puntos "a.b..")
        (crea-arbol 'a arbol-vacio (crea-hoja 'b)))
(probar "una rama hacia la izquierda"
        (arbol-de-cadena-con-puntos "xyz....")
        (crea-arbol 'x (crea-arbol 'y (crea-hoja 'z) arbol-vacio) arbol-vacio))
(probar "ida y vuelta"
        (cadena-con-puntos (arbol-de-cadena-con-puntos "mn.o..pq..rs..t.."))
        "mn.o..pq..rs..t..")
(probar "un punto más que el doble de nodos"
        (string-length (cadena-con-puntos arbol-l99))
        15)
(probar "lo que sigue después del árbol"
        (arbol-con-puntos-y-resto (string->list "x..yz"))
        (cons (crea-hoja 'x) (string->list "yz")))
(probar "un vacío consume un solo punto"
        (arbol-con-puntos-y-resto (string->list "..b"))
        (cons arbol-vacio (string->list ".b")))
