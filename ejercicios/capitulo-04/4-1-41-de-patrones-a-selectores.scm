; fuentes: ML-5-ej4, ML-5.24, ML-5.25, ML-5.28
;;; propuesto
; Pasar a Scheme las definiciones por ecuaciones del enunciado: cada
; ecuación es una cláusula, cada patrón se reemplaza por un predicado
; que pregunta la variante y por selectores que nombran sus campos.
; Parte A. Una persona es (persona nombre situacion). La situación es
; una de dos variantes: (activo tarifa horas) o (retirado haber), con el
; haber mensual. Los registros ya están escritos. Escribir:
; - tarifa-de: el par (nombre . tarifa), con tarifa 0 si está retirada;
; - ingreso: tarifa por horas si está activa, o su haber si no.
; Parte B. Los racionales del ejercicio 4-1-21: crea-racional (reduce y
; deja el signo en el numerador), numerador y denominador ya están
; escritos. Escribir suma-racional, producto-racional, opuesto-racional,
; resta-racional y racionales-iguales?.
; (tarifa-de (crea-persona "Ada" (crea-retirado 410000))) ; ⇒ ("Ada" . 0)
; (suma-racional (crea-racional 1 2) (crea-racional 1 3)) ; ⇒ (racional 5 6)

; firma: cadena situacion -> persona
(define (crea-persona nombre situacion)
  (list 'persona nombre situacion))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> situacion
(define (persona-situacion p)
  (caddr p))

; firma: natural natural -> situacion
(define (crea-activo tarifa horas)
  (list 'activo tarifa horas))

; firma: situacion -> booleano
(define (activo? s)
  (eq? (car s) 'activo))

; firma: situacion -> natural
(define (activo-tarifa s)
  (cadr s))

; firma: situacion -> natural
(define (activo-horas s)
  (caddr s))

; firma: natural -> situacion
(define (crea-retirado haber)
  (list 'retirado haber))

; firma: situacion -> booleano
(define (retirado? s)
  (eq? (car s) 'retirado))

; firma: situacion -> natural
(define (retirado-haber s)
  (cadr s))

; firma: persona -> (par-de cadena natural)
(define (tarifa-de p)
  ...)

; firma: persona -> natural
(define (ingreso p)
  ...)

; firma: entero entero -> racional
(define (crea-racional n d)
  (let ((g (gcd n d)))
    (if (< d 0)
        (list 'racional (- (quotient n g)) (- (quotient d g)))
        (list 'racional (quotient n g) (quotient d g)))))

; firma: racional -> entero
(define (numerador r)
  (cadr r))

; firma: racional -> entero
(define (denominador r)
  (caddr r))

; firma: racional racional -> racional
(define (suma-racional r s)
  ...)

; firma: racional racional -> racional
(define (producto-racional r s)
  ...)

; firma: racional -> racional
(define (opuesto-racional r)
  ...)

; firma: racional racional -> racional
(define (resta-racional r s)
  ...)

; firma: racional racional -> booleano
(define (racionales-iguales? r s)
  ...)
;;; solucion
; firma: cadena situacion -> persona
(define (crea-persona nombre situacion)
  (list 'persona nombre situacion))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> situacion
(define (persona-situacion p)
  (caddr p))

; firma: natural natural -> situacion
(define (crea-activo tarifa horas)
  (list 'activo tarifa horas))

; firma: situacion -> booleano
(define (activo? s)
  (eq? (car s) 'activo))

; firma: situacion -> natural
(define (activo-tarifa s)
  (cadr s))

; firma: situacion -> natural
(define (activo-horas s)
  (caddr s))

; firma: natural -> situacion
(define (crea-retirado haber)
  (list 'retirado haber))

; firma: situacion -> booleano
(define (retirado? s)
  (eq? (car s) 'retirado))

; firma: situacion -> natural
(define (retirado-haber s)
  (cadr s))

; Una cláusula por ecuación. El patrón (Activo t _) dentro de
; (Persona n ...) es: preguntar activo? de la situación, y nombrar n y t
; con sus selectores.
; firma: persona -> (par-de cadena natural)
(define (tarifa-de p)
  (cond ((activo? (persona-situacion p))
         (cons (persona-nombre p) (activo-tarifa (persona-situacion p))))
        ((retirado? (persona-situacion p))
         (cons (persona-nombre p) 0))))

; firma: persona -> natural
(define (ingreso p)
  (cond ((activo? (persona-situacion p))
         (* (activo-tarifa (persona-situacion p)) (activo-horas (persona-situacion p))))
        ((retirado? (persona-situacion p))
         (retirado-haber (persona-situacion p)))))

; firma: entero entero -> racional
(define (crea-racional n d)
  (let ((g (gcd n d)))
    (if (< d 0)
        (list 'racional (- (quotient n g)) (- (quotient d g)))
        (list 'racional (quotient n g) (quotient d g)))))

; firma: racional -> entero
(define (numerador r)
  (cadr r))

; firma: racional -> entero
(define (denominador r)
  (caddr r))

; El patrón (Racional a b) (Racional c d): cuatro selectores. El
; resultado pasa por crea-racional, que lo reduce.
; firma: racional racional -> racional
(define (suma-racional r s)
  (crea-racional (+ (* (numerador r) (denominador s)) (* (numerador s) (denominador r)))
                 (* (denominador r) (denominador s))))

; firma: racional racional -> racional
(define (producto-racional r s)
  (crea-racional (* (numerador r) (numerador s))
                 (* (denominador r) (denominador s))))

; firma: racional -> racional
(define (opuesto-racional r)
  (crea-racional (- (numerador r)) (denominador r)))

; Sin patrones en la ecuación: se escribe igual que en Haskell.
; firma: racional racional -> racional
(define (resta-racional r s)
  (suma-racional r (opuesto-racional s)))

; Reducidos y con el signo arriba, dos racionales iguales tienen los
; mismos campos.
; firma: racional racional -> booleano
(define (racionales-iguales? r s)
  (and (= (numerador r) (numerador s))
       (= (denominador r) (denominador s))))
;;; alternativa con-let
; firma: cadena situacion -> persona
(define (crea-persona nombre situacion)
  (list 'persona nombre situacion))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> situacion
(define (persona-situacion p)
  (caddr p))

; firma: natural natural -> situacion
(define (crea-activo tarifa horas)
  (list 'activo tarifa horas))

; firma: situacion -> booleano
(define (activo? s)
  (eq? (car s) 'activo))

; firma: situacion -> natural
(define (activo-tarifa s)
  (cadr s))

; firma: situacion -> natural
(define (activo-horas s)
  (caddr s))

; firma: natural -> situacion
(define (crea-retirado haber)
  (list 'retirado haber))

; firma: situacion -> booleano
(define (retirado? s)
  (eq? (car s) 'retirado))

; firma: situacion -> natural
(define (retirado-haber s)
  (cadr s))

; Como el patrón, let nombra los campos antes de usarlos: n y s para la
; persona, y en cada cláusula los de la variante.
; firma: persona -> (par-de cadena natural)
(define (tarifa-de p)
  (let ((n (persona-nombre p))
        (s (persona-situacion p)))
    (if (activo? s)
        (cons n (activo-tarifa s))
        (cons n 0))))

; firma: persona -> natural
(define (ingreso p)
  (let ((s (persona-situacion p)))
    (if (activo? s)
        (let ((t (activo-tarifa s))
              (h (activo-horas s)))
          (* t h))
        (retirado-haber s))))

; firma: entero entero -> racional
(define (crea-racional n d)
  (let ((g (gcd n d)))
    (if (< d 0)
        (list 'racional (- (quotient n g)) (- (quotient d g)))
        (list 'racional (quotient n g) (quotient d g)))))

; firma: racional -> entero
(define (numerador r)
  (cadr r))

; firma: racional -> entero
(define (denominador r)
  (caddr r))

; Los nombres del patrón, a b c d, con let.
; firma: racional racional -> racional
(define (suma-racional r s)
  (let ((a (numerador r)) (b (denominador r))
        (c (numerador s)) (d (denominador s)))
    (crea-racional (+ (* a d) (* c b)) (* b d))))

; firma: racional racional -> racional
(define (producto-racional r s)
  (let ((a (numerador r)) (b (denominador r))
        (c (numerador s)) (d (denominador s)))
    (crea-racional (* a c) (* b d))))

; firma: racional -> racional
(define (opuesto-racional r)
  (let ((a (numerador r)) (b (denominador r)))
    (crea-racional (- a) b)))

; firma: racional racional -> racional
(define (resta-racional r s)
  (suma-racional r (opuesto-racional s)))

; firma: racional racional -> booleano
(define (racionales-iguales? r s)
  (let ((a (numerador r)) (b (denominador r))
        (c (numerador s)) (d (denominador s)))
    (and (= a c) (= b d))))
;;; pruebas
(define ada (crea-persona "Ada" (crea-retirado 410000)))
(define beto (crea-persona "Beto" (crea-activo 3000 120)))
(define un-medio (crea-racional 1 2))
(define un-tercio (crea-racional 1 3))

(probar "la tarifa de una persona activa" (tarifa-de beto) '("Beto" . 3000))
(probar "la tarifa de una persona retirada" (tarifa-de ada) '("Ada" . 0))
(probar "la tarifa de otra persona activa"
        (tarifa-de (crea-persona "Ceci" (crea-activo 4200 10)))
        (cons "Ceci" 4200))
(probar "el ingreso de una persona activa" (ingreso beto) 360000)
(probar "el ingreso de una persona retirada" (ingreso ada) 410000)
(probar "un ingreso sin horas" (ingreso (crea-persona "Dina" (crea-activo 5000 0))) 0)

(probar "suma" (suma-racional un-medio un-tercio) '(racional 5 6))
(probar "suma que se reduce" (suma-racional (crea-racional 1 6) un-tercio) (crea-racional 1 2))
(probar "suma que da un entero" (suma-racional un-medio un-medio) (crea-racional 1 1))
(probar "suma con negativos" (suma-racional (crea-racional -3 4) un-medio) (crea-racional -1 4))
(probar "producto" (producto-racional (crea-racional 2 3) (crea-racional 9 4)) (crea-racional 3 2))
(probar "producto por cero" (producto-racional (crea-racional 0 5) un-tercio) (crea-racional 0 1))
(probar "producto de dos negativos" (producto-racional (crea-racional -1 2) (crea-racional -2 3)) (crea-racional 1 3))
(probar "opuesto" (opuesto-racional un-tercio) '(racional -1 3))
(probar "opuesto de un negativo" (opuesto-racional (crea-racional 5 -7)) (crea-racional 5 7))
(probar "el opuesto del opuesto" (opuesto-racional (opuesto-racional (crea-racional 4 9))) (crea-racional 4 9))
(probar "resta" (resta-racional un-medio un-tercio) (crea-racional 1 6))
(probar "resta que da negativo" (resta-racional un-tercio un-medio) (crea-racional -1 6))
(probar "un racional menos sí mismo" (resta-racional (crea-racional 7 3) (crea-racional 7 3)) (crea-racional 0 1))
(probar "iguales escritos distinto" (racionales-iguales? (crea-racional 2 4) un-medio) #t)
(probar "iguales con el signo abajo" (racionales-iguales? (crea-racional 1 -3) (crea-racional -1 3)) #t)
(probar "distintos" (racionales-iguales? un-medio un-tercio) #f)
(probar "mismo numerador, distinto denominador" (racionales-iguales? (crea-racional 1 2) (crea-racional 1 4)) #f)
