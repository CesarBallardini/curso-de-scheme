; fuentes: ML-7.54
; Demostrar, por inducción sobre el camino p, que para todo camino p
;   (arbol-infinito-raiz (subarbol-del-camino p cadenas-binarias))
;     = (cadena-del-camino p):
; bajar por cadenas-binarias, del ejercicio 6-3-39, siguiendo una lista
; de pasos izq y der, lleva al nodo cuya cadena tiene un 0 por cada izq
; y un 1 por cada der, en el orden del camino. Primero, un lema sobre
; mapa-arbol-infinito.
;;; contexto
; El árbol infinito, mapa-arbol-infinito y cadenas-binarias, del
; ejercicio 6-3-39.
; firma: a (promesa-de (arbol-infinito-de a)) (promesa-de (arbol-infinito-de a))
;        -> (arbol-infinito-de a)
(define (crea-arbol-infinito r i d)
  (list r i d))

; firma: (arbol-infinito-de a) -> a
(define (arbol-infinito-raiz a)
  (car a))

; firma: (arbol-infinito-de a) -> (arbol-infinito-de a)
(define (arbol-infinito-izq a)
  (force (cadr a)))

; firma: (arbol-infinito-de a) -> (arbol-infinito-de a)
(define (arbol-infinito-der a)
  (force (caddr a)))

; firma: (a -> b) (arbol-infinito-de a) -> (arbol-infinito-de b)
(define (mapa-arbol-infinito f a)
  (crea-arbol-infinito (f (arbol-infinito-raiz a))
                       (delay (mapa-arbol-infinito f (arbol-infinito-izq a)))
                       (delay (mapa-arbol-infinito f (arbol-infinito-der a)))))

; firma: (arbol-infinito-de (lista-de natural))
(define cadenas-binarias
  (crea-arbol-infinito '()
                       (delay (mapa-arbol-infinito (lambda (c) (cons 0 c)) cadenas-binarias))
                       (delay (mapa-arbol-infinito (lambda (c) (cons 1 c)) cadenas-binarias))))

; subarbol-del-camino: el subárbol al que se llega desde a dando los
; pasos del camino, en orden: el primero, desde la raíz.
; firma: (lista-de simbolo) (arbol-infinito-de a) -> (arbol-infinito-de a)
(define (subarbol-del-camino camino a)
  (cond ((null? camino) a)
        ((eq? (car camino) 'izq)
         (subarbol-del-camino (cdr camino) (arbol-infinito-izq a)))
        (else
         (subarbol-del-camino (cdr camino) (arbol-infinito-der a)))))

; cadena-del-camino: un 0 por cada izq y un 1 por cada der, en orden.
; firma: (lista-de simbolo) -> (lista-de natural)
(define (cadena-del-camino camino)
  (if (null? camino)
      '()
      (cons (if (eq? (car camino) 'izq) 0 1)
            (cadena-del-camino (cdr camino)))))

; caminos-de-largo: todos los caminos de n pasos, para la última tabla.
; firma: natural -> (lista-de (lista-de simbolo))
(define (caminos-de-largo n)
  (if (= n 0)
      '(())
      (let ((cortos (caminos-de-largo (- n 1))))
        (append (map (lambda (c) (cons 'izq c)) cortos)
                (map (lambda (c) (cons 'der c)) cortos)))))

; El testigo de las filas «escribir»: en el paso del teorema, el camino
; es (cons 'der q).
(define q '(izq izq der))
;;; clasificar
; El lema: para todo camino p, toda función f y todo árbol a,
;   (arbol-infinito-raiz (subarbol-del-camino p (mapa-arbol-infinito f a)))
;     = (f (arbol-infinito-raiz (subarbol-del-camino p a))).
; Por inducción sobre p, para todos los árboles a la vez. Caso base,
; p = '(). Elegir lo que justifica cada igualdad, o «no vale».
; Los selectores y crea-arbol-infinito no tienen opción: un renglón que
; los usa junto con otra definición se justifica con la otra.
; opciones: definición de subarbol-del-camino, definición de mapa-arbol-infinito, definición de cadenas-binarias, definición de cadena-del-camino, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(subarbol-del-camino '() (mapa-arbol-infinito f a)) = (mapa-arbol-infinito f a)" ; ⇒ definición de subarbol-del-camino
; La primera cláusula del cond: el camino vacío no baja.
"(arbol-infinito-raiz (mapa-arbol-infinito f a)) = (arbol-infinito-raiz a)" ; ⇒ no vale
; El mapa cambia la raíz: es (f (arbol-infinito-raiz a)), no la raíz de a.
"(arbol-infinito-raiz (mapa-arbol-infinito f a)) = (f (arbol-infinito-raiz a))" ; ⇒ definición de mapa-arbol-infinito
; El primer argumento de crea-arbol-infinito en mapa-arbol-infinito, leído con arbol-infinito-raiz.
"(f (arbol-infinito-raiz a)) = (f (arbol-infinito-raiz (subarbol-del-camino '() a)))" ; ⇒ definición de subarbol-del-camino
; La primera cláusula, de derecha a izquierda.
;;; clasificar
; El lema, paso: p es (cons 'izq q), y la hipótesis inductiva, para q y
; para todo árbol, es
;   (arbol-infinito-raiz (subarbol-del-camino q (mapa-arbol-infinito f t)))
;     = (f (arbol-infinito-raiz (subarbol-del-camino q t))),
; con t cualquier árbol. El caso (cons 'der q) es igual, con der.
; Elegir lo que justifica cada igualdad, o «no vale».
; opciones: definición de subarbol-del-camino, definición de mapa-arbol-infinito, definición de cadenas-binarias, definición de cadena-del-camino, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(subarbol-del-camino (cons 'izq q) (mapa-arbol-infinito f a)) = (subarbol-del-camino q (arbol-infinito-izq (mapa-arbol-infinito f a)))" ; ⇒ definición de subarbol-del-camino
; La segunda cláusula del cond: el primer paso es izq.
"(arbol-infinito-izq (mapa-arbol-infinito f a)) = (mapa-arbol-infinito f (arbol-infinito-izq a))" ; ⇒ definición de mapa-arbol-infinito
; Forzar la promesa del hijo izquierdo del mapa da el mapa del hijo izquierdo: es la expresión demorada.
"(arbol-infinito-izq (mapa-arbol-infinito f a)) = (arbol-infinito-izq a)" ; ⇒ no vale
; El hijo del mapa es un mapa: sus nodos son los de (arbol-infinito-izq a) transformados por f.
"(arbol-infinito-raiz (subarbol-del-camino q (mapa-arbol-infinito f (arbol-infinito-izq a)))) = (f (arbol-infinito-raiz (subarbol-del-camino q (arbol-infinito-izq a))))" ; ⇒ hipótesis inductiva
; La hipótesis para q, con el árbol t igual a (arbol-infinito-izq a). Por eso el lema se demuestra para todos los árboles a la vez: el paso la usa con otro árbol.
"(f (arbol-infinito-raiz (subarbol-del-camino q (arbol-infinito-izq a)))) = (f (arbol-infinito-raiz (subarbol-del-camino (cons 'izq q) a)))" ; ⇒ definición de subarbol-del-camino
; La segunda cláusula, de derecha a izquierda.
;;; clasificar
; El teorema: (arbol-infinito-raiz (subarbol-del-camino p cadenas-binarias))
; es (cadena-del-camino p). Caso base, p = '(). Elegir lo que justifica
; cada igualdad, o «no vale».
; opciones: definición de subarbol-del-camino, definición de mapa-arbol-infinito, definición de cadenas-binarias, definición de cadena-del-camino, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(subarbol-del-camino '() cadenas-binarias) = cadenas-binarias"          ; ⇒ definición de subarbol-del-camino
; El camino vacío se queda en la raíz.
"(subarbol-del-camino '() cadenas-binarias) = (arbol-infinito-izq cadenas-binarias)" ; ⇒ no vale
; Sin pasos no se baja a ningún hijo.
"(arbol-infinito-raiz cadenas-binarias) = '()"                            ; ⇒ definición de cadenas-binarias
; La raíz del árbol es la cadena vacía.
"'() = (cadena-del-camino '())"                                           ; ⇒ definición de cadena-del-camino
; La primera rama, de derecha a izquierda.
;;; clasificar
; El teorema, paso: p es (cons 'der q), y la hipótesis inductiva es
;   (arbol-infinito-raiz (subarbol-del-camino q cadenas-binarias))
;     = (cadena-del-camino q).
; «propiedad ya probada» es el lema de las dos primeras tablas. El caso
; (cons 'izq q) es igual, con 0. Elegir lo que justifica cada igualdad,
; o «no vale».
; opciones: definición de subarbol-del-camino, definición de mapa-arbol-infinito, definición de cadenas-binarias, definición de cadena-del-camino, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(subarbol-del-camino (cons 'der q) cadenas-binarias) = (subarbol-del-camino q (arbol-infinito-der cadenas-binarias))" ; ⇒ definición de subarbol-del-camino
; La tercera cláusula del cond: el primer paso es der.
"(arbol-infinito-der cadenas-binarias) = (mapa-arbol-infinito (lambda (c) (cons 1 c)) cadenas-binarias)" ; ⇒ definición de cadenas-binarias
; El hijo derecho es el mismo árbol, con un 1 adelante de cada cadena.
"(arbol-infinito-raiz (subarbol-del-camino q (mapa-arbol-infinito (lambda (c) (cons 1 c)) cadenas-binarias))) = (cons 1 (arbol-infinito-raiz (subarbol-del-camino q cadenas-binarias)))" ; ⇒ propiedad ya probada
; El lema, con f igual a (lambda (c) (cons 1 c)) y a igual a cadenas-binarias; aplicar la lambda es poner el valor en el lugar de c.
"(arbol-infinito-raiz (subarbol-del-camino q cadenas-binarias)) = (cadena-del-camino (cons 'der q))" ; ⇒ no vale
; Es circular: la hipótesis habla de q, y el lado derecho es lo que se quiere demostrar para (cons 'der q). Además es falso: falta el 1 del primer paso.
"(cons 1 (arbol-infinito-raiz (subarbol-del-camino q cadenas-binarias))) = (cons 1 (cadena-del-camino q))" ; ⇒ hipótesis inductiva
; La raíz del subárbol del resto del camino, reemplazada por lo que la hipótesis dice que vale.
"(cons 1 (cadena-del-camino q)) = (append (cadena-del-camino q) '(1))" ; ⇒ no vale
; El primer paso del camino es la primera cifra de la cadena, no la última: el 1 que agrega el hijo derecho queda adelante de todo lo que agregan los pasos siguientes.
"(cons 1 (cadena-del-camino q)) = (cadena-del-camino (cons 'der q))"     ; ⇒ definición de cadena-del-camino
; La segunda rama, de derecha a izquierda: el primer paso es der, y da 1.
;;; escribir
; Con el testigo del contexto: q es (izq izq der).
; ? La cadena del nodo al que lleva el camino (cons 'der q), escrita con
;   cons y cadena-del-camino.
(cons 1 (cadena-del-camino q))
; (1 0 0 1): el 1 del primer paso, y después la cadena de q. Agregar el 1 al final da (0 0 1 1), el error de la sexta fila de la última tabla.
; ? La expresión (arbol-infinito-izq (arbol-infinito-der (arbol-infinito-der
;   cadenas-binarias))) baja al nodo de un camino. Escribir ese camino
;   como lista de pasos.
'(der der izq)
; La expresión se escribe de afuera hacia adentro, pero se evalúa de adentro hacia afuera: el primer paso es el arbol-infinito-der de más adentro. Leída como está escrita, izq der der, da el camino al revés: es la «cadena invertida» de MacLennan, que escribe el camino como una composición.
; ? El valor de (arbol-infinito-raiz (subarbol-del-camino q
;   (mapa-arbol-infinito length cadenas-binarias))), escrito sin el
;   árbol: con length y cadena-del-camino.
(length (cadena-del-camino q))
; El lema, con f igual a length, y después el teorema: la raíz del subárbol es (length (cadena-del-camino q)), que es 3. Cada camino lleva a una cadena de su mismo largo.
;;; predecir
; El teorema en los 64 caminos de seis pasos.
(define caminos (caminos-de-largo 6))
(equal? (map (lambda (c) (arbol-infinito-raiz (subarbol-del-camino c cadenas-binarias))) caminos)
        (map cadena-del-camino caminos)) ; ⇒ #t
; Son todos los caminos de seis pasos, y ninguno falla; pero hay caminos de cualquier largo, y para ellos vale por la demostración, no por esta comprobación.
