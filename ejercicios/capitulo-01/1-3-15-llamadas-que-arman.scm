; fuentes: CS3-sp93-mt2-P1c, CS3-sp93-mt2-P1d
;;; propuesto
; (con-dos-al-final lista x y) es la lista con x e y agregados al final:
;    (con-dos-al-final '(a) 'b 'c)  vale  (a b c)
(define con-dos-al-final
  (lambda (lista x y)
    (append lista (list x y))))

; Completar los ... para obtener cada lista.
; 1. (sol (luna) (marte venus))
(define llamada-1 (con-dos-al-final ... ... ...))
; 2. (1 2 3 4 5), a partir de '(1)
(define llamada-2 (con-dos-al-final (con-dos-al-final ... ... ...) ... ...))
; 3. ((a b) c (d e) f)
(define llamada-3 (con-dos-al-final (con-dos-al-final ... ... ...) ... ...))
;;; solucion
(define con-dos-al-final
  (lambda (lista x y)
    (append lista (list x y))))

(define llamada-1 (con-dos-al-final '(sol) '(luna) '(marte venus)))
(define llamada-2 (con-dos-al-final (con-dos-al-final '(1) 2 3) 4 5))
(define llamada-3 (con-dos-al-final (con-dos-al-final '() '(a b) 'c) '(d e) 'f))
;;; pruebas
(probar "1: (sol (luna) (marte venus))" (equal? llamada-1 '(sol (luna) (marte venus))) #t)
(probar "2: (1 2 3 4 5)" (equal? llamada-2 '(1 2 3 4 5)) #t)
(probar "3: ((a b) c (d e) f)" (equal? llamada-3 '((a b) c (d e) f)) #t)
(probar "con-dos-al-final sigue siendo la del bloque" (con-dos-al-final '(p) 'q 'r) '(p q r))
