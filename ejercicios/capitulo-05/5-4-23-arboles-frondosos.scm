; fuentes: CS2500-F14-Ex2-6
;;; propuesto
; Un árbol binario es frondoso si cada nodo que no es una hoja tiene sus
; dos hijos. Con la barrera de la sección 4.2: una hoja es (crea-hoja 'x),
; y un nodo interno, (crea-arbol 'x i d) con i y d frondosos, no vacíos.
; El árbol vacío no es frondoso.
; A. frondosos: todos los árboles frondosos de n hojas (n >= 0). En
;    orden: primero los que tienen 1 hoja a la izquierda, después 2, y
;    así hasta n - 1; para cada reparto, en el orden de
;    arboles-con-hijos.
; B. frondoso?: si el árbol a es frondoso.
; C. frondosos-filtrados: la misma lista que A, generando con
;    arboles-de todos los árboles de la cantidad de nodos que tiene un
;    frondoso de n hojas, y filtrando con frondoso?.
; (frondosos 2)            ; ⇒ ((x (x () ()) (x () ())))
; (frondoso? (crea-arbol 'x (crea-hoja 'x) arbol-vacio))      ; ⇒ #f
; (length (frondosos 4))   ; ⇒ 5

; La barrera de la sección 4.2, y hoja?, del ejemplo 4-2-medir.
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

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar, de
; la 5.4.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; arboles-con-hijos y arboles-de, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (arboles-de n)
  (if (= n 0)
      (list arbol-vacio)
      (mapeo-aplanado (lambda (i)
                        (arboles-con-hijos (arboles-de i)
                                           (arboles-de (- n 1 i))))
                      (intervalo 0 (- n 1)))))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos n)
  ...)

; firma: (arbol-de a) -> booleano
(define (frondoso? a)
  ...)

; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos-filtrados n)
  ...)
;;; solucion
; La barrera de la sección 4.2, y hoja?, del ejemplo 4-2-medir.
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

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar, de
; la 5.4.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; arboles-con-hijos y arboles-de, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (arboles-de n)
  (if (= n 0)
      (list arbol-vacio)
      (mapeo-aplanado (lambda (i)
                        (arboles-con-hijos (arboles-de i)
                                           (arboles-de (- n 1 i))))
                      (intervalo 0 (- n 1)))))

; Con una hoja, solo la hoja. Con n >= 2, la raíz es un nodo interno, y
; las n hojas se reparten entre los dos hijos: i a la izquierda y n - i
; a la derecha, con i de 1 a n - 1 (ninguno de los dos queda sin hojas).
; Con 0 hojas, ninguno.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos n)
  (cond ((= n 0) '())
        ((= n 1) (list (crea-hoja 'x)))
        (else (mapeo-aplanado (lambda (i)
                                (arboles-con-hijos (frondosos i)
                                                   (frondosos (- n i))))
                              (intervalo 1 (- n 1))))))

; El vacío no es frondoso; una hoja sí; un nodo interno, si sus dos
; hijos son frondosos (y por eso, no vacíos).
; firma: (arbol-de a) -> booleano
(define (frondoso? a)
  (and (not (arbol-vacio? a))
       (or (hoja? a)
           (and (frondoso? (arbol-izq a))
                (frondoso? (arbol-der a))))))

; Un frondoso de n hojas tiene n - 1 nodos internos: 2n - 1 nodos. Se
; generan todos los árboles de esa cantidad y se filtran.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos-filtrados n)
  (if (= n 0)
      '()
      (filtrar frondoso? (arboles-de (- (* 2 n) 1)))))
;;; alternativa por-cuenta
; Todo árbol binario tiene una hoja más que nodos con dos hijos. Si
; ningún nodo tiene un solo hijo, los nodos son 2·hojas - 1; un nodo con
; un solo hijo suma uno más. frondoso? compara las dos cuentas, y el
; vacío (0 nodos, 0 hojas) no la cumple.
; La barrera de la sección 4.2, y hoja?, del ejemplo 4-2-medir.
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

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar, de
; la 5.4.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; arboles-con-hijos y arboles-de, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (arboles-de n)
  (if (= n 0)
      (list arbol-vacio)
      (mapeo-aplanado (lambda (i)
                        (arboles-con-hijos (arboles-de i)
                                           (arboles-de (- n 1 i))))
                      (intervalo 0 (- n 1)))))

; Con una hoja, solo la hoja. Con n >= 2, la raíz es un nodo interno, y
; las n hojas se reparten entre los dos hijos: i a la izquierda y n - i
; a la derecha, con i de 1 a n - 1 (ninguno de los dos queda sin hojas).
; Con 0 hojas, ninguno.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos n)
  (cond ((= n 0) '())
        ((= n 1) (list (crea-hoja 'x)))
        (else (mapeo-aplanado (lambda (i)
                                (arboles-con-hijos (frondosos i)
                                                   (frondosos (- n i))))
                              (intervalo 1 (- n 1))))))

; cantidad-nodos, del ejemplo 5-4-arboles-balanceados; cantidad-hojas,
; del ejercicio 4-2-01.
; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1 (cantidad-nodos (arbol-izq a)) (cantidad-nodos (arbol-der a)))))

; firma: (arbol-de a) -> natural
(define (cantidad-hojas a)
  (cond ((arbol-vacio? a) 0)
        ((hoja? a) 1)
        (else (+ (cantidad-hojas (arbol-izq a))
                 (cantidad-hojas (arbol-der a))))))

; firma: (arbol-de a) -> booleano
(define (frondoso? a)
  (= (cantidad-nodos a) (- (* 2 (cantidad-hojas a)) 1)))

; Un frondoso de n hojas tiene n - 1 nodos internos: 2n - 1 nodos. Se
; generan todos los árboles de esa cantidad y se filtran.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos-filtrados n)
  (if (= n 0)
      '()
      (filtrar frondoso? (arboles-de (- (* 2 n) 1)))))
;;; alternativa completando-arboles
; Un frondoso de n hojas es un árbol cualquiera de n - 1 nodos (sus
; nodos internos) completado: cada lugar vacío se cambia por una hoja.
; Por eso hay tantos frondosos de n hojas como árboles de n - 1 nodos, y
; salen en el mismo orden.
; La barrera de la sección 4.2, y hoja?, del ejemplo 4-2-medir.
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

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar, de
; la 5.4.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; arboles-con-hijos y arboles-de, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (arboles-de n)
  (if (= n 0)
      (list arbol-vacio)
      (mapeo-aplanado (lambda (i)
                        (arboles-con-hijos (arboles-de i)
                                           (arboles-de (- n 1 i))))
                      (intervalo 0 (- n 1)))))

; firma: (arbol-de simbolo) -> (arbol-de simbolo)
(define (completado a)
  (if (arbol-vacio? a)
      (crea-hoja 'x)
      (crea-arbol 'x (completado (arbol-izq a)) (completado (arbol-der a)))))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos n)
  (if (= n 0)
      '()
      (map completado (arboles-de (- n 1)))))

; El vacío no es frondoso; una hoja sí; un nodo interno, si sus dos
; hijos son frondosos (y por eso, no vacíos).
; firma: (arbol-de a) -> booleano
(define (frondoso? a)
  (and (not (arbol-vacio? a))
       (or (hoja? a)
           (and (frondoso? (arbol-izq a))
                (frondoso? (arbol-der a))))))

; Un frondoso de n hojas tiene n - 1 nodos internos: 2n - 1 nodos. Se
; generan todos los árboles de esa cantidad y se filtran.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (frondosos-filtrados n)
  (if (= n 0)
      '()
      (filtrar frondoso? (arboles-de (- (* 2 n) 1)))))
;;; pruebas
(probar "A: sin hojas, ninguno" (frondosos 0) '())
(probar "A: una hoja" (frondosos 1) '((x () ())))
(probar "A: dos hojas" (frondosos 2) '((x (x () ()) (x () ()))))
(probar "A: tres hojas, en orden"
        (frondosos 3)
        '((x (x () ()) (x (x () ()) (x () ())))
          (x (x (x () ()) (x () ())) (x () ()))))
(probar "A: cuatro hojas, en orden"
        (frondosos 4)
        '((x (x () ()) (x (x () ()) (x (x () ()) (x () ()))))
          (x (x () ()) (x (x (x () ()) (x () ())) (x () ())))
          (x (x (x () ()) (x () ())) (x (x () ()) (x () ())))
          (x (x (x () ()) (x (x () ()) (x () ()))) (x () ()))
          (x (x (x (x () ()) (x () ())) (x () ())) (x () ()))))
(probar "A: cuántos hay de 1 a 7 hojas"
        (map (lambda (n) (length (frondosos n))) '(1 2 3 4 5 6 7))
        '(1 1 2 5 14 42 132))

(probar "B: el vacío no es frondoso" (frondoso? arbol-vacio) #f)
(probar "B: una hoja sí" (frondoso? (crea-hoja 7)) #t)
(probar "B: una raíz con un solo hijo"
        (frondoso? (crea-arbol 'x (crea-hoja 'x) arbol-vacio)) #f)
(probar "B: con números, dos niveles"
        (frondoso? (crea-arbol 1 (crea-hoja 2) (crea-arbol 3 (crea-hoja 4) (crea-hoja 5)))) #t)
(probar "B: un solo hijo, más abajo"
        (frondoso? (crea-arbol 1 (crea-hoja 2) (crea-arbol 3 arbol-vacio (crea-hoja 5)))) #f)
(probar "B: entre los árboles de 5 nodos y de 4 nodos"
        (list (length (filtrar frondoso? (arboles-de 5)))
              (length (filtrar frondoso? (arboles-de 4))))
        '(2 0))

(probar "C: sin hojas, ninguno" (frondosos-filtrados 0) '())
(probar "C: tres hojas, en el mismo orden"
        (frondosos-filtrados 3)
        '((x (x () ()) (x (x () ()) (x () ())))
          (x (x (x () ()) (x () ())) (x () ()))))
(probar "C: cuatro hojas, en el mismo orden"
        (frondosos-filtrados 4)
        '((x (x () ()) (x (x () ()) (x (x () ()) (x () ()))))
          (x (x () ()) (x (x (x () ()) (x () ())) (x () ())))
          (x (x (x () ()) (x () ())) (x (x () ()) (x () ())))
          (x (x (x () ()) (x (x () ()) (x () ()))) (x () ()))
          (x (x (x (x () ()) (x () ())) (x () ())) (x () ()))))
(probar "C: cuántos hay de 1 a 5 hojas"
        (map (lambda (n) (length (frondosos-filtrados n))) '(1 2 3 4 5))
        '(1 1 2 5 14))
