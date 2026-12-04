; fuentes: L99-P09
; empaquetada: los elementos iguales consecutivos de l, juntos en
; sublistas, en el mismo orden.
; La recursión sobre el resto devuelve sus paquetes. El primero de l se
; suma al primer paquete si es igual a sus elementos; si no, empieza un
; paquete nuevo.
; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (empaquetada l)
  (if (null? l)
      '()
      (let ((del-resto (empaquetada (cdr l))))
        (cond ((null? del-resto) (list (list (car l))))
              ((equal? (car l) (car (car del-resto)))
               (cons (cons (car l) (car del-resto)) (cdr del-resto)))
              (else (cons (list (car l)) del-resto))))))

(empaquetada '(a a b c c c))                   ; ⇒ ((a a) (b) (c c c))
(empaquetada '(a b a))                         ; ⇒ ((a) (b) (a))
(empaquetada '(1 1 1 1))                       ; ⇒ ((1 1 1 1))
(empaquetada '(z))                             ; ⇒ ((z))
(empaquetada '())                              ; ⇒ ()

; La traza de (empaquetada '(a a b)), de abajo hacia arriba: el valor de
; cada llamada, empezando por la del resto más corto.
(empaquetada '())                              ; ⇒ ()
(empaquetada '(b))                             ; ⇒ ((b))
(empaquetada '(a b))                           ; ⇒ ((a) (b))
(empaquetada '(a a b))                         ; ⇒ ((a a) (b))
