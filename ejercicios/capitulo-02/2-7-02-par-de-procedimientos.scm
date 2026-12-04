; fuentes: CA-6.8
;;; propuesto
; Un par hecho sin cons: (par a b) es un procedimiento que recibe un
; booleano k y devuelve a si k es verdadero, y b si es falso. Los
; selectores le preguntan con #t y con #f.
(define (par a b)
  (lambda (k) (if k a b)))
(define (primero p) (p #t))
(define (segundo p) (p #f))

; La traza de (primero (par 1 2)), como una lista de expresiones citadas,
; de la llamada al valor. Cada paso se puede comprobar: sin la comilla,
; tiene que valer 1.
(define traza
  '((primero (par 1 2))
    ...
    1))
;;; solucion
(define (par a b)
  (lambda (k) (if k a b)))
(define (primero p) (p #t))
(define (segundo p) (p #f))

(define traza
  '((primero (par 1 2))
    (primero (lambda (k) (if k 1 2)))
    ((lambda (k) (if k 1 2)) #t)
    (if #t 1 2)
    1))
;;; pruebas
(probar "la traza empieza en (primero (par 1 2))"
        (car traza)
        '(primero (par 1 2)))
(probar "la traza termina en 1"
        (list-ref traza (- (length traza) 1))
        1)
(probar "pasa por la aplicación de la lambda a #t"
        (if (member '((lambda (k) (if k 1 2)) #t) traza) #t #f)
        #t)
(probar "pasa por (if #t 1 2)"
        (if (member '(if #t 1 2) traza) #t #f)
        #t)
(probar "tiene por lo menos cuatro pasos"
        (>= (length traza) 4)
        #t)
;;; clasificar
; La prueba de las dos primeras leyes de los pares para este par, con x y
; s cualesquiera: (primero (par x s)) = x y (segundo (par x s)) = s.
; Elegir lo que justifica cada paso, o «no vale» si el paso es falso.
; opciones: definición de par, definición de primero, definición de segundo, aplicar una lambda, regla del if con condición verdadera, regla del if con condición falsa, no vale
"(primero (par x s)) = ((par x s) #t)"         ; ⇒ definición de primero
; primero aplica su argumento a #t. Aquí el argumento es (par x s), todavía sin desarrollar: en una ecuación el orden de los pasos no importa.
"((par x s) #t) = ((lambda (k) (if k x s)) #t)" ; ⇒ definición de par
; (par x s) se reemplaza por el cuerpo de par, con x y s en el lugar de a y b: una lambda.
"((lambda (k) (if k x s)) #t) = (if #t x s)"  ; ⇒ aplicar una lambda
; La lambda se aplica a #t: el cuerpo, con #t en el lugar de k.
"(if #t x s) = x"                              ; ⇒ regla del if con condición verdadera
; Queda probada la ley del primero: (primero (par x s)) = x.
"(segundo (par x s)) = ((par x s) #f)"         ; ⇒ definición de segundo
; La otra ley, con los mismos pasos y #f.
"((par x s) #f) = ((lambda (k) (if k x s)) #f)" ; ⇒ definición de par
; La misma lambda de antes.
"((lambda (k) (if k x s)) #f) = (if #f x s)"  ; ⇒ aplicar una lambda
; Ahora k es #f.
"(if #f x s) = s"                              ; ⇒ regla del if con condición falsa
; Y queda probada la ley del segundo: (segundo (par x s)) = s.
"((par x s) #t) = (par x s #t)"                ; ⇒ no vale
; (par x s) devuelve un procedimiento de un argumento, que después se aplica a #t. (par x s #t) llama a par con tres argumentos, y par recibe dos: es un error de aridad.
