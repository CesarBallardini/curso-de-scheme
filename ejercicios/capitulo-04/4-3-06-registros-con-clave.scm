; fuentes: CA-ej-bst-list-by-key, CA-8.3, MIC-ej-arboles-de-registros
;;; propuesto
; Un árbol de búsqueda de libros, ordenado por año. Puede haber varios
; libros del mismo año: en cada nodo, los años del izquierdo son menores
; o iguales que el de la raíz, y los del derecho, mayores o iguales.
; Los nodos se comparan solo con comparacion-de-anios.
; A. libros-del-anio: la lista de los libros de un año, en preorden
;    (cada nodo antes que sus subárboles, el izquierdo antes que el
;    derecho), con append.
; B. libros-del-anio-sobre: los mismos libros puestos delante de la
;    lista resto, sin append.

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

; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

; Si el año es menor (<), igual (=) o mayor (>) que el año del libro.
; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; firma: entero (arbol-de libro) -> (lista-de libro)
(define (libros-del-anio anio a)
  ...)

; firma: entero (arbol-de libro) (lista-de libro) -> (lista-de libro)
(define (libros-del-anio-sobre anio a resto)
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

; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

; Si el año es menor (<), igual (=) o mayor (>) que el año del libro.
; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; firma: entero (arbol-de libro) -> (lista-de libro)
(define (libros-del-anio anio a)
  (if (arbol-vacio? a)
      '()
      (case (comparacion-de-anios anio (arbol-raiz a))
        ((<) (libros-del-anio anio (arbol-izq a)))
        ((>) (libros-del-anio anio (arbol-der a)))
        (else (cons (arbol-raiz a)
                    (append (libros-del-anio anio (arbol-izq a))
                            (libros-del-anio anio (arbol-der a))))))))

; firma: entero (arbol-de libro) (lista-de libro) -> (lista-de libro)
(define (libros-del-anio-sobre anio a resto)
  (if (arbol-vacio? a)
      resto
      (case (comparacion-de-anios anio (arbol-raiz a))
        ((<) (libros-del-anio-sobre anio (arbol-izq a) resto))
        ((>) (libros-del-anio-sobre anio (arbol-der a) resto))
        (else (cons (arbol-raiz a)
                    (libros-del-anio-sobre anio
                                           (arbol-izq a)
                                           (libros-del-anio-sobre anio
                                                                  (arbol-der a)
                                                                  resto)))))))
;;; alternativa a-desde-b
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

; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

; Si el año es menor (<), igual (=) o mayor (>) que el año del libro.
; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; firma: entero (arbol-de libro) (lista-de libro) -> (lista-de libro)
(define (libros-del-anio-sobre anio a resto)
  (if (arbol-vacio? a)
      resto
      (case (comparacion-de-anios anio (arbol-raiz a))
        ((<) (libros-del-anio-sobre anio (arbol-izq a) resto))
        ((>) (libros-del-anio-sobre anio (arbol-der a) resto))
        (else (cons (arbol-raiz a)
                    (libros-del-anio-sobre anio
                                           (arbol-izq a)
                                           (libros-del-anio-sobre anio
                                                                  (arbol-der a)
                                                                  resto)))))))

; A, como el caso de B sin nada detrás.
; firma: entero (arbol-de libro) -> (lista-de libro)
(define (libros-del-anio anio a)
  (libros-del-anio-sobre anio a '()))
;;; pruebas
(define cronopios (crea-libro "Historias de cronopios y de famas" 1962))
(define tunel (crea-libro "El túnel" 1948))
(define ficciones (crea-libro "Ficciones" 1944))
(define paramo (crea-libro "Pedro Páramo" 1955))
(define adan (crea-libro "Adán Buenosayres" 1948))
(define aleph (crea-libro "El Aleph" 1949))
(define bomarzo (crea-libro "Bomarzo" 1962))
(define rayuela (crea-libro "Rayuela" 1963))
(define artemio (crea-libro "La muerte de Artemio Cruz" 1962))
(define cien (crea-libro "Cien años de soledad" 1967))
(define (biblioteca)
  (crea-arbol cronopios
              (crea-arbol tunel
                          (crea-hoja ficciones)
                          (crea-arbol paramo
                                      (crea-arbol adan arbol-vacio (crea-hoja aleph))
                                      (crea-hoja bomarzo)))
              (crea-arbol rayuela (crea-hoja artemio) (crea-hoja cien))))
(probar "A: tres libros de 1962, en preorden"
        (libros-del-anio 1962 (biblioteca))
        (list cronopios bomarzo artemio))
(probar "A: dos de 1948, uno debajo del otro"
        (libros-del-anio 1948 (biblioteca))
        (list tunel adan))
(probar "A: uno solo" (libros-del-anio 1949 (biblioteca)) (list aleph))
(probar "A: un año sin libros" (libros-del-anio 1950 (biblioteca)) '())
(probar "A: el árbol vacío" (libros-del-anio 1962 arbol-vacio) '())
(probar "B: sobre una lista que no está vacía"
        (libros-del-anio-sobre 1962 (biblioteca) (list cien))
        (list cronopios bomarzo artemio cien))
(probar "B: sin libros del año, queda resto"
        (libros-del-anio-sobre 2000 (biblioteca) (list rayuela))
        (list rayuela))
(probar "B: con resto vacío es A"
        (libros-del-anio-sobre 1948 (biblioteca) '())
        (list tunel adan))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: A"
        (libros-del-anio 1962 (biblioteca))
        (list cronopios bomarzo artemio))
(probar "con nil: B"
        (libros-del-anio-sobre 1967 (biblioteca) '())
        (list cien))
