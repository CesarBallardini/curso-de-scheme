; fuentes: CS2500-S23-HW4-3a, COMP210-S03-HW1-4
;;; propuesto
; Dos funciones escritas sin contrato. Completar el propósito de cada una
; y escribir sus ejemplos con probar; sus firmas, como dato, van en la
; tabla de abajo. Después, escribir la traza de
; (area-de-rectangulo (+ 2 3) 4) como una lista de expresiones citadas,
; en orden aplicativo, de la llamada a su valor.

; Un vector del plano es un par (x . y).
; propósito: ...
(define (suma-de-vectores u v)
  (cons (+ (car u) (car v))
        (+ (cdr u) (cdr v))))

; propósito: ...
(define (area-de-rectangulo base altura)
  (* base altura))

(define traza
  '((area-de-rectangulo (+ 2 3) 4)
    ...
    20))
;;; solucion
; Un vector del plano es un par (x . y).
; firma: (par-de numero numero) (par-de numero numero) -> (par-de numero numero)
; propósito: el vector suma de u y v, componente por componente.
(define (suma-de-vectores u v)
  (cons (+ (car u) (car v))
        (+ (cdr u) (cdr v))))
(probar "dos vectores" (suma-de-vectores (cons 1 2) (cons 3 -5)) (cons 4 -3))
(probar "con el vector nulo" (suma-de-vectores (cons 7 1) (cons 0 0)) (cons 7 1))

; firma: numero numero -> numero
; propósito: el área de un rectángulo de base y altura dadas.
(define (area-de-rectangulo base altura)
  (* base altura))
(probar "un rectángulo de 5 por 4" (area-de-rectangulo 5 4) 20)
(probar "un cuadrado de lado 1/2" (area-de-rectangulo 1/2 1/2) 1/4)

(define traza
  '((area-de-rectangulo (+ 2 3) 4)
    (area-de-rectangulo 5 4)
    (* 5 4)
    20))
;;; pruebas
(probar "(suma-de-vectores (cons 1 2) (cons 3 -5))"
        (suma-de-vectores (cons 1 2) (cons 3 -5))
        (cons 4 -3))
(probar "(area-de-rectangulo 5 4)" (area-de-rectangulo 5 4) 20)
(probar "la traza empieza en la llamada"
        (car traza)
        '(area-de-rectangulo (+ 2 3) 4))
(probar "la traza termina en 20"
        (list-ref traza (- (length traza) 1))
        20)
(probar "pasa por la llamada con el argumento ya evaluado"
        (if (member '(area-de-rectangulo 5 4) traza) #t #f)
        #t)
(probar "pasa por el cuerpo con 5 y 4 en lugar de base y altura"
        (if (member '(* 5 4) traza) #t #f)
        #t)
;;; escribir
; ? La firma de suma-de-vectores, como dato.
'(((par-de numero numero) (par-de numero numero)) -> (par-de numero numero))
; Dos vectores, cada uno un par de números, y sale otro vector.
; ? La firma de area-de-rectangulo.
'((numero numero) -> numero)
; Dos números, la base y la altura, y sale el área.
