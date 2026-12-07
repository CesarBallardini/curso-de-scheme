; fuentes: HtDP2e-ej-237, HtDP2e-ej-266, HtDP2e-ej-280, UA-P04-E5, CS3-sp01-mt1-P5a, CS3-sp01-mt1-P5b
;;; propuesto
; Escribir las tres definiciones de abajo en la forma larga,
; (define nombre (lambda (parámetros) cuerpo)), sin el define corto.
;
; (define (triple x)
;   (* 3 x))
;
; (define (promedio a b)
;   (/ (+ a b) 2))
;
; (define (factorial n)
;   (if (= n 0)
;       1
;       (* n (factorial (- n 1)))))

; firma: numero -> numero
(define triple
  ...)

; firma: numero numero -> numero
(define promedio
  ...)

; firma: natural -> natural
(define factorial
  ...)
;;; solucion
; firma: numero -> numero
(define triple
  (lambda (x)
    (* 3 x)))

; firma: numero numero -> numero
(define promedio
  (lambda (a b)
    (/ (+ a b) 2)))

; firma: natural -> natural
(define factorial
  (lambda (n)
    (if (= n 0)
        1
        (* n (factorial (- n 1))))))
;;; alternativa forma-corta
; Las definiciones de partida: dan los mismos procedimientos, y por eso
; pasan las mismas pruebas.
; firma: numero -> numero
(define (triple x)
  (* 3 x))

; firma: numero numero -> numero
(define (promedio a b)
  (/ (+ a b) 2))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
;;; pruebas
(probar "triple de un entero" (triple 4) 12)
(probar "triple de un racional" (triple -1/3) -1)
(probar "triple es un procedimiento" (procedure? triple) #t)
(probar "promedio de dos enteros" (promedio 3 8) 11/2)
(probar "promedio de opuestos" (promedio -2 2) 0)
(probar "promedio de iguales" (promedio 7 7) 7)
(probar "factorial de 0" (factorial 0) 1)
(probar "factorial de 5" (factorial 5) 120)
(probar "factorial se llama a sí mismo" (factorial 10) 3628800)
(probar-error "triple con dos argumentos" (triple 1 2))
;;; contexto
; firma: numero numero -> booleano
(define (cuadrado-mayor? x c)
  (> (* x x) c))

; firma: (lista-de numero) -> (lista-de numero)
(define (uno-y-sucesores l)
  (cons 1 (map (lambda (x) (+ x 1)) l)))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

; firma: (a b -> c) (d -> a) d b -> c
(define (combinados f g x y)
  (f (g x) y))

; firma: (a a -> b) (a -> booleano) a a -> b
(define (combinados-si f p x y)
  (if (and (p x) (p y))
      (f x y)
      'no-aplica))
;;; predecir
(cuadrado-mayor? 3 9)                          ; ⇒ #f
; 9 no es mayor que 9: el cuadrado tiene que pasar el umbral, no alcanzarlo.
(cuadrado-mayor? -4 10)                        ; ⇒ #t
; El cuadrado de -4 es 16.
(cuadrado-mayor? 1/2 1/5)                      ; ⇒ #t
; 1/4 es mayor que 1/5.
((lambda (x y) (+ x (* x y))) 2 5)             ; ⇒ 12
; x vale 2 e y vale 5: 2 + 10.
((lambda () (+ 6 4)))                          ; ⇒ 10
; Una lambda sin parámetros, aplicada a ningún argumento.
((lambda (x y) (* x (+ 2 x))) 5)               ; ⇒ error
; La lambda pide dos argumentos y recibe uno. Que el cuerpo no use y no cambia nada: la cantidad de argumentos se controla antes de evaluar el cuerpo.
((lambda (x y) (define z (* y y)) (+ x (* 3 z) (/ 1 x))) 2 3)
                                               ; ⇒ 59/2
; z es una definición interna, que vale 9. El cuerpo es 2 + 27 + 1/2.
((lambda (x y) (+ x ((lambda (z) (+ (* 3 z) (/ 1 z))) (* y y)))) 2 3)
                                               ; ⇒ 262/9
; La lambda de adentro recibe (* y y), que es 9, y da 27 + 1/9 = 244/9. Sumado a x, que vale 2, da 262/9. La definición interna de la fila anterior y esta lambda hacen lo mismo con z, salvo por el 1/x, que ahora es 1/z.
(let ((f (lambda (x) (+ x 5)))
      (g (lambda (x) (* x 2))))
  (if (odd? (f (g 1))) f g))                   ; ⇒ procedimiento
; El let elige uno de sus dos procedimientos y lo devuelve: el valor es una función.
((let ((f (lambda (x) (+ x 5)))
       (g (lambda (x) (* x 2))))
   (if (odd? (f (g 1))) f g))
 10)                                           ; ⇒ 15
; (g 1) es 2 y (f 2) es 7, que es impar: el let devuelve f, y (f 10) es 15.
(uno-y-sucesores '())                          ; ⇒ (1)
; map sobre la lista vacía da la vacía, y delante va el 1.
(uno-y-sucesores (uno-y-sucesores '()))        ; ⇒ (1 2)
; La de adentro da (1). Cada elemento se incrementa, (2), y delante va otro 1.
(uno-y-sucesores (uno-y-sucesores (uno-y-sucesores '())))
                                               ; ⇒ (1 2 3)
; Cada aplicación suma uno a lo que había y antepone un 1.
(define rodeado (lambda (a b) (string-append "**" a b "**")))
(define enmarcado rodeado)
(procedure? enmarcado)                         ; ⇒ #t
; enmarcado vale el mismo procedimiento que rodeado: un segundo nombre para el mismo valor.
(enmarcado "ho" "la")                          ; ⇒ "**hola**"
; El procedimiento es el de rodeado, con otro nombre.
(combinados + doble 10 15)                     ; ⇒ 35
; f vale + y g vale doble: (+ (doble 10) 15).
(combinados + 10 doble 15)                     ; ⇒ error
; g vale 10, y (10 doble) intenta aplicar un número.
(combinados doble + 10 15)                     ; ⇒ error
; (+ 10) da 10, pero después (doble 10 15) le pasa dos argumentos a doble, que recibe uno.
(combinados list car '(a b) 'c)                ; ⇒ (a c)
; (list (car '(a b)) 'c).
(combinados-si + number? 4 5)                  ; ⇒ 9
; Los dos son números: (+ 4 5).
(combinados-si doble number? 4 5)              ; ⇒ error
; La prueba pasa, pero doble recibe dos argumentos.
(combinados-si + number? "cuatro" 5)           ; ⇒ no-aplica
; "cuatro" no es un número: el if devuelve el símbolo no-aplica, que es un valor, no un error.
(combinados-si string-append string? "ma" "te") ; ⇒ "mate"
; Las dos son cadenas, y se juntan.
