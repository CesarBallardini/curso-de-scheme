; fuentes: CS017-F17-HW4-7, CS2500-F16-Ex2-2a
;;; propuesto
; Cinco funciones descritas con palabras. Para cada una, escribir primero
; la firma (como dato, en la tabla de abajo) y después la definición.
;   vocal?: si un carácter es una vocal minúscula sin tilde.
;   repetida: la cadena s repetida n veces seguidas, con n natural.
;   cantidad-de-mayores: cuántos números de una lista son mayores que x.
;   desplazado: un punto (x . y) movido dx a la derecha y dy hacia arriba.
;   sin-el-punto: una lista de puntos sin ninguna aparición del punto p.

(define (vocal? c)
  ...)

(define (repetida s n)
  ...)

(define (cantidad-de-mayores x numeros)
  ...)

(define (desplazado punto dx dy)
  ...)

(define (sin-el-punto p puntos)
  ...)
;;; solucion
; firma: caracter -> booleano
(define (vocal? c)
  (if (memv c '(#\a #\e #\i #\o #\u)) #t #f))

; firma: cadena numero -> cadena
(define (repetida s n)
  (if (= n 0)
      ""
      (string-append s (repetida s (- n 1)))))

; firma: numero (lista-de numero) -> numero
(define (cantidad-de-mayores x numeros)
  (cond ((null? numeros) 0)
        ((> (car numeros) x) (+ 1 (cantidad-de-mayores x (cdr numeros))))
        (else (cantidad-de-mayores x (cdr numeros)))))

; firma: (par-de numero numero) numero numero -> (par-de numero numero)
(define (desplazado punto dx dy)
  (cons (+ (car punto) dx) (+ (cdr punto) dy)))

; firma: (par-de numero numero) (lista-de (par-de numero numero)) -> (lista-de (par-de numero numero))
(define (sin-el-punto p puntos)
  (cond ((null? puntos) '())
        ((equal? (car puntos) p) (sin-el-punto p (cdr puntos)))
        (else (cons (car puntos) (sin-el-punto p (cdr puntos))))))
;;; pruebas
(probar "#\\a es vocal" (vocal? #\a) #t)
(probar "#\\u es vocal" (vocal? #\u) #t)
(probar "#\\m no es vocal" (vocal? #\m) #f)
(probar "#\\A no es una vocal minúscula" (vocal? #\A) #f)
(probar "\"ja\" tres veces" (repetida "ja" 3) "jajaja")
(probar "cero veces da la cadena vacía" (repetida "ja" 0) "")
(probar "una vez" (repetida "sol" 1) "sol")
(probar "mayores que 5" (cantidad-de-mayores 5 '(3 8 5 10 1)) 2)
(probar "el igual no cuenta" (cantidad-de-mayores 5 '(5 5)) 0)
(probar "en la lista vacía" (cantidad-de-mayores 0 '()) 0)
(probar "desplazar (1 . 2)" (desplazado (cons 1 2) 3 -4) (cons 4 -2))
(probar "desplazar cero" (desplazado (cons 1 2) 0 0) (cons 1 2))
(probar "quitar un punto que aparece dos veces"
        (sin-el-punto (cons 0 0) (list (cons 0 0) (cons 1 2) (cons 0 0) (cons 3 3)))
        (list (cons 1 2) (cons 3 3)))
(probar "quitar un punto que no está"
        (sin-el-punto (cons 9 9) (list (cons 1 2)))
        (list (cons 1 2)))
(probar "de la lista vacía" (sin-el-punto (cons 0 0) '()) '())
;;; escribir
; ? La firma de vocal?, como dato.
'(caracter -> booleano)
; Un predicado sobre un carácter.
; ? La firma de repetida.
'((cadena numero) -> cadena)
; Dos argumentos, en el orden en que los recibe: la cadena y la cantidad.
; ? La firma de cantidad-de-mayores.
'((numero (lista-de numero)) -> numero)
; Primero el número con el que se compara, después la lista; sale una cantidad.
; ? La firma de desplazado.
'(((par-de numero numero) numero numero) -> (par-de numero numero))
; Tres argumentos: el punto y los dos desplazamientos. Sale un punto nuevo.
; ? La firma de sin-el-punto.
'(((par-de numero numero) (lista-de (par-de numero numero))) -> (lista-de (par-de numero numero)))
; Un punto y una lista de puntos; sale otra lista de puntos, quizás más corta.
