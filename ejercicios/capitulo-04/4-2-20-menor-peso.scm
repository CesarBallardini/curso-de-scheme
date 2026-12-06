; fuentes: FRSF-guia2-ej40
;;; propuesto
; Un árbol con pesos tiene un número positivo, su peso, en cada hoja; el
; valor de los nodos internos no cuenta (aquí es el símbolo nodo). La
; profundidad de una hoja es la cantidad de aristas desde la raíz hasta
; ella. El peso del árbol es la suma, sobre todas las hojas, del peso de
; la hoja por su profundidad.
; Escribir peso-de-arbol y arbol-de-menor-peso, que recibe una lista de
; al menos un árbol con pesos y devuelve el de menor peso (si hay
; empate, el primero de la lista). Conviene un auxiliar que reciba
; además la profundidad del nodo actual.
; (peso-de-arbol (crea-arbol 'nodo
;                            (crea-hoja 7)
;                            (crea-arbol 'nodo (crea-hoja 2) (crea-hoja 3))))
; ⇒ 17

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

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; firma: (arbol-de numero) -> numero
(define (peso-de-arbol a)
  ...)

; firma: (lista-de (arbol-de numero)) -> (arbol-de numero)
(define (arbol-de-menor-peso arboles)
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

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; El peso de a, si su raíz está a esa profundidad en el árbol completo.
; firma: (arbol-de numero) natural -> numero
(define (peso-desde a profundidad)
  (cond ((arbol-vacio? a) 0)
        ((hoja? a) (* (arbol-raiz a) profundidad))
        (else (+ (peso-desde (arbol-izq a) (+ profundidad 1))
                 (peso-desde (arbol-der a) (+ profundidad 1))))))

; firma: (arbol-de numero) -> numero
(define (peso-de-arbol a)
  (peso-desde a 0))

; El primero, si no pesa más que el mejor del resto; si no, ese.
; firma: (lista-de (arbol-de numero)) -> (arbol-de numero)
(define (arbol-de-menor-peso arboles)
  (if (null? (cdr arboles))
      (car arboles)
      (let ((del-resto (arbol-de-menor-peso (cdr arboles))))
        (if (<= (peso-de-arbol (car arboles)) (peso-de-arbol del-resto))
            (car arboles)
            del-resto))))
;;; alternativa por-subarboles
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

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; La suma de los pesos de las hojas.
; firma: (arbol-de numero) -> numero
(define (suma-de-hojas a)
  (cond ((arbol-vacio? a) 0)
        ((hoja? a) (arbol-raiz a))
        (else (+ (suma-de-hojas (arbol-izq a))
                 (suma-de-hojas (arbol-der a))))))

; Cada hoja suma su peso una vez por cada nodo interno que tiene encima:
; tantas veces como su profundidad.
; firma: (arbol-de numero) -> numero
(define (peso-de-arbol a)
  (if (or (arbol-vacio? a) (hoja? a))
      0
      (+ (suma-de-hojas a)
         (peso-de-arbol (arbol-izq a))
         (peso-de-arbol (arbol-der a)))))

; Recorre la lista una vez con el mejor árbol hasta ahora y su peso, y
; pesa cada árbol una sola vez.
; firma: (arbol-de numero) numero (lista-de (arbol-de numero)) -> (arbol-de numero)
(define (menor-entre mejor peso-mejor resto)
  (cond ((null? resto) mejor)
        ((< (peso-de-arbol (car resto)) peso-mejor)
         (menor-entre (car resto) (peso-de-arbol (car resto)) (cdr resto)))
        (else (menor-entre mejor peso-mejor (cdr resto)))))

; firma: (lista-de (arbol-de numero)) -> (arbol-de numero)
(define (arbol-de-menor-peso arboles)
  (menor-entre (car arboles) (peso-de-arbol (car arboles)) (cdr arboles)))
;;; pruebas
(define parejo
  (crea-arbol 'nodo
              (crea-arbol 'nodo (crea-hoja 2) (crea-hoja 3))
              (crea-arbol 'nodo (crea-hoja 5) (crea-hoja 7))))
(define escalera
  (crea-arbol 'nodo
              (crea-hoja 7)
              (crea-arbol 'nodo
                          (crea-hoja 5)
                          (crea-arbol 'nodo (crea-hoja 2) (crea-hoja 3)))))
(define al-reves
  (crea-arbol 'nodo
              (crea-hoja 2)
              (crea-arbol 'nodo
                          (crea-hoja 3)
                          (crea-arbol 'nodo (crea-hoja 5) (crea-hoja 7)))))
(define escalera-espejada
  (crea-arbol 'nodo
              (crea-arbol 'nodo
                          (crea-arbol 'nodo (crea-hoja 3) (crea-hoja 2))
                          (crea-hoja 5))
              (crea-hoja 7)))

(probar "todas las hojas a profundidad 2" (peso-de-arbol parejo) 34)
(probar "las pesas pesadas arriba" (peso-de-arbol escalera) 32)
(probar "las pesas pesadas abajo" (peso-de-arbol al-reves) 44)
(probar "una hoja sola está a profundidad 0" (peso-de-arbol (crea-hoja 9)) 0)
(probar "dos hojas" (peso-de-arbol (crea-arbol 'nodo (crea-hoja 4) (crea-hoja 6))) 10)
(probar "un nodo con un solo hijo"
        (peso-de-arbol (crea-arbol 'nodo (crea-hoja 4) arbol-vacio))
        4)
(probar "el valor de los nodos internos no cuenta"
        (peso-de-arbol (crea-arbol 100 (crea-hoja 4) (crea-hoja 6)))
        10)
(probar "el menor, en el medio"
        (arbol-de-menor-peso (list parejo escalera al-reves))
        escalera)
(probar "el menor, al final"
        (arbol-de-menor-peso (list al-reves parejo))
        parejo)
(probar "un solo árbol"
        (arbol-de-menor-peso (list al-reves))
        al-reves)
(probar "empate: el primero de la lista"
        (arbol-de-menor-peso (list al-reves escalera-espejada escalera))
        escalera-espejada)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el árbol se escribe distinto"
        (crea-arbol 'nodo (crea-hoja 4) arbol-vacio)
        '(nodo (4 nil nil) nil))
(probar "con nil: un nodo con un solo hijo"
        (peso-de-arbol (crea-arbol 'nodo (crea-hoja 4) arbol-vacio))
        4)
(probar "con nil: el menor de tres"
        (let ((a (crea-arbol 'nodo (crea-hoja 2)
                             (crea-arbol 'nodo (crea-hoja 3) (crea-hoja 5))))
              (b (crea-arbol 'nodo (crea-hoja 5)
                             (crea-arbol 'nodo (crea-hoja 3) (crea-hoja 2)))))
          (equal? (arbol-de-menor-peso (list a b)) b))
        #t)
