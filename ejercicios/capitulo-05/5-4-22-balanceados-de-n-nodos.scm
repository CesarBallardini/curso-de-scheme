; fuentes: L99-P60
;;; propuesto
; Balanceado en altura y altura como en el ejercicio 5-4-21: en cada
; nodo, las alturas de los dos hijos difieren a lo sumo en 1; el vacío
; tiene altura -1, y una hoja, 0.
; A. minimo-de-nodos: la menor cantidad de nodos de un árbol balanceado
;    en altura de altura h (h >= -1).
; B. maxima-altura: la mayor altura que puede tener un árbol balanceado
;    en altura de n nodos.
; C. balanceados-en-altura-con-nodos: todos los árboles balanceados en
;    altura de n nodos, con x en cada nodo, en cualquier orden. Generar
;    con balanceados-en-altura los de cada altura posible y filtrar los
;    que tienen n nodos.
; (minimo-de-nodos 2)                              ; ⇒ 4
; (maxima-altura 7)                                ; ⇒ 3
; (length (balanceados-en-altura-con-nodos 4))     ; ⇒ 4

; La barrera de la sección 4.2.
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

; cantidad-nodos, del ejemplo 5-4-arboles-balanceados; altura, del
; ejemplo 4-2-medir (el vacío tiene altura -1, y una hoja, 0).
; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1 (cantidad-nodos (arbol-izq a)) (cantidad-nodos (arbol-der a)))))

; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar y
; todos?, de la 5.4.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; arboles-con-hijos, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; balanceado-en-altura? y balanceados-en-altura, del ejercicio 5-4-21.
; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado-en-altura? (arbol-izq a))
           (balanceado-en-altura? (arbol-der a)))))

; firma: entero -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura h)
  (cond ((= h -1) (list arbol-vacio))
        ((= h 0) (list (crea-hoja 'x)))
        (else
         (let ((uno-menos (balanceados-en-altura (- h 1)))
               (dos-menos (balanceados-en-altura (- h 2))))
           (append (arboles-con-hijos uno-menos uno-menos)
                   (arboles-con-hijos uno-menos dos-menos)
                   (arboles-con-hijos dos-menos uno-menos))))))

; firma: entero -> natural
(define (minimo-de-nodos h)
  ...)

; firma: natural -> entero
(define (maxima-altura n)
  ...)

; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura-con-nodos n)
  ...)
;;; solucion
; La barrera de la sección 4.2.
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

; cantidad-nodos, del ejemplo 5-4-arboles-balanceados; altura, del
; ejemplo 4-2-medir (el vacío tiene altura -1, y una hoja, 0).
; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1 (cantidad-nodos (arbol-izq a)) (cantidad-nodos (arbol-der a)))))

; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar y
; todos?, de la 5.4.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; arboles-con-hijos, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; balanceado-en-altura? y balanceados-en-altura, del ejercicio 5-4-21.
; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado-en-altura? (arbol-izq a))
           (balanceado-en-altura? (arbol-der a)))))

; firma: entero -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura h)
  (cond ((= h -1) (list arbol-vacio))
        ((= h 0) (list (crea-hoja 'x)))
        (else
         (let ((uno-menos (balanceados-en-altura (- h 1)))
               (dos-menos (balanceados-en-altura (- h 2))))
           (append (arboles-con-hijos uno-menos uno-menos)
                   (arboles-con-hijos uno-menos dos-menos)
                   (arboles-con-hijos dos-menos uno-menos))))))

; El más chico de altura h: un hijo de altura h - 1, que da la altura, y
; el otro lo más bajo que se permite, h - 2; los dos, los más chicos de
; su altura.
; firma: entero -> natural
(define (minimo-de-nodos h)
  (cond ((= h -1) 0)
        ((= h 0) 1)
        (else (+ 1 (minimo-de-nodos (- h 1)) (minimo-de-nodos (- h 2))))))

; La mínima cantidad crece con la altura: la máxima altura es la última
; cuyo mínimo no pasa de n. Se prueba con las alturas desde -1, hasta
; que la siguiente pide más de n nodos.
; firma: natural -> entero
(define (maxima-altura n)
  (let siguiente ((h -1))
    (if (> (minimo-de-nodos (+ h 1)) n)
        h
        (siguiente (+ h 1)))))

; Generar los de cada altura, de -1 a la máxima, y filtrar los de n
; nodos.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura-con-nodos n)
  (filtrar (lambda (a) (= (cantidad-nodos a) n))
           (mapeo-aplanado balanceados-en-altura
                           (intervalo -1 (maxima-altura n)))))
;;; alternativa de-primer-orden
; El filtro de C como recursión, con la pregunta escrita adentro:
; con-nodos se queda con los árboles de n nodos de una lista. Y
; maxima-altura con una función auxiliar en lugar del let con nombre.
; La barrera de la sección 4.2.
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

; cantidad-nodos, del ejemplo 5-4-arboles-balanceados; altura, del
; ejemplo 4-2-medir (el vacío tiene altura -1, y una hoja, 0).
; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1 (cantidad-nodos (arbol-izq a)) (cantidad-nodos (arbol-der a)))))

; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar y
; todos?, de la 5.4.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; arboles-con-hijos, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; balanceado-en-altura? y balanceados-en-altura, del ejercicio 5-4-21.
; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado-en-altura? (arbol-izq a))
           (balanceado-en-altura? (arbol-der a)))))

; firma: entero -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura h)
  (cond ((= h -1) (list arbol-vacio))
        ((= h 0) (list (crea-hoja 'x)))
        (else
         (let ((uno-menos (balanceados-en-altura (- h 1)))
               (dos-menos (balanceados-en-altura (- h 2))))
           (append (arboles-con-hijos uno-menos uno-menos)
                   (arboles-con-hijos uno-menos dos-menos)
                   (arboles-con-hijos dos-menos uno-menos))))))

; El más chico de altura h: un hijo de altura h - 1, que da la altura, y
; el otro lo más bajo que se permite, h - 2; los dos, los más chicos de
; su altura.
; firma: entero -> natural
(define (minimo-de-nodos h)
  (cond ((= h -1) 0)
        ((= h 0) 1)
        (else (+ 1 (minimo-de-nodos (- h 1)) (minimo-de-nodos (- h 2))))))

; firma: natural -> entero
(define (maxima-altura n)
  (define (desde h)
    (if (> (minimo-de-nodos (+ h 1)) n)
        h
        (desde (+ h 1))))
  (desde -1))

; firma: natural (lista-de (arbol-de a)) -> (lista-de (arbol-de a))
(define (con-nodos n arboles)
  (cond ((null? arboles) '())
        ((= (cantidad-nodos (car arboles)) n)
         (cons (car arboles) (con-nodos n (cdr arboles))))
        (else (con-nodos n (cdr arboles)))))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura-con-nodos n)
  (con-nodos n (mapeo-aplanado balanceados-en-altura
                               (intervalo -1 (maxima-altura n)))))
;;; alternativa con-cota-inferior
; Las alturas posibles empiezan en la mínima: el árbol lleno de altura h
; tiene 2^(h+1) - 1 nodos, y con n nodos la altura es por lo menos la
; primera cuyo árbol lleno alcanza n. Por debajo no hay ninguno, y no
; hace falta generarlos. El filtro, altura por altura.
; La barrera de la sección 4.2.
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

; cantidad-nodos, del ejemplo 5-4-arboles-balanceados; altura, del
; ejemplo 4-2-medir (el vacío tiene altura -1, y una hoja, 0).
; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1 (cantidad-nodos (arbol-izq a)) (cantidad-nodos (arbol-der a)))))

; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; intervalo, de la sección 3.6; mapeo-aplanado, de la 5.2; filtrar y
; todos?, de la 5.4.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; arboles-con-hijos, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; balanceado-en-altura? y balanceados-en-altura, del ejercicio 5-4-21.
; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado-en-altura? (arbol-izq a))
           (balanceado-en-altura? (arbol-der a)))))

; firma: entero -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura h)
  (cond ((= h -1) (list arbol-vacio))
        ((= h 0) (list (crea-hoja 'x)))
        (else
         (let ((uno-menos (balanceados-en-altura (- h 1)))
               (dos-menos (balanceados-en-altura (- h 2))))
           (append (arboles-con-hijos uno-menos uno-menos)
                   (arboles-con-hijos uno-menos dos-menos)
                   (arboles-con-hijos dos-menos uno-menos))))))

; El más chico de altura h: un hijo de altura h - 1, que da la altura, y
; el otro lo más bajo que se permite, h - 2; los dos, los más chicos de
; su altura.
; firma: entero -> natural
(define (minimo-de-nodos h)
  (cond ((= h -1) 0)
        ((= h 0) 1)
        (else (+ 1 (minimo-de-nodos (- h 1)) (minimo-de-nodos (- h 2))))))

; firma: natural -> entero
(define (maxima-altura n)
  (let siguiente ((h -1))
    (if (> (minimo-de-nodos (+ h 1)) n)
        h
        (siguiente (+ h 1)))))

; firma: natural -> entero
(define (minima-altura n)
  (let siguiente ((h -1))
    (if (>= (- (expt 2 (+ h 1)) 1) n)
        h
        (siguiente (+ h 1)))))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura-con-nodos n)
  (mapeo-aplanado (lambda (h)
                    (filtrar (lambda (a) (= (cantidad-nodos a) n))
                             (balanceados-en-altura h)))
                  (intervalo (minima-altura n) (maxima-altura n))))
;;; pruebas
(probar "A: de altura -1 a 5"
        (map minimo-de-nodos '(-1 0 1 2 3 4 5))
        '(0 1 2 4 7 12 20))
(probar "A: altura 8" (minimo-de-nodos 8) 88)
(probar "A: el mínimo entre los generados de altura 3"
        (list (minimo-de-nodos 3)
              (apply min (map cantidad-nodos (balanceados-en-altura 3))))
        '(7 7))

(probar "B: de 0 a 8 nodos"
        (map maxima-altura '(0 1 2 3 4 5 6 7 8))
        '(-1 0 1 1 2 2 2 3 3))
(probar "B: justo antes y justo en un mínimo"
        (map maxima-altura '(11 12 19 20))
        '(3 4 4 5))
(probar "B: con 100 nodos" (maxima-altura 100) 8)
(probar "B: con los nodos de cada generado de altura 3, la altura 3 es posible"
        (todos? (lambda (a) (>= (maxima-altura (cantidad-nodos a)) 3))
                (balanceados-en-altura 3))
        #t)

(probar "C: sin nodos, el vacío" (balanceados-en-altura-con-nodos 0) '(()))
(probar "C: un nodo, una hoja" (balanceados-en-altura-con-nodos 1) '((x () ())))
(probar "C: tres nodos, uno solo" (balanceados-en-altura-con-nodos 3) '((x (x () ()) (x () ()))))
(probar "C: dos nodos, en cualquier orden"
        (let ((l (balanceados-en-altura-con-nodos 2)))
          (list (length l)
                (and (member '(x (x () ()) ()) l) #t)
                (and (member '(x () (x () ())) l) #t)))
        '(2 #t #t))
(probar "C: cuántos hay de 0 a 8 nodos"
        (map (lambda (n) (length (balanceados-en-altura-con-nodos n))) '(0 1 2 3 4 5 6 7 8))
        '(1 1 2 1 4 6 4 17 32))
(probar "C: con 7 nodos, todos con 7 nodos y balanceados en altura"
        (todos? (lambda (a) (and (= (cantidad-nodos a) 7) (balanceado-en-altura? a)))
                (balanceados-en-altura-con-nodos 7))
        #t)
(probar "C: con 8 nodos, ninguno repetido"
        (let ((l (balanceados-en-altura-con-nodos 8)))
          (todos? (lambda (a) (= 1 (length (filtrar (lambda (b) (equal? a b)) l)))) l))
        #t)
