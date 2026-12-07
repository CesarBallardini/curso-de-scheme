; fuentes: TLS-8.27-8.34
;;; propuesto
; quitado-segun, del ejercicio 5-1-10, recibe la prueba, x y la lista
; juntos. Aquí la prueba llega primero, sola, y lo demás después.
; A. quitador: recibe la prueba y devuelve la función de dos argumentos,
;    x y l, que da l sin su primer elemento igual a x según esa prueba
;    (la prueba recibe primero el elemento de la lista y después x).
;    Completar el hueco de la última cláusula sin llamar a
;    quitado-segun.
; B. Con quitador, en una línea cada una: quitado-numero, que compara
;    con =; quitado-simbolo, que compara con eq?, y sin-primero, que
;    compara con equal?, como la de la sección 3.2.
; C. quitado-primero-que: recibe un predicado de un argumento, p, y una
;    lista, y da la lista sin su primer elemento que cumple p. El
;    predicado ya trae adentro el valor con el que compara, como los que
;    fabrican igual-a y mayor-que, del ejemplo 5-3-fabricas.
; ((quitador =) 5 '(6 2 5 3))                     ; ⇒ (6 2 3)
; (quitado-simbolo 'pan '(queso pan vino pan))     ; ⇒ (queso vino pan)
; (quitado-primero-que (igual-a 'pan) '(queso pan vino pan))
; ; ⇒ (queso vino pan)

; igual-a y mayor-que, del ejemplo 5-3-fabricas.
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (quitador prueba)
  (lambda (x l)
    (cond ((null? l) '())
          ((prueba (car l) x) (cdr l))
          (else (cons (car l) ...)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define quitado-numero
  ...)

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define quitado-simbolo
  ...)

; firma: a (lista-de a) -> (lista-de a)
(define sin-primero
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (quitado-primero-que p l)
  ...)
;;; solucion
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

; El resto de la lista se quita con la misma prueba: se le pide a
; quitador la función de esa prueba, y se aplica a x y al resto.
; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (quitador prueba)
  (lambda (x l)
    (cond ((null? l) '())
          ((prueba (car l) x) (cdr l))
          (else (cons (car l) ((quitador prueba) x (cdr l)))))))

; Cada una es la función que devuelve quitador: no hace falta escribir
; sus parámetros.
; firma: numero (lista-de numero) -> (lista-de numero)
(define quitado-numero (quitador =))

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define quitado-simbolo (quitador eq?))

; firma: a (lista-de a) -> (lista-de a)
(define sin-primero (quitador equal?))

; La pregunta es (p (car l)): p ya sabe con qué compara.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (quitado-primero-que p l)
  (cond ((null? l) '())
        ((p (car l)) (cdr l))
        (else (cons (car l) (quitado-primero-que p (cdr l))))))
;;; alternativa con-auxiliar
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

; La función que se devuelve tiene nombre, quitado, y se llama a sí
; misma: ve a prueba sin recibirla, y quitador no se vuelve a llamar.
; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (quitador prueba)
  (define (quitado x l)
    (cond ((null? l) '())
          ((prueba (car l) x) (cdr l))
          (else (cons (car l) (quitado x (cdr l))))))
  quitado)

; firma: numero (lista-de numero) -> (lista-de numero)
(define quitado-numero (quitador =))

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define quitado-simbolo (quitador eq?))

; firma: a (lista-de a) -> (lista-de a)
(define sin-primero (quitador equal?))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (quitado-primero-que p l)
  (cond ((null? l) '())
        ((p (car l)) (cdr l))
        (else (cons (car l) (quitado-primero-que p (cdr l))))))
;;; alternativa con-predicado-fijo
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

; seccion-derecha, del ejemplo 5-3-secciones.
; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (quitado-primero-que p l)
  (cond ((null? l) '())
        ((p (car l)) (cdr l))
        (else (cons (car l) (quitado-primero-que p (cdr l))))))

; La prueba con x fijo a la derecha es un predicado de un argumento, el
; elemento: quitador solo tiene que armarlo y pasárselo a
; quitado-primero-que.
; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (quitador prueba)
  (lambda (x l)
    (quitado-primero-que (seccion-derecha prueba x) l)))

; firma: numero (lista-de numero) -> (lista-de numero)
(define quitado-numero (quitador =))

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define quitado-simbolo (quitador eq?))

; Con igual-a, el predicado ya fijado de The Little Schemer.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (quitado-primero-que (igual-a x) l))
;;; pruebas
(probar "A: con =" ((quitador =) 5 '(6 2 5 3)) '(6 2 3))
(probar "A: con eq?, solo el primero" ((quitador eq?) 'te '(mate te cafe te)) '(mate cafe te))
(probar "A: con equal?, listas" ((quitador equal?) '(a b) '(c (a b) (a b))) '(c (a b)))
(probar "A: el elemento va primero: el primero menor que 5" ((quitador <) 5 '(7 9 1 2)) '(7 9 2))
(probar "A: la lista vacía" ((quitador =) 1 '()) '())
(probar "A: ninguno es igual" ((quitador eq?) 'yerba '(mate te)) '(mate te))
(probar "A: una lambda, la fila de una clave"
        ((quitador (lambda (fila clave) (eq? (car fila) clave))) 'b '((a 1) (b 2) (b 3)))
        '((a 1) (b 3)))
(probar "A: dos quitadores a la vez"
        (let ((q (quitador =)) (r (quitador >)))
          (list (q 4 '(5 4 3)) (r 4 '(3 5 4))))
        '((5 3) (3 4)))
(probar "A: quitador da un procedimiento" (procedure? (quitador =)) #t)
(probar-error "A: = con símbolos" ((quitador =) 'te '(mate te)))
(probar "B: quitado-numero, 2.0 es igual a 2" (quitado-numero 2 '(1 2.0 2)) '(1 2))
(probar "B: quitado-numero, no está" (quitado-numero 7 '(1 2)) '(1 2))
(probar "B: quitado-numero, el último" (quitado-numero 3 '(1 2 3)) '(1 2))
(probar "B: quitado-simbolo" (quitado-simbolo 'pan '(queso pan vino pan)) '(queso vino pan))
(probar "B: quitado-simbolo, nombres de procedimientos como símbolos"
        (quitado-simbolo 'eq? '(equal? eq? eqv?))
        '(equal? eqv?))
(probar "B: quitado-simbolo, una lista nueva no es la misma"
        (quitado-simbolo (list 'a) (list (list 'a) 'b))
        '((a) b))
(probar "B: sin-primero, una lista nueva es igual" (sin-primero (list 'a) (list (list 'a) 'b)) '(b))
(probar "B: sin-primero, 2.0 no es igual a 2" (sin-primero 2 '(1 2.0 2)) '(1 2.0))
(probar "B: sin-primero, cadenas" (sin-primero "té" '("mate" "té" "café")) '("mate" "café"))
(probar "C: el primer par" (quitado-primero-que even? '(3 8 5 4)) '(3 5 4))
(probar "C: con igual-a" (quitado-primero-que (igual-a 'pan) '(queso pan vino pan)) '(queso vino pan))
(probar "C: con mayor-que" (quitado-primero-que (mayor-que 5) '(1 7 9)) '(1 9))
(probar "C: una lambda" (quitado-primero-que (lambda (s) (string=? s "té")) '("té" "mate")) '("mate"))
(probar "C: ninguno cumple" (quitado-primero-que odd? '(2 4)) '(2 4))
(probar "C: la lista vacía" (quitado-primero-que even? '()) '())
(probar "C: igual-a compara con equal?"
        (quitado-primero-que (igual-a '(a)) (list (list 'a) 'b))
        '(b))
;;; contexto
; quitado-segun, del ejercicio 5-1-10.
; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (quitado-segun prueba x l)
  (cond ((null? l) '())
        ((prueba (car l) x) (cdr l))
        (else (cons (car l) (quitado-segun prueba x (cdr l))))))

; quitador, la versión currificada más corta: recibe la prueba y
; devuelve la función de x y l, que llama a quitado-segun.
; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (quitador prueba)
  (lambda (x l) (quitado-segun prueba x l)))
;;; predecir
(quitador =)                                    ; ⇒ procedimiento
; quitador devuelve la lambda de x y l, con prueba reemplazada por =: un procedimiento que todavía no quitó nada.
((quitador =) 5 '(6 2 5 3))                     ; ⇒ (6 2 3)
; El operador (quitador =) da la función; después se aplica a 5 y a la lista.
(quitador = 5 '(6 2 5 3))                       ; ⇒ error
; quitador recibe un solo argumento, la prueba: con tres es un error de aridad, como (suma-c 2 3) en el ejemplo 5-3-currificar.
((quitador =) 5)                                ; ⇒ error
; La función que devuelve quitador espera dos argumentos, x y l, y recibe uno.
((quitador eq?) 'pan '(queso pan vino pan))     ; ⇒ (queso vino pan)
; Se quita solo el primer pan; el segundo queda.
((quitador eq?) 'eq? '(equal? eq? eqv?))        ; ⇒ (equal? eqv?)
; Con la cita, eq? es un símbolo como cualquier otro, no el procedimiento: dos símbolos que se escriben igual son el mismo.
((quitador eq?) (list 'a) (list (list 'a) 'b))  ; ⇒ ((a) b)
; Cada llamada a list arma pares nuevos: las dos listas (a) son iguales, pero no la misma, y eq? no las da por iguales.
((quitador equal?) (list 'a) (list (list 'a) 'b)) ; ⇒ (b)
; equal? compara elemento a elemento, y las dos listas (a) tienen los mismos.
((quitador =) 2 '(1 2.0 2))                     ; ⇒ (1 2)
; = compara el valor: 2.0 y 2 son el mismo número, y se quita el primero que aparece, 2.0.
((quitador equal?) 2 '(1 2.0 2))                ; ⇒ (1 2.0)
; equal? distingue un inexacto de un exacto: el primer elemento igual a 2 es el último.
((quitador =) 'pan '(queso pan))                ; ⇒ error
; = solo recibe números: (= 'queso 'pan) es un error.
((quitador <) 5 '(7 9 1 2))                     ; ⇒ (7 9 2)
; La prueba recibe el elemento y después 5: quita el primer elemento menor que 5, que es 1.
(map (lambda (l) ((quitador =) 0 l)) '((0 1 0) (1 2) ())) ; ⇒ ((1 0) (1 2) ())
; La misma función, sin nombre, se aplica a cada lista con x igual a 0.
((quitador (lambda (fila clave) (eq? (car fila) clave))) 'b '((a 1) (b 2) (b 3))) ; ⇒ ((a 1) (b 3))
; La prueba compara la clave de cada fila con b: quita la primera fila de b, como quitar una entrada de una tabla.
