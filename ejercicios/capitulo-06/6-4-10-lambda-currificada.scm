; fuentes: PY-fa19-disc11.make-lambda, PY-sp22-hw07.curry-cook
;;; propuesto
; A. lambda-con-parametros: la expresión lambda, como lista, con esos
;    parámetros y ese cuerpo.
;    (lambda-con-parametros '(x y) '(+ x y))  ; ⇒ (lambda (x y) (+ x y))
; B. lambda-currificada: la misma función, currificada: una lambda de un
;    solo parámetro por cada parámetro de la lista, anidadas en ese orden.
;    Sin parámetros, el cuerpo solo.
;    (lambda-currificada '(x y) '(+ x y))     ; ⇒ (lambda (x) (lambda (y) (+ x y)))
;    (lambda-currificada '() '(+ 1 2))        ; ⇒ (+ 1 2)

; firma: (lista-de simbolo) s-expresion -> s-expresion
(define (lambda-con-parametros parametros cuerpo)
  ...)

; firma: (lista-de simbolo) s-expresion -> s-expresion
(define (lambda-currificada parametros cuerpo)
  ...)
;;; solucion
; Una lista de tres elementos: el símbolo lambda, que va fijo, y los
; parámetros y el cuerpo, que se ponen con coma.
; firma: (lista-de simbolo) s-expresion -> s-expresion
(define (lambda-con-parametros parametros cuerpo)
  `(lambda ,parametros ,cuerpo))

; Sin parámetros, el cuerpo. Con alguno, una lambda del primero cuyo
; cuerpo es la currificada de los demás.
; firma: (lista-de simbolo) s-expresion -> s-expresion
(define (lambda-currificada parametros cuerpo)
  (if (null? parametros)
      cuerpo
      `(lambda (,(car parametros))
         ,(lambda-currificada (cdr parametros) cuerpo))))
;;; alternativa con-list
; Las dos con list, y la currificada armada con la primera.
(define (lambda-con-parametros parametros cuerpo)
  (list 'lambda parametros cuerpo))

(define (lambda-currificada parametros cuerpo)
  (if (null? parametros)
      cuerpo
      (lambda-con-parametros (list (car parametros))
                             (lambda-currificada (cdr parametros) cuerpo))))
;;; alternativa de-adentro-hacia-afuera
(define (lambda-con-parametros parametros cuerpo)
  `(lambda ,parametros ,cuerpo))

; Se empieza por el cuerpo y se lo envuelve en una lambda por parámetro,
; del último al primero: la última que se agrega es la de afuera.
(define (lambda-currificada parametros cuerpo)
  (let vuelta ((pendientes (reverse parametros))
               (armada cuerpo))
    (if (null? pendientes)
        armada
        (vuelta (cdr pendientes)
                `(lambda (,(car pendientes)) ,armada)))))
;;; pruebas
(probar "una lambda de dos parámetros"
        (lambda-con-parametros '(base altura) '(* base altura))
        '(lambda (base altura) (* base altura)))
(probar "una lambda sin parámetros"
        (lambda-con-parametros '() '(+ 1 2))
        '(lambda () (+ 1 2)))
(probar "el cuerpo puede ser una variable sola"
        (lambda-con-parametros '(x) 'x)
        '(lambda (x) x))
(probar "currificada de dos parámetros"
        (lambda-currificada '(base altura) '(* base altura))
        '(lambda (base) (lambda (altura) (* base altura))))
(probar "currificada de tres parámetros, en el orden de la lista"
        (lambda-currificada '(a b c) '(list c b a))
        '(lambda (a) (lambda (b) (lambda (c) (list c b a)))))
(probar "con un parámetro, las dos coinciden"
        (lambda-currificada '(n) '(* n n))
        (lambda-con-parametros '(n) '(* n n)))
(probar "sin parámetros, el cuerpo solo"
        (lambda-currificada '() '(+ 1 2))
        '(+ 1 2))
(probar "el cuerpo puede ser otra lambda"
        (lambda-currificada '(f) '(lambda (x) (f (f x))))
        '(lambda (f) (lambda (x) (f (f x)))))
