; fuentes: TEC-T1-2.7
;;; propuesto
; Escribir sin-elemento, el árbol de búsqueda a sin el valor x, devuelto
; nuevo. Si x no está, el árbol queda igual. Al quitar un nodo:
; - si no tiene hijo izquierdo, su lugar lo ocupa el derecho;
; - si no tiene hijo derecho, lo ocupa el izquierdo;
; - si tiene los dos, su valor se reemplaza por el menor del subárbol
;   derecho, que se quita de ese subárbol.
; menor-abb es el del ejercicio 4-3-02.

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

; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (sin-elemento x a)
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

; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (sin-elemento x a)
  (cond ((arbol-vacio? a) a)
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (sin-elemento x (arbol-izq a))
                     (arbol-der a)))
        ((> x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (sin-elemento x (arbol-der a))))
        ((arbol-vacio? (arbol-izq a)) (arbol-der a))
        ((arbol-vacio? (arbol-der a)) (arbol-izq a))
        (else
         (let ((sucesor (menor-abb (arbol-der a))))
           (crea-arbol sucesor
                       (arbol-izq a)
                       (sin-elemento sucesor (arbol-der a)))))))
;;; alternativa sin-el-menor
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

; El árbol no vacío a sin su menor valor: se baja por la izquierda, y el
; menor, que no tiene hijo izquierdo, deja su lugar a su derecho.
; firma: (arbol-de numero) -> (arbol-de numero), con el árbol no vacío
(define (sin-el-menor a)
  (if (arbol-vacio? (arbol-izq a))
      (arbol-der a)
      (crea-arbol (arbol-raiz a)
                  (sin-el-menor (arbol-izq a))
                  (arbol-der a))))

; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (sin-elemento x a)
  (cond ((arbol-vacio? a) a)
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (sin-elemento x (arbol-izq a))
                     (arbol-der a)))
        ((> x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (sin-elemento x (arbol-der a))))
        ((arbol-vacio? (arbol-izq a)) (arbol-der a))
        ((arbol-vacio? (arbol-der a)) (arbol-izq a))
        (else
         (crea-arbol (menor-abb (arbol-der a))
                     (arbol-izq a)
                     (sin-el-menor (arbol-der a))))))
;;; pruebas
(define (resto-derecho)
  (crea-arbol 12 (crea-hoja 10) (crea-hoja 15)))
(define (abb)
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (resto-derecho)))
(probar "una hoja"
        (sin-elemento 1 (abb))
        (crea-arbol 8
                    (crea-arbol 3 arbol-vacio
                                (crea-arbol 6 (crea-hoja 4) arbol-vacio))
                    (resto-derecho)))
(probar "un nodo con solo el hijo izquierdo"
        (sin-elemento 6 (abb))
        (crea-arbol 8
                    (crea-arbol 3 (crea-hoja 1) (crea-hoja 4))
                    (resto-derecho)))
(probar "un nodo con solo el hijo derecho"
        (sin-elemento 5 (crea-arbol 5 arbol-vacio
                                    (crea-arbol 7 (crea-hoja 6) arbol-vacio)))
        (crea-arbol 7 (crea-hoja 6) arbol-vacio))
(probar "un nodo con dos hijos: sube el menor de su derecho"
        (sin-elemento 3 (abb))
        (crea-arbol 8
                    (crea-arbol 4 (crea-hoja 1) (crea-hoja 6))
                    (resto-derecho)))
(probar "la raíz"
        (sin-elemento 8 (abb))
        (crea-arbol 10
                    (crea-arbol 3 (crea-hoja 1)
                                (crea-arbol 6 (crea-hoja 4) arbol-vacio))
                    (crea-arbol 12 arbol-vacio (crea-hoja 15))))
(probar "un valor que no está" (sin-elemento 5 (abb)) (abb))
(probar "el árbol vacío" (sin-elemento 5 arbol-vacio) arbol-vacio)
(probar "la única hoja" (sin-elemento 9 (crea-hoja 9)) arbol-vacio)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: dos hijos"
        (sin-elemento 3 (abb))
        '(8 (4 (1 nil nil) (6 nil nil)) (12 (10 nil nil) (15 nil nil))))
(probar "con nil: la única hoja" (sin-elemento 9 (crea-hoja 9)) 'nil)
