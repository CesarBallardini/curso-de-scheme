; fuentes: L99-P50, 61A-H5.X1, SICP-ej-huffman
;;; propuesto
; Un árbol de Huffman es una hoja, con un símbolo y su peso, o un nodo
; con dos hijos, que guarda los símbolos de sus hojas y la suma de sus
; pesos. El código de un símbolo es el camino desde la raíz hasta su
; hoja: 0 para bajar a la izquierda, 1 a la derecha. Los registros ya
; están escritos. Escribir:
; A. decodificado: la lista de símbolos que codifica una lista de bits.
;    Los bits del final que no llegan a una hoja se descartan.
; B. codigo-de: la lista de bits de un símbolo, o #f si no está.
; C. codificado: los bits de un mensaje, una lista de símbolos que están
;    todos en el árbol.
; D. insertado-en-orden: como el de la sección 3.6, pero con árboles
;    ordenados por peso, de menor a mayor; un árbol nuevo va delante de
;    los de igual peso.
; E. hojas-ordenadas: las hojas de una lista de frecuencias, pares
;    (simbolo . peso), ordenadas por peso con insertado-en-orden.
; F. arbol-de-huffman: el árbol de una lista de frecuencias. Mientras
;    quede más de un árbol, se juntan los dos de menor peso en un nodo,
;    con el más liviano a la izquierda, y el nodo se inserta en orden.
; G. tabla-de-codigos: la lista de pares (simbolo . bits), con las hojas
;    de izquierda a derecha.
; (codificado '(s p r) (arbol-de-huffman '((p . 20) (q . 2) (r . 7)
;                                          (s . 12) (t . 4))))
; ; ⇒ (1 0 0 1 1 1)

; Una hoja: un símbolo y su peso, (hoja-huffman simbolo peso).
; firma: simbolo natural -> arbol-huffman
(define (crea-hoja-huffman simbolo peso)
  (list 'hoja-huffman simbolo peso))

; firma: arbol-huffman -> booleano
(define (hoja-huffman? t)
  (eq? (car t) 'hoja-huffman))

; firma: arbol-huffman -> simbolo
(define (hoja-huffman-simbolo h)
  (cadr h))

; firma: arbol-huffman -> natural
(define (hoja-huffman-peso h)
  (caddr h))

; Un nodo: la lista de los símbolos de sus hojas, la suma de sus pesos y
; sus dos hijos, (nodo-huffman simbolos peso izq der).
; firma: arbol-huffman arbol-huffman -> arbol-huffman
(define (crea-nodo-huffman izq der)
  (list 'nodo-huffman
        (append (simbolos-de izq) (simbolos-de der))
        (+ (peso-de izq) (peso-de der))
        izq
        der))

; firma: arbol-huffman -> (lista-de simbolo)
(define (nodo-huffman-simbolos n)
  (cadr n))

; firma: arbol-huffman -> natural
(define (nodo-huffman-peso n)
  (caddr n))

; firma: arbol-huffman -> arbol-huffman
(define (nodo-huffman-izq n)
  (cadddr n))

; firma: arbol-huffman -> arbol-huffman
(define (nodo-huffman-der n)
  (list-ref n 4))

; Los símbolos y el peso de cualquier árbol, hoja o nodo.
; firma: arbol-huffman -> (lista-de simbolo)
(define (simbolos-de t)
  (if (hoja-huffman? t)
      (list (hoja-huffman-simbolo t))
      (nodo-huffman-simbolos t)))

; firma: arbol-huffman -> natural
(define (peso-de t)
  (if (hoja-huffman? t)
      (hoja-huffman-peso t)
      (nodo-huffman-peso t)))

; firma: (lista-de bit) arbol-huffman -> (lista-de simbolo)
(define (decodificado bits arbol)
  ...)

; firma: simbolo arbol-huffman -> (lista-de bit) o #f
(define (codigo-de s arbol)
  ...)

; firma: (lista-de simbolo) arbol-huffman -> (lista-de bit)
(define (codificado mensaje arbol)
  ...)

; firma: arbol-huffman (lista-de arbol-huffman) -> (lista-de arbol-huffman)
(define (insertado-en-orden t l)
  ...)

; firma: (lista-de (par-de simbolo natural)) -> (lista-de arbol-huffman)
(define (hojas-ordenadas frecuencias)
  ...)

; firma: (lista-de (par-de simbolo natural)) -> arbol-huffman
(define (arbol-de-huffman frecuencias)
  ...)

; firma: arbol-huffman -> (lista-de (par-de simbolo (lista-de bit)))
(define (tabla-de-codigos arbol)
  ...)
;;; solucion

; Una hoja: un símbolo y su peso, (hoja-huffman simbolo peso).
; firma: simbolo natural -> arbol-huffman
(define (crea-hoja-huffman simbolo peso)
  (list 'hoja-huffman simbolo peso))

; firma: arbol-huffman -> booleano
(define (hoja-huffman? t)
  (eq? (car t) 'hoja-huffman))

; firma: arbol-huffman -> simbolo
(define (hoja-huffman-simbolo h)
  (cadr h))

; firma: arbol-huffman -> natural
(define (hoja-huffman-peso h)
  (caddr h))

; Un nodo: la lista de los símbolos de sus hojas, la suma de sus pesos y
; sus dos hijos, (nodo-huffman simbolos peso izq der).
; firma: arbol-huffman arbol-huffman -> arbol-huffman
(define (crea-nodo-huffman izq der)
  (list 'nodo-huffman
        (append (simbolos-de izq) (simbolos-de der))
        (+ (peso-de izq) (peso-de der))
        izq
        der))

; firma: arbol-huffman -> (lista-de simbolo)
(define (nodo-huffman-simbolos n)
  (cadr n))

; firma: arbol-huffman -> natural
(define (nodo-huffman-peso n)
  (caddr n))

; firma: arbol-huffman -> arbol-huffman
(define (nodo-huffman-izq n)
  (cadddr n))

; firma: arbol-huffman -> arbol-huffman
(define (nodo-huffman-der n)
  (list-ref n 4))

; Los símbolos y el peso de cualquier árbol, hoja o nodo.
; firma: arbol-huffman -> (lista-de simbolo)
(define (simbolos-de t)
  (if (hoja-huffman? t)
      (list (hoja-huffman-simbolo t))
      (nodo-huffman-simbolos t)))

; firma: arbol-huffman -> natural
(define (peso-de t)
  (if (hoja-huffman? t)
      (hoja-huffman-peso t)
      (nodo-huffman-peso t)))

; Desde la rama a la que se llegó; al tocar una hoja, el símbolo y otra
; vez desde la raíz.
; firma: (lista-de bit) arbol-huffman arbol-huffman -> (lista-de simbolo)
(define (decodificado-desde bits rama arbol)
  (if (null? bits)
      '()
      (let ((siguiente (if (= (car bits) 0)
                           (nodo-huffman-izq rama)
                           (nodo-huffman-der rama))))
        (if (hoja-huffman? siguiente)
            (cons (hoja-huffman-simbolo siguiente)
                  (decodificado-desde (cdr bits) arbol arbol))
            (decodificado-desde (cdr bits) siguiente arbol)))))

; firma: (lista-de bit) arbol-huffman -> (lista-de simbolo)
(define (decodificado bits arbol)
  (decodificado-desde bits arbol arbol))

; El camino hasta s, que está en t: a la izquierda si está entre los
; símbolos del izquierdo, si no a la derecha.
; firma: simbolo arbol-huffman -> (lista-de bit)
(define (camino-a s t)
  (cond ((hoja-huffman? t) '())
        ((memq s (simbolos-de (nodo-huffman-izq t)))
         (cons 0 (camino-a s (nodo-huffman-izq t))))
        (else (cons 1 (camino-a s (nodo-huffman-der t))))))

; firma: simbolo arbol-huffman -> (lista-de bit) o #f
(define (codigo-de s arbol)
  (if (memq s (simbolos-de arbol))
      (camino-a s arbol)
      #f))

; firma: (lista-de simbolo) arbol-huffman -> (lista-de bit)
(define (codificado mensaje arbol)
  (if (null? mensaje)
      '()
      (append (codigo-de (car mensaje) arbol)
              (codificado (cdr mensaje) arbol))))

; firma: arbol-huffman (lista-de arbol-huffman) -> (lista-de arbol-huffman)
(define (insertado-en-orden t l)
  (cond ((null? l) (list t))
        ((<= (peso-de t) (peso-de (car l))) (cons t l))
        (else (cons (car l) (insertado-en-orden t (cdr l))))))

; firma: (lista-de (par-de simbolo natural)) -> (lista-de arbol-huffman)
(define (hojas-ordenadas frecuencias)
  (if (null? frecuencias)
      '()
      (insertado-en-orden (crea-hoja-huffman (car (car frecuencias))
                                             (cdr (car frecuencias)))
                          (hojas-ordenadas (cdr frecuencias)))))

; Los dos primeros de una lista ordenada son los más livianos: se juntan
; y el nodo vuelve a la lista, en su lugar, hasta que queda uno.
; firma: (lista-de arbol-huffman) -> arbol-huffman
(define (arbol-fundido l)
  (if (null? (cdr l))
      (car l)
      (arbol-fundido (insertado-en-orden (crea-nodo-huffman (car l) (cadr l))
                                         (cddr l)))))

; firma: (lista-de (par-de simbolo natural)) -> arbol-huffman
(define (arbol-de-huffman frecuencias)
  (arbol-fundido (hojas-ordenadas frecuencias)))

; Los pares de las hojas de t, con camino como los bits para llegar a t.
; firma: arbol-huffman (lista-de bit) -> (lista-de (par-de simbolo (lista-de bit)))
(define (tabla-desde t camino)
  (if (hoja-huffman? t)
      (list (cons (hoja-huffman-simbolo t) camino))
      (append (tabla-desde (nodo-huffman-izq t) (append camino '(0)))
              (tabla-desde (nodo-huffman-der t) (append camino '(1))))))

; firma: arbol-huffman -> (lista-de (par-de simbolo (lista-de bit)))
(define (tabla-de-codigos arbol)
  (tabla-desde arbol '()))
;;; alternativa con-la-tabla

; Una hoja: un símbolo y su peso, (hoja-huffman simbolo peso).
; firma: simbolo natural -> arbol-huffman
(define (crea-hoja-huffman simbolo peso)
  (list 'hoja-huffman simbolo peso))

; firma: arbol-huffman -> booleano
(define (hoja-huffman? t)
  (eq? (car t) 'hoja-huffman))

; firma: arbol-huffman -> simbolo
(define (hoja-huffman-simbolo h)
  (cadr h))

; firma: arbol-huffman -> natural
(define (hoja-huffman-peso h)
  (caddr h))

; Un nodo: la lista de los símbolos de sus hojas, la suma de sus pesos y
; sus dos hijos, (nodo-huffman simbolos peso izq der).
; firma: arbol-huffman arbol-huffman -> arbol-huffman
(define (crea-nodo-huffman izq der)
  (list 'nodo-huffman
        (append (simbolos-de izq) (simbolos-de der))
        (+ (peso-de izq) (peso-de der))
        izq
        der))

; firma: arbol-huffman -> (lista-de simbolo)
(define (nodo-huffman-simbolos n)
  (cadr n))

; firma: arbol-huffman -> natural
(define (nodo-huffman-peso n)
  (caddr n))

; firma: arbol-huffman -> arbol-huffman
(define (nodo-huffman-izq n)
  (cadddr n))

; firma: arbol-huffman -> arbol-huffman
(define (nodo-huffman-der n)
  (list-ref n 4))

; Los símbolos y el peso de cualquier árbol, hoja o nodo.
; firma: arbol-huffman -> (lista-de simbolo)
(define (simbolos-de t)
  (if (hoja-huffman? t)
      (list (hoja-huffman-simbolo t))
      (nodo-huffman-simbolos t)))

; firma: arbol-huffman -> natural
(define (peso-de t)
  (if (hoja-huffman? t)
      (hoja-huffman-peso t)
      (nodo-huffman-peso t)))

; Desde la rama a la que se llegó; al tocar una hoja, el símbolo y otra
; vez desde la raíz.
; firma: (lista-de bit) arbol-huffman arbol-huffman -> (lista-de simbolo)
(define (decodificado-desde bits rama arbol)
  (if (null? bits)
      '()
      (let ((siguiente (if (= (car bits) 0)
                           (nodo-huffman-izq rama)
                           (nodo-huffman-der rama))))
        (if (hoja-huffman? siguiente)
            (cons (hoja-huffman-simbolo siguiente)
                  (decodificado-desde (cdr bits) arbol arbol))
            (decodificado-desde (cdr bits) siguiente arbol)))))

; firma: (lista-de bit) arbol-huffman -> (lista-de simbolo)
(define (decodificado bits arbol)
  (decodificado-desde bits arbol arbol))

; firma: arbol-huffman (lista-de arbol-huffman) -> (lista-de arbol-huffman)
(define (insertado-en-orden t l)
  (cond ((null? l) (list t))
        ((<= (peso-de t) (peso-de (car l))) (cons t l))
        (else (cons (car l) (insertado-en-orden t (cdr l))))))

; firma: (lista-de (par-de simbolo natural)) -> (lista-de arbol-huffman)
(define (hojas-ordenadas frecuencias)
  (if (null? frecuencias)
      '()
      (insertado-en-orden (crea-hoja-huffman (car (car frecuencias))
                                             (cdr (car frecuencias)))
                          (hojas-ordenadas (cdr frecuencias)))))

; Los dos primeros de una lista ordenada son los más livianos: se juntan
; y el nodo vuelve a la lista, en su lugar, hasta que queda uno.
; firma: (lista-de arbol-huffman) -> arbol-huffman
(define (arbol-fundido l)
  (if (null? (cdr l))
      (car l)
      (arbol-fundido (insertado-en-orden (crea-nodo-huffman (car l) (cadr l))
                                         (cddr l)))))

; firma: (lista-de (par-de simbolo natural)) -> arbol-huffman
(define (arbol-de-huffman frecuencias)
  (arbol-fundido (hojas-ordenadas frecuencias)))

; Los pares de las hojas de t, con camino como los bits para llegar a t.
; firma: arbol-huffman (lista-de bit) -> (lista-de (par-de simbolo (lista-de bit)))
(define (tabla-desde t camino)
  (if (hoja-huffman? t)
      (list (cons (hoja-huffman-simbolo t) camino))
      (append (tabla-desde (nodo-huffman-izq t) (append camino '(0)))
              (tabla-desde (nodo-huffman-der t) (append camino '(1))))))

; firma: arbol-huffman -> (lista-de (par-de simbolo (lista-de bit)))
(define (tabla-de-codigos arbol)
  (tabla-desde arbol '()))

; valor-de, de la sección 3.9.
; firma: a (lista-de (par-de a b)) b -> b
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; El código, buscado en la tabla.
; firma: simbolo arbol-huffman -> (lista-de bit) o #f
(define (codigo-de s arbol)
  (valor-de s (tabla-de-codigos arbol) #f))

; La tabla se arma una sola vez para todo el mensaje.
; firma: (lista-de simbolo) (lista-de (par-de simbolo (lista-de bit))) -> (lista-de bit)
(define (codificado-con-tabla mensaje tabla)
  (if (null? mensaje)
      '()
      (append (valor-de (car mensaje) tabla #f)
              (codificado-con-tabla (cdr mensaje) tabla))))

; firma: (lista-de simbolo) arbol-huffman -> (lista-de bit)
(define (codificado mensaje arbol)
  (codificado-con-tabla mensaje (tabla-de-codigos arbol)))
;;; pruebas
(define dado
  (crea-nodo-huffman
   (crea-hoja-huffman 'p 20)
   (crea-nodo-huffman
    (crea-hoja-huffman 's 12)
    (crea-nodo-huffman
     (crea-nodo-huffman (crea-hoja-huffman 'q 2) (crea-hoja-huffman 't 4))
     (crea-hoja-huffman 'r 7)))))
(define frecuencias '((p . 20) (q . 2) (r . 7) (s . 12) (t . 4)))
(define frase '(a b r a c a d a b r a))
(define frecuencias-frase '((a . 5) (b . 2) (r . 2) (c . 1) (d . 1)))

(probar "la representación de un nodo"
        (crea-nodo-huffman (crea-hoja-huffman 'q 2) (crea-hoja-huffman 't 4))
        '(nodo-huffman (q t) 6 (hoja-huffman q 2) (hoja-huffman t 4)))
(probar "decodificar: sin bits" (decodificado '() dado) '())
(probar "decodificar: un símbolo de un bit" (decodificado '(0) dado) '(p))
(probar "decodificar: tres símbolos" (decodificado '(1 0 0 1 1 1) dado) '(s p r))
(probar "decodificar: los de cuatro bits"
        (decodificado '(1 1 0 1 1 1 0 0 0) dado) '(t q p))
(probar "decodificar: los bits que sobran se descartan"
        (decodificado '(0 1 1 0) dado) '(p))
(probar "código: el más pesado" (codigo-de 'p dado) '(0))
(probar "código: uno de tres bits" (codigo-de 'r dado) '(1 1 1))
(probar "código: uno de cuatro bits" (codigo-de 'q dado) '(1 1 0 0))
(probar "código: un símbolo que no está" (codigo-de 'z dado) #f)
(probar "codificar: el mensaje vacío" (codificado '() dado) '())
(probar "codificar: tres símbolos" (codificado '(s p r) dado) '(1 0 0 1 1 1))
(probar "codificar: un mensaje más largo"
        (codificado '(s p r p q t p) dado)
        '(1 0 0 1 1 1 0 1 1 0 0 1 1 0 1 0))
(probar "codificar y decodificar"
        (decodificado (codificado '(t r e s) (arbol-de-huffman '((t . 3) (r . 1) (e . 6) (s . 2))))
                      (arbol-de-huffman '((t . 3) (r . 1) (e . 6) (s . 2))))
        '(t r e s))
(probar "insertar: en el medio"
        (insertado-en-orden (crea-hoja-huffman 'r 7)
                            (list (crea-hoja-huffman 'q 2) (crea-hoja-huffman 's 12)))
        (list (crea-hoja-huffman 'q 2) (crea-hoja-huffman 'r 7) (crea-hoja-huffman 's 12)))
(probar "insertar: en la lista vacía"
        (insertado-en-orden (crea-hoja-huffman 'r 7) '())
        (list (crea-hoja-huffman 'r 7)))
(probar "insertar: un nodo, por su peso"
        (insertado-en-orden (crea-nodo-huffman (crea-hoja-huffman 'q 2) (crea-hoja-huffman 't 4))
                            (list (crea-hoja-huffman 'r 7)))
        (list (crea-nodo-huffman (crea-hoja-huffman 'q 2) (crea-hoja-huffman 't 4))
              (crea-hoja-huffman 'r 7)))
(probar "insertar: delante de los de igual peso"
        (insertado-en-orden (crea-hoja-huffman 'b 3)
                            (list (crea-hoja-huffman 'a 3) (crea-hoja-huffman 'c 5)))
        (list (crea-hoja-huffman 'b 3) (crea-hoja-huffman 'a 3) (crea-hoja-huffman 'c 5)))
(probar "hojas ordenadas: sin frecuencias" (hojas-ordenadas '()) '())
(probar "hojas ordenadas: una sola"
        (hojas-ordenadas '((z . 3))) (list (crea-hoja-huffman 'z 3)))
(probar "hojas ordenadas: cinco"
        (hojas-ordenadas frecuencias)
        (list (crea-hoja-huffman 'q 2) (crea-hoja-huffman 't 4) (crea-hoja-huffman 'r 7)
              (crea-hoja-huffman 's 12) (crea-hoja-huffman 'p 20)))
(probar "árbol: un solo símbolo"
        (arbol-de-huffman '((z . 3))) (crea-hoja-huffman 'z 3))
(probar "árbol: dos símbolos, el liviano a la izquierda"
        (arbol-de-huffman '((x . 9) (y . 4)))
        (crea-nodo-huffman (crea-hoja-huffman 'y 4) (crea-hoja-huffman 'x 9)))
(probar "árbol: cinco símbolos sin empates" (arbol-de-huffman frecuencias) dado)
(probar "árbol con empates: el peso total"
        (peso-de (arbol-de-huffman frecuencias-frase)) 11)
(probar "árbol con empates: el símbolo más frecuente usa un bit"
        (length (codigo-de 'a (arbol-de-huffman frecuencias-frase))) 1)
(probar "árbol con empates: la frase codificada ocupa 23 bits"
        (length (codificado frase (arbol-de-huffman frecuencias-frase))) 23)
(probar "árbol con empates: decodificar lo codificado da la frase"
        (decodificado (codificado frase (arbol-de-huffman frecuencias-frase))
                      (arbol-de-huffman frecuencias-frase))
        frase)
(probar "árbol: cuatro símbolos de igual peso, ocho bits"
        (length (codificado '(a b c d) (arbol-de-huffman '((a . 1) (b . 1) (c . 1) (d . 1)))))
        8)
(probar "tabla: dos símbolos"
        (tabla-de-codigos (arbol-de-huffman '((x . 9) (y . 4))))
        '((y 0) (x 1)))
(probar "tabla: cinco símbolos"
        (tabla-de-codigos dado)
        '((p 0) (s 1 0) (q 1 1 0 0) (t 1 1 0 1) (r 1 1 1)))
(probar "tabla: con empates, un código por símbolo"
        (length (tabla-de-codigos (arbol-de-huffman frecuencias-frase))) 5)
