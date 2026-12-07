; fuentes: USM-T4-3
;;; propuesto
; Escribir suma-del-camino, que busca x en un árbol de búsqueda y
; devuelve la suma de los valores de todos los nodos que la búsqueda
; compara con x, incluido el de x. Si x no está, devuelve #f.
; En el árbol (8 (3 () ()) (12 () ())):
; (suma-del-camino 3 arbol)    ; ⇒ 11, por 8 + 3
; (suma-del-camino 5 arbol)    ; ⇒ #f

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

; firma: numero (arbol-de numero) -> numero o #f
(define (suma-del-camino x a)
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

; firma: numero (arbol-de numero) -> numero o #f
(define (suma-del-camino x a)
  (cond ((arbol-vacio? a) #f)
        ((= x (arbol-raiz a)) x)
        ((< x (arbol-raiz a))
         (let ((resto (suma-del-camino x (arbol-izq a))))
           (and resto (+ (arbol-raiz a) resto))))
        (else
         (let ((resto (suma-del-camino x (arbol-der a))))
           (and resto (+ (arbol-raiz a) resto))))))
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

; La suma del camino hasta x en a, más lo ya sumado en los nodos de
; arriba; #f si x no está. Recursión de cola: no deja sumas pendientes.
; firma: numero (arbol-de numero) numero -> numero o #f
(define (suma-desde x a sumado)
  (cond ((arbol-vacio? a) #f)
        ((= x (arbol-raiz a)) (+ sumado x))
        ((< x (arbol-raiz a))
         (suma-desde x (arbol-izq a) (+ sumado (arbol-raiz a))))
        (else
         (suma-desde x (arbol-der a) (+ sumado (arbol-raiz a))))))

; firma: numero (arbol-de numero) -> numero o #f
(define (suma-del-camino x a)
  (suma-desde x a 0))
;;; alternativa con-el-lado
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

; El subárbol de a donde puede estar x, si no es la raíz.
; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (lado-de x a)
  (if (< x (arbol-raiz a))
      (arbol-izq a)
      (arbol-der a)))

; firma: numero (arbol-de numero) -> numero o #f
(define (suma-del-camino x a)
  (cond ((arbol-vacio? a) #f)
        ((= x (arbol-raiz a)) x)
        (else
         (let ((resto (suma-del-camino x (lado-de x a))))
           (and resto (+ (arbol-raiz a) resto))))))
;;; pruebas
(define abb
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))
(probar "la raíz sola" (suma-del-camino 8 abb) 8)
(probar "bajando a la izquierda y a la derecha: 8 + 3 + 6 + 4"
        (suma-del-camino 4 abb) 21)
(probar "por la derecha: 8 + 12 + 15" (suma-del-camino 15 abb) 35)
(probar "un valor que no está" (suma-del-camino 5 abb) #f)
(probar "un valor mayor que todos" (suma-del-camino 20 abb) #f)
(probar "el árbol vacío" (suma-del-camino 1 arbol-vacio) #f)
(probar "una suma que da cero no es #f"
        (suma-del-camino -5 (crea-arbol 5 (crea-hoja -5) arbol-vacio))
        0)
(probar "el cero en la raíz"
        (suma-del-camino 0 (crea-arbol 0 (crea-hoja -5) (crea-hoja 5)))
        0)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: una cadena hacia la derecha"
        (suma-del-camino 3 (crea-arbol 1 arbol-vacio
                                       (crea-arbol 2 arbol-vacio (crea-hoja 3))))
        6)
(probar "con nil: un valor que no está"
        (suma-del-camino 9 (crea-arbol 5 (crea-hoja 2) (crea-hoja 7)))
        #f)
