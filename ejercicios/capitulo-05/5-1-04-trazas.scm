; fuentes: HtDP2e-ej-246, HtDP2e-ej-247, HtDP2e-ej-248, HtDP2e-ej-249, HtDP2e-ej-283, ML-6.16
; Trazas por sustitución de funciones que reciben funciones. Cada fila
; pide el paso siguiente, escrito como una expresión entera.
;;; contexto
; los-que-cumplen: los elementos x de l para los que (r x t) es
; verdadero, en el mismo orden.
; firma: (a b -> booleano) (lista-de a) b -> (lista-de a)
(define (los-que-cumplen r l t)
  (cond ((null? l) '())
        ((r (car l) t) (cons (car l) (los-que-cumplen r (cdr l) t)))
        (else (los-que-cumplen r (cdr l) t))))

; firma: numero numero -> booleano
(define (cuadrado-mayor? x c)
  (> (* x x) c))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

(define operaciones (list cuadrado sucesor abs))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))
;;; escribir
; ? Un paso de (los-que-cumplen < '(6 4) 5). Como (< 6 5) es falso, el
;   cond elige la última rama.
(los-que-cumplen < '(4) 5)
; La rama else: la misma llamada con el resto de la lista. El 6 queda afuera.
; ? Traza A, (los-que-cumplen < '(8 4) 5). Paso 1.
(los-que-cumplen < '(4) 5)
; (< 8 5) es falso: el 8 no queda, y se sigue con el resto. Es el mismo paso de la primera fila.
; ? Traza A, paso 2.
(cons 4 (los-que-cumplen < '() 5))
; (< 4 5) es verdadero: la segunda rama guarda el 4 delante de la llamada con el resto.
; ? Traza A, paso 3.
(cons 4 '())
; La lista vacía cae en la primera rama.
; ? Traza A, paso 4: el valor.
'(4)
; ? Traza B, (los-que-cumplen cuadrado-mayor? '(3 4 5) 10). Paso 1.
(los-que-cumplen cuadrado-mayor? '(4 5) 10)
; La pregunta de la segunda rama es (cuadrado-mayor? 3 10), es decir (> 9 10): falso.
; ? Traza B, paso 2.
(cons 4 (los-que-cumplen cuadrado-mayor? '(5) 10))
; (cuadrado-mayor? 4 10) es (> 16 10): verdadero, y el 4 queda.
; ? Traza B, paso 3.
(cons 4 (cons 5 (los-que-cumplen cuadrado-mayor? '() 10)))
; El 5 también queda: 25 es mayor que 10. El cons de afuera espera.
; ? Traza B, paso 4: el valor.
'(4 5)
; Los números cuyo cuadrado pasa de 10.
; ? Traza C, ((cadr operaciones) ((car operaciones) -3)). Paso 1: el
;   operador.
(sucesor ((car operaciones) -3))
; operaciones es una lista de procedimientos: su segundo elemento es sucesor.
; ? Traza C, paso 2.
(sucesor (cuadrado -3))
; El primer elemento de la lista es cuadrado.
; ? Traza C, paso 3.
(sucesor 9)
; (cuadrado -3) es (* -3 -3), 9.
; ? Traza C, paso 4: el valor.
10
; ? Traza D, (mapeo cuadrado '(1 2 3)). Paso 1.
(cons (cuadrado 1) (mapeo cuadrado '(2 3)))
; La lista no es vacía: la rama del cons, con f igual a cuadrado y l igual a (1 2 3).
; ? Traza D, paso 2.
(cons 1 (mapeo cuadrado '(2 3)))
; De izquierda a derecha: primero (cuadrado 1).
; ? Traza D, paso 3.
(cons 1 (cons (cuadrado 2) (mapeo cuadrado '(3))))
; ? Traza D, paso 4.
(cons 1 (cons 4 (mapeo cuadrado '(3))))
; ? Traza D, paso 5.
(cons 1 (cons 4 (cons (cuadrado 3) (mapeo cuadrado '()))))
; ? Traza D, paso 6.
(cons 1 (cons 4 (cons 9 (mapeo cuadrado '()))))
; ? Traza D, paso 7.
(cons 1 (cons 4 (cons 9 '())))
; La lista vacía da la lista vacía.
; ? Traza D, paso 8: el valor.
'(1 4 9)
; ? Traza E, (mapeo (lambda (x) (* 10 x)) '(1 2)). Paso 1.
(cons ((lambda (x) (* 10 x)) 1) (mapeo (lambda (x) (* 10 x)) '(2)))
; f vale la lambda entera, y se copia en los dos lugares donde aparece f.
; ? Traza E, paso 2: la lambda aplicada a 1.
(cons (* 10 1) (mapeo (lambda (x) (* 10 x)) '(2)))
; Aplicar una lambda es reemplazar su parámetro por el argumento en el cuerpo, como con una función con nombre.
; ? Traza E, paso 3.
(cons 10 (mapeo (lambda (x) (* 10 x)) '(2)))
; ? Traza E: el valor, sin más pasos.
'(10 20)
; ? Traza F, la pregunta de los-que-cumplen con una lambda:
;   ((lambda (articulo tope) (<= (cdr articulo) tope)) '(pelota . 10) 20).
;   Paso 1.
(<= (cdr '(pelota . 10)) 20)
; articulo vale el par (pelota . 10) y tope vale 20.
; ? Traza F, paso 2.
(<= 10 20)
; ? Traza F, paso 3: el valor.
#t
; La pelota cuesta 10, que no pasa del tope: queda en la lista.
