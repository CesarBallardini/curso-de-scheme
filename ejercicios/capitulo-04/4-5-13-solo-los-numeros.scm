; fuentes: CS3-fa96-mt2-P3, TLS-evens-only-star, UA-P07-E3
;;; propuesto
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; A. numeros-profundos: los números de x, a cualquier profundidad, en una
; lista plana y en el orden en que aparecen. Completar los huecos.
; (numeros-profundos '(sala (12 sillas (y 3 (mesas))) 40 metros)) ; ⇒ (12 3 40)
; firma: s-expresion -> (lista-de numero)
(define (numeros-profundos x)
  (cond ((null? ...) ...)
        ((number? ...) ...)
        ((atomo? ...) ...)
        (else (... (numeros-profundos ...)
                   (numeros-profundos ...)))))

; B. sin-impares: l sin sus números impares, a cualquier profundidad, con
; la misma forma. l tiene solo números.
; (sin-impares '((7 2 4) 5 12 ((3 3) 1 8) 6)) ; ⇒ ((2 4) 12 (() 8) 6)
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-impares l)
  ...)

; C. hojas-mayores-que: los números de l mayores que n, a cualquier
; profundidad, en una lista plana. l tiene solo números.
; (hojas-mayores-que 10 '(-4 (25 (10 11) (30 (18 (7)))))) ; ⇒ (25 11 30 18)
; firma: numero (lista-de s-expresion) -> (lista-de numero)
(define (hojas-mayores-que n l)
  ...)

; D. palabras-con-inicial: los símbolos de l que empiezan con la letra
; dada, a cualquier profundidad, en una lista plana. l tiene solo
; símbolos.
; (palabras-con-inicial #\m '((mate (con medialunas)) (en) (la mesa ((muy) larga))))
; ⇒ (mate medialunas mesa muy)

; inicial: la primera letra del nombre de un símbolo.
; firma: simbolo -> caracter
(define (inicial s)
  (string-ref (symbol->string s) 0))

; firma: caracter (lista-de s-expresion) -> (lista-de simbolo)
(define (palabras-con-inicial letra l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; A. Cuatro preguntas sobre una S-expresión entera, no sobre su primero:
; la lista vacía, un número, otro átomo y un par. Un número suelto va en
; una lista de uno, para que append lo pueda pegar.
; firma: s-expresion -> (lista-de numero)
(define (numeros-profundos x)
  (cond ((null? x) '())
        ((number? x) (list x))
        ((atomo? x) '())
        (else (append (numeros-profundos (car x))
                      (numeros-profundos (cdr x))))))

; B. Las tres preguntas, con la del átomo partida en dos: un par queda, un
; impar se saltea. Una sublista vuelve a su lugar con cons, aunque quede
; vacía.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-impares l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((even? (car l)) (cons (car l) (sin-impares (cdr l))))
               (else (sin-impares (cdr l)))))
        (else (cons (sin-impares (car l))
                    (sin-impares (cdr l))))))

; C. Como aplanada, con la pregunta del átomo partida en dos: solo pasa
; un número mayor que n.
; firma: numero (lista-de s-expresion) -> (lista-de numero)
(define (hojas-mayores-que n l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((> (car l) n) (cons (car l) (hojas-mayores-que n (cdr l))))
               (else (hojas-mayores-que n (cdr l)))))
        (else (append (hojas-mayores-que n (car l))
                      (hojas-mayores-que n (cdr l))))))

; D. La misma forma que C, con otra pregunta para el átomo.
; firma: simbolo -> caracter
(define (inicial s)
  (string-ref (symbol->string s) 0))

; firma: caracter (lista-de s-expresion) -> (lista-de simbolo)
(define (palabras-con-inicial letra l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((char=? (inicial (car l)) letra)
                (cons (car l) (palabras-con-inicial letra (cdr l))))
               (else (palabras-con-inicial letra (cdr l)))))
        (else (append (palabras-con-inicial letra (car l))
                      (palabras-con-inicial letra (cdr l))))))
;;; alternativa con-la-plantilla
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; A, con las tres preguntas de la sección sobre una lista: la pregunta del
; átomo se parte en dos, y solo un número pasa al resultado.
; firma: (lista-de s-expresion) -> (lista-de numero)
(define (numeros-profundos l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((number? (car l)) (cons (car l) (numeros-profundos (cdr l))))
               (else (numeros-profundos (cdr l)))))
        (else (append (numeros-profundos (car l))
                      (numeros-profundos (cdr l))))))

; B, C y D con un if que elige qué hacer con el resto.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-impares l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (if (even? (car l))
             (cons (car l) (sin-impares (cdr l)))
             (sin-impares (cdr l))))
        (else (cons (sin-impares (car l))
                    (sin-impares (cdr l))))))

; firma: numero (lista-de s-expresion) -> (lista-de numero)
(define (hojas-mayores-que n l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (if (> (car l) n)
             (cons (car l) (hojas-mayores-que n (cdr l)))
             (hojas-mayores-que n (cdr l))))
        (else (append (hojas-mayores-que n (car l))
                      (hojas-mayores-que n (cdr l))))))

; firma: simbolo -> caracter
(define (inicial s)
  (string-ref (symbol->string s) 0))

; firma: caracter (lista-de s-expresion) -> (lista-de simbolo)
(define (palabras-con-inicial letra l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (if (char=? (inicial (car l)) letra)
             (cons (car l) (palabras-con-inicial letra (cdr l)))
             (palabras-con-inicial letra (cdr l))))
        (else (append (palabras-con-inicial letra (car l))
                      (palabras-con-inicial letra (cdr l))))))
;;; pruebas
(probar "A: números entre palabras"
        (numeros-profundos '(sala (12 sillas (y 3 (mesas))) 40 metros))
        '(12 3 40))
(probar "A: sin números" (numeros-profundos '(a (b (c)))) '())
(probar "A: la lista vacía" (numeros-profundos '()) '())
(probar "A: solo números, anidados" (numeros-profundos '(((1)) 2 (3 (4)))) '(1 2 3 4))
(probar "A: con otros átomos"
        (numeros-profundos '(#t (1/2 "dos") (x -7)))
        '(1/2 -7))
(probar "B: el ejemplo"
        (sin-impares '((7 2 4) 5 12 ((3 3) 1 8) 6))
        '((2 4) 12 (() 8) 6))
(probar "B: todos pares" (sin-impares '(2 (4 (6)))) '(2 (4 (6))))
(probar "B: todos impares, en una sublista" (sin-impares '(1 (3 5) 7)) '(()))
(probar "B: la lista vacía" (sin-impares '()) '())
(probar "B: cero es par" (sin-impares '(0 (1 (0)))) '(0 ((0))))
(probar "C: el ejemplo"
        (hojas-mayores-que 10 '(-4 (25 (10 11) (30 (18 (7))))))
        '(25 11 30 18))
(probar "C: ninguno es mayor" (hojas-mayores-que 100 '(1 (2 (3)))) '())
(probar "C: el mismo número no es mayor" (hojas-mayores-que 5 '(5 (6 5) 4)) '(6))
(probar "C: la lista vacía" (hojas-mayores-que 0 '()) '())
(probar "C: con negativos" (hojas-mayores-que -3 '((-5 -2) (-3 (0)))) '(-2 0))
(probar "D: el ejemplo"
        (palabras-con-inicial #\m '((mate (con medialunas)) (en) (la mesa ((muy) larga))))
        '(mate medialunas mesa muy))
(probar "D: ninguna" (palabras-con-inicial #\z '(sol (luna (mar)))) '())
(probar "D: la lista vacía" (palabras-con-inicial #\a '()) '())
(probar "D: todas"
        (palabras-con-inicial #\p '((pan) (palta (pera)) pomelo))
        '(pan palta pera pomelo))
(probar "D: la inicial, no otra letra"
        (palabras-con-inicial #\a '(casa (ala (mar)) arco))
        '(ala arco))
