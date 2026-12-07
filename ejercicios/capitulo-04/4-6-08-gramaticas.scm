; fuentes: CA-10.2, CA-10.3, CA-10.5
;;; propuesto
; Un reconocedor por gramática, con una función por categoría. Cada
; función dice si su argumento pertenece a la categoría de su nombre.

; A. Números escritos como listas de caracteres: (string->list "-12.5").
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; firma: caracter -> booleano
(define (signo? c)
  (or (char=? c #\+) (char=? c #\-)))

; cifras = { cifra }
; firma: (lista-de caracter) -> booleano
(define (cifras? l)
  ...)

; entero-sin-signo = cifra cifras
; firma: (lista-de caracter) -> booleano
(define (entero-sin-signo? l)
  ...)

; entero = [ signo ] entero-sin-signo
; firma: (lista-de caracter) -> booleano
(define (entero? l)
  ...)

; numero-real = [ signo ] real-sin-signo
; firma: (lista-de caracter) -> booleano
(define (numero-real? l)
  ...)

; real-sin-signo = cifra resto-real | . entero-sin-signo
; firma: (lista-de caracter) -> booleano
(define (real-sin-signo? l)
  ...)

; resto-real = cifras [ . cifras ]
; firma: (lista-de caracter) -> booleano
(define (resto-real? l)
  ...)

; B. Expresiones con los cuatro operadores, con paréntesis.
; firma: s-expresion -> booleano
(define (operador? x)
  (or (eq? x '+) (eq? x '-) (eq? x '*) (eq? x '/)))

; firma: s-expresion -> booleano
(define (tres-elementos? s)
  (and (list? s) (= (length s) 3)))

; prefija = numero | ( operador prefija prefija )
; firma: s-expresion -> booleano
(define (expresion-prefija? s)
  ...)

; infija = numero | ( infija operador infija )
; firma: s-expresion -> booleano
(define (expresion-infija? s)
  ...)

; posfija = numero | ( posfija posfija operador )
; firma: s-expresion -> booleano
(define (expresion-posfija? s)
  ...)

; C. La posfija sin paréntesis, como la da posfija:
; secuencia-posfija = numero | secuencia-posfija secuencia-posfija operador
; (secuencia-posfija? '(2 3 + 7 4 - *))   ; ⇒ #t
; firma: (lista-de atomo) -> booleano
(define (secuencia-posfija? secuencia)
  ...)
;;; solucion
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; firma: caracter -> booleano
(define (signo? c)
  (or (char=? c #\+) (char=? c #\-)))

; Cero o más cifras: la lista vacía también.
; firma: (lista-de caracter) -> booleano
(define (cifras? l)
  (or (null? l)
      (and (cifra? (car l))
           (cifras? (cdr l)))))

; Una cifra y después cero o más.
; firma: (lista-de caracter) -> booleano
(define (entero-sin-signo? l)
  (and (pair? l)
       (cifra? (car l))
       (cifras? (cdr l))))

; El signo opcional es un or: sin signo, o un signo y lo demás.
; firma: (lista-de caracter) -> booleano
(define (entero? l)
  (or (entero-sin-signo? l)
      (and (pair? l)
           (signo? (car l))
           (entero-sin-signo? (cdr l)))))

; firma: (lista-de caracter) -> booleano
(define (numero-real? l)
  (or (real-sin-signo? l)
      (and (pair? l)
           (signo? (car l))
           (real-sin-signo? (cdr l)))))

; Una producción por cláusula: el primer carácter decide cuál.
; firma: (lista-de caracter) -> booleano
(define (real-sin-signo? l)
  (cond ((null? l) #f)
        ((cifra? (car l)) (resto-real? (cdr l)))
        ((char=? (car l) #\.) (entero-sin-signo? (cdr l)))
        (else #f)))

; Cifras mientras las haya; si aparece el punto, después solo cifras.
; firma: (lista-de caracter) -> booleano
(define (resto-real? l)
  (cond ((null? l) #t)
        ((cifra? (car l)) (resto-real? (cdr l)))
        ((char=? (car l) #\.) (cifras? (cdr l)))
        (else #f)))

; firma: s-expresion -> booleano
(define (operador? x)
  (or (eq? x '+) (eq? x '-) (eq? x '*) (eq? x '/)))

; firma: s-expresion -> booleano
(define (tres-elementos? s)
  (and (list? s) (= (length s) 3)))

; Las tres son la misma función: cambia en qué lugar está el operador.
; firma: s-expresion -> booleano
(define (expresion-prefija? s)
  (or (number? s)
      (and (tres-elementos? s)
           (operador? (car s))
           (expresion-prefija? (cadr s))
           (expresion-prefija? (caddr s)))))

; firma: s-expresion -> booleano
(define (expresion-infija? s)
  (or (number? s)
      (and (tres-elementos? s)
           (operador? (cadr s))
           (expresion-infija? (car s))
           (expresion-infija? (caddr s)))))

; firma: s-expresion -> booleano
(define (expresion-posfija? s)
  (or (number? s)
      (and (tres-elementos? s)
           (operador? (caddr s))
           (expresion-posfija? (car s))
           (expresion-posfija? (cadr s)))))

; completas cuenta las expresiones ya leídas y todavía sin usar. Un
; número agrega una; un operador junta las dos últimas en una sola.
; firma: (lista-de atomo) natural -> booleano
(define (secuencia-posfija-tras? secuencia completas)
  (cond ((null? secuencia) (= completas 1))
        ((number? (car secuencia))
         (secuencia-posfija-tras? (cdr secuencia) (+ completas 1)))
        ((operador? (car secuencia))
         (and (>= completas 2)
              (secuencia-posfija-tras? (cdr secuencia) (- completas 1))))
        (else #f)))

; firma: (lista-de atomo) -> booleano
(define (secuencia-posfija? secuencia)
  (secuencia-posfija-tras? secuencia 0))
;;; alternativa dada-vuelta
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; firma: caracter -> booleano
(define (signo? c)
  (or (char=? c #\+) (char=? c #\-)))

; firma: (lista-de caracter) -> booleano
(define (cifras? l)
  (or (null? l)
      (and (cifra? (car l))
           (cifras? (cdr l)))))

; firma: (lista-de caracter) -> booleano
(define (entero-sin-signo? l)
  (and (pair? l)
       (cifra? (car l))
       (cifras? (cdr l))))

; firma: (lista-de caracter) -> booleano
(define (entero? l)
  (or (entero-sin-signo? l)
      (and (pair? l)
           (signo? (car l))
           (entero-sin-signo? (cdr l)))))

; firma: (lista-de caracter) -> booleano
(define (numero-real? l)
  (or (real-sin-signo? l)
      (and (pair? l)
           (signo? (car l))
           (real-sin-signo? (cdr l)))))

; firma: (lista-de caracter) -> booleano
(define (real-sin-signo? l)
  (cond ((null? l) #f)
        ((cifra? (car l)) (resto-real? (cdr l)))
        ((char=? (car l) #\.) (entero-sin-signo? (cdr l)))
        (else #f)))

; firma: (lista-de caracter) -> booleano
(define (resto-real? l)
  (cond ((null? l) #t)
        ((cifra? (car l)) (resto-real? (cdr l)))
        ((char=? (car l) #\.) (cifras? (cdr l)))
        (else #f)))

; firma: s-expresion -> booleano
(define (operador? x)
  (or (eq? x '+) (eq? x '-) (eq? x '*) (eq? x '/)))

; firma: s-expresion -> booleano
(define (tres-elementos? s)
  (and (list? s) (= (length s) 3)))

; firma: s-expresion -> booleano
(define (expresion-prefija? s)
  (or (number? s)
      (and (tres-elementos? s)
           (operador? (car s))
           (expresion-prefija? (cadr s))
           (expresion-prefija? (caddr s)))))

; firma: s-expresion -> booleano
(define (expresion-infija? s)
  (or (number? s)
      (and (tres-elementos? s)
           (operador? (cadr s))
           (expresion-infija? (car s))
           (expresion-infija? (caddr s)))))

; firma: s-expresion -> booleano
(define (expresion-posfija? s)
  (or (number? s)
      (and (tres-elementos? s)
           (operador? (caddr s))
           (expresion-posfija? (car s))
           (expresion-posfija? (cadr s)))))

; La cuenta de prefijas-seguidas? del ejercicio 4-6-05: n son las
; expresiones que faltan leer.
; firma: (lista-de atomo) natural -> booleano
(define (prefijas-seguidas? secuencia n)
  (cond ((null? secuencia) (= n 0))
        ((= n 0) #f)
        ((number? (car secuencia))
         (prefijas-seguidas? (cdr secuencia) (- n 1)))
        ((operador? (car secuencia))
         (prefijas-seguidas? (cdr secuencia) (+ n 1)))
        (else #f)))

; Dada vuelta, una posfija es una prefija con los operandos
; intercambiados: (2 3 + 7 4 - *) da (* - 4 7 + 3 2).
; firma: (lista-de atomo) -> booleano
(define (secuencia-posfija? secuencia)
  (prefijas-seguidas? (reverse secuencia) 1))
;;; pruebas
(probar "A: cero cifras" (cifras? '()) #t)
(probar "A: solo cifras" (cifras? (string->list "0042")) #t)
(probar "A: una letra entre las cifras" (cifras? (string->list "12a")) #f)
(probar "A: un entero sin signo" (entero-sin-signo? (string->list "2026")) #t)
(probar "A: sin cifras no hay entero" (entero-sin-signo? '()) #f)
(probar "A: el signo no es parte del entero sin signo" (entero-sin-signo? (string->list "-3")) #f)
(probar "A: entero negativo" (entero? (string->list "-12")) #t)
(probar "A: entero con más" (entero? (string->list "+7")) #t)
(probar "A: entero sin signo" (entero? (string->list "45")) #t)
(probar "A: dos signos" (entero? (string->list "+-1")) #f)
(probar "A: un signo solo" (entero? (string->list "-")) #f)
(probar "A: un entero no lleva punto" (entero? (string->list "4.0")) #f)
(probar "A: los cinco reales de Concrete Abstractions"
        (list (numero-real? (string->list "-43."))
              (numero-real? (string->list ".43"))
              (numero-real? (string->list "43"))
              (numero-real? (string->list "+43.21"))
              (numero-real? (string->list "43.0")))
        '(#t #t #t #t #t))
(probar "A: un signo y un punto" (numero-real? (string->list "+.5")) #t)
(probar "A: un punto solo" (numero-real? (string->list ".")) #f)
(probar "A: un signo y un punto, sin cifras" (numero-real? (string->list "-.")) #f)
(probar "A: dos puntos" (numero-real? (string->list "1.2.3")) #f)
(probar "A: una coma en lugar del punto" (numero-real? (string->list "4,5")) #f)
(probar "A: la lista vacía" (numero-real? '()) #f)
(probar "A: real sin signo con punto final" (real-sin-signo? (string->list "8.")) #t)
(probar "A: real sin signo con signo" (real-sin-signo? (string->list "-8")) #f)
(probar "B: prefija, el ejemplo de la sección" (expresion-prefija? '(* (+ 2 3) (- 7 4))) #t)
(probar "B: prefija, un número" (expresion-prefija? 5) #t)
(probar "B: prefija, una infija no lo es" (expresion-prefija? '((2 + 3) * 4)) #f)
(probar "B: prefija, falta un operando" (expresion-prefija? '(+ 1)) #f)
(probar "B: prefija, un operador desconocido" (expresion-prefija? '(% 7 2)) #f)
(probar "B: infija" (expresion-infija? '((2 + 3) * (7 - 4))) #t)
(probar "B: infija, una prefija no lo es" (expresion-infija? '(+ 2 3)) #f)
(probar "B: infija, sin paréntesis interiores" (expresion-infija? '(1 + 2 + 3)) #f)
(probar "B: infija, un número" (expresion-infija? 9) #t)
(probar "B: posfija con paréntesis" (expresion-posfija? '((2 3 +) (7 4 -) *)) #t)
(probar "B: posfija, una operación" (expresion-posfija? '(8 2 /)) #t)
(probar "B: posfija, una infija no lo es" (expresion-posfija? '(2 + 3)) #f)
(probar "B: posfija, una hoja que no es número" (expresion-posfija? '((x 1 +) 2 *)) #f)
(probar "C: la posfija del ejemplo" (secuencia-posfija? '(2 3 + 7 4 - *)) #t)
(probar "C: un número solo" (secuencia-posfija? '(7)) #t)
(probar "C: 7 - (4 - 1)" (secuencia-posfija? '(7 4 1 - -)) #t)
(probar "C: (7 - 4) - 1" (secuencia-posfija? '(7 4 - 1 -)) #t)
(probar "C: dos expresiones sin operador" (secuencia-posfija? '(2 3)) #f)
(probar "C: un operador con un solo operando" (secuencia-posfija? '(2 +)) #f)
(probar "C: la prefija no es posfija" (secuencia-posfija? '(+ 2 3)) #f)
(probar "C: un operador de más" (secuencia-posfija? '(2 3 + *)) #f)
(probar "C: la secuencia vacía" (secuencia-posfija? '()) #f)
(probar "C: con paréntesis no es una secuencia plana" (secuencia-posfija? '((2 3 +) 4 *)) #f)
