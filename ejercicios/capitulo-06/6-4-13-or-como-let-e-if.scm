; fuentes: PY-fa22-disc11.make-or, PY-fa22-disc13.make-long-or
;;; propuesto
; A. expansion-de-or: el let con if, como lista, que vale lo mismo que
;    (or e1 e2) y calcula e1 una sola vez. La variable del let se llama v.
;    (expansion-de-or '(memv 3 numeros) '(list 3))
;    ; ⇒ (let ((v (memv 3 numeros))) (if v v (list 3)))
; B. expansion-de-or-larga: lo mismo para el or de una lista de
;    expresiones, con un let dentro de otro. Sin expresiones, #f; con una,
;    la expresión sola.
;    (expansion-de-or-larga '(a b c))
;    ; ⇒ (let ((v a)) (if v v (let ((v b)) (if v v c))))

; firma: s-expresion s-expresion -> s-expresion
(define (expansion-de-or e1 e2)
  ...)

; firma: (lista-de s-expresion) -> s-expresion
(define (expansion-de-or-larga expresiones)
  ...)
;;; solucion
; La forma es fija: solo e1 y e2 cambian, y van con coma.
; firma: s-expresion s-expresion -> s-expresion
(define (expansion-de-or e1 e2)
  `(let ((v ,e1))
     (if v v ,e2)))

; El or de la primera y del or de las demás, como (or a b c) es
; (or a (or b c)).
; firma: (lista-de s-expresion) -> s-expresion
(define (expansion-de-or-larga expresiones)
  (cond ((null? expresiones) #f)
        ((null? (cdr expresiones)) (car expresiones))
        (else (expansion-de-or (car expresiones)
                               (expansion-de-or-larga (cdr expresiones))))))
;;; alternativa con-list
(define (expansion-de-or e1 e2)
  (list 'let (list (list 'v e1))
        (list 'if 'v 'v e2)))

(define (expansion-de-or-larga expresiones)
  (cond ((null? expresiones) #f)
        ((null? (cdr expresiones)) (car expresiones))
        (else (expansion-de-or (car expresiones)
                               (expansion-de-or-larga (cdr expresiones))))))
;;; alternativa larga-directa
(define (expansion-de-or e1 e2)
  `(let ((v ,e1))
     (if v v ,e2)))

; La larga arma su propio let, sin llamar a la de dos.
(define (expansion-de-or-larga expresiones)
  (cond ((null? expresiones) #f)
        ((null? (cdr expresiones)) (car expresiones))
        (else `(let ((v ,(car expresiones)))
                 (if v v ,(expansion-de-or-larga (cdr expresiones)))))))
;;; pruebas
(probar "el or de dos expresiones"
        (expansion-de-or '(memv 3 numeros) '(list 3))
        '(let ((v (memv 3 numeros))) (if v v (list 3))))
(probar "con dos variables"
        (expansion-de-or 'a 'b)
        '(let ((v a)) (if v v b)))
(probar "las expresiones pueden ser cualquier dato"
        (expansion-de-or #f 7)
        '(let ((v #f)) (if v v 7)))
(probar "un or dentro de una expresión queda como está"
        (expansion-de-or '(or a b) '(car l))
        '(let ((v (or a b))) (if v v (car l))))
(probar "sin expresiones, falso"
        (expansion-de-or-larga '())
        #f)
(probar "con una, la expresión sola"
        (expansion-de-or-larga '((assv 2 tabla)))
        '(assv 2 tabla))
(probar "con dos, la expansión de dos"
        (expansion-de-or-larga '(a b))
        (expansion-de-or 'a 'b))
(probar "con tres, un let dentro de otro"
        (expansion-de-or-larga '(a b c))
        '(let ((v a)) (if v v (let ((v b)) (if v v c)))))
(probar "con cuatro"
        (expansion-de-or-larga '((f 1) (f 2) (f 3) #f))
        '(let ((v (f 1)))
           (if v v (let ((v (f 2)))
                     (if v v (let ((v (f 3)))
                               (if v v #f)))))))
