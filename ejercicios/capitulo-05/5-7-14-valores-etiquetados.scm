; fuentes: ML-6.116, ML-6.129
;;; propuesto
; Un valor etiquetado es un valor con una de dos etiquetas, izquierda o
; derecha, como las variantes etiquetadas de la sección 4.1: el par
; (izquierda . v) o el par (derecha . v).
; A. La barrera: crea-izquierda y crea-derecha arman el valor etiquetado;
;    izquierda? y derecha? preguntan la etiqueta; sin-etiqueta devuelve
;    el valor v, tenga la etiqueta que tenga.
; B. segun-etiqueta: recibe f y g, y devuelve la función que, para un
;    valor etiquetado, da f del valor si es de la izquierda y g del valor
;    si es de la derecha. Con condicional, sin if.
; C. transformacion-por-rama: como segun-etiqueta, pero el resultado
;    conserva la etiqueta del valor que recibió.
; Unas lecturas de temperatura: en grados Celsius a la izquierda y en
; Fahrenheit a la derecha. celsius es la del ejercicio 1-5-02.
; (map (segun-etiqueta identidad celsius)
;      (list (crea-izquierda 20) (crea-derecha 212)))  ; ⇒ (20 100)
; ((transformacion-por-rama - string-length) (crea-derecha "sol"))
; ; ⇒ (derecha . 3)

; Las piezas de las secciones 5.5 y 5.7.
; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: numero -> numero
(define (celsius f)
  (* (- f 32) 5/9))

; firma: a -> etiquetado
(define (crea-izquierda v)
  ...)

; firma: a -> etiquetado
(define (crea-derecha v)
  ...)

; firma: etiquetado -> booleano
(define (izquierda? e)
  ...)

; firma: etiquetado -> booleano
(define (derecha? e)
  ...)

; firma: etiquetado -> a
(define (sin-etiqueta e)
  ...)

; firma: (a -> c) (b -> c) -> (etiquetado -> c)
(define (segun-etiqueta f g)
  ...)

; firma: (a -> c) (b -> d) -> (etiquetado -> etiquetado)
(define (transformacion-por-rama f g)
  ...)
;;; solucion
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; A. Un par con la etiqueta en el car, como en la sección 4.1.
; firma: a -> etiquetado
(define (crea-izquierda v)
  (cons 'izquierda v))

; firma: a -> etiquetado
(define (crea-derecha v)
  (cons 'derecha v))

; firma: etiquetado -> booleano
(define (izquierda? e)
  (eq? (car e) 'izquierda))

; firma: etiquetado -> booleano
(define (derecha? e)
  (eq? (car e) 'derecha))

; Las dos variantes guardan el valor en el mismo lugar: un solo selector.
; firma: etiquetado -> a
(define (sin-etiqueta e)
  (cdr e))

; B. La pregunta es la etiqueta; cada rama saca el valor y le aplica su
; función.
; firma: (a -> c) (b -> c) -> (etiquetado -> c)
(define (segun-etiqueta f g)
  (condicional izquierda?
               (componer f sin-etiqueta)
               (componer g sin-etiqueta)))

; C. Cada rama vuelve a poner su etiqueta al resultado.
; firma: (a -> c) (b -> d) -> (etiquetado -> etiquetado)
(define (transformacion-por-rama f g)
  (segun-etiqueta (componer crea-izquierda f)
                  (componer crea-derecha g)))
;;; alternativa con-if
; La versión de primer orden: el if dentro de una lambda.
; firma: a -> etiquetado
(define (crea-izquierda v)
  (cons 'izquierda v))

; firma: a -> etiquetado
(define (crea-derecha v)
  (cons 'derecha v))

; firma: etiquetado -> booleano
(define (izquierda? e)
  (eq? (car e) 'izquierda))

; firma: etiquetado -> booleano
(define (derecha? e)
  (eq? (car e) 'derecha))

; firma: etiquetado -> a
(define (sin-etiqueta e)
  (cdr e))

; firma: (a -> c) (b -> c) -> (etiquetado -> c)
(define (segun-etiqueta f g)
  (lambda (e)
    (if (izquierda? e)
        (f (sin-etiqueta e))
        (g (sin-etiqueta e)))))

; firma: (a -> c) (b -> d) -> (etiquetado -> etiquetado)
(define (transformacion-por-rama f g)
  (lambda (e)
    (if (izquierda? e)
        (crea-izquierda (f (sin-etiqueta e)))
        (crea-derecha (g (sin-etiqueta e))))))
;;; alternativa sin-segun-etiqueta
; C directamente con condicional, como la escribe MacLennan: en cada
; rama, quitar la etiqueta, aplicar la función y volver a ponerla.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> etiquetado
(define (crea-izquierda v)
  (cons 'izquierda v))

; firma: a -> etiquetado
(define (crea-derecha v)
  (cons 'derecha v))

; firma: etiquetado -> booleano
(define (izquierda? e)
  (eq? (car e) 'izquierda))

; firma: etiquetado -> booleano
(define (derecha? e)
  (eq? (car e) 'derecha))

; firma: etiquetado -> a
(define (sin-etiqueta e)
  (cdr e))

; firma: (a -> c) (b -> c) -> (etiquetado -> c)
(define (segun-etiqueta f g)
  (condicional izquierda?
               (componer f sin-etiqueta)
               (componer g sin-etiqueta)))

; firma: (a -> c) (b -> d) -> (etiquetado -> etiquetado)
(define (transformacion-por-rama f g)
  (condicional izquierda?
               (componer crea-izquierda (componer f sin-etiqueta))
               (componer crea-derecha (componer g sin-etiqueta))))
;;; pruebas
(probar "A: la representación del enunciado" (crea-izquierda 3) '(izquierda . 3))
(probar "A: sin-etiqueta, a la izquierda" (sin-etiqueta (crea-izquierda 7)) 7)
(probar "A: sin-etiqueta, a la derecha" (sin-etiqueta (crea-derecha 'sol)) 'sol)
(probar "A: las preguntas"
        (list (izquierda? (crea-izquierda 1)) (izquierda? (crea-derecha 1))
              (derecha? (crea-derecha 1)) (derecha? (crea-izquierda 1)))
        '(#t #f #t #f))
(probar "A: un valor que es una lista" (sin-etiqueta (crea-derecha '(1 2))) '(1 2))
(probar "B: las temperaturas en Celsius"
        (map (segun-etiqueta (lambda (c) c) (lambda (f) (* (- f 32) 5/9)))
             (list (crea-izquierda 20) (crea-derecha 212) (crea-derecha 50)))
        '(20 100 10))
(probar "B: f y g de tipos distintos de argumento"
        (map (segun-etiqueta string-length abs)
             (list (crea-izquierda "hola") (crea-derecha -6)))
        '(4 6))
(probar "B: solo se aplica la función de la rama"
        ((segun-etiqueta car (lambda (x) (* x 10))) (crea-derecha 5))
        50)
(probar "B: con las dos identidades, quita la etiqueta"
        (map (segun-etiqueta (lambda (x) x) (lambda (x) x))
             (list (crea-izquierda 'a) (crea-derecha 'b)))
        (list (sin-etiqueta (crea-izquierda 'a)) (sin-etiqueta (crea-derecha 'b))))
(probar "B: dos a la vez, cada una con sus funciones"
        (let ((a (segun-etiqueta - list))
              (b (segun-etiqueta car cdr)))
          (list (a (crea-izquierda 5)) (a (crea-derecha 5))
                (b (crea-izquierda '(1 2))) (b (crea-derecha '(1 2)))))
        '(-5 (5) 1 (2)))
(probar "C: conserva la etiqueta"
        (map (transformacion-por-rama - string-length)
             (list (crea-izquierda 4) (crea-derecha "abc")))
        (list (crea-izquierda -4) (crea-derecha 3)))
(probar "C: la etiqueta del resultado"
        (let ((tr (transformacion-por-rama (lambda (n) (* n n)) symbol->string)))
          (list (izquierda? (tr (crea-izquierda 3)))
                (sin-etiqueta (tr (crea-izquierda 3)))
                (derecha? (tr (crea-derecha 'mar)))
                (sin-etiqueta (tr (crea-derecha 'mar)))))
        '(#t 9 #t "mar"))
(probar "C: con las dos identidades, el mismo valor"
        ((transformacion-por-rama (lambda (x) x) (lambda (x) x)) (crea-derecha 'b))
        (crea-derecha 'b))
(probar "C: dos a la vez"
        (let ((a (transformacion-por-rama (lambda (n) (* n 2)) -))
              (b (transformacion-por-rama - (lambda (n) (* n 2)))))
          (list (a (crea-izquierda 3)) (b (crea-izquierda 3)) (a (crea-derecha 3))))
        (list (crea-izquierda 6) (crea-izquierda -3) (crea-derecha -3)))
(probar-error "B: la función de la rama no sirve para el valor"
              ((segun-etiqueta abs abs) (crea-izquierda 'x)))
