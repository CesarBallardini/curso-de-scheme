; fuentes: 61A-F3.P1, L6-ej4, Q1-1
; Escribir la firma, como dato, de cada procedimiento: el tipo de lo que
; recibe (su dominio) y el tipo de lo que devuelve (su recorrido).
;;; contexto
; Un producto es un par (nombre . precio): (par-de simbolo numero).
(define (nombre-del-producto producto)
  (car producto))
(define (con-precio producto precio)
  (cons (car producto) precio))
(define (precios-de productos)
  (map cdr productos))
(define yerba (cons 'yerba 3200))
;;; predecir
; Primero, el valor de unas llamadas.
(nombre-del-producto yerba)                    ; ⇒ yerba
(con-precio yerba 3500)                        ; ⇒ (yerba . 3500)
; Un par nuevo: yerba sigue valiendo (yerba . 3200).
(precios-de (list yerba (cons 'azucar 1100)))  ; ⇒ (3200 1100)
((lambda (s) (string-length s)) "Rosario")     ; ⇒ 7
((lambda (n c) (make-string n c)) 3 #\z)       ; ⇒ "zzz"
((lambda (f x) (f (f x))) cdr '(1 2 3))        ; ⇒ (3)
; f se aplica dos veces: el cdr del cdr.
char<?                                         ; ⇒ procedimiento
; El nombre de una primitiva vale un procedimiento, como el de cualquier función definida.
(char<? #\a #\b)                               ; ⇒ #t
;;; escribir
; ? La firma de nombre-del-producto.
'((par-de simbolo numero) -> simbolo)
; Recibe un producto, un par con un símbolo y un número, y devuelve el símbolo.
; ? La firma de con-precio: un producto y un precio nuevo dan otro producto.
'(((par-de simbolo numero) numero) -> (par-de simbolo numero))
; Dos argumentos, entre paréntesis: el producto y el precio. Sale un producto nuevo; el que entró no cambia. Es la versión pura de un procedimiento que modificaba el cdr del par.
; ? La firma de precios-de.
'((lista-de (par-de simbolo numero)) -> (lista-de numero))
; Un solo argumento, una lista de productos; sale la lista de sus precios.
; ? La firma de (lambda (s) (string-length s)).
'(cadena -> numero)
; La firma de string-length: la lambda solo la envuelve.
; ? La firma de (lambda (n c) (make-string n c)).
'((numero caracter) -> cadena)
; make-string arma una cadena de n copias del carácter c.
; ? La firma de (lambda (f x) (f (f x))).
'(((a -> a) a) -> a)
; f se aplica a x y después a su propio resultado, así que lo que devuelve f tiene que ser del tipo que recibe: (a -> a). x es un a, y sale un a. Con cdr, a es una lista.
; ? La firma de char<?, que compara dos caracteres.
'((caracter caracter) -> booleano)
; Un comparador recibe dos valores del mismo tipo y responde verdadero o falso.
