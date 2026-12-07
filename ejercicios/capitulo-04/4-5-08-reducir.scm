; fuentes: UA-P07-E2, UA06-C6-E1a, CS2500-S23-Lab5-5, PRE-4.3.3
;;; propuesto
; Las listas anidadas de este ejercicio no tienen listas vacías adentro.
; A. cadena-concatenada: las letras de los símbolos de l, a cualquier
; profundidad, de izquierda a derecha, en una sola cadena.
; simbolo-concatenado: el símbolo de esa cadena, para una l con al menos
; un símbolo.
; (cadena-concatenada '(ma (te (ri)) al)) ; ⇒ "material"
; (simbolo-concatenado '(ma (te (ri)) al)) ; ⇒ material
; B. todos-positivos-profundo?: si todos los números de l, a cualquier
; profundidad, son positivos.
; (todos-positivos-profundo? '(1 (2 (3 (-3))) 4)) ; ⇒ #f
; C. maximo-profundo: el mayor número de l, a cualquier profundidad. l no
; es vacía.
; (maximo-profundo '(3 (8 (1)) (5 (12 4)) 7)) ; ⇒ 12
; D. suma-profunda: la suma de los números de l, a cualquier profundidad.
; (suma-profunda '((1 2) (3) (4 5))) ; ⇒ 15

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> cadena
(define (cadena-concatenada l)
  ...)

; firma: (lista-de s-expresion) -> simbolo
(define (simbolo-concatenado l)
  ...)

; firma: (lista-de s-expresion) -> booleano
(define (todos-positivos-profundo? l)
  ...)

; firma: (lista-de s-expresion) -> numero
(define (maximo-profundo l)
  ...)

; firma: (lista-de s-expresion) -> numero
(define (suma-profunda l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tres preguntas de la sección. La vacía no tiene letras: "". Un
; símbolo aporta su nombre como cadena; el car y el cdr se juntan con
; string-append.
; firma: (lista-de s-expresion) -> cadena
(define (cadena-concatenada l)
  (cond ((null? l) "")
        ((atomo? (car l))
         (string-append (symbol->string (car l))
                        (cadena-concatenada (cdr l))))
        (else (string-append (cadena-concatenada (car l))
                             (cadena-concatenada (cdr l))))))

; firma: (lista-de s-expresion) -> simbolo
(define (simbolo-concatenado l)
  (string->symbol (cadena-concatenada l)))

; La vacía no tiene ningún número que no sea positivo: #t. Las partes se
; combinan con and.
; firma: (lista-de s-expresion) -> booleano
(define (todos-positivos-profundo? l)
  (cond ((null? l) #t)
        ((atomo? (car l))
         (and (> (car l) 0)
              (todos-positivos-profundo? (cdr l))))
        (else (and (todos-positivos-profundo? (car l))
                   (todos-positivos-profundo? (cdr l))))))

; La vacía no tiene máximo: el caso base es la lista de un elemento, y
; su máximo es el de ese elemento.
; firma: (lista-de s-expresion) -> numero
(define (maximo-profundo l)
  (cond ((null? (cdr l))
         (if (atomo? (car l))
             (car l)
             (maximo-profundo (car l))))
        ((atomo? (car l))
         (max (car l) (maximo-profundo (cdr l))))
        (else (max (maximo-profundo (car l))
                   (maximo-profundo (cdr l))))))

; Es cantidad-atomos, con cada número en lugar de un 1.
; firma: (lista-de s-expresion) -> numero
(define (suma-profunda l)
  (cond ((null? l) 0)
        ((atomo? (car l)) (+ (car l) (suma-profunda (cdr l))))
        (else (+ (suma-profunda (car l))
                 (suma-profunda (cdr l))))))
;;; alternativa con-aplanada
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Primero se aplana, y después se reduce una lista plana.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (aplanada l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cons (car l) (aplanada (cdr l))))
        (else (append (aplanada (car l))
                      (aplanada (cdr l))))))

; firma: (lista-de simbolo) -> (lista-de cadena)
(define (nombres l)
  (if (null? l)
      '()
      (cons (symbol->string (car l)) (nombres (cdr l)))))

; firma: (lista-de s-expresion) -> cadena
(define (cadena-concatenada l)
  (apply string-append (nombres (aplanada l))))

; firma: (lista-de s-expresion) -> simbolo
(define (simbolo-concatenado l)
  (string->symbol (cadena-concatenada l)))

; firma: (lista-de numero) -> booleano
(define (todos-positivos? l)
  (or (null? l)
      (and (> (car l) 0)
           (todos-positivos? (cdr l)))))

; firma: (lista-de s-expresion) -> booleano
(define (todos-positivos-profundo? l)
  (todos-positivos? (aplanada l)))

; firma: (lista-de s-expresion) -> numero
(define (maximo-profundo l)
  (apply max (aplanada l)))

; firma: (lista-de s-expresion) -> numero
(define (suma-profunda l)
  (apply + (aplanada l)))
;;; alternativa con-let
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> cadena
(define (cadena-concatenada l)
  (if (null? l)
      ""
      (string-append (if (atomo? (car l))
                         (symbol->string (car l))
                         (cadena-concatenada (car l)))
                     (cadena-concatenada (cdr l)))))

; firma: (lista-de s-expresion) -> simbolo
(define (simbolo-concatenado l)
  (string->symbol (cadena-concatenada l)))

; firma: (lista-de s-expresion) -> booleano
(define (todos-positivos-profundo? l)
  (or (null? l)
      (and (if (atomo? (car l))
               (> (car l) 0)
               (todos-positivos-profundo? (car l)))
           (todos-positivos-profundo? (cdr l)))))

; El valor del primer elemento se calcula una vez, con un let, y después
; se decide si queda solo o compite con el máximo del resto.
; firma: (lista-de s-expresion) -> numero
(define (maximo-profundo l)
  (let ((del-primero (if (atomo? (car l))
                         (car l)
                         (maximo-profundo (car l)))))
    (if (null? (cdr l))
        del-primero
        (max del-primero (maximo-profundo (cdr l))))))

; firma: (lista-de s-expresion) -> numero
(define (suma-profunda l)
  (if (null? l)
      0
      (+ (if (atomo? (car l))
             (car l)
             (suma-profunda (car l)))
         (suma-profunda (cdr l)))))
;;; pruebas
(probar "A: tres niveles" (cadena-concatenada '(ma (te (ri)) al)) "material")
(probar "A: la lista vacía" (cadena-concatenada '()) "")
(probar "A: una lista plana" (cadena-concatenada '(a b c)) "abc")
(probar "A: empezando con sublistas"
        (cadena-concatenada '((pa) ((ra)) (gu (as))))
        "paraguas")
(probar "A: el símbolo" (simbolo-concatenado '(ma (te (ri)) al)) 'material)
(probar "A: el símbolo de uno solo" (simbolo-concatenado '(((sol)))) 'sol)
(probar "A: es un símbolo" (symbol? (simbolo-concatenado '(a (b)))) #t)
(probar "B: uno negativo, muy adentro"
        (todos-positivos-profundo? '(1 (2 (3 (-3))) 4))
        #f)
(probar "B: todos positivos" (todos-positivos-profundo? '(1 (2 (3 (3))) 4)) #t)
(probar "B: la lista vacía" (todos-positivos-profundo? '()) #t)
(probar "B: el cero no es positivo" (todos-positivos-profundo? '((5) (0))) #f)
(probar "C: el máximo en una sublista"
        (maximo-profundo '(3 (8 (1)) (5 (12 4)) 7))
        12)
(probar "C: un solo número" (maximo-profundo '(5)) 5)
(probar "C: un solo número, envuelto" (maximo-profundo '(((9)))) 9)
(probar "C: negativos" (maximo-profundo '(-3 (-1 -7))) -1)
(probar "C: el máximo al final" (maximo-profundo '((2 (4)) 6)) 6)
(probar "D: una lista de listas" (suma-profunda '((1 2) (3) (4 5))) 15)
(probar "D: varios niveles" (suma-profunda '(1 (2 (3 (4))) 5)) 15)
(probar "D: la lista vacía" (suma-profunda '()) 0)
(probar "D: con negativos y fracciones" (suma-profunda '((1/2 -3) (1/2))) -2)
;;; clasificar
; Parte E. Las funciones de este ejercicio reducen una lista anidada a un
; solo valor. Para cada una, decidir qué da con la lista vacía y con qué
; se combinan los valores del car y del cdr.
; opciones: 0, #t, #f, "", ninguno, +, and, or, max, string-append
"El valor de la lista vacía en suma-profunda"             ; ⇒ 0
; El neutro de la suma: agregar 0 no cambia el total.
"La combinación del car y el cdr en suma-profunda"        ; ⇒ +
; Los números del car y los del cdr se suman.
"El valor de la lista vacía en todos-positivos-profundo?" ; ⇒ #t
; En la lista vacía no hay ningún número que no sea positivo. Es el neutro de and.
"La combinación del car y el cdr en todos-positivos-profundo?" ; ⇒ and
; Todos son positivos si lo son los del car y también los del cdr.
"El valor de la lista vacía en cadena-concatenada"        ; ⇒ ""
; La cadena vacía, el neutro de string-append.
"La combinación del car y el cdr en cadena-concatenada"   ; ⇒ string-append
; Las letras del car van antes que las del cdr.
"El valor de la lista vacía en maximo-profundo"           ; ⇒ ninguno
; La lista vacía no tiene un mayor número, y max no tiene neutro entre los números exactos: la función recibe listas no vacías, y su caso base es la lista de un elemento.
"La combinación del car y el cdr en maximo-profundo"      ; ⇒ max
; El mayor del car compite con el mayor del cdr.
"El valor de la lista vacía en pertenece-profundo?, del ejercicio 4-5-06" ; ⇒ #f
; En la lista vacía no hay nada: el neutro de or.
"La combinación del car y el cdr en pertenece-profundo?"  ; ⇒ or
; x está en la lista si está en el car o en el cdr. La pertenencia también es una reducción.
"La combinación del car y el cdr en cantidad-atomos, del ejemplo de la sección" ; ⇒ +
; Como en suma-profunda, pero cada átomo aporta 1 en lugar de su valor.
