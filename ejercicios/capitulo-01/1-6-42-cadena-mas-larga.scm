; fuentes: UA-P02-E5
;;; propuesto
; 1. mas-larga recibe dos cadenas y devuelve la de más caracteres, o la
;    primera si tienen los mismos.
(define (mas-larga a b)
  ...)
; 2. mas-largas recibe dos listas de tres cadenas cada una, y devuelve la
;    lista de tres cadenas que tiene, en cada posición, la más larga de
;    las dos de esa posición.
(define (mas-largas l1 l2)
  ...)
;;; solucion
(define (mas-larga a b)
  (if (>= (string-length a) (string-length b)) a b))

(define (mas-largas l1 l2)
  (list (mas-larga (car l1) (car l2))
        (mas-larga (cadr l1) (cadr l2))
        (mas-larga (caddr l1) (caddr l2))))
;;; pruebas
(probar "la más larga es la segunda" (mas-larga "sol" "luna") "luna")
(probar "la más larga es la primera" (mas-larga "nube" "sol") "nube")
(probar "empatan: la primera" (mas-larga "mar" "rio") "mar")
(probar "tres posiciones"
        (mas-largas '("sol" "nube" "mar") '("luna" "sol" "rio"))
        '("luna" "nube" "mar"))
(probar "con cadenas vacías"
        (mas-largas '("" "a" "bb") '("x" "" "cc"))
        '("x" "a" "bb"))
