; fuentes: TSPL-2.2.7
;;; propuesto
(define l '((x y) (z w)))
; R5RS define treinta composiciones de car y cdr: car, cdr, caar, cadr,
; ..., cddddr. composiciones: la lista de los nombres, como símbolos, de
; las que no dan un error aplicadas a l. El orden no importa.
;    Por ejemplo: '(car cdr ...)
(define composiciones ...)
;;; solucion
(define l '((x y) (z w)))
(define composiciones
  '(car cdr
    caar cdar cadr cddr
    cadar cddar caadr cdadr
    cadadr cddadr))
;;; pruebas
; Las composiciones que no fallan sobre ((x y) (z w)), comprobadas una por una.
(define validas
  (list (cons 'car (car l)) (cons 'cdr (cdr l))
        (cons 'caar (caar l)) (cons 'cdar (cdar l)) (cons 'cadr (cadr l)) (cons 'cddr (cddr l))
        (cons 'cadar (cadar l)) (cons 'cddar (cddar l)) (cons 'caadr (caadr l)) (cons 'cdadr (cdadr l))
        (cons 'cadadr (cadadr l)) (cons 'cddadr (cddadr l))))
; ¿Están todos los elementos de nombres en la tabla?
(define (todos-en-la-tabla? nombres tabla)
  (cond ((null? nombres) #t)
        ((assq (car nombres) tabla) (todos-en-la-tabla? (cdr nombres) tabla))
        (else #f)))
; ¿Están todos los nombres de la tabla en nombres?
(define (todos-en? tabla nombres)
  (cond ((null? tabla) #t)
        ((memq (car (car tabla)) nombres) (todos-en? (cdr tabla) nombres))
        (else #f)))

(probar "composiciones es una lista" (list? composiciones) #t)
(probar "ninguna de composiciones falla sobre l" (todos-en-la-tabla? composiciones validas) #t)
(probar "no falta ninguna de las que no fallan" (todos-en? validas composiciones) #t)
(probar "ningún nombre está repetido" (= (length composiciones) (length validas)) #t)
