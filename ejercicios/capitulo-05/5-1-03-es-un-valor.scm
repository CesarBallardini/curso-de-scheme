; fuentes: HtDP2e-ej-243, HtDP2e-ej-279, HtDP2e-ej-244
; Clasificar expresiones con funciones: valor, aplicación o error. Después,
; usar tres definiciones que aplican un parámetro.
;;; contexto
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (numero -> a) -> a
(define (valor-en-diez f)
  (f 10))

; f recibe a la misma con-esta-funcion: su tipo se nombra a sí mismo, y la
; notación de firmas del curso no lo escribe.
(define (con-esta-funcion f)
  (f con-esta-funcion))

; firma: (simbolo a simbolo -> b) a -> b
(define (entre-a-y-b f y)
  (f 'a y 'b))
;;; clasificar
; valor: la expresión no aplica ningún procedimiento (un número, un nombre
; definido, una lambda). aplicación: aplica un procedimiento y da un valor.
; error: está mal formada, o su evaluación da un error.
; opciones: valor, aplicación, error
cuadrado                               ; ⇒ valor
; Un nombre definido: vale el procedimiento que cuadrado nombra, y para obtenerlo no se aplica nada.
(cuadrado 10)                          ; ⇒ aplicación
; El caso de siempre: cuadrado aplicado a 10, que da 100.
(list cuadrado)                        ; ⇒ aplicación
; Se aplica list, y el resultado es una lista de un elemento, el procedimiento. Que un elemento sea una función no impide armar la lista.
(cuadrado cuadrado)                    ; ⇒ error
; La aplicación está bien escrita, pero cuadrado multiplica su argumento por sí mismo, y un procedimiento no se multiplica.
(list cuadrado 10 (cuadrado 10))       ; ⇒ aplicación
; Una lista de tres valores: el procedimiento, el 10 y el 100.
(lambda (x) (* x 3))                   ; ⇒ valor
; Una lambda no aplica nada: vale un procedimiento, y su cuerpo espera a que alguien lo aplique.
((lambda (x) (* x 3)) 5)               ; ⇒ aplicación
; La misma lambda, ahora aplicada a 5: vale 15.
(lambda (f) (f 10))                    ; ⇒ valor
; El cuerpo aplica el parámetro f. Es legal: f puede valer un procedimiento. Si no lo vale, el error aparece recién al aplicar la lambda.
(lambda (x y) (x y y))                 ; ⇒ valor
; Otra lambda que aplica su primer parámetro, ahora a dos argumentos. Tampoco se evalúa nada hasta aplicarla.
(lambda () 10)                         ; ⇒ valor
; Una lambda sin parámetros es legal en Scheme. How to Design Programs no la admite en sus lenguajes de enseñanza, que piden por lo menos un parámetro.
((lambda () 10))                       ; ⇒ aplicación
; Se aplica a ningún argumento, y vale 10.
(lambda x 10)                          ; ⇒ valor
; Sin paréntesis, x es la lista de todos los argumentos: una lambda de aridad variable, como en la sección 1.5. En los lenguajes de How to Design Programs es un error; en Scheme es legal.
; contraejemplo
(lambda x)                             ; ⇒ error
; Le falta el cuerpo: una lambda tiene parámetros y por lo menos una expresión.
(lambda (1) x)                         ; ⇒ error
; Un parámetro es un nombre, y 1 no lo es.
(lambda (x x) x)                       ; ⇒ error
; Los parámetros tienen que ser distintos: si x se repite, no se sabe qué argumento vale x.
((lambda (f) (f 10)) 7)                ; ⇒ error
; La lambda es legal, pero f vale 7, y (7 10) intenta aplicar un número.
((lambda (f) (f 10)) cuadrado)         ; ⇒ aplicación
; Ahora f vale cuadrado, y (cuadrado 10) da 100.
;;; escribir
; Las tres funciones del contexto aplican un parámetro: f está en el
; lugar del operador. Cada fila pide una llamada.
; ? Con valor-en-diez y cuadrado, una expresión que valga 100.
(valor-en-diez cuadrado)
; Dentro, f vale cuadrado, y el cuerpo (f 10) se vuelve (cuadrado 10).
; ? Con valor-en-diez y una lambda, una expresión que valga 13.
(valor-en-diez (lambda (x) (+ x 3)))
; Cualquier función que dé 13 en 10 sirve: (lambda (x) (+ x 3)), (lambda (x) 13)…
; ? Con valor-en-diez, la lista (10).
(valor-en-diez list)
; f vale list, y (list 10) es la lista (10). Un procedimiento primitivo también es un valor.
; ? Con con-esta-funcion, una expresión que valga #t.
(con-esta-funcion procedure?)
; f vale procedure?, y el cuerpo pregunta (procedure? con-esta-funcion): sí, es un procedimiento.
; ? Con entre-a-y-b, la lista (a 7 b).
(entre-a-y-b list 7)
; f vale list, que recibe cualquier cantidad de argumentos: (list 'a 7 'b).
; ? Con entre-a-y-b y una lambda, el símbolo medio.
(entre-a-y-b (lambda (p y q) y) 'medio)
; La lambda recibe tres argumentos y devuelve el del medio, que es y. También vale (entre-a-y-b (lambda (p y q) 'medio) 0).
