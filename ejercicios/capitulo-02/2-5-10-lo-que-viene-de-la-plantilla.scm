; fuentes: COMP210-S03-Ex1-1
; Dos funciones sobre naturales, escritas con la plantilla de dos
; preguntas. Predecir dos valores de cada una, y después decidir, para cada
; parte del código, si viene de la plantilla (sería igual en cualquier
; función sobre naturales) o de esta función (es lo que la distingue).
;;; contexto
; La suma de los primeros n impares: 1 + 3 + ... + (2n - 1).
(define (suma-de-impares n)
  (cond ((zero? n) 0)
        (else (+ (- (* 2 n) 1) (suma-de-impares (- n 1))))))

; La lista de los naturales de n a 1, de mayor a menor.
(define (cuenta-regresiva n)
  (cond ((zero? n) '())
        (else (cons n (cuenta-regresiva (- n 1))))))
;;; predecir
(suma-de-impares 4)                            ; ⇒ 16
; 7 + 5 + 3 + 1. La suma de los primeros n impares es n al cuadrado.
(suma-de-impares 0)                            ; ⇒ 0
; El caso base: la suma de ningún impar.
(cuenta-regresiva 3)                           ; ⇒ (3 2 1)
; (cons 3 (cons 2 (cons 1 '()))).
(cuenta-regresiva 0)                           ; ⇒ ()
; El caso base: la lista vacía.
;;; clasificar
; Para cada parte, de dónde viene.
; opciones: de la plantilla, de esta función
"La pregunta (zero? n) de suma-de-impares."     ; ⇒ de la plantilla
; Un natural es 0 o un sucesor: toda función sobre naturales pregunta primero si es 0.
"El 0 que devuelve suma-de-impares en el caso base." ; ⇒ de esta función
; La plantilla deja ese lugar vacío. 0 es el neutro de la suma, que es la operación de esta función.
"El else de suma-de-impares."                   ; ⇒ de la plantilla
; La segunda forma del dato, el sucesor, es todo lo que no es 0.
"La llamada (suma-de-impares (- n 1))."          ; ⇒ de la plantilla
; La plantilla ya trae la llamada con el predecesor: solo cambia el nombre de la función.
"La cuenta (- (* 2 n) 1), el impar número n."   ; ⇒ de esta función
; Es lo que la capa de n agrega a la suma de las anteriores.
"El + que combina el impar con la llamada."     ; ⇒ de esta función
; Cómo se combina es lo que distingue a cada función.
"El '() que devuelve cuenta-regresiva en el caso base." ; ⇒ de esta función
; La lista vacía es el resultado de esta función para 0; otra función devolvería otra cosa.
"El (- n 1) de cuenta-regresiva."               ; ⇒ de la plantilla
; El predecesor es la única manera de llegar al natural más chico, en cualquier función.
"El cons que combina n con la llamada."          ; ⇒ de esta función
; cons arma una lista: es la combinación de esta función.
