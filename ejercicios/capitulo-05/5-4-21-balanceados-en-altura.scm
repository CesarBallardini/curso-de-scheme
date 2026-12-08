; fuentes: L99-P59
;;; propuesto
; Un árbol está balanceado en altura si en cada nodo las alturas de sus
; dos subárboles difieren a lo sumo en 1. La altura es la del curso: el
; vacío tiene altura -1, y una hoja, 0.
; A. balanceado-en-altura?: si el árbol a está balanceado en altura.
; B. balanceados-en-altura: todos los árboles balanceados en altura de
;    altura h (h >= -1), con el símbolo x en cada nodo, en cualquier
;    orden. Generarlos directamente: los dos subárboles de un árbol de
;    altura h tienen alturas h-1 y h-1, h-1 y h-2, o h-2 y h-1.
; (balanceado-en-altura? (crea-arbol 5 (crea-hoja 2) arbol-vacio))  ; ⇒ #t
; (balanceados-en-altura 0)                ; ⇒ ((x () ()))
; (length (balanceados-en-altura 1))       ; ⇒ 3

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

; altura, del ejemplo 4-2-medir: el vacío tiene altura -1 y una hoja, 0.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; mapeo-aplanado, de la sección 5.2; filtrar y todos?, de la 5.4.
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

; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  ...)

; firma: entero -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura h)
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

; altura, del ejemplo 4-2-medir: el vacío tiene altura -1 y una hoja, 0.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; mapeo-aplanado, de la sección 5.2; filtrar y todos?, de la 5.4.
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

; En cada nodo, las alturas de los dos hijos difieren a lo sumo en 1.
; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado-en-altura? (arbol-izq a))
           (balanceado-en-altura? (arbol-der a)))))

; Dos casos base: el vacío es el único de altura -1, y la hoja, el único
; de altura 0. Para h >= 1, cada lista de hijos se calcula una sola vez
; y se combina de las tres maneras.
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
;;; alternativa con-pares-de-alturas
; Las tres combinaciones como una lista de pares de alturas, y
; mapeo-aplanado arma los árboles de cada par. balanceado-en-altura? con
; un let que nombra las dos alturas.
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

; altura, del ejemplo 4-2-medir: el vacío tiene altura -1 y una hoja, 0.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; mapeo-aplanado, de la sección 5.2; filtrar y todos?, de la 5.4.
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

; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (let ((izquierda (altura (arbol-izq a)))
            (derecha (altura (arbol-der a))))
        (and (<= (- derecha 1) izquierda (+ derecha 1))
             (balanceado-en-altura? (arbol-izq a))
             (balanceado-en-altura? (arbol-der a))))))

; firma: entero -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura h)
  (cond ((= h -1) (list arbol-vacio))
        ((= h 0) (list (crea-hoja 'x)))
        (else
         (mapeo-aplanado (lambda (par)
                           (arboles-con-hijos (balanceados-en-altura (car par))
                                              (balanceados-en-altura (cdr par))))
                         (list (cons (- h 1) (- h 1))
                               (cons (- h 1) (- h 2))
                               (cons (- h 2) (- h 1)))))))
;;; alternativa con-altura-imposible
; Ningún árbol tiene altura menor que -1: para esas alturas, la lista es
; vacía. Con eso alcanza un solo caso base, el del vacío, y la hoja sale
; de la regla general: un árbol de altura 0 tiene dos hijos de altura -1
; (y las combinaciones con altura -2 no dan ninguno).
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

; altura, del ejemplo 4-2-medir: el vacío tiene altura -1 y una hoja, 0.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; mapeo-aplanado, de la sección 5.2; filtrar y todos?, de la 5.4.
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

; En cada nodo, las alturas de los dos hijos difieren a lo sumo en 1.
; firma: (arbol-de a) -> booleano
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado-en-altura? (arbol-izq a))
           (balanceado-en-altura? (arbol-der a)))))

; firma: entero -> (lista-de (arbol-de simbolo))
(define (balanceados-en-altura h)
  (cond ((< h -1) '())
        ((= h -1) (list arbol-vacio))
        (else
         (let ((uno-menos (balanceados-en-altura (- h 1)))
               (dos-menos (balanceados-en-altura (- h 2))))
           (append (arboles-con-hijos uno-menos uno-menos)
                   (arboles-con-hijos uno-menos dos-menos)
                   (arboles-con-hijos dos-menos uno-menos))))))
;;; pruebas
(probar "A: el vacío" (balanceado-en-altura? arbol-vacio) #t)
(probar "A: una hoja" (balanceado-en-altura? (crea-hoja 'x)) #t)
(probar "A: un hijo solo, de altura 0"
        (balanceado-en-altura? (crea-arbol 5 (crea-hoja 2) arbol-vacio)) #t)
(probar "A: una cadena de tres nodos"
        (balanceado-en-altura? (crea-arbol 1 (crea-arbol 2 (crea-hoja 3) arbol-vacio) arbol-vacio))
        #f)
(probar "A: bien en la raíz, mal más abajo"
        (balanceado-en-altura?
         (crea-arbol 'x
                     (crea-arbol 'x (crea-arbol 'x (crea-hoja 'x) arbol-vacio) arbol-vacio)
                     (crea-arbol 'x (crea-hoja 'x) (crea-hoja 'x))))
        #f)
(probar "A: en altura sí, aunque un lado tenga 7 nodos y el otro 2"
        (balanceado-en-altura?
         (crea-arbol 'x
                     (crea-arbol 'x
                                 (crea-arbol 'x (crea-hoja 'x) (crea-hoja 'x))
                                 (crea-arbol 'x (crea-hoja 'x) (crea-hoja 'x)))
                     (crea-arbol 'x (crea-hoja 'x) arbol-vacio)))
        #t)
(probar "A: alturas 1 y -1 en la raíz"
        (balanceado-en-altura? (crea-arbol 'x arbol-vacio (crea-arbol 'x arbol-vacio (crea-hoja 'x))))
        #f)

(probar "B: altura -1, solo el vacío" (balanceados-en-altura -1) '(()))
(probar "B: altura 0, solo una hoja" (balanceados-en-altura 0) '((x () ())))
(probar "B: altura 1, los tres, en cualquier orden"
        (let ((l (balanceados-en-altura 1)))
          (list (length l)
                (and (member '(x (x () ()) (x () ())) l) #t)
                (and (member '(x (x () ()) ()) l) #t)
                (and (member '(x () (x () ())) l) #t)))
        '(3 #t #t #t))
(probar "B: cuántos hay de altura -1 a 3"
        (map (lambda (h) (length (balanceados-en-altura h))) '(-1 0 1 2 3))
        '(1 1 3 15 315))
(probar "B: altura 2: todos de altura 2 y balanceados en altura"
        (todos? (lambda (a) (and (= (altura a) 2) (balanceado-en-altura? a)))
                (balanceados-en-altura 2))
        #t)
(probar "B: altura 2: ninguno repetido"
        (let ((l (balanceados-en-altura 2)))
          (todos? (lambda (a) (= 1 (length (filtrar (lambda (b) (equal? a b)) l)))) l))
        #t)
(probar "B: altura 3: todos de altura 3 y balanceados en altura"
        (todos? (lambda (a) (and (= (altura a) 3) (balanceado-en-altura? a)))
                (balanceados-en-altura 3))
        #t)
(probar "B: altura 3: ninguno repetido"
        (let ((l (balanceados-en-altura 3)))
          (todos? (lambda (a) (= 1 (length (filtrar (lambda (b) (equal? a b)) l)))) l))
        #t)
