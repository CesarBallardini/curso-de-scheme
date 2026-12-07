; fuentes: CA-8.31
;;; propuesto
; En un árbol de búsqueda con repetidos, los valores menores que la raíz
; están a la izquierda, y los mayores o iguales, a la derecha.
; Escribir cantidad-entre, la cantidad de valores v del árbol con
; inf <= v <= sup, contando cada repetido. No tiene que bajar a un
; subárbol donde no puede haber ninguno.
; (cantidad-entre (lista->abb '(5 3 8 3 7 5 9 1 5)) 3 5)   ; ⇒ 5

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

; Un árbol de búsqueda con repetidos: los menores que la raíz a la
; izquierda; los mayores o iguales, a la derecha.
; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (insertado-con-repetidos x a)
  (cond ((arbol-vacio? a) (crea-hoja x))
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (insertado-con-repetidos x (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (insertado-con-repetidos x (arbol-der a))))))

; firma: (lista-de numero) (arbol-de numero) -> (arbol-de numero)
(define (insertados-con-repetidos lista a)
  (if (null? lista)
      a
      (insertados-con-repetidos (cdr lista)
                                (insertado-con-repetidos (car lista) a))))

; El árbol de los elementos de lista, en ese orden, con sus repetidos.
; firma: (lista-de numero) -> (arbol-de numero)
(define (lista->abb lista)
  (insertados-con-repetidos lista arbol-vacio))

; firma: (arbol-de numero) numero numero -> natural
(define (cantidad-entre a inf sup)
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

; Un árbol de búsqueda con repetidos: los menores que la raíz a la
; izquierda; los mayores o iguales, a la derecha.
; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (insertado-con-repetidos x a)
  (cond ((arbol-vacio? a) (crea-hoja x))
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (insertado-con-repetidos x (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (insertado-con-repetidos x (arbol-der a))))))

; firma: (lista-de numero) (arbol-de numero) -> (arbol-de numero)
(define (insertados-con-repetidos lista a)
  (if (null? lista)
      a
      (insertados-con-repetidos (cdr lista)
                                (insertado-con-repetidos (car lista) a))))

; El árbol de los elementos de lista, en ese orden, con sus repetidos.
; firma: (lista-de numero) -> (arbol-de numero)
(define (lista->abb lista)
  (insertados-con-repetidos lista arbol-vacio))

; firma: (arbol-de numero) numero numero -> natural
(define (cantidad-entre a inf sup)
  (cond ((arbol-vacio? a) 0)
        ((< (arbol-raiz a) inf)
         (cantidad-entre (arbol-der a) inf sup))
        ((> (arbol-raiz a) sup)
         (cantidad-entre (arbol-izq a) inf sup))
        (else
         (+ 1
            (cantidad-entre (arbol-izq a) inf sup)
            (cantidad-entre (arbol-der a) inf sup)))))
;;; alternativa con-acumulador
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

; Un árbol de búsqueda con repetidos: los menores que la raíz a la
; izquierda; los mayores o iguales, a la derecha.
; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (insertado-con-repetidos x a)
  (cond ((arbol-vacio? a) (crea-hoja x))
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (insertado-con-repetidos x (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (insertado-con-repetidos x (arbol-der a))))))

; firma: (lista-de numero) (arbol-de numero) -> (arbol-de numero)
(define (insertados-con-repetidos lista a)
  (if (null? lista)
      a
      (insertados-con-repetidos (cdr lista)
                                (insertado-con-repetidos (car lista) a))))

; El árbol de los elementos de lista, en ese orden, con sus repetidos.
; firma: (lista-de numero) -> (arbol-de numero)
(define (lista->abb lista)
  (insertados-con-repetidos lista arbol-vacio))

; La cantidad de valores entre las cotas en a, más cuenta. Una de las
; dos llamadas del caso de adentro queda pendiente; la otra es de cola.
; firma: (arbol-de numero) numero numero natural -> natural
(define (cantidad-entre-desde a inf sup cuenta)
  (cond ((arbol-vacio? a) cuenta)
        ((< (arbol-raiz a) inf)
         (cantidad-entre-desde (arbol-der a) inf sup cuenta))
        ((> (arbol-raiz a) sup)
         (cantidad-entre-desde (arbol-izq a) inf sup cuenta))
        (else
         (cantidad-entre-desde (arbol-der a) inf sup
                               (cantidad-entre-desde (arbol-izq a) inf sup
                                                     (+ cuenta 1))))))

; firma: (arbol-de numero) numero numero -> natural
(define (cantidad-entre a inf sup)
  (cantidad-entre-desde a inf sup 0))
;;; pruebas
(define (numeros)
  (lista->abb '(5 3 8 3 7 5 9 1 5)))
(probar "los repetidos cuentan todos" (cantidad-entre (numeros) 3 5) 5)
(probar "una sola cota repetida" (cantidad-entre (numeros) 5 5) 3)
(probar "a la derecha de la raíz" (cantidad-entre (numeros) 6 8) 2)
(probar "todos" (cantidad-entre (numeros) 0 100) 9)
(probar "ninguno, por arriba" (cantidad-entre (numeros) 10 20) 0)
(probar "cotas cruzadas" (cantidad-entre (numeros) 8 3) 0)
(probar "el árbol vacío" (cantidad-entre arbol-vacio 0 10) 0)
(probar "poda: con la raíz menor que inf, el izquierdo no se mira"
        (cantidad-entre (crea-arbol 5 (crea-hoja 'no-mirar) (crea-hoja 7)) 6 9)
        1)
(probar "poda: con la raíz mayor que sup, el derecho no se mira"
        (cantidad-entre (crea-arbol 5 (crea-hoja 2) (crea-hoja 'no-mirar)) 1 4)
        1)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: los repetidos" (cantidad-entre (numeros) 3 5) 5)
(probar "con nil: una cadena de iguales"
        (cantidad-entre (lista->abb '(4 4 4 4)) 4 4)
        4)
