; fuentes: PRE-5.3
; Una función que devuelve un árbol arma cada nodo con crea-arbol. El
; árbol que recibe no cambia: el resultado es otro árbol.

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

; espejo: el árbol reflejado, con el izquierdo y el derecho
; intercambiados en todos los niveles. La raíz queda en su lugar; el
; nuevo izquierdo es el espejo del viejo derecho, y al revés.
; firma: (arbol-de a) -> (arbol-de a)
(define (espejo a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (arbol-raiz a)
                  (espejo (arbol-der a))
                  (espejo (arbol-izq a)))))

(espejo ejemplo)                       ; ⇒ (6 (9 () ()) (2 (4 () ()) (7 () ())))
(espejo (crea-hoja 7))                 ; ⇒ (7 () ())
(espejo arbol-vacio)                   ; ⇒ ()

; El original sigue igual.
ejemplo                                ; ⇒ (6 (2 (7 () ()) (4 () ())) (9 () ()))

; Reflejar dos veces deja el árbol como estaba.
(equal? (espejo (espejo ejemplo)) ejemplo) ; ⇒ #t

; cuadrados-de-arbol: la misma forma, con cada valor elevado al
; cuadrado.
; firma: (arbol-de numero) -> (arbol-de numero)
(define (cuadrados-de-arbol a)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (* (arbol-raiz a) (arbol-raiz a))
                  (cuadrados-de-arbol (arbol-izq a))
                  (cuadrados-de-arbol (arbol-der a)))))

(cuadrados-de-arbol ejemplo)           ; ⇒ (36 (4 (49 () ()) (16 () ())) (81 () ()))
(cuadrados-de-arbol (crea-hoja -3))    ; ⇒ (9 () ())
(cuadrados-de-arbol arbol-vacio)       ; ⇒ ()
