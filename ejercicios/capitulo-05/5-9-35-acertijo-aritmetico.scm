; fuentes: L99-P93
;;; propuesto
; Un acertijo: dados unos números en un orden, poner operadores (+ - * /),
; paréntesis y un signo igual entre ellos, sin cambiar el orden, para que
; la ecuación sea cierta. Con (2 3 5 7 11), por ejemplo, 2 - 3 + 5 + 7 = 11.
; Las expresiones son las de la sección 4.6, en prefija, y una ecuación
; es la lista (= e1 e2): (= (+ (+ (- 2 3) 5) 7) 11).
;
; A. cortes: todas las maneras de partir la lista l en dos partes no
;    vacías, como pares (izquierda . derecha), en orden.
;    (cortes '(2 3 5)) ; ⇒ (((2) 3 5) ((2 3) 5))
;    (el primer par es ((2) . (3 5)), que Scheme escribe ((2) 3 5)).
; B. expresiones: todas las expresiones con los números de l como hojas,
;    en su orden, con cualquier operador en cada nodo y cualquier manera
;    de poner los paréntesis: para cada corte, cada expresión de la
;    izquierda, cada expresión de la derecha y cada operador. De un solo
;    número, la lista con ese número. Su orden no importa.
;    (length (expresiones '(1 2 3))) ; ⇒ 32
; C. ecuaciones: todas las ecuaciones ciertas (= e1 e2), con e1 hecha
;    con los números de la izquierda de un corte y e2 con los de la
;    derecha. Las que dividen por cero se descartan (valor-o-falso da
;    #f). Su orden no importa.

; La barrera de las expresiones y valor-de-operacion, del ejemplo
; 4-6-valor: una expresión es un número o una lista (operador e1 e2).
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: simbolo numero numero -> numero
(define (valor-de-operacion op x y)
  (case op
    ((+) (+ x y))
    ((-) (- x y))
    ((*) (* x y))
    ((/) (/ x y))))

; valor-o-falso: el valor de 4-6-valor, pero #f si en algún lugar se
; divide por cero, en lugar de un error.
; firma: expresion -> (o-falso numero)
(define (valor-o-falso e)
  (if (constante? e)
      e
      (let ((x (valor-o-falso (primer-operando e)))
            (y (valor-o-falso (segundo-operando e))))
        (cond ((or (not x) (not y)) #f)
              ((and (eq? (operador e) '/) (= y 0)) #f)
              (else (valor-de-operacion (operador e) x y))))))

; Los cuatro operadores que se pueden poner.
(define operadores '(+ - * /))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; A.
; firma: (lista-de numero) -> (lista-de (par-de (lista-de numero) (lista-de numero)))
(define (cortes l)
  ...)

; B.
; firma: (lista-no-vacia-de numero) -> (lista-de expresion)
(define (expresiones l)
  ...)

; C.
; firma: (lista-de numero) -> (lista-de (lista simbolo expresion expresion))
(define (ecuaciones l)
  ...)
;;; solucion
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: simbolo numero numero -> numero
(define (valor-de-operacion op x y)
  (case op
    ((+) (+ x y))
    ((-) (- x y))
    ((*) (* x y))
    ((/) (/ x y))))

; firma: expresion -> (o-falso numero)
(define (valor-o-falso e)
  (if (constante? e)
      e
      (let ((x (valor-o-falso (primer-operando e)))
            (y (valor-o-falso (segundo-operando e))))
        (cond ((or (not x) (not y)) #f)
              ((and (eq? (operador e) '/) (= y 0)) #f)
              (else (valor-de-operacion (operador e) x y))))))

(define operadores '(+ - * /))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; El primer corte deja un solo número a la izquierda. Los demás son los
; cortes del resto, con el primero agregado a su izquierda.
; firma: (lista-de numero) -> (lista-de (par-de (lista-de numero) (lista-de numero)))
(define (cortes l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (cons (list (car l)) (cdr l))
            (map (lambda (c) (cons (cons (car l) (car c)) (cdr c)))
                 (cortes (cdr l))))))

; Cuatro generadores anidados: el corte, la expresión de la izquierda,
; la de la derecha y el operador. El de adentro da una expresión por
; operador; los de afuera pegan las listas.
; firma: (lista-no-vacia-de numero) -> (lista-de expresion)
(define (expresiones l)
  (if (null? (cdr l))
      (list (car l))
      (mapeo-aplanado
       (lambda (c)
         (mapeo-aplanado
          (lambda (e1)
            (mapeo-aplanado
             (lambda (e2)
               (map (lambda (op) (crea-operacion op e1 e2)) operadores))
             (expresiones (cdr c))))
          (expresiones (car c))))
       (cortes l))))

; Generar todas las ecuaciones y probar cada una. and da #f si un lado
; divide por cero, antes de comparar.
; firma: (lista-de numero) -> (lista-de (lista simbolo expresion expresion))
(define (ecuaciones l)
  (filtrar (lambda (ec)
             (let ((x (valor-o-falso (cadr ec)))
                   (y (valor-o-falso (caddr ec))))
               (and x y (= x y))))
           (mapeo-aplanado
            (lambda (c)
              (mapeo-aplanado
               (lambda (e1)
                 (map (lambda (e2) (list '= e1 e2)) (expresiones (cdr c))))
               (expresiones (car c))))
            (cortes l))))
;;; alternativa con-valores
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: simbolo numero numero -> numero
(define (valor-de-operacion op x y)
  (case op
    ((+) (+ x y))
    ((-) (- x y))
    ((*) (* x y))
    ((/) (/ x y))))

; firma: expresion -> (o-falso numero)
(define (valor-o-falso e)
  (if (constante? e)
      e
      (let ((x (valor-o-falso (primer-operando e)))
            (y (valor-o-falso (segundo-operando e))))
        (cond ((or (not x) (not y)) #f)
              ((and (eq? (operador e) '/) (= y 0)) #f)
              (else (valor-de-operacion (operador e) x y))))))

(define operadores '(+ - * /))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; El primer corte deja un solo número a la izquierda. Los demás son los
; cortes del resto, con el primero agregado a su izquierda.
; firma: (lista-de numero) -> (lista-de (par-de (lista-de numero) (lista-de numero)))
(define (cortes l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (cons (list (car l)) (cdr l))
            (map (lambda (c) (cons (cons (car l) (car c)) (cdr c)))
                 (cortes (cdr l))))))

; Cuatro generadores anidados: el corte, la expresión de la izquierda,
; la de la derecha y el operador. El de adentro da una expresión por
; operador; los de afuera pegan las listas.
; firma: (lista-no-vacia-de numero) -> (lista-de expresion)
(define (expresiones l)
  (if (null? (cdr l))
      (list (car l))
      (mapeo-aplanado
       (lambda (c)
         (mapeo-aplanado
          (lambda (e1)
            (mapeo-aplanado
             (lambda (e2)
               (map (lambda (op) (crea-operacion op e1 e2)) operadores))
             (expresiones (cdr c))))
          (expresiones (car c))))
       (cortes l))))

; con-valores: cada expresión viaja con su valor, como el par
; (expresion . valor). El valor de una operación sale de los de sus
; operandos, sin volver a recorrerlos, y una división por cero no se
; construye: la poda ocurre al generar.
; firma: (lista-no-vacia-de numero) -> (lista-de (par-de expresion numero))
(define (expresiones-con-valor l)
  (if (null? (cdr l))
      (list (cons (car l) (car l)))
      (mapeo-aplanado
       (lambda (c)
         (mapeo-aplanado
          (lambda (p1)
            (mapeo-aplanado
             (lambda (p2)
               (map (lambda (op)
                      (cons (crea-operacion op (car p1) (car p2))
                            (valor-de-operacion op (cdr p1) (cdr p2))))
                    (if (= (cdr p2) 0) '(+ - *) operadores)))
             (expresiones-con-valor (cdr c))))
          (expresiones-con-valor (car c))))
       (cortes l))))

; firma: (lista-de numero) -> (lista-de (lista simbolo expresion expresion))
(define (ecuaciones l)
  (mapeo-aplanado
   (lambda (c)
     (mapeo-aplanado
      (lambda (p1)
        (map (lambda (p2) (list '= (car p1) (car p2)))
             (filtrar (lambda (p2) (= (cdr p1) (cdr p2)))
                      (expresiones-con-valor (cdr c)))))
      (expresiones-con-valor (car c))))
   (cortes l)))
;;; pruebas
(probar "A. los cortes de cuatro números"
        (cortes '(2 3 5 7)) '(((2) 3 5 7) ((2 3) 5 7) ((2 3 5) 7)))
(probar "A. dos números se cortan de una manera" (cortes '(4 9)) '(((4) 9)))
(probar "A. un número solo no se corta" (cortes '(4)) '())
(probar "B. un número solo es una expresión" (expresiones '(4)) '(4))
(probar "B. dos números: una por operador"
        (let ((es (expresiones '(1 2))))
          (list (length es)
                (apply + (map (lambda (e) (if (member e es) 1 0))
                              '((+ 1 2) (- 1 2) (* 1 2) (/ 1 2))))))
        '(4 4))
(probar "B. tres números: 32, con los dos paréntesis"
        (let ((es (expresiones '(1 2 3))))
          (list (length es)
                (if (member '(- 1 (* 2 3)) es) #t #f)
                (if (member '(/ (+ 1 2) 3) es) #t #f)))
        '(32 #t #t))
(probar "B. cuatro números: 320, con las hojas en orden"
        (let ((es (expresiones '(1 2 3 4))))
          (list (length es)
                (apply + (map (lambda (e)
                                (if (equal? (let hojas ((e e))
                                              (if (number? e)
                                                  (list e)
                                                  (append (hojas (cadr e)) (hojas (caddr e)))))
                                            '(1 2 3 4))
                                    1
                                    0))
                              es))))
        '(320 320))
(probar "C. con 1 2 3, una sola"
        (ecuaciones '(1 2 3)) '((= (+ 1 2) 3)))
(probar "C. con 1 2, ninguna" (ecuaciones '(1 2)) '())
(probar "C. con 2 3 5 7 11, las doce de L-99"
        (let ((ecs (ecuaciones '(2 3 5 7 11))))
          (list (length ecs)
                (if (member '(= (+ (+ (- 2 3) 5) 7) 11) ecs) #t #f)
                (if (member '(= 2 (/ (+ (* 3 5) 7) 11)) ecs) #t #f)
                (if (member '(= (* 2 (- 3 5)) (- 7 11)) ecs) #t #f)))
        '(12 #t #t #t))
(probar "C. con un cero: sin dividir por cero"
        (let ((ecs (ecuaciones '(3 3 0))))
          (list (length ecs)
                (apply + (map (lambda (e) (if (member e ecs) 1 0))
                              '((= 3 (+ 3 0)) (= 3 (- 3 0)) (= (- 3 3) 0))))))
        '(3 3))
(probar "C. con 1 2 3 4, tres"
        (let ((ecs (ecuaciones '(1 2 3 4))))
          (list (length ecs)
                (apply + (map (lambda (e) (if (member e ecs) 1 0))
                              '((= 1 (+ 2 (- 3 4))) (= 1 (- (+ 2 3) 4))
                                (= (- 1 2) (- 3 4)))))))
        '(3 3))
