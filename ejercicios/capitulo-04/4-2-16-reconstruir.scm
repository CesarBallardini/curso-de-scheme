; fuentes: L99-P68
;;; propuesto
; preorden e inorden, del ejemplo 4-2-recorridos, ya están escritos.
; Dos árboles distintos pueden tener el mismo preorden, pero si los
; valores de los nodos son todos distintos, el preorden y el inorden
; juntos describen un solo árbol. Escribir reconstruido, que recibe el
; preorden y el inorden de un árbol, y devuelve el árbol.
; La raíz es el primero del preorden. En el inorden, lo que está antes
; de la raíz es el inorden del izquierdo, y lo que está después, el del
; derecho. Conviene escribir antes antes-de y despues-de: los elementos
; de una lista que están antes de x, y los que están después.
; primeros y sin-los-primeros, del capítulo 3, ya están escritos.
; (reconstruido '(6 2 7 4 9) '(7 2 4 6 9))
; ⇒ (6 (2 (7 () ()) (4 () ())) (9 () ()))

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
(define (preorden a)
  (if (arbol-vacio? a)
      '()
      (cons (arbol-raiz a)
            (append (preorden (arbol-izq a))
                    (preorden (arbol-der a))))))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; Los primeros n elementos de l.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; l sin sus primeros n elementos.
; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (arbol-de a)
(define (reconstruido pre in)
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

; firma: (arbol-de a) -> (lista-de a)
(define (preorden a)
  (if (arbol-vacio? a)
      '()
      (cons (arbol-raiz a)
            (append (preorden (arbol-izq a))
                    (preorden (arbol-der a))))))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; Los elementos de l que están antes de x (toda l, si x no está).
; firma: a (lista-de a) -> (lista-de a)
(define (antes-de x l)
  (if (or (null? l) (equal? (car l) x))
      '()
      (cons (car l) (antes-de x (cdr l)))))

; Los elementos de l que están después de x (ninguno, si x no está).
; firma: a (lista-de a) -> (lista-de a)
(define (despues-de x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (despues-de x (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (arbol-de a)
(define (reconstruido pre in)
  (if (null? pre)
      arbol-vacio
      (let* ((raiz (car pre))
             (in-izq (antes-de raiz in))
             (in-der (despues-de raiz in))
             (n (length in-izq)))
        (crea-arbol raiz
                    (reconstruido (primeros n (cdr pre)) in-izq)
                    (reconstruido (sin-los-primeros n (cdr pre)) in-der)))))
;;; alternativa consumiendo-el-preorden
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
(define (preorden a)
  (if (arbol-vacio? a)
      '()
      (cons (arbol-raiz a)
            (append (preorden (arbol-izq a))
                    (preorden (arbol-der a))))))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; firma: a (lista-de a) -> (lista-de a)
(define (antes-de x l)
  (if (or (null? l) (equal? (car l) x))
      '()
      (cons (car l) (antes-de x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (despues-de x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (despues-de x (cdr l)))))

; El árbol cuyo inorden es in, armado con los primeros valores de pre,
; y en un par con lo que sobra de pre. El inorden dice cuántos nodos
; tiene el árbol; el preorden se consume de adelante hacia atrás.
; firma: (lista-de a) (lista-de a) -> (par-de (arbol-de a) (lista-de a))
(define (arbol-y-sobrante pre in)
  (if (null? in)
      (cons arbol-vacio pre)
      (let* ((raiz (car pre))
             (izq (arbol-y-sobrante (cdr pre) (antes-de raiz in)))
             (der (arbol-y-sobrante (cdr izq) (despues-de raiz in))))
        (cons (crea-arbol raiz (car izq) (car der))
              (cdr der)))))

; firma: (lista-de a) (lista-de a) -> (arbol-de a)
(define (reconstruido pre in)
  (car (arbol-y-sobrante pre in)))
;;; pruebas
(define del-texto
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(define con-huecos
  (crea-arbol 'k
              (crea-arbol 'm (crea-hoja 'p) arbol-vacio)
              (crea-arbol 'r arbol-vacio
                          (crea-arbol 's (crea-hoja 't) arbol-vacio))))
(define cadena-izq
  (crea-arbol 1 (crea-arbol 2 (crea-hoja 3) arbol-vacio) arbol-vacio))
(define cadena-der
  (crea-arbol 1 arbol-vacio (crea-arbol 2 arbol-vacio (crea-hoja 3))))

(probar "el árbol del texto, desde sus recorridos"
        (reconstruido '(6 2 7 4 9) '(7 2 4 6 9))
        '(6 (2 (7 () ()) (4 () ())) (9 () ())))
(probar "listas vacías: el árbol vacío"
        (reconstruido '() '())
        arbol-vacio)
(probar "una hoja"
        (reconstruido '(5) '(5))
        (crea-hoja 5))
(probar "ida y vuelta: el árbol del texto"
        (reconstruido (preorden del-texto) (inorden del-texto))
        del-texto)
(probar "ida y vuelta: un árbol con huecos"
        (reconstruido (preorden con-huecos) (inorden con-huecos))
        con-huecos)
(probar "el mismo preorden, cadena a la izquierda"
        (reconstruido '(1 2 3) '(3 2 1))
        cadena-izq)
(probar "el mismo preorden, cadena a la derecha"
        (reconstruido '(1 2 3) '(1 2 3))
        cadena-der)
(probar "un árbol lleno de siete nodos"
        (reconstruido '(d b a c f e g) '(a b c d e f g))
        (crea-arbol 'd
                    (crea-arbol 'b (crea-hoja 'a) (crea-hoja 'c))
                    (crea-arbol 'f (crea-hoja 'e) (crea-hoja 'g))))
(probar "con cadenas como valores"
        (reconstruido '("raíz" "hijo") '("hijo" "raíz"))
        (crea-arbol "raíz" (crea-hoja "hijo") arbol-vacio))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol se escribe distinto"
        (reconstruido '(1 2) '(1 2))
        '(1 nil (2 nil nil)))
(probar "con nil: ida y vuelta del árbol del texto"
        (let ((a (crea-arbol 6
                             (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                             (crea-hoja 9))))
          (equal? (reconstruido (preorden a) (inorden a)) a))
        #t)
(probar "con nil: el árbol vacío"
        (reconstruido '() '())
        'nil)
