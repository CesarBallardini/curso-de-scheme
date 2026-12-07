; fuentes: L99-P26, C311-a1-15
; Las combinaciones de k elementos de una lista: todas las maneras de
; elegir k elementos, sin importar el orden, cada una con los elementos
; en el orden de la lista.

; antepuesto-a-cada-una, del ejercicio 3-6-20, ahora con map: x delante
; de cada lista.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

(antepuesto-a-cada-una 'a '((b) (c) ()))       ; ⇒ ((a b) (a c) (a))

; Los casos son los de cantidad-de-combinaciones (ejercicio 3-10-17).
; Elegir 0 se puede de una manera: no elegir nada. Elegir k > 0 de la
; lista vacía, de ninguna. Si no, las combinaciones son las que llevan
; al primero (el primero delante de las de k − 1 del resto) y las que no
; lo llevan (las de k del resto).
; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

(combinaciones 2 '(a b c))                     ; ⇒ ((a b) (a c) (b c))
(combinaciones 1 '(a b c))                     ; ⇒ ((a) (b) (c))
(combinaciones 3 '(a b c))                     ; ⇒ ((a b c))
(combinaciones 0 '(a b c))                     ; ⇒ (())
(combinaciones 4 '(a b c))                     ; ⇒ ()
(combinaciones 2 '(flan helado fruta queso))
                                               ; ⇒ ((flan helado) (flan fruta) (flan queso) (helado fruta) (helado queso) (fruta queso))

; Cuántas son: el número combinatorio, 10 · 9 · 8 / 3! = 120.
(length (combinaciones 3 '(a b c d e f g h i j))) ; ⇒ 120

; mapeo-aplanado: aplicar a cada elemento una función que devuelve una
; lista, y concatenar las listas que salen.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; map deja cada lista por separado; mapeo-aplanado las pega.
(map (lambda (x) (list x x)) '(1 2 3))         ; ⇒ ((1 1) (2 2) (3 3))
(mapeo-aplanado (lambda (x) (list x x)) '(1 2 3)) ; ⇒ (1 1 2 2 3 3)

; Cada elemento puede dar una lista de cualquier largo, incluso vacía.
(mapeo-aplanado (lambda (n) (if (even? n) (list n) '())) '(1 2 3 4)) ; ⇒ (2 4)
(mapeo-aplanado (lambda (l) l) '((a b) () (c)))  ; ⇒ (a b c)

; Las maneras de elegir uno o dos postres: las combinaciones de cada
; tamaño, todas en una sola lista.
(mapeo-aplanado (lambda (k) (combinaciones k '(flan helado fruta)))
                '(1 2))
                                               ; ⇒ ((flan) (helado) (fruta) (flan helado) (flan fruta) (helado fruta))
