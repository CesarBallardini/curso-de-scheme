; fuentes: CA-13.20, CA-13.21, CA-13.24, CA-ej-bst-list-by-key
;;; propuesto
; Un árbol de búsqueda de registros se ordena por una clave: la clave
; de cada registro la da la función clave (libro-anio, libro-titulo,
; car…), y menor? es un menor estricto entre claves (<, string<?, >…).
; Dos registros distintos pueden tener la misma clave, y los dos se
; guardan: el inorden da las claves de menor a mayor, y los registros de
; una misma clave, en el orden en que se insertaron. En los árboles de
; A, además, las claves del izquierdo son menores que la de la raíz, y
; las del derecho, mayores o iguales.
; A. insertado-por-clave: el árbol a con el registro x agregado (una
;    clave igual a la de la raíz va a la derecha); insertados-por-clave:
;    a con los registros de una lista agregados en el orden de la lista;
;    ordenados-por-clave: los registros de una lista ordenados por su
;    clave, con un árbol y su inorden.
; B. registros-con-clave: los registros del árbol cuya clave es k, en
;    preorden. comparacion recibe k y un registro, y devuelve <, = o >,
;    como comparacion-de-anios; con =, se siguen los dos subárboles.
; C. (3) La inserción rojinegra de 4-3-12, con menor? y clave:
;    insertado-en-rojo-por-clave, con el nodo nuevo rojo y cada nodo
;    del camino rearmado con balanceado. insertado-rn-por-clave, que
;    pinta la raíz de negro, ya está escrita. Una clave igual a la de
;    la raíz también va a la derecha.
; (ordenados-por-clave < libro-anio
;   (list (crea-libro "La tregua" 1960) (crea-libro "Zama" 1956)))
; ; ⇒ ((libro "Zama" 1956) (libro "La tregua" 1960))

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

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; Un libro: (libro titulo anio).
; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

; Dónde va un año respecto del año de un libro: <, = o >. Es la de
; 4-3-06; en B se pasa como argumento.
; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; firma: (c c -> booleano) (a -> c) a (arbol-de a) -> (arbol-de a)
(define (insertado-por-clave menor? clave x a)
  ...)

; firma: (c c -> booleano) (a -> c) (lista-de a) (arbol-de a) -> (arbol-de a)
(define (insertados-por-clave menor? clave lista a)
  ...)

; firma: (c c -> booleano) (a -> c) (lista-de a) -> (lista-de a)
(define (ordenados-por-clave menor? clave lista)
  ...)

; firma: (c a -> simbolo) c (arbol-de a) -> (lista-de a)
(define (registros-con-clave comparacion k a)
  ...)

; La barrera de los árboles rojinegros de 4-3-12: (color valor izq der).
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; balanceado, de 4-3-12: un negro con un hijo rojo que tiene un hijo
; rojo se reacomoda en un rojo con dos hijos negros. No compara
; valores: solo los mueve, y sirve igual para cualquier registro.
; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-en-rojo-por-clave menor? clave x a)
  ...)

; Al final, la raíz se pinta de negro.
; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-rn-por-clave menor? clave x a)
  (let ((t (insertado-en-rojo-por-clave menor? clave x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))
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

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; Un libro: (libro titulo anio).
; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

; Dónde va un año respecto del año de un libro: <, = o >. Es la de
; 4-3-06; en B se pasa como argumento.
; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; insertado de 4.3, con dos cambios: las claves se comparan con menor?
; y se sacan con clave, y una clave igual no se descarta, va a la
; derecha.
; firma: (c c -> booleano) (a -> c) a (arbol-de a) -> (arbol-de a)
(define (insertado-por-clave menor? clave x a)
  (cond ((arbol-vacio? a) (crea-hoja x))
        ((menor? (clave x) (clave (arbol-raiz a)))
         (crea-arbol (arbol-raiz a)
                     (insertado-por-clave menor? clave x (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (insertado-por-clave menor? clave x (arbol-der a))))))

; firma: (c c -> booleano) (a -> c) (lista-de a) (arbol-de a) -> (arbol-de a)
(define (insertados-por-clave menor? clave lista a)
  (if (null? lista)
      a
      (insertados-por-clave menor? clave (cdr lista)
                            (insertado-por-clave menor? clave (car lista) a))))

; firma: (c c -> booleano) (a -> c) (lista-de a) -> (lista-de a)
(define (ordenados-por-clave menor? clave lista)
  (inorden (insertados-por-clave menor? clave lista arbol-vacio)))

; libros-del-anio de 4-3-06, con la comparación como argumento.
; firma: (c a -> simbolo) c (arbol-de a) -> (lista-de a)
(define (registros-con-clave comparacion k a)
  (if (arbol-vacio? a)
      '()
      (case (comparacion k (arbol-raiz a))
        ((<) (registros-con-clave comparacion k (arbol-izq a)))
        ((>) (registros-con-clave comparacion k (arbol-der a)))
        (else (cons (arbol-raiz a)
                    (append (registros-con-clave comparacion k (arbol-izq a))
                            (registros-con-clave comparacion k (arbol-der a))))))))

; La barrera de los árboles rojinegros de 4-3-12: (color valor izq der).
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; balanceado, de 4-3-12: un negro con un hijo rojo que tiene un hijo
; rojo se reacomoda en un rojo con dos hijos negros. No compara
; valores: solo los mueve, y sirve igual para cualquier registro.
; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; insertado-en-rojo de 4-3-12, con menor? y clave.
; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-en-rojo-por-clave menor? clave x a)
  (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
        ((menor? (clave x) (clave (rn-valor a)))
         (balanceado (rn-color a) (rn-valor a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-izq a))
                     (rn-der a)))
        (else
         (balanceado (rn-color a) (rn-valor a)
                     (rn-izq a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-der a))))))

; Al final, la raíz se pinta de negro.
; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-rn-por-clave menor? clave x a)
  (let ((t (insertado-en-rojo-por-clave menor? clave x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))
;;; alternativa con-auxiliar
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

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; Un libro: (libro titulo anio).
; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

; Dónde va un año respecto del año de un libro: <, = o >. Es la de
; 4-3-06; en B se pasa como argumento.
; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; menor? y clave no cambian de una llamada a otra: un auxiliar interno
; los ve, y recibe solo el árbol.
; firma: (c c -> booleano) (a -> c) a (arbol-de a) -> (arbol-de a)
(define (insertado-por-clave menor? clave x a)
  (define (con-x a)
    (cond ((arbol-vacio? a) (crea-hoja x))
          ((menor? (clave x) (clave (arbol-raiz a)))
           (crea-arbol (arbol-raiz a) (con-x (arbol-izq a)) (arbol-der a)))
          (else
           (crea-arbol (arbol-raiz a) (arbol-izq a) (con-x (arbol-der a))))))
  (con-x a))

; firma: (c c -> booleano) (a -> c) (lista-de a) (arbol-de a) -> (arbol-de a)
(define (insertados-por-clave menor? clave lista a)
  (if (null? lista)
      a
      (insertados-por-clave menor? clave (cdr lista)
                            (insertado-por-clave menor? clave (car lista) a))))

; firma: (c c -> booleano) (a -> c) (lista-de a) -> (lista-de a)
(define (ordenados-por-clave menor? clave lista)
  (inorden (insertados-por-clave menor? clave lista arbol-vacio)))

; Sin append, como libros-del-anio-sobre de 4-3-06: los registros del
; árbol se ponen delante de resto.
; firma: (c a -> simbolo) c (arbol-de a) -> (lista-de a)
(define (registros-con-clave comparacion k a)
  (define (sobre a resto)
    (if (arbol-vacio? a)
        resto
        (case (comparacion k (arbol-raiz a))
          ((<) (sobre (arbol-izq a) resto))
          ((>) (sobre (arbol-der a) resto))
          (else (cons (arbol-raiz a)
                      (sobre (arbol-izq a) (sobre (arbol-der a) resto)))))))
  (sobre a '()))

; La barrera de los árboles rojinegros de 4-3-12: (color valor izq der).
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; balanceado, de 4-3-12: un negro con un hijo rojo que tiene un hijo
; rojo se reacomoda en un rojo con dos hijos negros. No compara
; valores: solo los mueve, y sirve igual para cualquier registro.
; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; El mismo auxiliar interno para la rojinegra.
; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-en-rojo-por-clave menor? clave x a)
  (define (con-x a)
    (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
          ((menor? (clave x) (clave (rn-valor a)))
           (balanceado (rn-color a) (rn-valor a) (con-x (rn-izq a)) (rn-der a)))
          (else
           (balanceado (rn-color a) (rn-valor a) (rn-izq a) (con-x (rn-der a))))))
  (con-x a))

; Al final, la raíz se pinta de negro.
; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-rn-por-clave menor? clave x a)
  (let ((t (insertado-en-rojo-por-clave menor? clave x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))
;;; pruebas
(define tregua (crea-libro "La tregua" 1960))
(define zama (crea-libro "Zama" 1956))
(define hijo (crea-libro "Hijo de hombre" 1960))
(define rios (crea-libro "Los ríos profundos" 1958))
(define astillero (crea-libro "El astillero" 1961))
(define balun (crea-libro "Balún Canán" 1957))
(define heroes (crea-libro "Sobre héroes y tumbas" 1961))
(define ciudad (crea-libro "La ciudad y los perros" 1963))
(define biblioteca (list tregua zama hijo rios astillero balun heroes ciudad))
(define (identidad x) x)
(define (comparacion-de-numeros k x)
  (cond ((< k x) '<) ((= k x) '=) (else '>)))
(define (comparacion-de-titulos titulo l)
  (cond ((string<? titulo (libro-titulo l)) '<)
        ((string=? titulo (libro-titulo l)) '=)
        (else '>)))
(define por-anio (insertados-por-clave < libro-anio biblioteca arbol-vacio))
(define por-titulo (insertados-por-clave string<? libro-titulo biblioteca arbol-vacio))

(probar "A: en el árbol vacío, una hoja" (insertado-por-clave < libro-anio zama arbol-vacio) (crea-hoja zama))
(probar "A: tres libros, uno de año repetido"
        (insertados-por-clave < libro-anio (list tregua zama hijo) arbol-vacio)
        (crea-arbol tregua (crea-hoja zama) (crea-hoja hijo)))
(probar "A: el primero de la lista queda en la raíz" (arbol-raiz por-anio) tregua)
(probar "A: por año, los del mismo año en el orden de la lista"
        (ordenados-por-clave < libro-anio biblioteca)
        (list zama balun rios tregua hijo astillero heroes ciudad))
(probar "A: por título" (ordenados-por-clave string<? libro-titulo biblioteca)
        (list balun astillero hijo ciudad tregua rios heroes zama))
(probar "A: de mayor a menor año, con >"
        (ordenados-por-clave > libro-anio biblioteca)
        (list ciudad astillero heroes tregua hijo rios balun zama))
(probar "A: números, con los repetidos" (ordenados-por-clave < identidad '(5 3 8 3 1)) '(1 3 3 5 8))
(probar "A: pares, por el cdr"
        (ordenados-por-clave < cdr '((ana . 31) (beto . 25) (caro . 31) (dani . 19)))
        '((dani . 19) (beto . 25) (ana . 31) (caro . 31)))
(probar "A: la lista vacía" (ordenados-por-clave < libro-anio '()) '())
(probar-error "A: una clave que no se puede comparar" (insertado-por-clave < identidad "diez" (crea-hoja 10)))

(probar "B: dos del mismo año, en preorden" (registros-con-clave comparacion-de-anios 1960 por-anio) (list tregua hijo))
(probar "B: otros dos" (registros-con-clave comparacion-de-anios 1961 por-anio) (list astillero heroes))
(probar "B: uno solo" (registros-con-clave comparacion-de-anios 1956 por-anio) (list zama))
(probar "B: ninguno" (registros-con-clave comparacion-de-anios 1999 por-anio) '())
(probar "B: el árbol vacío" (registros-con-clave comparacion-de-anios 1960 arbol-vacio) '())
(probar "B: por título" (registros-con-clave comparacion-de-titulos "Zama" por-titulo) (list zama))
(probar "B: números repetidos"
        (registros-con-clave comparacion-de-numeros 3 (insertados-por-clave < identidad '(5 3 8 3 1) arbol-vacio))
        '(3 3))
(probar "B: con =, también se busca a la izquierda"
        (registros-con-clave comparacion-de-anios 1960
                             (crea-arbol tregua (crea-hoja hijo) (crea-hoja ciudad)))
        (list tregua hijo))

(define (negro? a)
  (not (rojo? a)))
(define (sin-rojos-seguidos? a)
  (or (rn-vacio? a)
      (and (not (and (rojo? a)
                     (or (rojo? (rn-izq a)) (rojo? (rn-der a)))))
           (sin-rojos-seguidos? (rn-izq a))
           (sin-rojos-seguidos? (rn-der a)))))
(define (altura-negra a)
  (if (rn-vacio? a)
      0
      (let ((izq (altura-negra (rn-izq a)))
            (der (altura-negra (rn-der a))))
        (and izq der (= izq der) (+ izq (if (negro? a) 1 0))))))
(define (rojinegro? a)
  (and (negro? a) (sin-rojos-seguidos? a) (if (altura-negra a) #t #f)))
(define (inorden-rn a)
  (if (rn-vacio? a)
      '()
      (append (inorden-rn (rn-izq a)) (cons (rn-valor a) (inorden-rn (rn-der a))))))
(define (altura-rn a)
  (if (rn-vacio? a)
      -1
      (+ 1 (max (altura-rn (rn-izq a)) (altura-rn (rn-der a))))))
(define (insertados-rn menor? clave lista a)
  (if (null? lista)
      a
      (insertados-rn menor? clave (cdr lista) (insertado-rn-por-clave menor? clave (car lista) a))))

(probar "C: tres números, como en 4-3-12"
        (insertados-rn < identidad '(40 20 10) rn-vacio)
        '(negro 20 (negro 10 () ()) (negro 40 () ())))
(probar "C: seis números, como en 4-3-12"
        (insertados-rn < identidad '(40 20 10 30 35 50) rn-vacio)
        '(negro 20 (negro 10 () ()) (rojo 35 (negro 30 () ()) (negro 40 () (rojo 50 () ())))))
(probar "C: con >, el árbol al revés"
        (insertados-rn > identidad '(40 20 10) rn-vacio)
        '(negro 20 (negro 40 () ()) (negro 10 () ())))
(probar "C: libros por año: rojinegro y en orden"
        (let ((a (insertados-rn < libro-anio biblioteca rn-vacio)))
          (list (rojinegro? a) (inorden-rn a)))
        (list #t (list zama balun rios tregua hijo astillero heroes ciudad)))
(probar "C: 31 números en orden: rojinegro y de altura 4"
        (let ((a (insertados-rn < identidad '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
                                             21 22 23 24 25 26 27 28 29 30 31)
                                rn-vacio)))
          (list (rojinegro? a) (altura-rn a)))
        '(#t 4))
(probar "C: quince pares con la misma clave, en el orden de la lista"
        (let ((a (insertados-rn < cdr (map (lambda (i) (cons i 7))
                                          '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15))
                                rn-vacio)))
          (list (rojinegro? a) (map car (inorden-rn a))))
        '(#t (1 2 3 4 5 6 7 8 9 10 11 12 13 14 15)))
(probar-error "C: una clave que no se puede comparar"
              (insertado-rn-por-clave < identidad "diez" (insertado-rn-por-clave < identidad 10 rn-vacio)))
