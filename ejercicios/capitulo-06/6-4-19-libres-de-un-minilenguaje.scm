; fuentes: CHI-C1-2
;;; propuesto
; Una expresión del minilenguaje es un número, una variable (un
; símbolo), (+ e1 e2), (if e1 e2 e3) o (let ((x1 e1) ... (xk ek)) e),
; con las ligaduras de let como en Scheme: las xi valen en el cuerpo e,
; no en las expresiones ei. + e if no son variables.
; libres-de-expresion: el conjunto de las variables libres, en el orden
; de su primera aparición libre, de izquierda a derecha.
; A. Primero, con let de una sola variable.
; B. Después, con let de varias, usando map.
; (libres-de-expresion '(+ y (+ x y)))                ; ⇒ (y x)
; (libres-de-expresion '(let ((x y)) (+ x z)))        ; ⇒ (y z)
; (libres-de-expresion '(let ((x 1) (y x)) (+ x y)))  ; ⇒ (x)

; pertenece?, del ejemplo 3-2-pertenece.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; diferencia, del ejercicio 3-8-05: los elementos de a que no están en
; b, en el orden de a.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: s-expresion -> (conjunto-de simbolo)
(define (libres-de-expresion e)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; La unión que deja los de a primero, en su orden, y agrega al final
; los de b que faltan, en el orden de b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-al-final a b)
  (append a (diferencia b a)))

; La unión de una lista de conjuntos, en el orden de la lista.
; firma: (lista-de (conjunto-de a)) -> (conjunto-de a)
(define (union-de-todos conjuntos)
  (if (null? conjuntos)
      '()
      (union-al-final (car conjuntos) (union-de-todos (cdr conjuntos)))))

; Un número no tiene variables; una variable es libre. En un let, son
; libres las de las expresiones de sus variables, y las del cuerpo que
; el let no liga. En + y en if, las de sus partes.
; firma: s-expresion -> (conjunto-de simbolo)
(define (libres-de-expresion e)
  (cond ((number? e) '())
        ((symbol? e) (list e))
        ((eq? (car e) 'let)
         (let ((ligaduras (cadr e)))
           (union-al-final
            (union-de-todos (map libres-de-expresion (map cadr ligaduras)))
            (diferencia (libres-de-expresion (caddr e))
                        (map car ligaduras)))))
        (else (union-de-todos (map libres-de-expresion (cdr e))))))
;;; alternativa con-ligadas
; sin-todos y sin-repetidos, del ejemplo 3-9-frecuencias: sin-repetidos
; deja la primera aparición de cada elemento.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las apariciones libres de e, en orden y con repetidos. ligadas son las
; variables que ligan los let que rodean a e: una aparición de una de
; ellas no es libre.
; firma: s-expresion (lista-de simbolo) -> (lista-de simbolo)
(define (apariciones-libres e ligadas)
  (cond ((number? e) '())
        ((symbol? e) (if (pertenece? e ligadas) '() (list e)))
        ((eq? (car e) 'let)
         (append (apariciones-libres-en-todas (map cadr (cadr e)) ligadas)
                 (apariciones-libres (caddr e)
                                     (append (map car (cadr e)) ligadas))))
        (else (apariciones-libres-en-todas (cdr e) ligadas))))

; firma: (lista-de s-expresion) (lista-de simbolo) -> (lista-de simbolo)
(define (apariciones-libres-en-todas l ligadas)
  (if (null? l)
      '()
      (append (apariciones-libres (car l) ligadas)
              (apariciones-libres-en-todas (cdr l) ligadas))))

; firma: s-expresion -> (conjunto-de simbolo)
(define (libres-de-expresion e)
  (sin-repetidos (apariciones-libres e '())))
;;; pruebas
(probar "un número no tiene variables" (libres-de-expresion 42) '())
(probar "una variable es libre" (libres-de-expresion 'x) '(x))
(probar "+ no es una variable" (libres-de-expresion '(+ x 1)) '(x))
(probar "sin repetidos, en el orden de su primera aparición"
        (libres-de-expresion '(+ y (+ x y)))
        '(y x))
(probar "if tampoco es una variable"
        (libres-de-expresion '(if p (+ x 1) (+ y p)))
        '(p x y))
(probar "let de una variable: la x del cuerpo está ligada"
        (libres-de-expresion '(let ((x 1)) (+ x y)))
        '(y))
(probar "la expresión de la variable va antes que el cuerpo"
        (libres-de-expresion '(let ((x y)) (+ x z)))
        '(y z))
(probar "la expresión de la variable está fuera de su alcance"
        (libres-de-expresion '(let ((x x)) x))
        '(x))
(probar "libre afuera, ligada adentro"
        (libres-de-expresion '(+ x (let ((x 1)) x)))
        '(x))
(probar "let anidados"
        (libres-de-expresion '(let ((x 1)) (let ((y x)) (+ y z))))
        '(z))
(probar "let de varias: la x de (y x) es libre"
        (libres-de-expresion '(let ((x 1) (y x)) (+ x y)))
        '(x))
(probar "let de varias, con libres en las expresiones y en el cuerpo"
        (libres-de-expresion '(let ((a b) (c d)) (if a (+ c e) b)))
        '(b d e))
(probar "let de varias, sin libres"
        (libres-de-expresion '(let ((x 1) (y 2)) (+ x y)))
        '())
(probar "una variable que el let de adentro vuelve a ligar"
        (libres-de-expresion '(let ((x (+ y 1))) (let ((y x)) (+ y w))))
        '(y w))
