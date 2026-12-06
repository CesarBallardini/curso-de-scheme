; fuentes: HtDP2e-ej-498
;;; propuesto
; La profundidad de un nodo es la cantidad de aristas desde la raíz: la
; raíz tiene profundidad 0, sus hijos 1, sus nietos 2. La altura de un
; árbol es la mayor profundidad de sus nodos (y la del vacío es -1).
; profundidad-maxima recibe un árbol a y la profundidad p de su raíz
; dentro de un árbol más grande, y devuelve la mayor profundidad de un
; nodo de a. Si a está vacío, devuelve la profundidad de su padre, p - 1.
; Completar los cuatro huecos: tres en profundidad-maxima, y uno en
; altura, que la usa.
; (profundidad-maxima (crea-arbol 2 (crea-hoja 7) (crea-hoja 4)) 1) ; ⇒ 2
; (altura (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                     (crea-hoja 9)))           ; ⇒ 2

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

; firma: (arbol-de a) entero -> entero
(define (profundidad-maxima a p)
  (if (arbol-vacio? a)
      ...
      (max (profundidad-maxima (arbol-izq a) ...)
           (profundidad-maxima (arbol-der a) ...))))

; firma: (arbol-de a) -> entero
(define (altura a)
  (profundidad-maxima a ...))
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

; p es la profundidad de la raíz de a: cada hijo está un nivel más abajo.
; firma: (arbol-de a) entero -> entero
(define (profundidad-maxima a p)
  (if (arbol-vacio? a)
      (- p 1)
      (max (profundidad-maxima (arbol-izq a) (+ p 1))
           (profundidad-maxima (arbol-der a) (+ p 1)))))

; La raíz del árbol entero está a profundidad 0.
; firma: (arbol-de a) -> entero
(define (altura a)
  (profundidad-maxima a 0))
;;; alternativa dos-acumuladores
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

; Dos acumuladores: p es la profundidad de la raíz de a, y m la mayor
; profundidad de los nodos ya visitados, los que quedan a la izquierda
; de a. Devuelve la mayor profundidad vista al terminar con a: el
; resultado del izquierdo es el m del derecho.
; firma: (arbol-de a) entero entero -> entero
(define (profundidad-maxima-vista a p m)
  (if (arbol-vacio? a)
      m
      (profundidad-maxima-vista
       (arbol-der a)
       (+ p 1)
       (profundidad-maxima-vista (arbol-izq a) (+ p 1) (max m p)))))

; firma: (arbol-de a) entero -> entero
(define (profundidad-maxima a p)
  (profundidad-maxima-vista a p (- p 1)))

; firma: (arbol-de a) -> entero
(define (altura a)
  (profundidad-maxima a 0))
;;; alternativa sin-acumulador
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

; La altura de 4-2-medir, sin acumulador.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; Bajar la raíz de a a la profundidad p baja todos sus nodos p niveles.
; firma: (arbol-de a) entero -> entero
(define (profundidad-maxima a p)
  (+ p (altura a)))
;;; pruebas
(define del-texto
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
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
(probar "altura: el árbol del texto"
        (altura del-texto) 2)
(probar "altura: una hoja tiene altura 0"
        (altura (crea-hoja 7)) 0)
(probar "altura: el árbol vacío tiene altura -1"
        (altura arbol-vacio) -1)
(probar "altura: el izquierdo del árbol del texto"
        (altura (arbol-izq del-texto)) 1)
(probar "altura: una cadena de siete nodos"
        (altura cadena) 6)
(probar "altura: un árbol lleno de siete nodos"
        (altura lleno) 2)
(probar "altura: la rama más larga está a la izquierda"
        (altura (crea-arbol 1
                            (crea-arbol 2 (crea-arbol 3 (crea-hoja 4) arbol-vacio)
                                        arbol-vacio)
                            (crea-hoja 5)))
        3)
(probar "profundidad-maxima: una hoja a profundidad 3"
        (profundidad-maxima (crea-hoja 8) 3) 3)
(probar "profundidad-maxima: un vacío a profundidad 4 da la de su padre"
        (profundidad-maxima arbol-vacio 4) 3)
(probar "profundidad-maxima: el izquierdo del árbol del texto, a profundidad 1"
        (profundidad-maxima (arbol-izq del-texto) 1) 2)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol del texto"
        (altura (crea-arbol 6
                            (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                            (crea-hoja 9)))
        2)
(probar "con nil: una hoja"
        (altura (crea-hoja 7)) 0)
(probar "con nil: el árbol vacío"
        (altura arbol-vacio) -1)
