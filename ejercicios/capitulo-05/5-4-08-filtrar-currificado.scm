; fuentes: TLS-multirember-f, TLS-multiremberT, CHI-T10-2
;;; propuesto
; A. sin-apariciones-segun: recibe la prueba y devuelve la función de
;    dos argumentos, x y l, que da l sin ninguno de sus elementos iguales
;    a x según esa prueba (la prueba recibe primero el elemento de la
;    lista y después x). quitado-segun, del ejercicio 5-1-10, y
;    quitador, del 5-3-16, quitaban solo el primero; esta quita todos.
;    Con la recursión, sin filtrar.
; B. sin-apariciones-simbolo: en una línea, con sin-apariciones-segun,
;    la que compara con eq?.
; C. filtro-de, del ejercicio 5-3-06: recibe un predicado p y devuelve
;    la función que, de una lista, deja los elementos que cumplen p, en
;    su orden. Esta vez sin filtrar, que el bloque no trae: con la
;    recursión adentro.
; ((sin-apariciones-segun =) 2 '(2 1 2 3))             ; ⇒ (1 3)
; (sin-apariciones-simbolo 'te '(te mate te cafe))     ; ⇒ (mate cafe)
; ((filtro-de even?) '(1 2 3 4))                       ; ⇒ (2 4)

; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (sin-apariciones-segun prueba)
  ...)

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define sin-apariciones-simbolo
  ...)

; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (filtro-de p)
  ...)
;;; solucion
; Las tres cláusulas de quitador, de 5-3-16, salvo la segunda: cuando
; el elemento es igual a x, no se termina, se sigue quitando en el
; resto, con la función de la misma prueba.
; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (sin-apariciones-segun prueba)
  (lambda (x l)
    (cond ((null? l) '())
          ((prueba (car l) x) ((sin-apariciones-segun prueba) x (cdr l)))
          (else (cons (car l) ((sin-apariciones-segun prueba) x (cdr l)))))))

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define sin-apariciones-simbolo (sin-apariciones-segun eq?))

; El fil de MacLennan: el molde «filtrar», con la lista como único
; argumento de la función que se devuelve.
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (filtro-de p)
  (lambda (l)
    (cond ((null? l) '())
          ((p (car l)) (cons (car l) ((filtro-de p) (cdr l))))
          (else ((filtro-de p) (cdr l))))))
;;; alternativa con-auxiliar
; La función que se devuelve tiene nombre y se llama a sí misma: ve la
; prueba (o p) sin recibirla, y la fábrica no se vuelve a llamar.
; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (sin-apariciones-segun prueba)
  (define (sin-apariciones x l)
    (cond ((null? l) '())
          ((prueba (car l) x) (sin-apariciones x (cdr l)))
          (else (cons (car l) (sin-apariciones x (cdr l))))))
  sin-apariciones)

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define sin-apariciones-simbolo (sin-apariciones-segun eq?))

; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (filtro-de p)
  (define (filtrada l)
    (cond ((null? l) '())
          ((p (car l)) (cons (car l) (filtrada (cdr l))))
          (else (filtrada (cdr l)))))
  filtrada)
;;; alternativa con-rechazados
; La prueba y x juntos en un solo predicado, como el eq?-tuna de The
; Little Schemer: quitar todos los que lo cumplen es quedarse con los
; que no lo cumplen.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; rechazados, del ejercicio 5-4-01.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (sin-apariciones-segun prueba)
  (lambda (x l)
    (rechazados (lambda (y) (prueba y x)) l)))

; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define sin-apariciones-simbolo (sin-apariciones-segun eq?))

; filtro-de, como en el ejercicio 5-3-06.
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (filtro-de p)
  (lambda (l) (filtrar p l)))
;;; pruebas
(probar "A: con =, todos" ((sin-apariciones-segun =) 2 '(2 1 2 3)) '(1 3))
(probar "A: con eq?" ((sin-apariciones-segun eq?) 'te '(te mate te cafe te)) '(mate cafe))
(probar "A: con equal?, listas" ((sin-apariciones-segun equal?) '(a) '((a) b (a) (a b))) '(b (a b)))
(probar "A: el elemento va primero: todos los menores que 5"
        ((sin-apariciones-segun <) 5 '(7 1 9 2 5)) '(7 9 5))
(probar "A: la lista vacía" ((sin-apariciones-segun =) 1 '()) '())
(probar "A: ninguno es igual" ((sin-apariciones-segun eq?) 'yerba '(mate te)) '(mate te))
(probar "A: todos son iguales" ((sin-apariciones-segun =) 0 '(0 0 0)) '())
(probar "A: con =, 2.0 es igual a 2" ((sin-apariciones-segun =) 2 '(1 2.0 2)) '(1))
(probar "A: con equal?, 2.0 no es igual a 2" ((sin-apariciones-segun equal?) 2 '(1 2.0 2)) '(1 2.0))
(probar "A: una lambda, las filas de una clave"
        ((sin-apariciones-segun (lambda (fila clave) (eq? (car fila) clave))) 'b '((a 1) (b 2) (c 3) (b 4)))
        '((a 1) (c 3)))
(probar "A: dos funciones a la vez"
        (let ((f (sin-apariciones-segun =)) (g (sin-apariciones-segun >)))
          (list (f 4 '(4 5 4 3)) (g 4 '(4 5 4 3))))
        '((5 3) (4 4 3)))
(probar "A: da un procedimiento" (procedure? (sin-apariciones-segun =)) #t)
(probar-error "A: recibe un solo argumento" (sin-apariciones-segun = 2 '(2 1)))
(probar "B: sin-apariciones-simbolo" (sin-apariciones-simbolo 'te '(te mate te cafe)) '(mate cafe))
(probar "B: no está" (sin-apariciones-simbolo 'pan '(queso vino)) '(queso vino))
(probar "B: la vacía" (sin-apariciones-simbolo 'pan '()) '())
(probar "B: una lista nueva no es la misma"
        (sin-apariciones-simbolo (list 'a) (list (list 'a) 'b (list 'a)))
        '((a) b (a)))
(probar "C: pares" ((filtro-de even?) '(1 2 3 4)) '(2 4))
(probar "C: con una lambda" ((filtro-de (lambda (s) (> (string-length s) 3))) '("sol" "luna" "mar" "cielo"))
        '("luna" "cielo"))
(probar "C: la lista vacía" ((filtro-de odd?) '()) '())
(probar "C: ninguno cumple" ((filtro-de negative?) '(1 2)) '())
(probar "C: todos cumplen, en su orden" ((filtro-de symbol?) '(c a b)) '(c a b))
(probar "C: dos filtros a la vez"
        (let ((pares (filtro-de even?)) (positivos (filtro-de positive?)))
          (list (pares '(-2 3 4 -5)) (positivos '(-2 3 4 -5))))
        '((-2 4) (3 4)))
(probar "C: da un procedimiento" (procedure? (filtro-de even?)) #t)
(probar-error "C: recibe un solo argumento" (filtro-de even? '(1 2)))
;;; contexto
; quitador, del ejercicio 5-3-16: quita solo el primero.
; firma: (a b -> booleano) -> (b (lista-de a) -> (lista-de a))
(define (quitador prueba)
  (lambda (x l)
    (cond ((null? l) '())
          ((prueba (car l) x) (cdr l))
          (else (cons (car l) ((quitador prueba) x (cdr l)))))))

; filtrar, de la sección 5.4, y rechazados, del ejercicio 5-4-01.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; igual-a, del ejemplo 5-3-fabricas.
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

(define pedido '(te mate te cafe te))
(define notas '(7 0 9 0 4))
;;; predecir
((quitador eq?) 'te '(te mate te cafe))        ; ⇒ (mate te cafe)
; quitador se detiene en el primer te: el segundo queda.
(igual-a 'te)                                  ; ⇒ procedimiento
; igual-a fabrica el predicado «es te»: la prueba y el valor, juntos.
((igual-a 'te) 'mate)                          ; ⇒ #f
; El predicado recibe un solo argumento, el elemento.
(rechazados (igual-a 'te) '(te mate te cafe))  ; ⇒ (mate cafe)
; rechazados se queda con los que no son te: los quita todos, no solo el primero.
(filtrar (igual-a 'te) '(te mate te cafe))     ; ⇒ (te te)
; La misma pregunta, pasada a filtrar, deja justo los que rechazados quitó.
(rechazados 'te '(te mate te cafe))            ; ⇒ error
; rechazados espera un predicado, no el valor: (p x) intenta aplicar el símbolo te.
(rechazados (igual-a 0) '(0 1 0.0 2))          ; ⇒ (1 0.0 2)
; igual-a compara con equal?, que distingue el 0.0 inexacto del 0 exacto.
(rechazados zero? '(0 1 0.0 2))                ; ⇒ (1 2)
; zero? pregunta por el valor: 0.0 también es cero.
(map (lambda (l) (rechazados (igual-a 0) l)) '((0 1) (0 0) ()))
                                               ; ⇒ ((1) () ())
; La misma pregunta, aplicada a cada lista con map.
;;; escribir
; ? pedido sin ningún te, con rechazados e igual-a.
(rechazados (igual-a 'te) pedido)
; El predicado (igual-a 'te) junta la prueba equal? y el valor te, y rechazados quita todos los que lo cumplen.
; ? notas sin sus ceros, con rechazados y una lambda que compare con =.
(rechazados (lambda (n) (= n 0)) notas)
; La lambda es la prueba = con el 0 ya puesto. zero? hace lo mismo, sin lambda.
; ? Cuántas veces aparece te en pedido, con filtrar e igual-a.
(length (filtrar (igual-a 'te) pedido))
; Se quedan los tres te, y se cuentan.
