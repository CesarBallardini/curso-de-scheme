; fuentes: L99-P70B
;;; propuesto
; Un valor simple es cualquier dato que no es un par ni la lista vacía:
; un símbolo, un número, una cadena, un booleano. valor-simple? ya está
; escrita.
; A. Escribir arbol-nario? y bosque?, que reciben un dato cualquiera y
; responden si es un árbol n-ario en la notación del curso: un par cuyo
; car es un valor simple y cuyo cdr es un bosque; un bosque es la lista
; vacía o un par cuyo car es un árbol y cuyo cdr es un bosque.
; (arbol-nario? '(a (f (g)) (c) (b (d) (e))))   ; ⇒ #t
; (arbol-nario? '((a) (b)))                     ; ⇒ #f
; B. Escribir arbol-l99? y bosque-l99?, para la abreviatura de L-99: una
; hoja es el valor simple solo, y un nodo con hijos es una lista con el
; valor y uno o más hijos. (a) no es un árbol en esta notación.
; (arbol-l99? '(a (f g) c (b d e)))             ; ⇒ #t
; (arbol-l99? 'c)                               ; ⇒ #t

; firma: a -> booleano
(define (valor-simple? x)
  (not (or (pair? x) (null? x))))

; firma: a -> booleano
(define (arbol-nario? x)
  ...)

; firma: a -> booleano
(define (bosque? x)
  ...)

; firma: a -> booleano
(define (arbol-l99? x)
  ...)

; firma: a -> booleano
(define (bosque-l99? x)
  ...)
;;; solucion
; firma: a -> booleano
(define (valor-simple? x)
  (not (or (pair? x) (null? x))))

; Un árbol es un par: un valor simple adelante y un bosque atrás.
; firma: a -> booleano
(define (arbol-nario? x)
  (and (pair? x)
       (valor-simple? (car x))
       (bosque? (cdr x))))

; Un bosque es la lista vacía, o un árbol seguido de otro bosque.
; firma: a -> booleano
(define (bosque? x)
  (or (null? x)
      (and (pair? x)
           (arbol-nario? (car x))
           (bosque? (cdr x)))))

; En la abreviatura de L-99, una hoja es el valor solo, y una lista
; tiene el valor y al menos un hijo.
; firma: a -> booleano
(define (arbol-l99? x)
  (or (valor-simple? x)
      (and (pair? x)
           (valor-simple? (car x))
           (pair? (cdr x))
           (bosque-l99? (cdr x)))))

; firma: a -> booleano
(define (bosque-l99? x)
  (or (null? x)
      (and (pair? x)
           (arbol-l99? (car x))
           (bosque-l99? (cdr x)))))
;;; pruebas
(probar "A: el árbol de L-99 en la notación del curso"
        (arbol-nario? '(a (f (g)) (c) (b (d) (e))))
        #t)
(probar "A: una hoja es una lista de un elemento"
        (arbol-nario? '(c))
        #t)
(probar "A: un árbol de números"
        (arbol-nario? '(5 (3 (1) (4) (2)) (8) (6 (7))))
        #t)
(probar "A: un árbol de cadenas"
        (arbol-nario? '("cuerdas" ("guitarra") ("charango")))
        #t)
(probar "A: no hay árbol n-ario vacío"
        (arbol-nario? '())
        #f)
(probar "A: un símbolo solo no es un árbol del curso"
        (arbol-nario? 'c)
        #f)
(probar "A: un bosque de dos hojas no es un árbol: su car es una lista"
        (arbol-nario? '((a) (b)))
        #f)
(probar "A: la abreviatura de L-99 no es la notación del curso"
        (arbol-nario? '(a (f g) c (b d e)))
        #f)
(probar "A: un hijo escrito sin paréntesis"
        (arbol-nario? '(a b))
        #f)
(probar "A: la lista vacía no es un hijo"
        (arbol-nario? '(a ()))
        #f)
(probar "A: un par que no es lista"
        (arbol-nario? '(a (b) . c))
        #f)
(probar "A: el bosque vacío es un bosque"
        (bosque? '())
        #t)
(probar "A: un bosque de dos hojas"
        (bosque? '((a) (b)))
        #t)
(probar "A: un bosque con un elemento que no es árbol"
        (bosque? '((a) b))
        #f)
(probar "A: una lista de símbolos no es un bosque"
        (bosque? '(a b))
        #f)
(probar "B: el árbol de L-99 en su abreviatura"
        (arbol-l99? '(a (f g) c (b d e)))
        #t)
(probar "B: una hoja es el valor solo"
        (arbol-l99? 'c)
        #t)
(probar "B: un número también es una hoja"
        (arbol-l99? 7)
        #t)
(probar "B: un nodo con una hoja"
        (arbol-l99? '(a b))
        #t)
(probar "B: una lista sin hijos no es un árbol de L-99"
        (arbol-l99? '(a))
        #f)
(probar "B: la notación del curso no es la de L-99"
        (arbol-l99? '(a (f (g)) (c) (b (d) (e))))
        #f)
(probar "B: la lista vacía no es un árbol"
        (arbol-l99? '())
        #f)
(probar "B: el valor de un nodo no puede ser una lista"
        (arbol-l99? '((a b) c))
        #f)
(probar "B: un bosque de L-99 mezcla hojas y listas"
        (bosque-l99? '(a (b c) d))
        #t)
(probar "B: el bosque vacío"
        (bosque-l99? '())
        #t)
(probar "B: un bosque con una lista sin hijos"
        (bosque-l99? '(a (b)))
        #f)
;;; clasificar
; Clasificar cada dato según en qué notación es un árbol: la del curso
; (cada hoja es una lista de un elemento), la de L-99 (cada hoja es el
; valor solo), las dos o ninguna. La última fila describe un dato: si
; no puede existir, la respuesta es imposible.
; opciones: del-curso, de-l99, de-los-dos, de-ninguno, imposible
'(a (f (g)) (c) (b (d) (e))) ; ⇒ del-curso
; Cada nodo es una lista con su valor adelante, y las hojas (g), (c), (d) y (e) son listas de un elemento. En L-99, (g) sería una lista sin hijos, que no está permitida.
'(a (f g) c (b d e)) ; ⇒ de-l99
; La c, la g, la d y la e son hojas escritas como el valor solo. En la notación del curso, c no es un árbol: no es un par.
'a ; ⇒ de-l99
; Un valor simple solo es una hoja de L-99. En el curso, una hoja es (a).
'(a) ; ⇒ del-curso
; Es la hoja a en la notación del curso. En L-99, una lista necesita al menos un hijo.
'((a) (b)) ; ⇒ de-ninguno
; Es un bosque de dos hojas, no un árbol: su car es una lista, y el valor de un nodo tiene que ser simple.
'() ; ⇒ de-ninguno
; No hay árbol n-ario vacío. La lista vacía es un bosque, el de una hoja.
'(a ()) ; ⇒ de-ninguno
; El bosque de la a tiene un elemento, (), que no es un árbol en ninguna de las dos notaciones. El dato sí es la hoja a en la otra representación del ejemplo 4-4-arbol-y-bosque, la lista del valor y la lista de hijos, que no es ninguna de las dos de esta tabla.
"Un dato que es un árbol en las dos notaciones." ; ⇒ imposible
; Todo árbol tiene al menos una hoja. En el curso es una lista de un elemento, y en L-99 no puede serlo: ningún dato cumple las dos definiciones.
