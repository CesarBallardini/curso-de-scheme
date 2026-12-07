; fuentes: ML-5.40, L19-ej3, ML-5.33
; Predecir el resultado de cada llamada a valor y a posfija, una fila por
; llamada, en el orden en que se hacen.
;;; contexto
; La barrera de las expresiones, valor y posfija, de los ejemplos de la
; sección.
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

; firma: expresion -> numero
(define (valor e)
  (if (constante? e)
      e
      (valor-de-operacion (operador e)
                          (valor (primer-operando e))
                          (valor (segundo-operando e)))))

; firma: expresion -> (lista-de atomo)
(define (posfija e)
  (if (constante? e)
      (list e)
      (append (posfija (primer-operando e))
              (posfija (segundo-operando e))
              (list (operador e)))))
;;; predecir
; Parte A. (valor '(+ 4 (- 9 (* 2 3)))) llama a valor siete veces, una
; por cada nodo del árbol. Cada fila es una de esas llamadas, en el orden
; en que empiezan: primero la de la raíz, después las del primer operando
; y por último las del segundo. Predecir qué devuelve cada una.
(valor '(+ 4 (- 9 (* 2 3))))             ; ⇒ 7
; La primera llamada es la última en terminar: espera el valor de sus dos operandos, 4 y 3, y los suma.
(valor 4)                                ; ⇒ 4
; Una constante es una hoja: valor la devuelve sin llamarse otra vez.
(valor '(- 9 (* 2 3)))                   ; ⇒ 3
; Es el segundo operando de la raíz: 9 menos el valor de (* 2 3).
(valor 9)                                ; ⇒ 9
; El primer operando de la resta, una hoja.
(valor '(* 2 3))                         ; ⇒ 6
; El segundo operando de la resta, que todavía es una operación.
(valor 2)                                ; ⇒ 2
; Las dos últimas llamadas son las hojas del producto, las más profundas del árbol.
(valor 3)                                ; ⇒ 3
; Con esta, las siete llamadas recorrieron los siete nodos, en preorden.
;;; predecir
; Parte B. (posfija '(* (* 2 6) 5)) llama a posfija cinco veces. Predecir
; qué devuelve cada llamada, en el orden en que empiezan.
(posfija '(* (* 2 6) 5))                 ; ⇒ (2 6 * 5 *)
; La raíz junta la posfija de sus dos operandos, (2 6 *) y (5), y pone su operador al final.
(posfija '(* 2 6))                       ; ⇒ (2 6 *)
; El primer operando de la raíz: también es un producto, y su operador queda último.
(posfija 2)                              ; ⇒ (2)
; La posfija de una hoja es una lista de un elemento, para que append la pueda pegar.
(posfija 6)                              ; ⇒ (6)
; La otra hoja del producto de adentro.
(posfija 5)                              ; ⇒ (5)
; El segundo operando de la raíz es una hoja: su posfija es (5), y se pega entre (2 6 *) y el * de la raíz.
(posfija '(* (* 2 a) y))                 ; ⇒ error
; Es el árbol del libro de MacLennan, con los identificadores a e y. Para la barrera, una hoja es un número: a no lo es, así que posfija la toma como una operación y (operador 'a) es (car 'a), un error.
