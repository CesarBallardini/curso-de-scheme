; fuentes: ML-6.87, ML-6.90, HtDP2e-ej-272, HtDP2e-ej-290, FRBA-G4-OSL19..21, CS2500-S23-HW9-4, MITP-ps5adv-Pre1, WFM-ej-instancias-plegar, WFM-ej-concatenar-plegar
; Cada fila pide una expresión con un plegado, sin definir funciones
; nuevas: las del contexto alcanzan, con alguna lambda.
;;; contexto
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; pertenece?, de la sección 3.2.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; lado-a-lado, del ejemplo 5-5-colchas: dos imágenes de la misma altura,
; renglón por renglón.
; firma: (lista-de cadena) (lista-de cadena) -> (lista-de cadena)
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(define numeros '(6 2 9 4))
(define respuestas '(#t #t #f #t))
(define listas '((a b) () (c) (d e f)))
(define palabras '("de" "sa" "rro" "llo"))
(define letras '(r o m a))
(define s '(7 2 5))
(define t '(1 3 5 7))
(define imagenes '(("#." ".#") ("##" "..") (".." "##")))
;;; escribir
; ? La suma de numeros.
(plegar-derecha + 0 numeros)
; Las dos cosas que cambian respecto de la recursión de la sección 3.4: la vacía vale 0 y la cuenta es +. Por la izquierda da lo mismo: + es asociativa y 0 es su neutro de los dos lados.
; ? El producto de numeros.
(plegar-derecha * 1 numeros)
; Con 0 como valor inicial, el producto daría 0: el valor de la vacía tiene que ser el neutro de la cuenta.
; ? Si todos los valores de respuestas son verdaderos.
(plegar-derecha (lambda (a b) (and a b)) #t respuestas)
; and es una forma especial, no un procedimiento: no se puede pasar como argumento, y la lambda la envuelve. La vacía da #t: ninguno es falso.
; ? Si alguno de los valores de respuestas es verdadero.
(plegar-derecha (lambda (a b) (or a b)) #f respuestas)
; La pareja de la anterior: or, con #f para la vacía.
; ? Todas las listas de listas, unidas en una sola.
(plegar-derecha append '() listas)
; append recibe la primera lista y lo que dio el resto: el orden que pide plegar-derecha. Es la unión del ejemplo de la sección.
; ? Todas las cadenas de palabras, unidas en una sola.
(plegar-derecha string-append "" palabras)
; Es pegadas, del ejercicio 3-4-09, sin recursión propia: la cadena vacía es el neutro de string-append.
; ? La concatenación de (a b c) con (d e), con un plegado y cons.
(plegar-derecha cons '(d e) '(a b c))
; Cada cons de la primera lista se rearma igual, y la vacía del final se cambia por la segunda lista: es concatenada, de la sección 3.3.
; ? Si cada elemento de s está en t: si s es un subconjunto de t.
(plegar-derecha (lambda (x resto) (and (pertenece? x t) resto)) #t s)
; El 2 de s no está en t. MacLennan lo escribe como la conjunción de las preguntas «¿está en t?», una por elemento: map de la pregunta y después el plegado con and.
; ? Las diferencias alternadas de numeros: 6 − 2 + 9 − 4.
(plegar-derecha - 0 numeros)
; Por la derecha, 6 − (2 − (9 − (4 − 0))): cada resta anidada cambia el signo de lo que sigue, y los signos se alternan.
; ? Los elementos de letras en el orden inverso.
(plegar-izquierda (lambda (hechos x) (cons x hechos)) '() letras)
; Por la izquierda, cada letra va delante de las ya pasadas. La lambda da vuelta los argumentos de cons, porque plegar-izquierda le pasa lo acumulado primero.
; ? La dispersión de numeros: el mayor menos el menor.
(- (plegar-izquierda max (car numeros) (cdr numeros))
   (plegar-izquierda min (car numeros) (cdr numeros)))
; El mayor y el menor no tienen un buen valor para la lista vacía: el primero es el valor de partida. 9 − 2.
; ? La suma de los cuadrados de numeros, con map y un plegado.
(plegar-derecha + 0 (map (lambda (x) (* x x)) numeros))
; Primero se transforma cada número y después se suma: una tubería de la sección 5.5, con el plegado al final.
; ? La unión de s y t sin repetidos: los elementos de s que no están en t, en su orden, delante de t.
(plegar-derecha (lambda (x resto) (if (pertenece? x resto) resto (cons x resto))) t s)
; El valor inicial es t, y cada elemento de s se agrega solo si no está en lo que ya se armó. (append s t) repetiría el 7 y el 5.
; ? Las tres imágenes de imagenes, una al lado de la otra.
(plegar-izquierda lado-a-lado (car imagenes) (cdr imagenes))
; Sin valor inicial: la primera imagen es el valor de partida. Con plegar-derecha y la imagen vacía de dos renglones, '("" ""), da lo mismo.
;;; clasificar
; Este procedimiento se define con un plegado:
; (define (misterio l)
;   (plegar-derecha (lambda (x r) (if (> x 0) (+ x r) r)) 0 l))
; opciones: cuenta los positivos, suma los positivos, el mayor de los positivos, la lista de los positivos
"Qué devuelve misterio"                        ; ⇒ suma los positivos
; Un positivo se suma a lo que dio el resto, y los demás se saltean. Para contarlos, la lambda sumaría 1 en lugar de x: (+ 1 r).
