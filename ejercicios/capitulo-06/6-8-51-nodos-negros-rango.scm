; fuentes: CA-13.14
; Concrete Abstractions da otra definición de los árboles rojinegros: en
; lugar de un color, cada nodo tiene un rango, un natural, y
;   R1. el árbol vacío tiene rango 0, y el padre de un vacío, rango 1;
;   R2. el rango de un nodo es el de cada hijo, o uno más;
;   R3. el rango de un nodo es mayor que el de cada nieto.
; Demostrar que en un árbol rojinegro del ejercicio 4-3-12, el rango
; definido como la cantidad de nodos negros por debajo de cada nodo
; cumple las tres condiciones en todos los nodos.
;;; contexto
; La interfaz y los invariantes de los árboles rojinegros, del ejercicio
; 4-3-12 (la parte que hace falta).
; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; Si a es un nodo rojo. El árbol vacío cuenta como negro.
; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: (arbol-rn-de a) -> booleano
(define (negro? a)
  (not (rojo? a)))

; Si ningún nodo rojo tiene un hijo rojo.
; firma: (arbol-rn-de a) -> booleano
(define (sin-rojos-seguidos? a)
  (or (rn-vacio? a)
      (and (not (and (rojo? a)
                     (or (rojo? (rn-izq a)) (rojo? (rn-der a)))))
           (sin-rojos-seguidos? (rn-izq a))
           (sin-rojos-seguidos? (rn-der a)))))

; Cuántos nodos negros hay en cada camino de la raíz a un vacío, o #f si
; no todos los caminos tienen los mismos.
; firma: (arbol-rn-de a) -> natural o #f
(define (altura-negra a)
  (if (rn-vacio? a)
      0
      (let ((izq (altura-negra (rn-izq a)))
            (der (altura-negra (rn-der a))))
        (and izq
             der
             (= izq der)
             (+ izq (if (negro? a) 1 0))))))

; firma: (arbol-rn-de a) -> booleano
(define (rojinegro? a)
  (and (negro? a)
       (sin-rojos-seguidos? a)
       (if (altura-negra a) #t #f)))

; rango: los nodos negros de un camino de a hasta un vacío, sin contar a
; y contando el vacío, que es negro. Para el vacío, 0.
; firma: (arbol-rn-de a) -> natural
(define (rango a)
  (if (rn-vacio? a)
      0
      (+ (altura-negra (rn-izq a)) 1)))

; Las tres condiciones entre un nodo a y su hijo h.
; firma: (arbol-rn-de a) (arbol-rn-de a) -> booleano
(define (rangos-correctos-con-hijo? a h)
  (and (<= (rango h) (rango a) (+ (rango h) 1))
       (if (rn-vacio? h)
           (= (rango a) 1)
           (and (< (rango (rn-izq h)) (rango a))
                (< (rango (rn-der h)) (rango a))))))

; Si las condiciones valen en todos los nodos de a.
; firma: (arbol-rn-de a) -> booleano
(define (rangos-correctos? a)
  (or (rn-vacio? a)
      (and (rangos-correctos-con-hijo? a (rn-izq a))
           (rangos-correctos-con-hijo? a (rn-der a))
           (rangos-correctos? (rn-izq a))
           (rangos-correctos? (rn-der a)))))

; El testigo de las filas «escribir»: un árbol rojinegro con 8 en la raíz.
(define a
  '(negro 8 (rojo 4 (negro 2 (rojo 1 () ()) ()) (negro 6 () ()))
            (negro 12 (rojo 10 () ()) (rojo 14 () ()))))

; todos?, de la sección 5.4, para la última tabla.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))
;;; clasificar
; Lema P: si a no es vacío, (altura-negra a) es un número y h es un hijo
; de a, entonces
;   (rango a) = (+ (rango h) (if (negro? h) 1 0)).
; Sin inducción: las filas son para h = (rn-izq a), no vacío, y la última
; muestra por qué vale también para el hijo derecho. Elegir lo que
; justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de rango, definición de altura-negra, definición de sin-rojos-seguidos?, definición de rangos-correctos?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(rango a) = (+ (altura-negra h) 1)"                                       ; ⇒ definición de rango
; La segunda rama: a no es vacío, y h es su hijo izquierdo.
"(altura-negra h) = (+ (altura-negra (rn-izq h)) (if (negro? h) 1 0))"    ; ⇒ definición de altura-negra
; La última expresión del and: la altura negra de h es un número, porque la de a lo es.
"(+ (altura-negra (rn-izq h)) 1) = (rango h)"                              ; ⇒ definición de rango
; La segunda rama, de derecha a izquierda: h no es vacío.
"(rango a) = (+ (rango h) (if (negro? a) 1 0))"                            ; ⇒ no vale
; El color que cuenta es el de h, no el de a: el rango de a no cuenta al propio a.
"(rango a) = (+ (rango h) (if (negro? h) 1 0))"                            ; ⇒ aritmética
; Reunir los tres primeros renglones: (rango a) es (+ (altura-negra (rn-izq h)) (if (negro? h) 1 0) 1).
"(altura-negra (rn-der a)) = (altura-negra (rn-izq a))"                    ; ⇒ definición de altura-negra
; El (= izq der) del and: como la altura negra de a es un número, sus dos hijos tienen la misma. Por eso el lema vale también con h = (rn-der a).
;;; clasificar
; Las tres condiciones para un nodo a, no vacío, con (altura-negra a) un
; número y (sin-rojos-seguidos? a) verdadero. h es un hijo de a y n un
; hijo de h. «propiedad ya probada» es el lema P.
; Elegir lo que justifica cada fila, o «no vale».
; opciones: definición de rango, definición de altura-negra, definición de sin-rojos-seguidos?, definición de rangos-correctos?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(rango '()) = 0"                                                          ; ⇒ definición de rango
; R1, la primera mitad: la primera rama.
"(+ (altura-negra '()) 1) = 1"                                             ; ⇒ definición de altura-negra
; R1, la segunda mitad: si un hijo de a es vacío, (rango a) es la altura negra del vacío, 0, más 1.
"(rango h) ≤ (rango a)"                                                     ; ⇒ propiedad ya probada
; R2: por el lema P, (rango a) es (rango h) más 0 o 1.
"(rango a) ≤ (+ (rango h) 1)"                                               ; ⇒ propiedad ya probada
; R2, la otra mitad, por el mismo lema.
"(rango a) = (+ (rango n) (if (negro? n) 1 0) (if (negro? h) 1 0))"        ; ⇒ propiedad ya probada
; R3: el lema P dos veces, de a a h y de h a n.
"(+ (if (negro? n) 1 0) (if (negro? h) 1 0)) ≥ 2"                          ; ⇒ no vale
; Uno de los dos puede ser rojo: en el testigo, 4 es rojo y su hijo 2 es negro.
"(+ (if (negro? n) 1 0) (if (negro? h) 1 0)) ≥ 1"                          ; ⇒ definición de sin-rojos-seguidos?
; h y su hijo n no son rojos los dos: si h es rojo, sus hijos son negros.
"(rango n) < (rango a)"                                                     ; ⇒ aritmética
; De los dos renglones anteriores: el rango sube al menos 1 en dos generaciones.
;;; clasificar
; El teorema: si (altura-negra a) es un número y (sin-rojos-seguidos? a)
; es verdadero, (rangos-correctos? a) es verdadero. Por inducción sobre
; el árbol: la primera fila es el caso base; en el paso, a no es vacío,
; hay una hipótesis por hijo, y se miran las filas del hijo izquierdo
; (las del derecho son iguales). «propiedad ya probada» son las tres
; condiciones de la tabla anterior.
; opciones: definición de rango, definición de altura-negra, definición de sin-rojos-seguidos?, definición de rangos-correctos?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(rangos-correctos? '()) = #t"                                              ; ⇒ definición de rangos-correctos?
; La primera alternativa del or: no hay nodos que mirar.
"(number? (altura-negra (rn-izq a))) = #t"                                  ; ⇒ definición de altura-negra
; Si la altura negra de a es un número, el and pasó por izq: también la del hijo lo es.
"(sin-rojos-seguidos? (rn-izq a)) = #t"                                     ; ⇒ definición de sin-rojos-seguidos?
; El and de sin-rojos-seguidos? pide lo mismo de cada hijo.
"(rojinegro? (rn-izq a)) = #t"                                              ; ⇒ no vale
; Un hijo de un árbol rojinegro puede tener raíz roja: en el testigo, el hijo izquierdo es el 4, rojo. Por eso el teorema se enuncia con los dos invariantes que sí pasan a los hijos, y no con rojinegro?, que además pide la raíz negra.
"(rangos-correctos? (rn-izq a)) = #t"                                       ; ⇒ hipótesis inductiva
; El hijo cumple los dos invariantes, y la hipótesis vale para él.
"(rangos-correctos-con-hijo? a (rn-izq a)) = #t"                            ; ⇒ propiedad ya probada
; Las tres condiciones de la tabla anterior, entre a y su hijo.
;;; escribir
; Con el testigo del contexto: a es el árbol de raíz 8. Su hijo izquierdo
; es el 4, rojo, con hijos 2 (negro) y 6 (negro); el 2 tiene a la
; izquierda el 1, rojo.
; ? El rango de a, escrito con altura-negra y rn-izq.
(+ (altura-negra (rn-izq a)) 1)
; La altura negra del 4 es 1 (el 2 o el 6; el 4 es rojo y no cuenta), más el vacío del final: 2.
; ? El rango de a según el lema P, a partir de su hijo izquierdo: con rango,
;   negro? y rn-izq.
(+ (rango (rn-izq a)) (if (negro? (rn-izq a)) 1 0))
; El 4 tiene rango 2 y es rojo: 2 + 0 = 2. Un nodo rojo tiene el mismo rango que su padre. Con el color de a, que es negro, daría 3.
; ? Los rangos del 8, el 4, el 2 y el 1, el camino de la izquierda, como
;   lista.
'(2 2 1 1)
; El rango sube con cada nodo negro de abajo: el 1 (rojo) tiene 1, por el vacío; el 2 tiene 1, porque el 1 es rojo; el 4 tiene 2, por el 2, que es negro; el 8 tiene 2, porque el 4 es rojo. Nunca se repite tres veces seguidas.
;;; predecir
; Cinco árboles rojinegros escritos a mano, y las condiciones de los
; rangos en todos sus nodos.
(define arboles
  (list a
        '(negro 5 () ())
        '(negro 5 (rojo 3 () ()) (rojo 8 () ()))
        '(negro 10 (negro 5 (rojo 2 () ()) ()) (negro 15 () (rojo 20 () ())))
        '(negro 7 (negro 3 () ()) (rojo 11 (negro 9 () ()) (negro 13 () (rojo 15 () ()))))))
(todos? rojinegro? arboles)        ; ⇒ #t
; Primero, que son rojinegros.
(todos? rangos-correctos? arboles) ; ⇒ #t
; Y en todos, los rangos cumplen las tres condiciones; la inducción lo demuestra para todo árbol rojinegro.
