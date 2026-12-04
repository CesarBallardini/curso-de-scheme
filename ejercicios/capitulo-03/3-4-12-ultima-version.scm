; fuentes: FRSF-guia2-ej23
;;; propuesto
; Cada «hecho» de la base dice que existe una versión de un programa: es
; una lista (programa mayor menor), como (editor 2 7) para la versión 2.7.
; Una versión es más nueva que otra si su número mayor es más grande, o si
; los dos mayores son iguales y su menor es más grande.
; posterior?: si la versión v, una lista (mayor menor), es más nueva que w.
; ultima-version: la lista (mayor menor) de la versión más nueva del
; programa p, o #f si la base no tiene ninguna versión de p.
; (ultima-version 'editor hechos) ; ⇒ (3 0)
; (ultima-version 'planilla hechos) ; ⇒ #f

(define hechos
  '((editor 2 1) (navegador 10 0) (editor 3 0) (editor 2 7)
    (compilador 1 4) (navegador 9 12)))

; firma: version version -> booleano
(define (posterior? v w)
  ...)

; firma: simbolo (lista-de hecho) -> version o #f
(define (ultima-version p hechos)
  ...)
;;; solucion
(define hechos
  '((editor 2 1) (navegador 10 0) (editor 3 0) (editor 2 7)
    (compilador 1 4) (navegador 9 12)))

; posterior?: si la versión v, una lista (mayor menor), es más nueva que w.
; firma: version version -> booleano
(define (posterior? v w)
  (or (> (car v) (car w))
      (and (= (car v) (car w))
           (> (car (cdr v)) (car (cdr w))))))

; firma: simbolo (lista-de hecho) -> version o #f
(define (ultima-version p hechos)
  (cond ((null? hechos) #f)
        ((not (eq? (car (car hechos)) p)) (ultima-version p (cdr hechos)))
        (else
         (let ((version (cdr (car hechos)))
               (del-resto (ultima-version p (cdr hechos))))
           (if (or (not del-resto) (posterior? version del-resto))
               version
               del-resto)))))
;;; pruebas
(probar "la mayor de tres" (ultima-version 'editor hechos) '(3 0))
(probar "el menor decide" (ultima-version 'editor '((editor 2 1) (editor 2 7))) '(2 7))
(probar "10 es más que 9" (ultima-version 'navegador hechos) '(10 0))
(probar "una sola versión" (ultima-version 'compilador hechos) '(1 4))
(probar "un programa que no está" (ultima-version 'planilla hechos) #f)
(probar "la base vacía" (ultima-version 'editor '()) #f)
(probar "más nueva: mayor" (posterior? '(3 0) '(2 9)) #t)
(probar "más nueva: menor" (posterior? '(2 7) '(2 10)) #f)
(probar "más nueva: la misma" (posterior? '(2 7) '(2 7)) #f)
