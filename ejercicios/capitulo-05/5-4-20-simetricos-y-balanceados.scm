; fuentes: L99-P58
;;; propuesto
; Los árboles de esta página tienen el símbolo x en cada nodo, como en
; el ejemplo 5-4-arboles-balanceados.
; A. simetricos-balanceados: los árboles completamente balanceados de n
;    nodos que además son simétricos, en el orden en que los da
;    balanceados. Sin recursión: generar con balanceados y filtrar con
;    simetrico?.
; B. simetricos-armados: los mismos árboles, en el mismo orden, pero
;    armados directamente, sin generar los que no son simétricos.
; (simetricos-balanceados 3)          ; ⇒ ((x (x () ()) (x () ())))
; (simetricos-balanceados 4)          ; ⇒ ()
; (length (simetricos-armados 7))     ; ⇒ 1

; La barrera de la sección 4.2.
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; mapeo-aplanado, de la sección 5.2; filtrar, de la 5.4.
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

; arboles-con-hijos y balanceados, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados n)
  (if (= n 0)
      (list arbol-vacio)
      (let* ((chica (quotient (- n 1) 2))
             (grande (- n 1 chica)))
        (if (= chica grande)
            (arboles-con-hijos (balanceados chica) (balanceados chica))
            (append (arboles-con-hijos (balanceados chica) (balanceados grande))
                    (arboles-con-hijos (balanceados grande) (balanceados chica)))))))

; espejos? y simetrico?, del ejercicio 4-2-03; espejo, del ejemplo
; 4-2-espejo.
; firma: (arbol-de a) (arbol-de b) -> booleano
(define (espejos? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (espejos? (arbol-izq a) (arbol-der b))
                   (espejos? (arbol-der a) (arbol-izq b))))))

; firma: (arbol-de a) -> booleano
(define (simetrico? a)
  (or (arbol-vacio? a)
      (espejos? (arbol-izq a) (arbol-der a))))

; firma: (arbol-de a) -> (arbol-de a)
(define (espejo a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (arbol-raiz a)
                  (espejo (arbol-der a))
                  (espejo (arbol-izq a)))))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-balanceados n)
  ...)

; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-armados n)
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

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; mapeo-aplanado, de la sección 5.2; filtrar, de la 5.4.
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

; arboles-con-hijos y balanceados, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados n)
  (if (= n 0)
      (list arbol-vacio)
      (let* ((chica (quotient (- n 1) 2))
             (grande (- n 1 chica)))
        (if (= chica grande)
            (arboles-con-hijos (balanceados chica) (balanceados chica))
            (append (arboles-con-hijos (balanceados chica) (balanceados grande))
                    (arboles-con-hijos (balanceados grande) (balanceados chica)))))))

; espejos? y simetrico?, del ejercicio 4-2-03; espejo, del ejemplo
; 4-2-espejo.
; firma: (arbol-de a) (arbol-de b) -> booleano
(define (espejos? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (espejos? (arbol-izq a) (arbol-der b))
                   (espejos? (arbol-der a) (arbol-izq b))))))

; firma: (arbol-de a) -> booleano
(define (simetrico? a)
  (or (arbol-vacio? a)
      (espejos? (arbol-izq a) (arbol-der a))))

; firma: (arbol-de a) -> (arbol-de a)
(define (espejo a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (arbol-raiz a)
                  (espejo (arbol-der a))
                  (espejo (arbol-izq a)))))

; A. Generar y filtrar: de todos los balanceados, los simétricos.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-balanceados n)
  (filtrar simetrico? (balanceados n)))

; B. Con n impar, los n - 1 nodos se reparten en dos mitades iguales: a
; la izquierda va cualquier balanceado de esa mitad, y a la derecha, su
; espejo. Con n par, las mitades no pueden ser iguales, y no hay
; ninguno; con 0, solo el vacío.
; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-armados n)
  (cond ((= n 0) (list arbol-vacio))
        ((even? n) '())
        (else (map (lambda (i) (crea-arbol 'x i (espejo i)))
                   (balanceados (quotient (- n 1) 2))))))
;;; alternativa de-primer-orden
; A con la recursión del molde «filtrar» de la sección 3.5, con la
; pregunta escrita adentro: simetricos-entre se queda con los simétricos
; de una lista de árboles.
; La barrera de la sección 4.2.
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; mapeo-aplanado, de la sección 5.2; filtrar, de la 5.4.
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

; arboles-con-hijos y balanceados, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados n)
  (if (= n 0)
      (list arbol-vacio)
      (let* ((chica (quotient (- n 1) 2))
             (grande (- n 1 chica)))
        (if (= chica grande)
            (arboles-con-hijos (balanceados chica) (balanceados chica))
            (append (arboles-con-hijos (balanceados chica) (balanceados grande))
                    (arboles-con-hijos (balanceados grande) (balanceados chica)))))))

; espejos? y simetrico?, del ejercicio 4-2-03; espejo, del ejemplo
; 4-2-espejo.
; firma: (arbol-de a) (arbol-de b) -> booleano
(define (espejos? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (espejos? (arbol-izq a) (arbol-der b))
                   (espejos? (arbol-der a) (arbol-izq b))))))

; firma: (arbol-de a) -> booleano
(define (simetrico? a)
  (or (arbol-vacio? a)
      (espejos? (arbol-izq a) (arbol-der a))))

; firma: (arbol-de a) -> (arbol-de a)
(define (espejo a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (arbol-raiz a)
                  (espejo (arbol-der a))
                  (espejo (arbol-izq a)))))

; firma: (lista-de (arbol-de a)) -> (lista-de (arbol-de a))
(define (simetricos-entre arboles)
  (cond ((null? arboles) '())
        ((simetrico? (car arboles))
         (cons (car arboles) (simetricos-entre (cdr arboles))))
        (else (simetricos-entre (cdr arboles)))))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-balanceados n)
  (simetricos-entre (balanceados n)))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-armados n)
  (cond ((= n 0) (list arbol-vacio))
        ((even? n) '())
        (else (map (lambda (i) (crea-arbol 'x i (espejo i)))
                   (balanceados (quotient (- n 1) 2))))))
;;; alternativa map-de-dos-listas
; B con map de dos listas: los izquierdos, y la lista de sus espejos.
; El k-ésimo árbol junta el k-ésimo izquierdo con el k-ésimo espejo.
; La barrera de la sección 4.2.
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; mapeo-aplanado, de la sección 5.2; filtrar, de la 5.4.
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

; arboles-con-hijos y balanceados, del ejemplo 5-4-arboles-balanceados.
; firma: (lista-de (arbol-de simbolo)) (lista-de (arbol-de simbolo)) -> (lista-de (arbol-de simbolo))
(define (arboles-con-hijos izquierdos derechos)
  (mapeo-aplanado (lambda (i)
                    (map (lambda (d) (crea-arbol 'x i d)) derechos))
                  izquierdos))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (balanceados n)
  (if (= n 0)
      (list arbol-vacio)
      (let* ((chica (quotient (- n 1) 2))
             (grande (- n 1 chica)))
        (if (= chica grande)
            (arboles-con-hijos (balanceados chica) (balanceados chica))
            (append (arboles-con-hijos (balanceados chica) (balanceados grande))
                    (arboles-con-hijos (balanceados grande) (balanceados chica)))))))

; espejos? y simetrico?, del ejercicio 4-2-03; espejo, del ejemplo
; 4-2-espejo.
; firma: (arbol-de a) (arbol-de b) -> booleano
(define (espejos? a b)
  (cond ((and (arbol-vacio? a) (arbol-vacio? b)) #t)
        ((or (arbol-vacio? a) (arbol-vacio? b)) #f)
        (else (and (espejos? (arbol-izq a) (arbol-der b))
                   (espejos? (arbol-der a) (arbol-izq b))))))

; firma: (arbol-de a) -> booleano
(define (simetrico? a)
  (or (arbol-vacio? a)
      (espejos? (arbol-izq a) (arbol-der a))))

; firma: (arbol-de a) -> (arbol-de a)
(define (espejo a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (arbol-raiz a)
                  (espejo (arbol-der a))
                  (espejo (arbol-izq a)))))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-balanceados n)
  (filtrar simetrico? (balanceados n)))

; firma: natural -> (lista-de (arbol-de simbolo))
(define (simetricos-armados n)
  (if (= n 0)
      (list arbol-vacio)
      (let ((izquierdos (if (odd? n) (balanceados (quotient (- n 1) 2)) '())))
        (map (lambda (i d) (crea-arbol 'x i d))
             izquierdos
             (map espejo izquierdos)))))
;;; pruebas
(probar "A: el vacío es simétrico" (simetricos-balanceados 0) '(()))
(probar "A: una hoja" (simetricos-balanceados 1) '((x () ())))
(probar "A: tres nodos" (simetricos-balanceados 3) '((x (x () ()) (x () ()))))
(probar "A: cinco nodos, en el orden de balanceados"
        (simetricos-balanceados 5)
        '((x (x () (x () ())) (x (x () ()) ()))
          (x (x (x () ()) ()) (x () (x () ())))))
(probar "A: con n par no hay ninguno"
        (map (lambda (n) (length (simetricos-balanceados n))) '(2 4 6 8 10))
        '(0 0 0 0 0))
(probar "A: cuántos hay con 7, 9, 11 y 13 nodos"
        (map (lambda (n) (length (simetricos-balanceados n))) '(7 9 11 13))
        '(1 4 4 4))
(probar "A: cada uno es simétrico y está entre los balanceados"
        (filtrar (lambda (a) (not (and (simetrico? a) (member a (balanceados 11)))))
                 (simetricos-balanceados 11))
        '())

(probar "B: el vacío" (simetricos-armados 0) '(()))
(probar "B: una hoja" (simetricos-armados 1) '((x () ())))
(probar "B: cinco nodos, en el orden de balanceados"
        (simetricos-armados 5)
        '((x (x () (x () ())) (x (x () ()) ()))
          (x (x (x () ()) ()) (x () (x () ())))))
(probar "B: con n par no hay ninguno"
        (map (lambda (n) (length (simetricos-armados n))) '(2 4 6 8 10))
        '(0 0 0 0 0))
(probar "B: los mismos que generar y filtrar, con 9 nodos"
        (simetricos-armados 9)
        (filtrar simetrico? (balanceados 9)))
(probar "B: los mismos que generar y filtrar, con 13 y 15 nodos"
        (list (equal? (simetricos-armados 13) (filtrar simetrico? (balanceados 13)))
              (equal? (simetricos-armados 15) (filtrar simetrico? (balanceados 15))))
        '(#t #t))
(probar "B: con 57 nodos" (length (simetricos-armados 57)) 256)
