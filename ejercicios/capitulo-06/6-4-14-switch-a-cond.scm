; fuentes: PY-sp24-hw09.switch-to-cond
;;; propuesto
; cond-de-switch: el cond, como lista, que equivale a una expresión
; (switch valor (caso resultado) ...): una cláusula por caso, en el mismo
; orden, que compara el valor con el caso con equal? y da el resultado.
; El valor se copia en cada cláusula. El switch tiene al menos un caso.
;    (cond-de-switch '(switch dia (1 "lunes") (2 "martes")))
;    ; ⇒ (cond ((equal? dia 1) "lunes") ((equal? dia 2) "martes"))

; firma: s-expresion -> s-expresion
(define (cond-de-switch expresion)
  ...)
;;; solucion
; La lista de cláusulas sale de la de casos con map: cada caso da la
; comparación del valor con el caso, y el resultado. ,@ pone las
; cláusulas después de cond, sin una lista alrededor.
; firma: s-expresion -> s-expresion
(define (cond-de-switch expresion)
  (let ((valor (cadr expresion))
        (casos (cddr expresion)))
    `(cond ,@(map (lambda (caso)
                    `((equal? ,valor ,(car caso)) ,(cadr caso)))
                  casos))))
;;; alternativa con-cons
; Sin cuasicita: cons pone cond delante de la lista de cláusulas, y cada
; cláusula se arma con list.
(define (cond-de-switch expresion)
  (cons 'cond
        (map (lambda (caso)
               (list (list 'equal? (cadr expresion) (car caso))
                     (cadr caso)))
             (cddr expresion))))
;;; alternativa recursiva
; Sin map: las cláusulas se arman recorriendo los casos.
(define (cond-de-switch expresion)
  (letrec ((clausulas
            (lambda (casos)
              (if (null? casos)
                  '()
                  (cons `((equal? ,(cadr expresion) ,(caar casos)) ,(cadar casos))
                        (clausulas (cdr casos)))))))
    (cons 'cond (clausulas (cddr expresion)))))
;;; pruebas
(probar "dos casos"
        (cond-de-switch '(switch dia (1 "lunes") (2 "martes")))
        '(cond ((equal? dia 1) "lunes") ((equal? dia 2) "martes")))
(probar "un solo caso"
        (cond-de-switch '(switch n (0 "cero")))
        '(cond ((equal? n 0) "cero")))
(probar "el valor es una expresión, y se copia en cada cláusula"
        (cond-de-switch '(switch (car l) (1 'uno) (2 'dos) (3 'tres)))
        '(cond ((equal? (car l) 1) 'uno)
               ((equal? (car l) 2) 'dos)
               ((equal? (car l) 3) 'tres)))
(probar "los casos son expresiones: un símbolo va citado"
        (cond-de-switch '(switch color ('rojo 1) ('verde 2)))
        '(cond ((equal? color 'rojo) 1) ((equal? color 'verde) 2)))
(probar "los resultados son expresiones"
        (cond-de-switch '(switch modo ("doble" (* 2 x)) ("mitad" (/ x 2))))
        '(cond ((equal? modo "doble") (* 2 x)) ((equal? modo "mitad") (/ x 2))))
(probar "una cláusula por caso"
        (length (cond-de-switch '(switch x (1 a) (2 b) (3 c) (4 d))))
        5)
