; fuentes: ML-5.9, PY-sp22-lab12.rational, TEC-EX-16, 61A-F3.P2, SICP-ej-racionales
;;; propuesto
; Un número racional es (racional n d): el numerador n, entero, y el
; denominador d, natural y distinto de 0, sin factores comunes. Los
; selectores numerador y denominador ya están escritos.
; A. Escribir:
; - crea-racional: el racional n/d, reducido por el máximo común divisor
;   (gcd) y con el signo en el numerador; d no es 0;
; - suma-racional, resta-racional, producto-racional y cociente-racional
;   (el divisor no es 0);
; - opuesto-racional: el racional cambiado de signo;
; - racionales-iguales?: si dos racionales valen lo mismo.
; Fuera de crea-racional, numerador y denominador, nada de car ni cdr
; sobre un racional.
; B. producto-de-todos, el producto de una lista de racionales, ya
;    funciona, pero mira adentro de cada racional con cadar y caddar.
;    Escribirla de nuevo, solo con la interfaz.
; Verificar prueba A y B con esta representación y con otra.
; (crea-racional 3 -6) ; ⇒ (racional -1 2)
; (suma-racional (crea-racional 1 2) (crea-racional 1 3)) ; ⇒ (racional 5 6)

; firma: racional -> entero
(define (numerador r)
  (cadr r))

; firma: racional -> natural
(define (denominador r)
  (caddr r))

; A.
; firma: entero entero -> racional
(define (crea-racional n d)
  ...)

; firma: racional racional -> racional
(define (suma-racional r s)
  ...)

; firma: racional racional -> racional
(define (resta-racional r s)
  ...)

; firma: racional racional -> racional
(define (producto-racional r s)
  ...)

; firma: racional racional -> racional
(define (cociente-racional r s)
  ...)

; firma: racional -> racional
(define (opuesto-racional r)
  ...)

; firma: racional racional -> booleano
(define (racionales-iguales? r s)
  ...)

; B. Escribirla de nuevo, solo con la interfaz.
; firma: (lista-de racional) -> racional
(define (producto-de-todos l)
  (if (null? l)
      (crea-racional 1 1)
      (let ((resto (producto-de-todos (cdr l))))
        (crea-racional (* (cadar l) (cadr resto))
                       (* (caddar l) (caddr resto))))))
;;; solucion
; firma: racional -> entero
(define (numerador r)
  (cadr r))

; firma: racional -> natural
(define (denominador r)
  (caddr r))

; A. gcd es positivo: dividir por él reduce sin cambiar signos. Si el
; denominador es negativo, se cambian los dos de signo.
; firma: entero entero -> racional
(define (crea-racional n d)
  (let ((g (gcd n d)))
    (if (< d 0)
        (list 'racional (- (quotient n g)) (- (quotient d g)))
        (list 'racional (quotient n g) (quotient d g)))))

; a/b + c/d = (a·d + c·b) / (b·d), y crea-racional reduce.
; firma: racional racional -> racional
(define (suma-racional r s)
  (crea-racional (+ (* (numerador r) (denominador s))
                    (* (numerador s) (denominador r)))
                 (* (denominador r) (denominador s))))

; firma: racional racional -> racional
(define (resta-racional r s)
  (crea-racional (- (* (numerador r) (denominador s))
                    (* (numerador s) (denominador r)))
                 (* (denominador r) (denominador s))))

; firma: racional racional -> racional
(define (producto-racional r s)
  (crea-racional (* (numerador r) (numerador s))
                 (* (denominador r) (denominador s))))

; Dividir es multiplicar por el inverso. Si s es negativo, el
; denominador nuevo es negativo, y crea-racional pasa el signo arriba.
; firma: racional racional -> racional
(define (cociente-racional r s)
  (crea-racional (* (numerador r) (denominador s))
                 (* (denominador r) (numerador s))))

; firma: racional -> racional
(define (opuesto-racional r)
  (crea-racional (- (numerador r)) (denominador r)))

; a/b = c/d si a·d = c·b. Vale aunque no estén reducidos.
; firma: racional racional -> booleano
(define (racionales-iguales? r s)
  (= (* (numerador r) (denominador s))
     (* (numerador s) (denominador r))))

; B. El producto del primero por el producto del resto, con la operación
; que ya existe. El neutro es 1/1.
; firma: (lista-de racional) -> racional
(define (producto-de-todos l)
  (if (null? l)
      (crea-racional 1 1)
      (producto-racional (car l) (producto-de-todos (cdr l)))))
;;; alternativa con-opuesto-e-inverso
; firma: racional -> entero
(define (numerador r)
  (cadr r))

; firma: racional -> natural
(define (denominador r)
  (caddr r))

; El signo, como un factor: 1 o -1.
; firma: entero entero -> racional
(define (crea-racional n d)
  (let ((g (gcd n d))
        (signo (if (< d 0) -1 1)))
    (list 'racional (* signo (quotient n g)) (* signo (quotient d g)))))

; firma: racional racional -> racional
(define (suma-racional r s)
  (crea-racional (+ (* (numerador r) (denominador s))
                    (* (numerador s) (denominador r)))
                 (* (denominador r) (denominador s))))

; firma: racional racional -> racional
(define (producto-racional r s)
  (crea-racional (* (numerador r) (numerador s))
                 (* (denominador r) (denominador s))))

; firma: racional -> racional
(define (opuesto-racional r)
  (crea-racional (- (numerador r)) (denominador r)))

; inverso-racional: d/n; r no es 0.
; firma: racional -> racional
(define (inverso-racional r)
  (crea-racional (denominador r) (numerador r)))

; Restar es sumar el opuesto, y dividir es multiplicar por el inverso.
; firma: racional racional -> racional
(define (resta-racional r s)
  (suma-racional r (opuesto-racional s)))

; firma: racional racional -> racional
(define (cociente-racional r s)
  (producto-racional r (inverso-racional s)))

; Reducidos y con el signo arriba, dos racionales iguales tienen el
; mismo numerador y el mismo denominador.
; firma: racional racional -> booleano
(define (racionales-iguales? r s)
  (and (= (numerador r) (numerador s))
       (= (denominador r) (denominador s))))

; B. Con un acumulador.
; firma: (lista-de racional) -> racional
(define (producto-de-todos l)
  (let multiplicar ((resto l) (producto (crea-racional 1 1)))
    (if (null? resto)
        producto
        (multiplicar (cdr resto) (producto-racional producto (car resto))))))
;;; pruebas
; partes: el numerador y el denominador, sin depender de la representación.
(define (partes r)
  (list (numerador r) (denominador r)))

(probar "A: reduce" (crea-racional 2 4) '(racional 1 2))
(probar "A: el signo pasa arriba" (crea-racional 3 -6) '(racional -1 2))
(probar "A: dos signos se cancelan" (crea-racional -3 -6) '(racional 1 2))
(probar "A: el cero" (crea-racional 0 5) '(racional 0 1))
(probar "A: un entero" (crea-racional 14 2) '(racional 7 1))

(define (bateria)
  (list (partes (crea-racional 6 -8))
        (partes (suma-racional (crea-racional 1 2) (crea-racional 1 3)))
        (partes (suma-racional (crea-racional 1 2) (crea-racional 1 2)))
        (partes (suma-racional (crea-racional 1 4) (crea-racional -1 4)))
        (partes (resta-racional (crea-racional 1 2) (crea-racional 1 3)))
        (partes (resta-racional (crea-racional 1 3) (crea-racional 1 2)))
        (partes (producto-racional (crea-racional 2 3) (crea-racional 3 4)))
        (partes (producto-racional (crea-racional -1 2) (crea-racional 2 5)))
        (partes (cociente-racional (crea-racional 1 2) (crea-racional 1 4)))
        (partes (cociente-racional (crea-racional 1 2) (crea-racional -3 4)))
        (partes (opuesto-racional (crea-racional 3 4)))
        (partes (opuesto-racional (crea-racional -1 2)))
        (partes (opuesto-racional (crea-racional 0 3)))
        (racionales-iguales? (crea-racional 1 2) (crea-racional 2 4))
        (racionales-iguales? (crea-racional 1 2) (crea-racional 1 3))
        (racionales-iguales? (crea-racional -1 2) (crea-racional 1 -2))
        (partes (producto-de-todos '()))
        (partes (producto-de-todos (list (crea-racional 1 2) (crea-racional 2 3) (crea-racional 3 4))))
        (partes (producto-de-todos (list (crea-racional -5 7))))))

(define esperados
  '((-3 4) (5 6) (1 1) (0 1) (1 6) (-1 6) (1 2) (-1 5) (2 1) (-2 3)
    (-3 4) (1 2) (0 1) #t #f #t (1 1) (1 4) (-5 7)))

(probar "A: suma" (partes (suma-racional (crea-racional 1 2) (crea-racional 1 3))) '(5 6))
(probar "A: suma que da un entero" (partes (suma-racional (crea-racional 1 2) (crea-racional 1 2))) '(1 1))
(probar "A: suma que da cero" (partes (suma-racional (crea-racional 1 4) (crea-racional -1 4))) '(0 1))
(probar "A: resta" (partes (resta-racional (crea-racional 1 2) (crea-racional 1 3))) '(1 6))
(probar "A: resta negativa" (partes (resta-racional (crea-racional 1 3) (crea-racional 1 2))) '(-1 6))
(probar "A: resta de iguales" (partes (resta-racional (crea-racional 2 7) (crea-racional 4 14))) '(0 1))
(probar "A: producto" (partes (producto-racional (crea-racional 2 3) (crea-racional 3 4))) '(1 2))
(probar "A: producto con signo" (partes (producto-racional (crea-racional -1 2) (crea-racional 2 5))) '(-1 5))
(probar "A: producto por cero" (partes (producto-racional (crea-racional 0 1) (crea-racional 9 4))) '(0 1))
(probar "A: cociente" (partes (cociente-racional (crea-racional 1 2) (crea-racional 1 4))) '(2 1))
(probar "A: cociente por un negativo" (partes (cociente-racional (crea-racional 1 2) (crea-racional -3 4))) '(-2 3))
(probar "A: cociente de negativos" (partes (cociente-racional (crea-racional -2 3) (crea-racional -4 9))) '(3 2))
(probar "A: opuesto" (partes (opuesto-racional (crea-racional 3 4))) '(-3 4))
(probar "A: opuesto de un negativo" (partes (opuesto-racional (crea-racional -1 2))) '(1 2))
(probar "A: opuesto de cero" (partes (opuesto-racional (crea-racional 0 3))) '(0 1))
(probar "A: iguales" (racionales-iguales? (crea-racional 1 2) (crea-racional 2 4)) #t)
(probar "A: distintos" (racionales-iguales? (crea-racional 1 2) (crea-racional 1 3)) #f)
(probar "A: iguales con signos" (racionales-iguales? (crea-racional -1 2) (crea-racional 1 -2)) #t)
(probar "B: la lista vacía" (partes (producto-de-todos '())) '(1 1))
(probar "B: tres racionales"
        (partes (producto-de-todos (list (crea-racional 1 2) (crea-racional 2 3) (crea-racional 3 4))))
        '(1 4))
(probar "B: uno solo" (partes (producto-de-todos (list (crea-racional -5 7)))) '(-5 7))

; Otra representación: un par con punto (n . d), sin etiqueta. Las
; funciones de A y B, escritas con la interfaz, siguen andando.
(define (crea-racional n d)
  (let ((g (gcd n d)))
    (if (< d 0)
        (cons (- (quotient n g)) (- (quotient d g)))
        (cons (quotient n g) (quotient d g)))))
(define (numerador r) (car r))
(define (denominador r) (cdr r))

(probar "con pares: la representación cambió" (crea-racional 2 4) '(1 . 2))
(probar "con pares: la batería entera" (bateria) esperados)
(probar "con pares: suma" (suma-racional (crea-racional 1 2) (crea-racional 1 3)) '(5 . 6))
(probar "con pares: cociente por un negativo" (cociente-racional (crea-racional 1 2) (crea-racional -3 4)) '(-2 . 3))
(probar "con pares: B, tres racionales"
        (producto-de-todos (list (crea-racional 1 2) (crea-racional 2 3) (crea-racional 3 4)))
        '(1 . 4))
