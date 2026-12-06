; fuentes: CA-8.8, CA-8.9, UNAM-P3-E5, HtDP2e-ej-485
; Tres medidas de un árbol: si es una hoja, su altura y la suma de sus
; valores. Cada una sigue el molde «árbol», con los selectores de la
; barrera.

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

(define ejemplo
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))

; hoja?: si un árbol no vacío tiene sus dos subárboles vacíos. No es
; recursiva: mira un solo nodo.
; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

(hoja? (crea-hoja 7))                  ; ⇒ #t
(hoja? ejemplo)                        ; ⇒ #f
(hoja? (arbol-der ejemplo))            ; ⇒ #t

; altura: cuántas aristas tiene el camino más largo desde la raíz hasta
; una hoja. Un nodo solo tiene altura 0, y el vacío, -1: así un nodo
; tiene siempre uno más que el más alto de sus hijos.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

(altura ejemplo)                       ; ⇒ 2
(altura (crea-hoja 7))                 ; ⇒ 0
(altura arbol-vacio)                   ; ⇒ -1
(altura (arbol-izq ejemplo))           ; ⇒ 1

; suma-de-arbol: la suma de los valores de un árbol de números.
; firma: (arbol-de numero) -> numero
(define (suma-de-arbol a)
  (if (arbol-vacio? a)
      0
      (+ (arbol-raiz a)
         (suma-de-arbol (arbol-izq a))
         (suma-de-arbol (arbol-der a)))))

(suma-de-arbol ejemplo)                ; ⇒ 28
(suma-de-arbol (crea-arbol 5 (crea-hoja 1) (crea-hoja 3))) ; ⇒ 9
(suma-de-arbol arbol-vacio)            ; ⇒ 0

; llamadas-de-suma: cuántas llamadas hace (suma-de-arbol a), contando
; la primera. Una por cada nodo, y una por cada subárbol vacío.
; firma: (arbol-de a) -> natural
(define (llamadas-de-suma a)
  (if (arbol-vacio? a)
      1
      (+ 1
         (llamadas-de-suma (arbol-izq a))
         (llamadas-de-suma (arbol-der a)))))

(llamadas-de-suma ejemplo)             ; ⇒ 11

; Dos formas extremas con siete nodos: una cadena, en la que cada nodo
; tiene solo un hijo, a la derecha, y es una lista disfrazada; y un árbol
; lleno, en el que todos los niveles están completos.
(define cadena
  (crea-arbol 1 arbol-vacio
   (crea-arbol 2 arbol-vacio
    (crea-arbol 3 arbol-vacio
     (crea-arbol 4 arbol-vacio
      (crea-arbol 5 arbol-vacio
       (crea-arbol 6 arbol-vacio
        (crea-hoja 7))))))))

(define lleno
  (crea-arbol 4
              (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
              (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))

(suma-de-arbol cadena)                 ; ⇒ 28
(suma-de-arbol lleno)                  ; ⇒ 28
(llamadas-de-suma cadena)              ; ⇒ 15
(llamadas-de-suma lleno)               ; ⇒ 15
(altura cadena)                        ; ⇒ 6
(altura lleno)                         ; ⇒ 2
