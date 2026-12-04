; fuentes: L99-P17, PY-fa20-lab14.split-at, CS017-F07-HW4-4
;;; propuesto
; partida-en-dos: el par (primeros . resto), con los primeros n elementos de
; l y lo que queda después. Si l tiene menos de n elementos, todos van a la
; primera parte. En una sola pasada, sin length, sin list-tail y sin llamar a
; dos funciones que recorran l.
; (partida-en-dos '(a b c d e) 2) ; ⇒ ((a b) c d e)
; (car (partida-en-dos '(a b c d e) 2)) ; ⇒ (a b)
; (cdr (partida-en-dos '(a b c d e) 2)) ; ⇒ (c d e)

; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  ...)
;;; solucion
; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))
;;; alternativa dos-funciones
; primeros, del ejercicio 3-2-08, y sin-los-primeros, del 1-8-49: cada una
; recorre el principio de la lista, una vez cada una.
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (cons (primeros n l) (sin-los-primeros n l)))
;;; pruebas
(probar "dos y tres" (partida-en-dos '(a b c d e) 2) '((a b) . (c d e)))
(probar "la primera parte" (car (partida-en-dos '(a b c d e) 3)) '(a b c))
(probar "la segunda parte" (cdr (partida-en-dos '(a b c d e) 3)) '(d e))
(probar "con cero" (partida-en-dos '(a b) 0) '(() . (a b)))
(probar "con el largo" (partida-en-dos '(a b) 2) '((a b) . ()))
(probar "con más que el largo" (partida-en-dos '(a b) 5) '((a b) . ()))
(probar "la vacía" (partida-en-dos '() 3) '(() . ()))
(probar "las dos partes rearman la lista"
        (let ((partes (partida-en-dos '(1 2 3 4 5 6) 4)))
          (append (car partes) (cdr partes)))
        '(1 2 3 4 5 6))
