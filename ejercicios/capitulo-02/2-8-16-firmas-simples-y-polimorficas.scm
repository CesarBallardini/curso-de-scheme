; fuentes: MK-PTD-1..11, L6-ej24
; Escribir la firma, como dato, de once funciones; usar variables de tipo
; (a, b, c, en el orden en que aparecen) donde la función no mira el tipo.
; Después, predecir unos usos de componer, bien y mal tipados.
;;; contexto
(define (mas-dos n) (+ n 2))
(define (mitad n) (/ n 2))
(define (producto a b) (* a b))
(define (cantidad-de-cifras n) (string-length (number->string n)))
(define (largo-par? s) (even? (string-length s)))
(define (fuera-de-rango? x menor mayor)
  (or (< x menor) (> x mayor)))
(define (caracter-fuera-de-rango? c menor mayor)
  (or (char<? c menor) (char>? c mayor)))
(define (primero-de-dos x y) x)
(define (suma-par? a b) (even? (+ a b)))
(define (parecidos? a b) (< (abs (- a b)) 1))
(define (maximo-de-tres a b c) (max a b c))
(define (componer f g)
  (lambda (x) (f (g x))))
;;; escribir
; ? La firma de mas-dos.
'(numero -> numero)
; ? La firma de mitad.
'(numero -> numero)
; (mitad 3) vale 3/2: sigue siendo un número.
; ? La firma de producto.
'((numero numero) -> numero)
; ? La firma de cantidad-de-cifras.
'(numero -> numero)
; Por dentro pasa por una cadena, pero esa cadena no entra ni sale: la firma habla solo de lo que se ve desde afuera.
; ? La firma de largo-par?.
'(cadena -> booleano)
; ? La firma de fuera-de-rango?.
'((numero numero numero) -> booleano)
; ? La firma de caracter-fuera-de-rango?.
'((caracter caracter caracter) -> booleano)
; La misma idea que fuera-de-rango?, para caracteres. En Haskell una sola función serviría para los dos tipos, con la clase Ord; en Scheme, < y char<? son primitivas distintas.
; ? La firma de primero-de-dos.
'((a b) -> a)
; No mira sus argumentos: sirve para valores de cualquier tipo. Son dos variables, porque los dos argumentos pueden ser de tipos distintos; la que sale es la del primero.
; ? La firma de suma-par?.
'((numero numero) -> booleano)
; ? La firma de parecidos?.
'((numero numero) -> booleano)
; ? La firma de maximo-de-tres.
'((numero numero numero) -> numero)
; ? La firma del procedimiento que devuelve (componer car cdr), si se
;   aplica a listas cuyos elementos son de un tipo a.
'((lista-de a) -> a)
; cdr de una (lista-de a) es otra (lista-de a), y su car es un a: es el segundo elemento.
; ? La firma de (componer string-length symbol->string).
'(simbolo -> numero)
; Primero symbol->string, de simbolo a cadena; después string-length, de cadena a número.
;;; predecir
((componer car cdr) '(sol luna mar))           ; ⇒ luna
((componer string-length symbol->string) 'ceibo) ; ⇒ 5
((componer not number?) "7")                   ; ⇒ #t
((componer symbol->string string-length) 'ceibo) ; ⇒ error
; En el orden equivocado: string-length recibe un símbolo.
(componer 3 car)                               ; ⇒ procedimiento
; componer no mira sus argumentos: arma la lambda igual, y el error queda para después.
((componer 3 car) '(1 2))                      ; ⇒ error
; Ahora sí: 3 no es un procedimiento. Haskell rechazaría (componer 3 car) antes de ejecutar nada.
((componer car car) '(1 2))                    ; ⇒ error
; El car de (1 2) es 1, y 1 no es un par.
