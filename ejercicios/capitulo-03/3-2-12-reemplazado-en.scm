; fuentes: ML-3.23, ML-3.24, UVA-TB-1
;;; propuesto
; reemplazado-en: la lista l con el elemento de la posición n, contando
; desde 0, cambiado por x. Los demás quedan iguales.
; Precondición: 0 <= n < (length l).
; (reemplazado-en '(rojo verde azul) 1 'blanco) ; ⇒ (rojo blanco azul)

; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  ...)
;;; solucion
; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (cons x (cdr l))
      (cons (car l) (reemplazado-en (cdr l) (- n 1) x))))
;;; pruebas
(probar "en el medio" (reemplazado-en '(rojo verde azul) 1 'blanco) '(rojo blanco azul))
(probar "el primero" (reemplazado-en '(rojo verde azul) 0 'negro) '(negro verde azul))
(probar "el último" (reemplazado-en '(rojo verde azul) 2 'gris) '(rojo verde gris))
(probar "de una lista de uno" (reemplazado-en '(a) 0 'b) '(b))
(probar "solo esa posición" (reemplazado-en '(a a a) 1 'b) '(a b a))
(probar "el largo no cambia"
        (length (reemplazado-en '(1 2 3 4 5) 3 '(x y)))
        5)
(probar "el nuevo está donde se pidió"
        (list-ref (reemplazado-en '(1 2 3 4 5) 3 'z) 3)
        'z)
