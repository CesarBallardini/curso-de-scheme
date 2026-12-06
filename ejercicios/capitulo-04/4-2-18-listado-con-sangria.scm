; fuentes: CA-13.16, CA-13.22
;;; propuesto
; Una línea del listado de un árbol (en las firmas, linea) es una lista
; (profundidad valor): la profundidad del nodo (la raíz tiene 0) y su
; valor, o el símbolo vacio para un árbol vacío.
; A. Escribir listado, las líneas de todos los nodos y árboles vacíos
; de un árbol, en preorden.
; (listado (crea-hoja 5))   ; ⇒ ((0 5) (1 vacio) (1 vacio))
; B. En un árbol de libros, escribir listado-de-titulos: el mismo
; listado, con el título de cada libro como valor.
; C. Escribir renglones, que recibe el listado de un árbol de números y
; devuelve una cadena por línea: dos espacios por cada nivel de
; profundidad y el valor, o "vacío".
; (renglones '((0 5) (1 vacio)))   ; ⇒ ("5" "  vacío")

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

; Un libro: título y autor.
; firma: cadena cadena -> libro
(define (crea-libro titulo autor)
  (list 'libro titulo autor))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> cadena
(define (libro-autor l)
  (caddr l))

; firma: (arbol-de a) -> (lista-de linea)
(define (listado a)
  ...)

; firma: (arbol-de libro) -> (lista-de linea)
(define (listado-de-titulos a)
  ...)

; firma: (lista-de linea) -> (lista-de cadena)
(define (renglones l)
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

; Un libro: título y autor.
; firma: cadena cadena -> libro
(define (crea-libro titulo autor)
  (list 'libro titulo autor))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> cadena
(define (libro-autor l)
  (caddr l))

; listado-desde: el listado de a, si su raíz está a profundidad p.
; firma: (arbol-de a) entero -> (lista-de linea)
(define (listado-desde a p)
  (if (arbol-vacio? a)
      (list (list p 'vacio))
      (cons (list p (arbol-raiz a))
            (append (listado-desde (arbol-izq a) (+ p 1))
                    (listado-desde (arbol-der a) (+ p 1))))))

; firma: (arbol-de a) -> (lista-de linea)
(define (listado a)
  (listado-desde a 0))

; listado-de-titulos-desde: lo mismo, con el título como valor.
; firma: (arbol-de libro) entero -> (lista-de linea)
(define (listado-de-titulos-desde a p)
  (if (arbol-vacio? a)
      (list (list p 'vacio))
      (cons (list p (libro-titulo (arbol-raiz a)))
            (append (listado-de-titulos-desde (arbol-izq a) (+ p 1))
                    (listado-de-titulos-desde (arbol-der a) (+ p 1))))))

; firma: (arbol-de libro) -> (lista-de linea)
(define (listado-de-titulos a)
  (listado-de-titulos-desde a 0))

; renglon: la cadena de una línea. La línea es una lista de dos
; elementos, no un árbol: car y cadr la leen.
; firma: linea -> cadena
(define (renglon linea)
  (string-append (make-string (* 2 (car linea)) #\space)
                 (if (eq? (cadr linea) 'vacio)
                     "vacío"
                     (number->string (cadr linea)))))

; firma: (lista-de linea) -> (lista-de cadena)
(define (renglones l)
  (if (null? l)
      '()
      (cons (renglon (car l)) (renglones (cdr l)))))
;;; alternativa sobre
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

; Un libro: título y autor.
; firma: cadena cadena -> libro
(define (crea-libro titulo autor)
  (list 'libro titulo autor))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> cadena
(define (libro-autor l)
  (caddr l))

; listado-sobre: el listado de a, con su raíz a profundidad p, puesto
; delante de resto. Como preorden-sobre: sin append.
; firma: (arbol-de a) entero (lista-de linea) -> (lista-de linea)
(define (listado-sobre a p resto)
  (if (arbol-vacio? a)
      (cons (list p 'vacio) resto)
      (cons (list p (arbol-raiz a))
            (listado-sobre (arbol-izq a) (+ p 1)
                           (listado-sobre (arbol-der a) (+ p 1) resto)))))

; firma: (arbol-de a) -> (lista-de linea)
(define (listado a)
  (listado-sobre a 0 '()))

; firma: (arbol-de libro) entero (lista-de linea) -> (lista-de linea)
(define (listado-de-titulos-sobre a p resto)
  (if (arbol-vacio? a)
      (cons (list p 'vacio) resto)
      (cons (list p (libro-titulo (arbol-raiz a)))
            (listado-de-titulos-sobre (arbol-izq a) (+ p 1)
                                      (listado-de-titulos-sobre (arbol-der a) (+ p 1) resto)))))

; firma: (arbol-de libro) -> (lista-de linea)
(define (listado-de-titulos a)
  (listado-de-titulos-sobre a 0 '()))

; renglon: la cadena de una línea. La línea es una lista de dos
; elementos, no un árbol: car y cadr la leen.
; firma: linea -> cadena
(define (renglon linea)
  (string-append (make-string (* 2 (car linea)) #\space)
                 (if (eq? (cadr linea) 'vacio)
                     "vacío"
                     (number->string (cadr linea)))))

; firma: (lista-de linea) -> (lista-de cadena)
(define (renglones l)
  (if (null? l)
      '()
      (cons (renglon (car l)) (renglones (cdr l)))))
;;; pruebas
; Los árboles se arman al llamar a cada función, con la barrera vigente.
(define (ejemplo)
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(define (biblioteca)
  (crea-arbol (crea-libro "Rayuela" "Julio Cortázar")
              (crea-hoja (crea-libro "Ficciones" "Jorge Luis Borges"))
              (crea-arbol (crea-libro "Zama" "Antonio Di Benedetto")
                          arbol-vacio
                          (crea-hoja (crea-libro "Los siete locos" "Roberto Arlt")))))
(probar "el árbol vacío es una línea"
        (listado arbol-vacio) '((0 vacio)))
(probar "una hoja y sus dos vacíos"
        (listado (crea-hoja 5)) '((0 5) (1 vacio) (1 vacio)))
(probar "un solo hijo, a la derecha"
        (listado (crea-arbol 1 arbol-vacio (crea-hoja 3)))
        '((0 1) (1 vacio) (1 3) (2 vacio) (2 vacio)))
(probar "el árbol del texto"
        (listado (ejemplo))
        '((0 6) (1 2) (2 7) (3 vacio) (3 vacio) (2 4) (3 vacio) (3 vacio)
          (1 9) (2 vacio) (2 vacio)))
(probar "los títulos"
        (listado-de-titulos (biblioteca))
        '((0 "Rayuela") (1 "Ficciones") (2 vacio) (2 vacio)
          (1 "Zama") (2 vacio) (2 "Los siete locos") (3 vacio) (3 vacio)))
(probar "los títulos de un árbol vacío"
        (listado-de-titulos arbol-vacio) '((0 vacio)))
(probar "los títulos de un libro solo"
        (listado-de-titulos (crea-hoja (crea-libro "Sur" "Varios")))
        '((0 "Sur") (1 vacio) (1 vacio)))
(probar "los renglones de una hoja"
        (renglones (listado (crea-hoja 5)))
        '("5" "  vacío" "  vacío"))
(probar "los renglones de un árbol de dos niveles"
        (renglones (listado (crea-arbol 6 (crea-hoja 7) arbol-vacio)))
        '("6" "  7" "    vacío" "    vacío" "  vacío"))
(probar "sin líneas, sin renglones"
        (renglones '()) '())
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el vacío se sigue listando como vacio"
        (listado (crea-hoja 5)) '((0 5) (1 vacio) (1 vacio)))
(probar "con nil: el árbol del texto"
        (listado (ejemplo))
        '((0 6) (1 2) (2 7) (3 vacio) (3 vacio) (2 4) (3 vacio) (3 vacio)
          (1 9) (2 vacio) (2 vacio)))
(probar "con nil: los títulos"
        (listado-de-titulos (biblioteca))
        '((0 "Rayuela") (1 "Ficciones") (2 vacio) (2 vacio)
          (1 "Zama") (2 vacio) (2 "Los siete locos") (3 vacio) (3 vacio)))
