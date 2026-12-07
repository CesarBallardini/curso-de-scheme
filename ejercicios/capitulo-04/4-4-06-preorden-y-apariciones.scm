; fuentes: UA-P08-E2
;;; propuesto
; A. Escribir preorden-nario, la lista de los valores de un árbol
; n-ario en preorden: cada nodo antes que sus hijos, y los hijos de
; izquierda a derecha; y preorden-bosque, lo mismo para un bosque.
; B. En un árbol de símbolos, escribir cadena-en-preorden, la cadena
; que resulta de pegar los nombres de los símbolos en preorden, con
; cadena-en-preorden-bosque; y simbolo-en-preorden, el símbolo de esa
; cadena. Sirven symbol->string, string-append y string->symbol.
; C. Escribir apariciones, cuántas veces aparece x como valor de un
; nodo (comparando con equal?), y apariciones-bosque, en un bosque.
; Cada pregunta, con dos funciones que se llaman entre sí.
; (simbolo-en-preorden
;   (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
;                       (crea-nodo 'c '())
;                       (crea-nodo 'b (list (crea-nodo 'd '())
;                                           (crea-nodo 'e '()))))))
;   ; ⇒ afgcbde

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; firma: (arbol-nario-de a) -> (lista-de a)
(define (preorden-nario a)
  ...)

; firma: (bosque-de a) -> (lista-de a)
(define (preorden-bosque b)
  ...)

; firma: (arbol-nario-de simbolo) -> cadena
(define (cadena-en-preorden a)
  ...)

; firma: (bosque-de simbolo) -> cadena
(define (cadena-en-preorden-bosque b)
  ...)

; firma: (arbol-nario-de simbolo) -> simbolo
(define (simbolo-en-preorden a)
  ...)

; firma: a (arbol-nario-de a) -> natural
(define (apariciones x a)
  ...)

; firma: a (bosque-de a) -> natural
(define (apariciones-bosque x b)
  ...)
;;; solucion
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; La raíz adelante, y después los valores de su bosque.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (preorden-nario a)
  (cons (nodo-valor a)
        (preorden-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> (lista-de a)
(define (preorden-bosque b)
  (if (null? b)
      '()
      (append (preorden-nario (car b))
              (preorden-bosque (cdr b)))))

; El nombre de la raíz, pegado a la cadena de su bosque.
; firma: (arbol-nario-de simbolo) -> cadena
(define (cadena-en-preorden a)
  (string-append (symbol->string (nodo-valor a))
                 (cadena-en-preorden-bosque (nodo-hijos a))))

; El bosque vacío aporta la cadena vacía, que no cambia lo que se pega.
; firma: (bosque-de simbolo) -> cadena
(define (cadena-en-preorden-bosque b)
  (if (null? b)
      ""
      (string-append (cadena-en-preorden (car b))
                     (cadena-en-preorden-bosque (cdr b)))))

; firma: (arbol-nario-de simbolo) -> simbolo
(define (simbolo-en-preorden a)
  (string->symbol (cadena-en-preorden a)))

; La raíz cuenta 1 si es x, y se suman las apariciones del bosque.
; firma: a (arbol-nario-de a) -> natural
(define (apariciones x a)
  (+ (if (equal? x (nodo-valor a)) 1 0)
     (apariciones-bosque x (nodo-hijos a))))

; firma: a (bosque-de a) -> natural
(define (apariciones-bosque x b)
  (if (null? b)
      0
      (+ (apariciones x (car b))
         (apariciones-bosque x (cdr b)))))
;;; alternativa desde-el-preorden
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; firma: (arbol-nario-de a) -> (lista-de a)
(define (preorden-nario a)
  (cons (nodo-valor a)
        (preorden-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> (lista-de a)
(define (preorden-bosque b)
  (if (null? b)
      '()
      (append (preorden-nario (car b))
              (preorden-bosque (cdr b)))))

; Los nombres de una lista de símbolos, pegados en orden.
; firma: (lista-de simbolo) -> cadena
(define (cadena-de-simbolos l)
  (if (null? l)
      ""
      (string-append (symbol->string (car l))
                     (cadena-de-simbolos (cdr l)))))

; Cuántas veces está x en una lista, como en la sección 3.4.
; firma: a (lista-de a) -> natural
(define (apariciones-en-lista x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones-en-lista x (cdr l))))
        (else (apariciones-en-lista x (cdr l)))))

; Las preguntas B y C, sobre la lista que da el preorden: el árbol se
; recorre una sola vez, en preorden-nario.
; firma: (arbol-nario-de simbolo) -> cadena
(define (cadena-en-preorden a)
  (cadena-de-simbolos (preorden-nario a)))

; firma: (bosque-de simbolo) -> cadena
(define (cadena-en-preorden-bosque b)
  (cadena-de-simbolos (preorden-bosque b)))

; firma: (arbol-nario-de simbolo) -> simbolo
(define (simbolo-en-preorden a)
  (string->symbol (cadena-en-preorden a)))

; firma: a (arbol-nario-de a) -> natural
(define (apariciones x a)
  (apariciones-en-lista x (preorden-nario a)))

; firma: a (bosque-de a) -> natural
(define (apariciones-bosque x b)
  (apariciones-en-lista x (preorden-bosque b)))
;;; pruebas
(define (arbol-de-l99)
  (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                      (crea-nodo 'c '())
                      (crea-nodo 'b (list (crea-nodo 'd '())
                                          (crea-nodo 'e '()))))))
(define (con-repetidos)
  (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 1 '())))
                     (crea-nodo 1 '())
                     (crea-nodo 3 (list (crea-nodo 2 '())
                                        (crea-nodo 1 '()))))))
(probar "A: el árbol de L-99 en preorden"
        (preorden-nario (arbol-de-l99))
        '(a f g c b d e))
(probar "A: una hoja sola"
        (preorden-nario (crea-nodo 'c '()))
        '(c))
(probar "A: un árbol de números"
        (preorden-nario
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '())
                                              (crea-nodo 4 '())
                                              (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        '(5 3 1 4 2 8 6 7))
(probar "A: el bosque vacío"
        (preorden-bosque '())
        '())
(probar "A: un bosque de dos árboles"
        (preorden-bosque (list (crea-nodo 'x (list (crea-nodo 'y '())))
                               (crea-nodo 'z '())))
        '(x y z))
(probar "B: el árbol de L-99, en un símbolo"
        (simbolo-en-preorden (arbol-de-l99))
        'afgcbde)
(probar "B: el árbol de L-99, como cadena"
        (cadena-en-preorden (arbol-de-l99))
        "afgcbde")
(probar "B: una hoja da su propio símbolo"
        (simbolo-en-preorden (crea-nodo 'sol '()))
        'sol)
(probar "B: símbolos de varias letras"
        (simbolo-en-preorden
         (crea-nodo 'casa (list (crea-nodo 'de '())
                                (crea-nodo 'piedra (list (crea-nodo 'gris '()))))))
        'casadepiedragris)
(probar "B: el bosque vacío da la cadena vacía"
        (cadena-en-preorden-bosque '())
        "")
(probar "C: el 1 aparece cuatro veces"
        (apariciones 1 (con-repetidos))
        4)
(probar "C: el 2 aparece dos veces"
        (apariciones 2 (con-repetidos))
        2)
(probar "C: un valor que no está"
        (apariciones 9 (con-repetidos))
        0)
(probar "C: la raíz también cuenta"
        (apariciones 'a (arbol-de-l99))
        1)
(probar "C: cadenas, comparadas con equal?"
        (apariciones "sí" (crea-nodo "sí" (list (crea-nodo "no" '()) (crea-nodo "sí" '()))))
        2)
(probar "C: en el bosque vacío no aparece nada"
        (apariciones-bosque 'a '())
        0)
(probar "C: en un bosque de dos hojas iguales"
        (apariciones-bosque 'x (list (crea-nodo 'x '()) (crea-nodo 'x '())))
        2)
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: el preorden del árbol de L-99"
        (preorden-nario (arbol-de-l99))
        '(a f g c b d e))
(probar "con otra representación: el símbolo del árbol de L-99"
        (simbolo-en-preorden (arbol-de-l99))
        'afgcbde)
(probar "con otra representación: el 1 aparece cuatro veces"
        (apariciones 1 (con-repetidos))
        4)
