; fuentes: ML-5.39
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

; La precedencia de un operador: el producto y la división se hacen
; antes que la suma y la resta.
; firma: simbolo -> natural
(define (precedencia op)
  (case op
    ((+ -) 1)
    ((* /) 2)))

; infija-justa: la infija con los paréntesis justos, sin ninguno
; alrededor de la expresión entera.
; firma: expresion -> (lista-de atomo)
(define (infija-justa e)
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

; La precedencia de un operador: el producto y la división se hacen
; antes que la suma y la resta.
; firma: simbolo -> natural
(define (precedencia op)
  (case op
    ((+ -) 1)
    ((* /) 2)))

; firma: (lista-de atomo) -> (lista-de atomo)
(define (con-parentesis l)
  (append (list #\() l (list #\))))

; operando-justo: la infija justa de e, entre paréntesis si es una
; operación de precedencia menor que minima.
; firma: expresion natural -> (lista-de atomo)
(define (operando-justo e minima)
  (if (and (not (constante? e))
           (< (precedencia (operador e)) minima))
      (con-parentesis (infija-justa e))
      (infija-justa e)))

; El primer operando necesita paréntesis si su precedencia es menor que
; la del operador; el segundo, también si es igual, porque las
; operaciones de la misma precedencia se agrupan a izquierda.
; firma: expresion -> (lista-de atomo)
(define (infija-justa e)
  (if (constante? e)
      (list e)
      (let ((p (precedencia (operador e))))
        (append (operando-justo (primer-operando e) p)
                (list (operador e))
                (operando-justo (segundo-operando e) (+ p 1))))))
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

; La precedencia de un operador: el producto y la división se hacen
; antes que la suma y la resta.
; firma: simbolo -> natural
(define (precedencia op)
  (case op
    ((+ -) 1)
    ((* /) 2)))

; Con un parámetro «sobre», como infija-sobre del ejercicio 4-6-07: el
; paréntesis que cierra va primero sobre resto, y el que abre, adelante
; de todo.
; firma: expresion natural (lista-de atomo) -> (lista-de atomo)
(define (operando-justo-sobre e minima resto)
  (if (and (not (constante? e))
           (< (precedencia (operador e)) minima))
      (cons #\( (infija-justa-sobre e (cons #\) resto)))
      (infija-justa-sobre e resto)))

; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (infija-justa-sobre e resto)
  (if (constante? e)
      (cons e resto)
      (let ((p (precedencia (operador e))))
        (operando-justo-sobre (primer-operando e)
                              p
                              (cons (operador e)
                                    (operando-justo-sobre (segundo-operando e)
                                                          (+ p 1)
                                                          resto))))))

; firma: expresion -> (lista-de atomo)
(define (infija-justa e)
  (infija-justa-sobre e '()))
;;; pruebas
(probar "una constante" (infija-justa 8) '(8))
(probar "una operación sola, sin paréntesis" (infija-justa (crea-operacion '+ 1 2)) '(1 + 2))
(probar "una resta a la derecha de otra los necesita"
        (infija-justa (crea-operacion '- 7 (crea-operacion '- 4 1)))
        (list 7 '- #\( 4 '- 1 #\)))
(probar "una resta a la izquierda de otra no los necesita"
        (infija-justa (crea-operacion '- (crea-operacion '- 7 4) 1))
        '(7 - 4 - 1))
(probar "una suma adentro de un producto los necesita"
        (infija-justa (crea-operacion '* (crea-operacion '+ 1 2) 3))
        (list #\( 1 '+ 2 #\) '* 3))
(probar "un producto adentro de una suma no los necesita"
        (infija-justa (crea-operacion '+ (crea-operacion '* 1 2) 3))
        '(1 * 2 + 3))
(probar "un producto a la derecha de una división los necesita"
        (infija-justa (crea-operacion '/ 8 (crea-operacion '* 2 2)))
        (list 8 '/ #\( 2 '* 2 #\)))
(probar "un producto a la derecha de una suma no los necesita"
        (infija-justa (crea-operacion '+ 1 (crea-operacion '* 2 3)))
        '(1 + 2 * 3))
(probar "una suma a la derecha de una suma los necesita"
        (infija-justa (crea-operacion '+ 1 (crea-operacion '+ 2 3)))
        (list 1 '+ #\( 2 '+ 3 #\)))
(probar "el ejemplo de la sección"
        (infija-justa (crea-operacion '* (crea-operacion '+ 2 3) (crea-operacion '- 7 4)))
        (list #\( 2 '+ 3 #\) '* #\( 7 '- 4 #\)))
(probar "dos productos a los lados de una resta"
        (infija-justa (crea-operacion '- (crea-operacion '* 2 3) (crea-operacion '/ 8 4)))
        '(2 * 3 - 8 / 4))
(probar "paréntesis adentro de paréntesis"
        (infija-justa (crea-operacion '*
                                      (crea-operacion '* (crea-operacion '+ 1 2) 3)
                                      (crea-operacion '- 4 (crea-operacion '- 5 6))))
        (list #\( 1 '+ 2 #\) '* 3 '* #\( 4 '- #\( 5 '- 6 #\) #\)))
(probar-error "una operación con un solo operando" (infija-justa '(+ 1)))
; Otra representación: el operador en el medio, (2 + 3). Cambian solo
; el constructor y dos selectores; la función tiene que seguir andando.
(define (crea-operacion op e1 e2)
  (list e1 op e2))
(define (operador e)
  (cadr e))
(define (primer-operando e)
  (car e))
(probar "con el operador en el medio: una resta a la derecha"
        (infija-justa (crea-operacion '- 7 (crea-operacion '- 4 1)))
        (list 7 '- #\( 4 '- 1 #\)))
(probar "con el operador en el medio: un producto adentro de una suma"
        (infija-justa (crea-operacion '+ (crea-operacion '* 1 2) 3))
        '(1 * 2 + 3))
;;; clasificar
; ¿Qué pasa si se quitan los paréntesis de cada cuenta, con las reglas
; de precedencia y de agrupar a izquierda?
; opciones: cambia-el-valor, cambia-solo-el-arbol, no-cambia-nada
"7 − (4 − 1)"                                ; ⇒ cambia-el-valor
; Sin paréntesis, 7 − 4 − 1 se agrupa a izquierda: (7 − 4) − 1 vale 2, y 7 − (4 − 1) vale 4. La resta no es asociativa.
"(7 − 4) − 1"                                ; ⇒ no-cambia-nada
; 7 − 4 − 1 ya se lee como (7 − 4) − 1: estos paréntesis sobran, e infija-justa no los pone.
"(1 + 2) × 3"                                ; ⇒ cambia-el-valor
; 1 + 2 × 3 hace primero el producto y vale 7; con los paréntesis vale 9.
"(1 × 2) + 3"                                ; ⇒ no-cambia-nada
; El producto ya se hace antes que la suma: 1 × 2 + 3 es la misma cuenta.
"8 ÷ (2 × 2)"                                ; ⇒ cambia-el-valor
; 8 ÷ 2 × 2 se agrupa a izquierda, (8 ÷ 2) × 2, y vale 8; con los paréntesis vale 2. El producto y la división tienen la misma precedencia.
"1 + (2 + 3)"                                ; ⇒ cambia-solo-el-arbol
; 1 + 2 + 3 se lee (1 + 2) + 3: otro árbol, con el mismo valor, porque la suma es asociativa. infija-justa conserva el árbol, y por eso pone estos paréntesis.
"2 × (3 × 4)"                                ; ⇒ cambia-solo-el-arbol
; Como la suma, el producto es asociativo: 2 × 3 × 4 vale 24 con cualquier agrupación, pero su árbol tiene el primer producto abajo a la izquierda.
"9 − (2 + 3)"                                ; ⇒ cambia-el-valor
; 9 − 2 + 3 se agrupa a izquierda, (9 − 2) + 3, y vale 10; con los paréntesis vale 4. La suma y la resta tienen la misma precedencia.
