; fuentes: MIC-7.2.i, MIC-7.2.ii, MIC-10.5
;;; propuesto
; Árboles binarios de números, con la barrera de la sección.
; A. arboles-iguales?: si dos árboles tienen la misma forma y los mismos
;    valores en los mismos lugares, sin usar equal? (los valores se
;    comparan con =). Verificar compara también un árbol escrito con ()
;    con el mismo árbol escrito con nil.
; B. subarbol?: si el árbol s es un subárbol de a: a mismo, o uno de los
;    árboles que cuelgan de sus nodos, entero hasta las hojas. El árbol
;    vacío es subárbol de cualquier árbol.
; C. valores-de-mayor-a-menor: en un árbol de búsqueda, sus valores de
;    mayor a menor: el recorrido que visita el derecho, la raíz y el
;    izquierdo.
; (subarbol? (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;            (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                        (crea-hoja 9)))        ; ⇒ #t
; (valores-de-mayor-a-menor
;  (crea-arbol 6 (crea-arbol 3 (crea-hoja 1) (crea-hoja 4))
;              (crea-arbol 8 arbol-vacio (crea-hoja 9)))) ; ⇒ (9 8 6 4 3 1)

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

; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (arboles-iguales? a b)
  ...)

; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (subarbol? s a)
  ...)

; firma: (arbol-de numero) -> (lista-de numero)
(define (valores-de-mayor-a-menor a)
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

; Los dos vacíos, o los dos nodos, con raíces iguales y los hijos
; iguales dos a dos.
; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (arboles-iguales? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (= (arbol-raiz a) (arbol-raiz b))
                   (arboles-iguales? (arbol-izq a) (arbol-izq b))
                   (arboles-iguales? (arbol-der a) (arbol-der b))))))

; s es subárbol de a si es igual a a, o si es subárbol de alguno de sus
; dos hijos.
; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (subarbol? s a)
  (or (arboles-iguales? s a)
      (and (not (arbol-vacio? a))
           (or (subarbol? s (arbol-izq a))
               (subarbol? s (arbol-der a))))))

; El inorden con los hijos al revés: primero el derecho, donde están los
; mayores, después la raíz, y al final el izquierdo.
; firma: (arbol-de numero) -> (lista-de numero)
(define (valores-de-mayor-a-menor a)
  (if (arbol-vacio? a)
      '()
      (append (valores-de-mayor-a-menor (arbol-der a))
              (cons (arbol-raiz a)
                    (valores-de-mayor-a-menor (arbol-izq a))))))
;;; alternativa con-espejo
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

; Los dos vacíos, o los dos nodos, con raíces iguales y los hijos
; iguales dos a dos.
; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (arboles-iguales? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (= (arbol-raiz a) (arbol-raiz b))
                   (arboles-iguales? (arbol-izq a) (arbol-izq b))
                   (arboles-iguales? (arbol-der a) (arbol-der b))))))

; s es subárbol de a si es igual a a, o si es subárbol de alguno de sus
; dos hijos.
; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (subarbol? s a)
  (or (arboles-iguales? s a)
      (and (not (arbol-vacio? a))
           (or (subarbol? s (arbol-izq a))
               (subarbol? s (arbol-der a))))))

; El espejo de 4-2-espejo.
; firma: (arbol-de a) -> (arbol-de a)
(define (espejo a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (arbol-raiz a)
                  (espejo (arbol-der a))
                  (espejo (arbol-izq a)))))

; El inorden de 4-2-recorridos.
; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; En el espejo, los mayores quedan a la izquierda: su inorden va de
; mayor a menor.
; firma: (arbol-de numero) -> (lista-de numero)
(define (valores-de-mayor-a-menor a)
  (inorden (espejo a)))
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

; Los dos vacíos, o los dos nodos, con raíces iguales y los hijos
; iguales dos a dos.
; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (arboles-iguales? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (= (arbol-raiz a) (arbol-raiz b))
                   (arboles-iguales? (arbol-izq a) (arbol-izq b))
                   (arboles-iguales? (arbol-der a) (arbol-der b))))))

; s es subárbol de a si es igual a a, o si es subárbol de alguno de sus
; dos hijos.
; firma: (arbol-de numero) (arbol-de numero) -> booleano
(define (subarbol? s a)
  (or (arboles-iguales? s a)
      (and (not (arbol-vacio? a))
           (or (subarbol? s (arbol-izq a))
               (subarbol? s (arbol-der a))))))

; Recorre de menor a mayor, en el orden de lectura, y pone cada valor
; delante de los ya visitados: quedan de mayor a menor, sin append.
; firma: (arbol-de numero) (lista-de numero) -> (lista-de numero)
(define (de-mayor-a-menor-sobre a visitados)
  (if (arbol-vacio? a)
      visitados
      (de-mayor-a-menor-sobre (arbol-der a)
                              (cons (arbol-raiz a)
                                    (de-mayor-a-menor-sobre (arbol-izq a)
                                                            visitados)))))

; firma: (arbol-de numero) -> (lista-de numero)
(define (valores-de-mayor-a-menor a)
  (de-mayor-a-menor-sobre a '()))
;;; pruebas
(define del-texto
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(define de-busqueda
  (crea-arbol 6
              (crea-arbol 3 (crea-hoja 1) (crea-hoja 4))
              (crea-arbol 8 arbol-vacio (crea-hoja 9))))
(probar "iguales: dos árboles armados por separado"
        (arboles-iguales? del-texto
                          (crea-arbol 6
                                      (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                      (crea-hoja 9)))
        #t)
(probar "iguales: los dos vacíos"
        (arboles-iguales? arbol-vacio arbol-vacio) #t)
(probar "iguales: el vacío y una hoja"
        (arboles-iguales? arbol-vacio (crea-hoja 0)) #f)
(probar "iguales: la misma forma, un valor distinto"
        (arboles-iguales? del-texto
                          (crea-arbol 6
                                      (crea-arbol 2 (crea-hoja 7) (crea-hoja 5))
                                      (crea-hoja 9)))
        #f)
(probar "iguales: los mismos valores, el hijo del otro lado"
        (arboles-iguales? (crea-arbol 2 (crea-hoja 1) arbol-vacio)
                          (crea-arbol 2 arbol-vacio (crea-hoja 1)))
        #f)
(probar "iguales: un árbol y su espejo"
        (arboles-iguales? (crea-arbol 1 (crea-hoja 2) (crea-hoja 3))
                          (crea-arbol 1 (crea-hoja 3) (crea-hoja 2)))
        #f)
(probar "subárbol: un subárbol interior"
        (subarbol? (crea-arbol 2 (crea-hoja 7) (crea-hoja 4)) del-texto) #t)
(probar "subárbol: una hoja"
        (subarbol? (crea-hoja 4) del-texto) #t)
(probar "subárbol: el árbol entero"
        (subarbol? del-texto del-texto) #t)
(probar "subárbol: el vacío está en cualquier árbol"
        (subarbol? arbol-vacio del-texto) #t)
(probar "subárbol: la parte de arriba de un subárbol no alcanza"
        (subarbol? (crea-arbol 2 (crea-hoja 7) arbol-vacio) del-texto) #f)
(probar "subárbol: un valor que está, pero no como hoja"
        (subarbol? (crea-hoja 2) del-texto) #f)
(probar "subárbol: nada que no sea vacío está en el vacío"
        (subarbol? (crea-hoja 9) arbol-vacio) #f)
(probar "mayor a menor: un árbol de búsqueda"
        (valores-de-mayor-a-menor de-busqueda) '(9 8 6 4 3 1))
(probar "mayor a menor: el árbol vacío"
        (valores-de-mayor-a-menor arbol-vacio) '())
(probar "mayor a menor: una hoja"
        (valores-de-mayor-a-menor (crea-hoja 5)) '(5))
(probar "mayor a menor: una cadena hacia la izquierda"
        (valores-de-mayor-a-menor
         (crea-arbol 30 (crea-arbol 20 (crea-hoja 10) arbol-vacio) arbol-vacio))
        '(30 20 10))
(probar "mayor a menor: es el inorden al revés, aunque el árbol no sea de búsqueda"
        (valores-de-mayor-a-menor del-texto) '(9 6 4 2 7))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: un subárbol interior"
        (subarbol? (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                   (crea-arbol 6
                               (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                               (crea-hoja 9)))
        #t)
(probar "con nil: los mismos valores, el hijo del otro lado"
        (arboles-iguales? (crea-arbol 2 (crea-hoja 1) arbol-vacio)
                          (crea-arbol 2 arbol-vacio (crea-hoja 1)))
        #f)
(probar "con nil: de mayor a menor"
        (valores-de-mayor-a-menor
         (crea-arbol 6
                     (crea-arbol 3 (crea-hoja 1) (crea-hoja 4))
                     (crea-arbol 8 arbol-vacio (crea-hoja 9))))
        '(9 8 6 4 3 1))
(define (arbol-vacio? a)
  (or (null? a) (eq? a 'nil)))
(probar "las dos notaciones a la vez: el árbol del texto con () y con nil"
        (arboles-iguales? del-texto
                          (crea-arbol 6
                                      (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                      (crea-hoja 9)))
        #t)
(probar "las dos notaciones a la vez: un subárbol con nil en el árbol con ()"
        (subarbol? (crea-arbol 2 (crea-hoja 7) (crea-hoja 4)) del-texto)
        #t)
