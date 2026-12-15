; fuentes: L21-ej1, L21-ej2, L21-ej3, TFP-ej-correcursion, CBN-2-ejemplo, PLLC-10.1, MIC-ej-listas-y-evaluacion, CBN-1-nombre-valor
; La misma llamada en los dos órdenes del modelo de sustitución.
(define (cuadrado x)
  (* x x))

; primero recibe dos argumentos y usa solo el primero.
(define (primero a b)
  a)

(cuadrado (primero (+ 2 3) (* 4 6)))        ; ⇒ 25

; Orden aplicativo: los argumentos primero. Cada forma es un paso de la
; traza, y todas valen lo mismo.
(cuadrado (primero 5 (* 4 6)))              ; ⇒ 25
(cuadrado (primero 5 24))                   ; ⇒ 25
(cuadrado 5)                                ; ⇒ 25
(* 5 5)                                     ; ⇒ 25

; Orden normal: el cuerpo primero, con los argumentos sin calcular.
(* (primero (+ 2 3) (* 4 6)) (primero (+ 2 3) (* 4 6)))   ; ⇒ 25
(* (+ 2 3) (primero (+ 2 3) (* 4 6)))       ; ⇒ 25
(* 5 (primero (+ 2 3) (* 4 6)))             ; ⇒ 25
(* 5 (+ 2 3))                               ; ⇒ 25
(* 5 5)                                     ; ⇒ 25

; Contar las evaluaciones. Un argumento sin calcular se representa con un
; procedimiento sin argumentos: llamarlo es calcular el argumento. Cada
; llamada devuelve un par, el valor y un 1 que cuenta esa evaluación.
(define (suma-contada)
  (cons (+ 2 3) 1))
(define (producto-contado)
  (cons (* 4 6) 1))
(suma-contada)                              ; ⇒ (5 . 1)

; Por valor: cada argumento se calcula una vez, al entrar, y después se
; usa su valor. El resultado es el par (valor . evaluaciones).
(define (cuadrado-por-valor x)
  (let ((vx (x)))
    (cons (* (car vx) (car vx))
          (cdr vx))))
(define (primero-por-valor a b)
  (let ((va (a))
        (vb (b)))
    (cons (car va)
          (+ (cdr va) (cdr vb)))))

; Por nombre: cada argumento se calcula cada vez que se usa, y nunca si
; no se usa.
(define (cuadrado-por-nombre x)
  (let ((una (x))
        (otra (x)))
    (cons (* (car una) (car otra))
          (+ (cdr una) (cdr otra)))))
(define (primero-por-nombre a b)
  (a))

(cuadrado-por-valor suma-contada)           ; ⇒ (25 . 1)
(cuadrado-por-nombre suma-contada)          ; ⇒ (25 . 2)
(primero-por-valor suma-contada producto-contado)    ; ⇒ (5 . 2)
(primero-por-nombre suma-contada producto-contado)   ; ⇒ (5 . 1)
