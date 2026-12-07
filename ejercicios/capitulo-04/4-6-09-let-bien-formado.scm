; fuentes: CA-10.4
;;; propuesto
; Reconocedores de las formas let y cond de la Parte I, citadas como
; dato. Una función por categoría de la gramática del enunciado.

; nombre = cualquier símbolo
; firma: s-expresion -> booleano
(define (nombre? x)
  (symbol? x))

; expresion = cualquier S-expresión: no se mira por dentro.
; firma: s-expresion -> booleano
(define (expresion? x)
  #t)

; prueba = cualquier S-expresión salvo el símbolo else
; firma: s-expresion -> booleano
(define (prueba? x)
  (not (eq? x 'else)))

; ligadura = ( nombre expresion )
; firma: s-expresion -> booleano
(define (ligadura? x)
  ...)

; ligaduras = ( { ligadura } )
; firma: s-expresion -> booleano
(define (ligaduras? x)
  ...)

; let = ( let ligaduras expresion ) | ( let nombre ligaduras expresion )
; (let-bien-formado? '(let ((x 1) (y 2)) (+ x y)))   ; ⇒ #t
; (let-bien-formado? '(let ((x 1)) x x))             ; ⇒ #f
; firma: s-expresion -> booleano
(define (let-bien-formado? x)
  ...)

; clausula = ( prueba expresion )
; firma: s-expresion -> booleano
(define (clausula? x)
  ...)

; clausula-else = ( else expresion )
; firma: s-expresion -> booleano
(define (clausula-else? x)
  ...)

; clausula-final = clausula | clausula-else
; firma: s-expresion -> booleano
(define (clausula-final? x)
  ...)

; clausulas = clausula-final | clausula clausulas
; firma: (lista-de s-expresion) -> booleano
(define (clausulas? l)
  ...)

; cond = ( cond clausulas )
; (cond-bien-formado? '(cond ((< n 0) 'negativo) (else 'otro)))   ; ⇒ #t
; (cond-bien-formado? '(cond (else 1) (#t 2)))                    ; ⇒ #f
; firma: s-expresion -> booleano
(define (cond-bien-formado? x)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (nombre? x)
  (symbol? x))

; firma: s-expresion -> booleano
(define (expresion? x)
  #t)

; firma: s-expresion -> booleano
(define (prueba? x)
  (not (eq? x 'else)))

; Una lista de dos elementos: un nombre y una expresión.
; firma: s-expresion -> booleano
(define (ligadura? x)
  (and (list? x)
       (= (length x) 2)
       (nombre? (car x))
       (expresion? (cadr x))))

; Cero o más ligaduras entre paréntesis: la lista vacía también.
; firma: s-expresion -> booleano
(define (ligaduras? x)
  (or (null? x)
      (and (pair? x)
           (ligadura? (car x))
           (ligaduras? (cdr x)))))

; El largo decide la producción: tres elementos, el let común; cuatro,
; el let con nombre.
; firma: s-expresion -> booleano
(define (let-bien-formado? x)
  (and (list? x)
       (pair? x)
       (eq? (car x) 'let)
       (or (and (= (length x) 3)
                (ligaduras? (cadr x))
                (expresion? (caddr x)))
           (and (= (length x) 4)
                (nombre? (cadr x))
                (ligaduras? (caddr x))
                (expresion? (cadddr x))))))

; firma: s-expresion -> booleano
(define (clausula? x)
  (and (list? x)
       (= (length x) 2)
       (prueba? (car x))
       (expresion? (cadr x))))

; firma: s-expresion -> booleano
(define (clausula-else? x)
  (and (list? x)
       (= (length x) 2)
       (eq? (car x) 'else)
       (expresion? (cadr x))))

; firma: s-expresion -> booleano
(define (clausula-final? x)
  (or (clausula? x)
      (clausula-else? x)))

; La última puede ser un else; todas las anteriores, no. Una lista
; vacía no tiene última: no son cláusulas.
; firma: (lista-de s-expresion) -> booleano
(define (clausulas? l)
  (cond ((null? l) #f)
        ((null? (cdr l)) (clausula-final? (car l)))
        (else (and (clausula? (car l))
                   (clausulas? (cdr l))))))

; firma: s-expresion -> booleano
(define (cond-bien-formado? x)
  (and (list? x)
       (pair? x)
       (eq? (car x) 'cond)
       (clausulas? (cdr x))))
;;; alternativa sin-el-nombre
; firma: s-expresion -> booleano
(define (nombre? x)
  (symbol? x))

; firma: s-expresion -> booleano
(define (expresion? x)
  #t)

; firma: s-expresion -> booleano
(define (prueba? x)
  (not (eq? x 'else)))

; firma: s-expresion -> booleano
(define (ligadura? x)
  (and (list? x)
       (= (length x) 2)
       (nombre? (car x))
       (expresion? (cadr x))))

; firma: s-expresion -> booleano
(define (ligaduras? x)
  (or (null? x)
      (and (pair? x)
           (ligadura? (car x))
           (ligaduras? (cdr x)))))

; Un let con nombre está bien formado si lo está el let que queda al
; quitarle el nombre.
; firma: s-expresion -> booleano
(define (let-bien-formado? x)
  (and (list? x)
       (pair? x)
       (eq? (car x) 'let)
       (cond ((= (length x) 3)
              (and (ligaduras? (cadr x))
                   (expresion? (caddr x))))
             ((= (length x) 4)
              (and (nombre? (cadr x))
                   (let-bien-formado? (cons 'let (cddr x)))))
             (else #f))))

; firma: s-expresion -> booleano
(define (clausula? x)
  (and (list? x)
       (= (length x) 2)
       (prueba? (car x))
       (expresion? (cadr x))))

; firma: s-expresion -> booleano
(define (clausula-else? x)
  (and (list? x)
       (= (length x) 2)
       (eq? (car x) 'else)
       (expresion? (cadr x))))

; firma: s-expresion -> booleano
(define (clausula-final? x)
  (or (clausula? x)
      (clausula-else? x)))

; firma: (lista-de s-expresion) -> booleano
(define (clausulas? l)
  (cond ((null? l) #f)
        ((null? (cdr l)) (clausula-final? (car l)))
        (else (and (clausula? (car l))
                   (clausulas? (cdr l))))))

; firma: s-expresion -> booleano
(define (cond-bien-formado? x)
  (and (list? x)
       (pair? x)
       (eq? (car x) 'cond)
       (clausulas? (cdr x))))
;;; pruebas
(probar "ligadura: un nombre y una expresión" (ligadura? '(total (+ a b))) #t)
(probar "ligadura: sin expresión" (ligadura? '(total)) #f)
(probar "ligadura: el nombre es un número" (ligadura? '(3 4)) #f)
(probar "ligaduras: ninguna" (ligaduras? '()) #t)
(probar "ligaduras: dos" (ligaduras? '((x 1) (y 2))) #t)
(probar "ligaduras: una mal escrita" (ligaduras? '((x 1) y)) #f)
(probar "let: dos ligaduras" (let-bien-formado? '(let ((x 1) (y 2)) (+ x y))) #t)
(probar "let: sin ligaduras" (let-bien-formado? '(let () 5)) #t)
(probar "let: con nombre" (let-bien-formado? '(let bucle ((i 0) (suma 0)) (bucle (+ i 1) suma))) #t)
(probar "let: el cuerpo puede ser otro let" (let-bien-formado? '(let ((a 1)) (let ((b a)) b))) #t)
(probar "let: dos expresiones en el cuerpo" (let-bien-formado? '(let ((x 1)) x x)) #f)
(probar "let: sin cuerpo" (let-bien-formado? '(let ((x 1)))) #f)
(probar "let: una ligadura sin paréntesis" (let-bien-formado? '(let (x 1) x)) #f)
(probar "let: las ligaduras sin la lista" (let-bien-formado? '(let x 5)) #f)
(probar "let: una ligadura de tres elementos" (let-bien-formado? '(let ((x 1 2)) x)) #f)
(probar "let: con nombre, sin ligaduras" (let-bien-formado? '(let bucle 5 6)) #f)
(probar "let: no es un let" (let-bien-formado? '(lambda (x) x)) #f)
(probar "let: un símbolo solo" (let-bien-formado? 'let) #f)
(probar "let: una lista impropia" (let-bien-formado? '(let () . 5)) #f)
(probar "cláusula: una prueba y una expresión" (clausula? '((= n 0) 1)) #t)
(probar "cláusula: else no es una prueba" (clausula? '(else 1)) #f)
(probar "cláusula else" (clausula-else? '(else 'otro)) #t)
(probar "cláusula else sin expresión" (clausula-else? '(else)) #f)
(probar "cond: con else al final"
        (cond-bien-formado? '(cond ((< n 0) 'negativo) ((= n 0) 'cero) (else 'positivo)))
        #t)
(probar "cond: sin else" (cond-bien-formado? '(cond ((< n 0) 'negativo) ((> n 0) 'positivo))) #t)
(probar "cond: solo else" (cond-bien-formado? '(cond (else 7))) #t)
(probar "cond: una sola cláusula" (cond-bien-formado? '(cond (#t 1))) #t)
(probar "cond: sin cláusulas" (cond-bien-formado? '(cond)) #f)
(probar "cond: else antes del final" (cond-bien-formado? '(cond (else 1) (#t 2))) #f)
(probar "cond: dos else" (cond-bien-formado? '(cond ((= n 0) 1) (else 2) (else 3))) #f)
(probar "cond: dos expresiones en una cláusula" (cond-bien-formado? '(cond ((= n 0) 1 2) (else 3))) #f)
(probar "cond: una cláusula sin expresión" (cond-bien-formado? '(cond ((= n 0)) (else 3))) #f)
(probar "cond: una cláusula que no es una lista" (cond-bien-formado? '(cond x (else 3))) #f)
(probar "cond: un let no es un cond" (cond-bien-formado? '(let () 1)) #f)
(probar "clausulas: la lista vacía" (clausulas? '()) #f)
