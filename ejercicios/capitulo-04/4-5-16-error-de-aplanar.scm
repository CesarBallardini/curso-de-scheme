; fuentes: CS3-fa92-f-P4a, CS3-fa92-f-P4b, CS3-fa92-f-P4c, CS3-fa92-f-P4d
;;; propuesto
; Parte D. Esta versión de aplanada tiene un error. Corregirla con el
; menor cambio posible.
; (aplanada '(1 (2 (3 4)) 5)) ; ⇒ (1 2 3 4 5)

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; aplanada: los átomos de l, a cualquier profundidad, en una lista plana,
; en el orden en que aparecen.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (aplanada l)
  (if (null? l)
      '()
      (append (aplanada (car l))
              (aplanada (cdr l)))))
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Una cláusula nueva: un átomo que no es la lista vacía se aplana en una
; lista de un elemento, que append puede pegar. El if pasa a ser un cond
; para hacerle lugar.
; firma: s-expresion -> (lista-de s-expresion)
(define (aplanada l)
  (cond ((null? l) '())
        ((atomo? l) (list l))
        (else (append (aplanada (car l))
                      (aplanada (cdr l))))))
;;; alternativa con-la-plantilla
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; La cláusula nueva pregunta por el car, como la plantilla de la sección:
; es la aplanada del ejemplo.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (aplanada l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cons (car l) (aplanada (cdr l))))
        (else (append (aplanada (car l))
                      (aplanada (cdr l))))))
;;; pruebas
(probar "tres niveles" (aplanada '(1 (2 (3 4)) 5)) '(1 2 3 4 5))
(probar "dos átomos" (aplanada '(a b)) '(a b))
(probar "la lista vacía" (aplanada '()) '())
(probar "un átomo muy adentro" (aplanada '(((sol)))) '(sol))
(probar "el árbol de la sección" (aplanada '((a b) c (d (e f)))) '(a b c d e f))
(probar "una lista plana" (aplanada '(mate te cafe)) '(mate te cafe))
;;; contexto
; La versión con error de aplanada.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (aplanada l)
  (if (null? l)
      '()
      (append (aplanada (car l))
              (aplanada (cdr l)))))
;;; escribir
; Parte A.
; ? Una llamada a esta aplanada, con una lista que no sea vacía, que no dé
;   error.
(aplanada '(()))
; Cualquier lista hecha solo de listas, hasta el fondo, sirve: (()), (() ()), ((()) ()). Todas dan (), porque no tienen ningún átomo que no sea (). Verificar compara solo el valor: no mira que la expresión sea una llamada a aplanada ni que la lista no sea vacía.
;;; predecir
; Parte B.
(aplanada '(a b))                      ; ⇒ error
; aplanada pide (aplanada 'a), y como a no es la lista vacía, pide (car 'a): un símbolo no tiene car. Es la primera llamada con un átomo, y el error está ahí.
(aplanada '())                         ; ⇒ ()
; El caso base: sin error, y bien.
(aplanada '(() ()))                    ; ⇒ ()
; Cada llamada recibe una lista: el car de cada par es (), y el último cdr también. No hay ningún átomo que no sea la lista vacía.
(aplanada '((a)))                      ; ⇒ error
; Baja hasta (a), y de ahí a (aplanada 'a): el mismo error que la primera fila, un nivel más adentro.
;;; clasificar
; Parte C. ¿Cuáles son causas del error? Puede haber más de una.
; opciones: es una causa, no es una causa
"El caso base no alcanza: falta una pregunta para los átomos." ; ⇒ es una causa
; La única pregunta es (null? l). Un átomo como a no es la lista vacía, y cae en la rama del par.
"Con la lista vacía devuelve (), y debería devolver otra cosa." ; ⇒ no es una causa
; El aplanado de la lista vacía es la lista vacía: esa respuesta está bien.
"Una llamada recursiva recibe un dato que la función no espera: un átomo, en lugar de una lista." ; ⇒ es una causa
; (aplanada (car l)) recibe el car tal como está, y el car de una lista puede ser un átomo. Es la otra cara de la primera causa: la función no está preparada para lo que le pasa la recursión.
"Una llamada recursiva no se acerca al caso base." ; ⇒ no es una causa
; El car y el cdr tienen menos pares que l: cada llamada recibe un dato más chico. El error no es un ciclo, sino un car de un átomo.
"append no es la operación para juntar los dos aplanados." ; ⇒ no es una causa
; Los aplanados del car y del cdr son listas planas, y append las pega: es lo que hace la aplanada del ejemplo en esa cláusula.
