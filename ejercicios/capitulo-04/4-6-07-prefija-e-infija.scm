; fuentes: ML-5.35, ML-5.38
;;; propuesto
; La barrera de las expresiones: usarla siempre, sin car ni cdr.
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

; prefija: la notación prefija sin paréntesis, el operador antes de
; sus dos operandos.
; firma: expresion -> (lista-de atomo)
(define (prefija e)
  ...)

; prefija-sobre: la prefija de e, puesta delante de resto, sin append.
; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (prefija-sobre e resto)
  ...)

; infija: la notación infija con todos los paréntesis, que son los
; caracteres #\( y #\). Cada operación va entre paréntesis, también la
; expresión entera.
; firma: expresion -> (lista-de atomo)
(define (infija e)
  ...)

; infija-sobre: la infija de e, puesta delante de resto, sin append.
; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (infija-sobre e resto)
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

; Como posfija, con el operador adelante: es el preorden del árbol.
; firma: expresion -> (lista-de atomo)
(define (prefija e)
  (if (constante? e)
      (list e)
      (cons (operador e)
            (append (prefija (primer-operando e))
                    (prefija (segundo-operando e))))))

; El segundo operando va sobre resto, el primero sobre eso, y el
; operador queda adelante de todo.
; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (prefija-sobre e resto)
  (if (constante? e)
      (cons e resto)
      (cons (operador e)
            (prefija-sobre (primer-operando e)
                           (prefija-sobre (segundo-operando e) resto)))))

; El inorden, con un paréntesis a cada lado de cada operación.
; firma: expresion -> (lista-de atomo)
(define (infija e)
  (if (constante? e)
      (list e)
      (append (list #\()
              (infija (primer-operando e))
              (list (operador e))
              (infija (segundo-operando e))
              (list #\)))))

; De atrás hacia adelante: el paréntesis que cierra sobre resto, después
; el segundo operando, el operador, el primer operando y, adelante de
; todo, el paréntesis que abre.
; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (infija-sobre e resto)
  (if (constante? e)
      (cons e resto)
      (cons #\(
            (infija-sobre (primer-operando e)
                          (cons (operador e)
                                (infija-sobre (segundo-operando e)
                                              (cons #\) resto)))))))
;;; alternativa con-sobre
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

; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (prefija-sobre e resto)
  (if (constante? e)
      (cons e resto)
      (cons (operador e)
            (prefija-sobre (primer-operando e)
                           (prefija-sobre (segundo-operando e) resto)))))

; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (infija-sobre e resto)
  (if (constante? e)
      (cons e resto)
      (cons #\(
            (infija-sobre (primer-operando e)
                          (cons (operador e)
                                (infija-sobre (segundo-operando e)
                                              (cons #\) resto)))))))

; Las versiones sin resto son las «sobre» con una lista vacía detrás.
; firma: expresion -> (lista-de atomo)
(define (prefija e)
  (prefija-sobre e '()))

; firma: expresion -> (lista-de atomo)
(define (infija e)
  (infija-sobre e '()))
;;; pruebas
(define ejemplo-de-prueba
  (crea-operacion '* (crea-operacion '+ 2 3) (crea-operacion '- 7 4)))
(define restas-de-prueba
  (crea-operacion '- 9 (crea-operacion '- 5 (crea-operacion '/ 6 2))))
(probar "prefija de una constante" (prefija 8) '(8))
(probar "prefija de una operación" (prefija (crea-operacion '/ 1 2)) '(/ 1 2))
(probar "prefija del ejemplo" (prefija ejemplo-de-prueba) '(* + 2 3 - 7 4))
(probar "prefija de restas anidadas a la derecha" (prefija restas-de-prueba) '(- 9 - 5 / 6 2))
(probar "prefija anidada a la izquierda"
        (prefija (crea-operacion '- (crea-operacion '- 9 5) 1))
        '(- - 9 5 1))
(probar "prefija-sobre una lista vacía" (prefija-sobre ejemplo-de-prueba '()) '(* + 2 3 - 7 4))
(probar "prefija-sobre deja el resto al final" (prefija-sobre (crea-operacion '+ 1 2) '(fin)) '(+ 1 2 fin))
(probar "prefija-sobre de una constante" (prefija-sobre 5 '(6 7)) '(5 6 7))
(probar "infija de una constante" (infija 8) '(8))
(probar "infija de una operación" (infija (crea-operacion '/ 1 2)) (list #\( 1 '/ 2 #\)))
(probar "infija del ejemplo"
        (infija ejemplo-de-prueba)
        (list #\( #\( 2 '+ 3 #\) '* #\( 7 '- 4 #\) #\)))
(probar "infija de restas anidadas a la derecha"
        (infija restas-de-prueba)
        (list #\( 9 '- #\( 5 '- #\( 6 '/ 2 #\) #\) #\)))
(probar "infija-sobre una lista vacía"
        (infija-sobre (crea-operacion '* 4 (crea-operacion '+ 1 1)) '())
        (list #\( 4 '* #\( 1 '+ 1 #\) #\)))
(probar "infija-sobre deja el resto al final"
        (infija-sobre (crea-operacion '+ 1 2) '(fin))
        (list #\( 1 '+ 2 #\) 'fin))
(probar "infija-sobre de una constante" (infija-sobre 5 '(6)) '(5 6))
(probar "la infija tiene dos paréntesis por operación"
        (length (infija restas-de-prueba))
        (+ 7 6))
(probar-error "una lista que no es una expresión" (prefija '(+ 1)))
; Otra representación: el operador en el medio, (2 + 3). Cambian solo
; el constructor y dos selectores; las funciones tienen que seguir
; andando.
(define (crea-operacion op e1 e2)
  (list e1 op e2))
(define (operador e)
  (cadr e))
(define (primer-operando e)
  (car e))
(probar "con el operador en el medio: prefija"
        (prefija (crea-operacion '* (crea-operacion '+ 2 3) (crea-operacion '- 7 4)))
        '(* + 2 3 - 7 4))
(probar "con el operador en el medio: infija"
        (infija (crea-operacion '- 9 (crea-operacion '* 2 5)))
        (list #\( 9 '- #\( 2 '* 5 #\) #\)))
