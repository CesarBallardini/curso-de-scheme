; fuentes: CA-8.1
;;; propuesto
; A. menor-abb: el menor valor de un árbol de búsqueda no vacío.
; B. mayor-abb: el mayor.
; Con el árbol vacío no hay menor ni mayor: no se piden.
; (menor-abb (crea-arbol 8 (crea-hoja 3) (crea-hoja 12)))   ; ⇒ 3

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

; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (menor-abb a)
  ...)

; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (mayor-abb a)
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

; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (menor-abb a)
  (if (arbol-vacio? (arbol-izq a))
      (arbol-raiz a)
      (menor-abb (arbol-izq a))))

; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (mayor-abb a)
  (if (arbol-vacio? (arbol-der a))
      (arbol-raiz a)
      (mayor-abb (arbol-der a))))
;;; alternativa con-candidato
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

; El menor de a, sabiendo que candidato es menor que todo lo que está
; por encima de a. Llega hasta el vacío y devuelve el último candidato.
; firma: (arbol-de numero) numero -> numero
(define (menor-desde a candidato)
  (if (arbol-vacio? a)
      candidato
      (menor-desde (arbol-izq a) (arbol-raiz a))))

; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (menor-abb a)
  (menor-desde (arbol-izq a) (arbol-raiz a)))

; firma: (arbol-de numero) numero -> numero
(define (mayor-desde a candidato)
  (if (arbol-vacio? a)
      candidato
      (mayor-desde (arbol-der a) (arbol-raiz a))))

; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (mayor-abb a)
  (mayor-desde (arbol-der a) (arbol-raiz a)))
;;; alternativa primero-del-inorden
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

; El último elemento de una lista no vacía.
; firma: (lista-de a) -> a
(define (ultimo lista)
  (if (null? (cdr lista))
      (car lista)
      (ultimo (cdr lista))))

; Recorre el árbol entero para quedarse con un solo valor.
; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (menor-abb a)
  (car (inorden a)))

; firma: (arbol-de numero) -> numero, con el árbol no vacío
(define (mayor-abb a)
  (ultimo (inorden a)))
;;; pruebas
(define abb
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))
(probar "A: el árbol del texto" (menor-abb abb) 1)
(probar "B: el árbol del texto" (mayor-abb abb) 15)
(probar "A y B: una hoja sola"
        (list (menor-abb (crea-hoja 7)) (mayor-abb (crea-hoja 7)))
        '(7 7))
(probar "A: sin hijo izquierdo, la raíz es el menor"
        (menor-abb (crea-arbol 5 arbol-vacio (crea-hoja 9)))
        5)
(probar "B: sin hijo derecho, la raíz es el mayor"
        (mayor-abb (crea-arbol 5 (crea-hoja 2) arbol-vacio))
        5)
(probar "A: el menor no es una hoja"
        (menor-abb (crea-arbol 20
                               (crea-arbol 10 arbol-vacio (crea-hoja 15))
                               (crea-hoja 30)))
        10)
(probar "B: el mayor tiene un hijo izquierdo"
        (mayor-abb (crea-arbol 20
                               (crea-hoja 10)
                               (crea-arbol 30 (crea-hoja 25) arbol-vacio)))
        30)
(probar "A y B: números negativos y fracciones"
        (list (menor-abb (crea-arbol 0 (crea-hoja -7/2) (crea-hoja 1/3)))
              (mayor-abb (crea-arbol 0 (crea-hoja -7/2) (crea-hoja 1/3))))
        '(-7/2 1/3))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el menor no es una hoja"
        (menor-abb (crea-arbol 20
                               (crea-arbol 10 arbol-vacio (crea-hoja 15))
                               (crea-hoja 30)))
        10)
(probar "con nil: el mayor de una cadena"
        (mayor-abb (crea-arbol 1 arbol-vacio
                               (crea-arbol 2 arbol-vacio (crea-hoja 3))))
        3)
