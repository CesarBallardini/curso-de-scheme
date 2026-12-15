; fuentes: PY-sp23-proj04.opt
;;; propuesto
; sin-let: la misma expresión de Scheme, como dato, con cada let
; reescrito como la aplicación de una lambda, a cualquier profundidad:
; en el cuerpo del let, en las expresiones de sus variables, dentro de
; una lambda, de un if o de una llamada. Lo que está citado, (quote …),
; no se toca. Cada let tiene un nombre de variable por ligadura y un
; cuerpo de una sola expresión, sin let con nombre; ninguna variable se
; llama let ni quote.
; (sin-let '(let ((x 1) (y 2)) (+ x y)))
;   ; ⇒ ((lambda (x y) (+ x y)) 1 2)
; (sin-let '(* 2 (let ((x 3)) (let ((y x)) (+ x y)))))
;   ; ⇒ (* 2 ((lambda (x) ((lambda (y) (+ x y)) x)) 3))

; firma: s-expresion -> s-expresion
(define (sin-let e)
  ...)
;;; solucion
; Un átomo queda igual, y una cita también. Un let se reescribe como en
; 1-8-41, pero con su cuerpo y las expresiones de sus variables ya sin
; let. Cualquier otra lista se recorre elemento por elemento.
; firma: s-expresion -> s-expresion
(define (sin-let e)
  (cond ((not (pair? e)) e)
        ((eq? (car e) 'quote) e)
        ((eq? (car e) 'let)
         (let ((ligaduras (cadr e))
               (cuerpo (caddr e)))
           (cons (list 'lambda (map car ligaduras) (sin-let cuerpo))
                 (map sin-let (map cadr ligaduras)))))
        (else (map sin-let e))))
;;; alternativa con-la-de-1-8-41
; let->lambda, del ejercicio 1-8-41: reescribe solo el let de arriba.
(define (let->lambda expresion)
  (let ((ligaduras (cadr expresion))
        (cuerpo (caddr expresion)))
    (cons (list 'lambda (map car ligaduras) cuerpo)
          (map cadr ligaduras))))

; Primero se quitan los let de adentro del let: de cada expresión de
; variable y del cuerpo. Después, let->lambda reescribe el de arriba.
(define (sin-let e)
  (cond ((not (pair? e)) e)
        ((eq? (car e) 'quote) e)
        ((eq? (car e) 'let)
         (let->lambda
          (list 'let
                (map (lambda (ligadura)
                       (list (car ligadura) (sin-let (cadr ligadura))))
                     (cadr e))
                (sin-let (caddr e)))))
        (else (map sin-let e))))
;;; alternativa cuasicita
; La forma del resultado, escrita con cuasicita: ,@ pone los argumentos
; sueltos, después de la lambda.
(define (sin-let e)
  (cond ((not (pair? e)) e)
        ((eq? (car e) 'quote) e)
        ((eq? (car e) 'let)
         (let ((ligaduras (cadr e)))
           `((lambda ,(map car ligaduras) ,(sin-let (caddr e)))
             ,@(map (lambda (ligadura) (sin-let (cadr ligadura)))
                    ligaduras))))
        (else (map sin-let e))))
;;; pruebas
(probar "un símbolo queda igual" (sin-let 'x) 'x)
(probar "un número queda igual" (sin-let 7) 7)
(probar "sin let, la misma expresión"
        (sin-let '(+ 1 (* 2 3)))
        '(+ 1 (* 2 3)))
(probar "un let arriba, como en 1-8-41"
        (sin-let '(let ((x 1) (y 2)) (+ x y)))
        '((lambda (x y) (+ x y)) 1 2))
(probar "un let sin variables"
        (sin-let '(let () 7))
        '((lambda () 7)))
(probar "un let en el cuerpo de otro"
        (sin-let '(let ((x 1)) (let ((y 2)) (+ x y))))
        '((lambda (x) ((lambda (y) (+ x y)) 2)) 1))
(probar "un let en la expresión de una variable"
        (sin-let '(let ((x (let ((y 2)) (* y y)))) (+ x 1)))
        '((lambda (x) (+ x 1)) ((lambda (y) (* y y)) 2)))
(probar "un let dentro de un if, dentro de una llamada"
        (sin-let '(list 1 (if (> a 0) (let ((b a)) (* b b)) 0)))
        '(list 1 (if (> a 0) ((lambda (b) (* b b)) a) 0)))
(probar "un let en el cuerpo de una lambda"
        (sin-let '(lambda (n) (let ((doble (* 2 n))) (+ doble 1))))
        '(lambda (n) ((lambda (doble) (+ doble 1)) (* 2 n))))
(probar "un let en el lugar del operador"
        (sin-let '((let ((k 3)) (lambda (x) (* k x))) 5))
        '(((lambda (k) (lambda (x) (* k x))) 3) 5))
(probar "lo citado no se toca"
        (sin-let '(list (quote (let ((x 1)) x)) (let ((x 1)) x)))
        '(list (quote (let ((x 1)) x)) ((lambda (x) x) 1)))
