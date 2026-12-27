; fuentes: PY-sp22-hw07.kwlist, ST98-Q1-2
;;; propuesto
; Una lista clave-valor guarda pares de una clave y un valor, en orden, y
; una clave puede repetirse. Su interfaz:
; - crea-lista-cv: la lista con las claves y los valores de dos listas
;   del mismo largo;
; - claves-de y valores-de: las claves y los valores, en orden;
; - lista-cv-con-par: la lista con un par más, al final;
; - primer-valor: el valor del primer par con esa clave, o #f si no hay.
; La representación A, ya escrita, es una lista de pares con punto.
; A. Escribir la representación B, dos listas paralelas, (claves valores):
;    crea-lista-cv-b, claves-de-b, valores-de-b, lista-cv-b-con-par y
;    primer-valor-b.
; B. Escribir valores-de-clave, los valores de todos los pares de una
;    clave, en orden, usando solo la interfaz.
; Verificar prueba la parte B con las dos representaciones.
; (crea-lista-cv-b '(color talle) '(rojo 40)) ; ⇒ ((color talle) (rojo 40))
; (valores-de-clave (crea-lista-cv '(color talle color) '(rojo 40 azul)) 'color)
; ; ⇒ (rojo azul)

; Representación A: ((clave . valor) ...).
; firma: (lista-de c) (lista-de v) -> (lista-cv-de c v)
(define (crea-lista-cv claves valores)
  (if (null? claves)
      '()
      (cons (cons (car claves) (car valores))
            (crea-lista-cv (cdr claves) (cdr valores)))))

; firma: (lista-cv-de c v) -> (lista-de c)
(define (claves-de l)
  (if (null? l)
      '()
      (cons (car (car l)) (claves-de (cdr l)))))

; firma: (lista-cv-de c v) -> (lista-de v)
(define (valores-de l)
  (if (null? l)
      '()
      (cons (cdr (car l)) (valores-de (cdr l)))))

; firma: (lista-cv-de c v) c v -> (lista-cv-de c v)
(define (lista-cv-con-par l clave valor)
  (append l (list (cons clave valor))))

; firma: (lista-cv-de c v) c -> v o #f
(define (primer-valor l clave)
  (cond ((null? l) #f)
        ((equal? (car (car l)) clave) (cdr (car l)))
        (else (primer-valor (cdr l) clave))))

; A. Representación B: (claves valores).
; firma: (lista-de c) (lista-de v) -> (lista-cv-de c v)
(define (crea-lista-cv-b claves valores)
  ...)

; firma: (lista-cv-de c v) -> (lista-de c)
(define (claves-de-b l)
  ...)

; firma: (lista-cv-de c v) -> (lista-de v)
(define (valores-de-b l)
  ...)

; firma: (lista-cv-de c v) c v -> (lista-cv-de c v)
(define (lista-cv-b-con-par l clave valor)
  ...)

; firma: (lista-cv-de c v) c -> v o #f
(define (primer-valor-b l clave)
  ...)

; B. Solo con la interfaz: crea-lista-cv, claves-de, valores-de,
; lista-cv-con-par y primer-valor.
; firma: (lista-cv-de c v) c -> (lista-de v)
(define (valores-de-clave l clave)
  ...)
;;; solucion
; firma: (lista-de c) (lista-de v) -> (lista-cv-de c v)
(define (crea-lista-cv claves valores)
  (if (null? claves)
      '()
      (cons (cons (car claves) (car valores))
            (crea-lista-cv (cdr claves) (cdr valores)))))

; firma: (lista-cv-de c v) -> (lista-de c)
(define (claves-de l)
  (if (null? l)
      '()
      (cons (car (car l)) (claves-de (cdr l)))))

; firma: (lista-cv-de c v) -> (lista-de v)
(define (valores-de l)
  (if (null? l)
      '()
      (cons (cdr (car l)) (valores-de (cdr l)))))

; firma: (lista-cv-de c v) c v -> (lista-cv-de c v)
(define (lista-cv-con-par l clave valor)
  (append l (list (cons clave valor))))

; firma: (lista-cv-de c v) c -> v o #f
(define (primer-valor l clave)
  (cond ((null? l) #f)
        ((equal? (car (car l)) clave) (cdr (car l)))
        (else (primer-valor (cdr l) clave))))

; A. Las dos listas, tal como llegan.
; firma: (lista-de c) (lista-de v) -> (lista-cv-de c v)
(define (crea-lista-cv-b claves valores)
  (list claves valores))

; firma: (lista-cv-de c v) -> (lista-de c)
(define (claves-de-b l)
  (car l))

; firma: (lista-cv-de c v) -> (lista-de v)
(define (valores-de-b l)
  (cadr l))

; Un par más es una clave más al final de una lista y un valor más al
; final de la otra.
; firma: (lista-cv-de c v) c v -> (lista-cv-de c v)
(define (lista-cv-b-con-par l clave valor)
  (crea-lista-cv-b (append (claves-de-b l) (list clave))
                   (append (valores-de-b l) (list valor))))

; valor-paralelo: recorre las dos listas a la vez; el valor está en la
; misma posición que la clave.
; firma: c (lista-de c) (lista-de v) -> v o #f
(define (valor-paralelo clave claves valores)
  (cond ((null? claves) #f)
        ((equal? (car claves) clave) (car valores))
        (else (valor-paralelo clave (cdr claves) (cdr valores)))))

; firma: (lista-cv-de c v) c -> v o #f
(define (primer-valor-b l clave)
  (valor-paralelo clave (claves-de-b l) (valores-de-b l)))

; B. Las claves y los valores, pedidos a la interfaz, se recorren juntos.
; firma: c (lista-de c) (lista-de v) -> (lista-de v)
(define (valores-con-clave clave claves valores)
  (cond ((null? claves) '())
        ((equal? (car claves) clave)
         (cons (car valores) (valores-con-clave clave (cdr claves) (cdr valores))))
        (else (valores-con-clave clave (cdr claves) (cdr valores)))))

; firma: (lista-cv-de c v) c -> (lista-de v)
(define (valores-de-clave l clave)
  (valores-con-clave clave (claves-de l) (valores-de l)))
;;; alternativa con-una-busqueda
; firma: (lista-de c) (lista-de v) -> (lista-cv-de c v)
(define (crea-lista-cv claves valores)
  (if (null? claves)
      '()
      (cons (cons (car claves) (car valores))
            (crea-lista-cv (cdr claves) (cdr valores)))))

; firma: (lista-cv-de c v) -> (lista-de c)
(define (claves-de l)
  (if (null? l)
      '()
      (cons (car (car l)) (claves-de (cdr l)))))

; firma: (lista-cv-de c v) -> (lista-de v)
(define (valores-de l)
  (if (null? l)
      '()
      (cons (cdr (car l)) (valores-de (cdr l)))))

; firma: (lista-cv-de c v) c v -> (lista-cv-de c v)
(define (lista-cv-con-par l clave valor)
  (append l (list (cons clave valor))))

; firma: (lista-cv-de c v) c -> v o #f
(define (primer-valor l clave)
  (cond ((null? l) #f)
        ((equal? (car (car l)) clave) (cdr (car l)))
        (else (primer-valor (cdr l) clave))))

; firma: (lista-de c) (lista-de v) -> (lista-cv-de c v)
(define (crea-lista-cv-b claves valores)
  (list claves valores))

; firma: (lista-cv-de c v) -> (lista-de c)
(define (claves-de-b l)
  (car l))

; firma: (lista-cv-de c v) -> (lista-de v)
(define (valores-de-b l)
  (cadr l))

; firma: (lista-cv-de c v) c v -> (lista-cv-de c v)
(define (lista-cv-b-con-par l clave valor)
  (list (append (car l) (list clave))
        (append (cadr l) (list valor))))

; Una sola búsqueda para todo: la de todos los valores de la clave. El
; primero es el car, si hay alguno.
; firma: c (lista-de c) (lista-de v) -> (lista-de v)
(define (valores-con-clave clave claves valores)
  (cond ((null? claves) '())
        ((equal? (car claves) clave)
         (cons (car valores) (valores-con-clave clave (cdr claves) (cdr valores))))
        (else (valores-con-clave clave (cdr claves) (cdr valores)))))

; firma: (lista-cv-de c v) c -> v o #f
(define (primer-valor-b l clave)
  (let ((encontrados (valores-con-clave clave (claves-de-b l) (valores-de-b l))))
    (if (null? encontrados) #f (car encontrados))))

; firma: (lista-cv-de c v) c -> (lista-de v)
(define (valores-de-clave l clave)
  (valores-con-clave clave (claves-de l) (valores-de l)))
;;; pruebas
(probar "A: B se construye con dos listas"
        (crea-lista-cv-b '(color talle) '(rojo 40))
        '((color talle) (rojo 40)))
(probar "A: B vacía" (crea-lista-cv-b '() '()) '(() ()))
(probar "A: las claves de B" (claves-de-b (crea-lista-cv-b '(color talle) '(rojo 40))) '(color talle))
(probar "A: los valores de B" (valores-de-b (crea-lista-cv-b '(color talle) '(rojo 40))) '(rojo 40))
(probar "A: un par más en B"
        (lista-cv-b-con-par (crea-lista-cv-b '(color) '(rojo)) 'talle 40)
        '((color talle) (rojo 40)))
(probar "A: el primer valor en B"
        (primer-valor-b (crea-lista-cv-b '(color talle color) '(rojo 40 azul)) 'color)
        'rojo)
(probar "A: otro valor en B"
        (primer-valor-b (crea-lista-cv-b '(color talle color) '(rojo 40 azul)) 'talle)
        40)
(probar "A: una clave que no está en B"
        (primer-valor-b (crea-lista-cv-b '(color talle) '(rojo 40)) 'precio)
        #f)
(probar "A: B no cambia al agregar"
        (let* ((l (crea-lista-cv-b '(color) '(rojo)))
               (m (lista-cv-b-con-par l 'color 'azul)))
          (list (claves-de-b l) (claves-de-b m)))
        '((color) (color color)))

; La misma batería, con la representación de turno: solo usa la interfaz.
(define (bateria)
  (let* ((remera (crea-lista-cv '(color talle color) '(rojo 40 azul)))
         (con-precio (lista-cv-con-par remera 'precio 9000)))
    (list (claves-de remera)
          (valores-de remera)
          (primer-valor remera 'color)
          (primer-valor remera 'precio)
          (claves-de con-precio)
          (primer-valor con-precio 'precio)
          (valores-de-clave remera 'color)
          (valores-de-clave remera 'talle)
          (valores-de-clave remera 'precio)
          (valores-de-clave (lista-cv-con-par con-precio 'color 'verde) 'color)
          (valores-de-clave (crea-lista-cv '() '()) 'color))))

(define esperados
  '((color talle color) (rojo 40 azul) rojo #f (color talle color precio) 9000
    (rojo azul) (40) () (rojo azul verde) ()))

(probar "B: dos valores de una clave"
        (valores-de-clave (crea-lista-cv '(color talle color) '(rojo 40 azul)) 'color)
        '(rojo azul))
(probar "B: un valor" (valores-de-clave (crea-lista-cv '(color talle) '(rojo 40)) 'talle) '(40))
(probar "B: una clave que no está" (valores-de-clave (crea-lista-cv '(color) '(rojo)) 'precio) '())
(probar "B: la lista vacía" (valores-de-clave (crea-lista-cv '() '()) 'color) '())
(probar "con pares: la batería entera" (bateria) esperados)

; La representación B, en lugar de la A. valores-de-clave no cambia.
(define crea-lista-cv crea-lista-cv-b)
(define claves-de claves-de-b)
(define valores-de valores-de-b)
(define lista-cv-con-par lista-cv-b-con-par)
(define primer-valor primer-valor-b)

(probar "con listas paralelas: la representación cambió"
        (crea-lista-cv '(color talle) '(rojo 40))
        '((color talle) (rojo 40)))
(probar "con listas paralelas: dos valores de una clave"
        (valores-de-clave (crea-lista-cv '(color talle color) '(rojo 40 azul)) 'color)
        '(rojo azul))
(probar "con listas paralelas: una clave que no está"
        (valores-de-clave (crea-lista-cv '(color) '(rojo)) 'precio)
        '())
(probar "con listas paralelas: la batería entera" (bateria) esperados)
;;; contexto
; Un casillero guarda su capacidad y la lista de los tamaños de sus
; paquetes. Primera representación: (casillero capacidad paquetes).
(define (crea-casillero capacidad paquetes)
  (list 'casillero capacidad paquetes))

(define (casillero-capacidad c)
  (cadr c))

(define (casillero-paquetes c)
  (caddr c))

(define (suma l)
  (if (null? l) 0 (+ (car l) (suma (cdr l)))))

(define (casillero-libre c)
  (- (casillero-capacidad c) (suma (casillero-paquetes c))))

; Los usuarios del casillero.
(define (cabe? c medida)
  (<= medida (casillero-libre c)))

(define (casillero-con-paquete c medida)
  (crea-casillero (casillero-capacidad c) (cons medida (casillero-paquetes c))))

(define (sin-paquetes? c)
  (null? (caddr c)))

(define (lleno? c)
  (= (suma (casillero-paquetes c)) (cadr c)))
;;; clasificar
; La segunda representación guarda el espacio libre en lugar de la
; capacidad: (casillero libre paquetes). crea-casillero recibe lo mismo
; que antes y calcula el espacio libre. Para cada definición, decidir si
; hay que cambiarla para que todo siga funcionando.
; opciones: cambia, no cambia
"crea-casillero"                               ; ⇒ cambia
; Arma la lista nueva: guarda el espacio libre, la capacidad menos la suma de los paquetes.
"casillero-capacidad"                          ; ⇒ cambia
; La capacidad ya no está guardada: se calcula, el espacio libre más la suma de los paquetes.
"casillero-paquetes"                           ; ⇒ no cambia
; Los paquetes siguen en el mismo lugar, el caddr: el selector queda igual, aunque es parte de la representación.
"casillero-libre"                              ; ⇒ cambia
; Antes se calculaba; ahora se lee: es el cadr.
"cabe?"                                        ; ⇒ no cambia
; Usa casillero-libre, que sigue dando lo mismo.
"casillero-con-paquete"                        ; ⇒ no cambia
; Usa el constructor y los selectores: el casillero nuevo calcula su espacio libre solo.
"sin-paquetes?"                                 ; ⇒ no cambia
; Mira el caddr, que sigue siendo la lista de paquetes: funciona por casualidad, aunque rompe la regla de oro.
"lleno?"                                       ; ⇒ cambia
; Toma la capacidad con cadr, que ahora es el espacio libre: sin tocarla, da otra respuesta.
