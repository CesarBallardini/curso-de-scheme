; fuentes: CA-8.4
;;; propuesto
; inorden-sobre: el inorden de a (el izquierdo, la raíz, el derecho),
; puesto delante de la lista resto. Escribirla sin append ni
; concatenada, como preorden-sobre de la sección, y escribir inorden
; con ella.
; (inorden-sobre (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                            (crea-hoja 9))
;                '(fin))                        ; ⇒ (7 2 4 6 9 fin)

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

; firma: (arbol-de a) (lista-de a) -> (lista-de a)
(define (inorden-sobre a resto)
  ...)

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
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

; De atrás para adelante: el derecho sobre resto, la raíz delante de
; eso, y el izquierdo sobre todo lo anterior.
; firma: (arbol-de a) (lista-de a) -> (lista-de a)
(define (inorden-sobre a resto)
  (if (arbol-vacio? a)
      resto
      (inorden-sobre (arbol-izq a)
                     (cons (arbol-raiz a)
                           (inorden-sobre (arbol-der a) resto)))))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (inorden-sobre a '()))
;;; alternativa al-reves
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

; invertida-sobre, del ejercicio 3-7-01: la reversa de l delante de
; acumulada.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; Recorre en el orden de lectura, de izquierda a derecha, y pone cada
; valor delante de visitados: la lista sale al revés, con el último
; valor del inorden primero.
; firma: (arbol-de a) (lista-de a) -> (lista-de a)
(define (inorden-al-reves-sobre a visitados)
  (if (arbol-vacio? a)
      visitados
      (inorden-al-reves-sobre (arbol-der a)
                              (cons (arbol-raiz a)
                                    (inorden-al-reves-sobre (arbol-izq a)
                                                            visitados)))))

; firma: (arbol-de a) (lista-de a) -> (lista-de a)
(define (inorden-sobre a resto)
  (invertida-sobre (inorden-al-reves-sobre a '()) resto))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (inorden-sobre a '()))
;;; pruebas
(define del-texto
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(define de-busqueda
  (crea-arbol 6
              (crea-arbol 3 (crea-hoja 1) (crea-hoja 4))
              (crea-arbol 8 arbol-vacio (crea-hoja 9))))
(probar "inorden-sobre: el árbol del texto delante de (fin)"
        (inorden-sobre del-texto '(fin)) '(7 2 4 6 9 fin))
(probar "inorden-sobre: el árbol vacío deja resto como está"
        (inorden-sobre arbol-vacio '(a b)) '(a b))
(probar "inorden-sobre: una hoja va delante de resto"
        (inorden-sobre (crea-hoja 5) '(6 7)) '(5 6 7))
(probar "inorden: el árbol del texto"
        (inorden del-texto) '(7 2 4 6 9))
(probar "inorden: el árbol vacío"
        (inorden arbol-vacio) '())
(probar "inorden: un árbol de búsqueda sale ordenado"
        (inorden de-busqueda) '(1 3 4 6 8 9))
(probar "inorden: una cadena hacia la izquierda"
        (inorden (crea-arbol 'd
                             (crea-arbol 'c (crea-arbol 'b (crea-hoja 'a) arbol-vacio)
                                         arbol-vacio)
                             arbol-vacio))
        '(a b c d))
(probar "inorden: una cadena hacia la derecha"
        (inorden (crea-arbol 1 arbol-vacio
                             (crea-arbol 2 arbol-vacio (crea-hoja 3))))
        '(1 2 3))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol del texto"
        (inorden (crea-arbol 6
                             (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                             (crea-hoja 9)))
        '(7 2 4 6 9))
(probar "con nil: delante de resto"
        (inorden-sobre (crea-arbol 3 (crea-hoja 1) arbol-vacio) '(5))
        '(1 3 5))
(probar "con nil: el árbol vacío"
        (inorden arbol-vacio) '())
