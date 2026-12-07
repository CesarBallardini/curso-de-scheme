; fuentes: ML-6.24, ML-6.25, ML-6.26, ML-6.27, ML-6.28, ML-6.29
;;; propuesto
; distribuido-a-izquierda y distribuido-a-derecha, del ejercicio 3-5-16,
; con map y una lambda, sin recursión: ninguna se llama a sí misma.
; (distribuido-a-izquierda 'x '(a b)) ; ⇒ ((x a) (x b))
; (distribuido-a-derecha '(a b) 'x)   ; ⇒ ((a x) (b x))

; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  ...)

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  ...)
;;; solucion
; La lambda recibe cada elemento y de l y arma la lista (x y). x no es
; un parámetro de la lambda: es el de distribuido-a-izquierda, que la
; lambda ve porque está escrita adentro.
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (map (lambda (y) (list x y)) l))

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  (map (lambda (y) (list y x)) l))
;;; alternativa con-recursion
; Las de la sección 3.5: la misma transformación, con la recursión
; escrita a mano.
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (if (null? l)
      '()
      (cons (list x (car l))
            (distribuido-a-izquierda x (cdr l)))))

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  (if (null? l)
      '()
      (cons (list (car l) x)
            (distribuido-a-derecha (cdr l) x))))
;;; alternativa con-dos-listas
; Primero, tantas copias de x como elementos tiene l, con una lambda que
; ignora su argumento; después, map de dos listas con list.
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (map list (map (lambda (y) x) l) l))

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  (map list l (map (lambda (y) x) l)))
;;; pruebas
(probar "a izquierda" (distribuido-a-izquierda 'x '(a b)) '((x a) (x b)))
(probar "a derecha" (distribuido-a-derecha '(a b) 'x) '((a x) (b x)))
(probar "a izquierda, la vacía" (distribuido-a-izquierda 1 '()) '())
(probar "a derecha, la vacía" (distribuido-a-derecha '() 1) '())
(probar "a izquierda, con números" (distribuido-a-izquierda 0 '(1 2 3)) '((0 1) (0 2) (0 3)))
(probar "a derecha, con números" (distribuido-a-derecha '(1 2 3) 0) '((1 0) (2 0) (3 0)))
(probar "a izquierda, una lista como x" (distribuido-a-izquierda '(p q) '(1)) '(((p q) 1)))
(probar "a derecha, una lista como x" (distribuido-a-derecha '(1) '(a b)) '((1 (a b))))
(probar "a izquierda, cadenas" (distribuido-a-izquierda "té" '("con" "sin"))
        '(("té" "con") ("té" "sin")))
(probar "el largo no cambia" (length (distribuido-a-izquierda 'x '(a b c d))) 4)
(probar "cada elemento es una lista de dos" (car (distribuido-a-derecha '(m) 'n)) '(m n))
;;; contexto
(define medidas '(3 -1/2 0 7/4 -2))
(define angulos '(0 30 90 180 270))
(define cosas '(a 5 "sol"))
(define conjuntos '((a b c) (b d) (a) ()))
(define matriz '((1 2 4) (-5 1/3 10)))
(define pantalla '((#\h #\o #\space #\l #\a) (#\space #\space #\x)))
(define tablas '(((mate . 900) (yerba . 3200) (pan . 1500))
                 ((pan . 1600) (mate . 950))
                 ((yerba . 3300))))
(define palabras '((sol luna mar) (uno dos) (rojo verde azul gris)))

; sin-primero, de la sección 3.2: l sin la primera aparición de x.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; valor-de, de la sección 3.9: el valor de clave en la tabla, o
; por-omision si la clave no está.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
;;; escribir
; Cada pedido, como una sola expresión con map y una lambda.
; ? A. Cada número de medidas, más 1/2.
(map (lambda (x) (+ x 1/2)) medidas)
; MacLennan suma 0,5; con 1/2 la cuenta es exacta y el resultado se escribe igual en todas partes: (7/2 0 1/2 9/4 -3/2).
; ? B. Cada ángulo de angulos, que está en grados, pasado a radianes y
;   escrito como múltiplo de π: 90 grados son π/2, y se escribe 1/2.
(map (lambda (g) (/ g 180)) angulos)
; 180 grados son π radianes: un ángulo de g grados son g/180 veces π. Con (* g (/ pi 180)) el valor sería inexacto.
; ? C. Cada elemento de cosas en un par con él mismo: a da (a . a).
(map (lambda (x) (cons x x)) cosas)
; cons arma el par; con list sería la lista (a a), que no es lo pedido.
; ? D. Para cada número de medidas, si es no negativo.
(map (lambda (x) (>= x 0)) medidas)
; No negativo incluye al 0: (#t #f #t #t #f).
; ? E. Cada elemento de cosas como un conjunto unitario.
(map (lambda (x) (list x)) cosas)
; Un conjunto es una lista sin repetidos (sección 3.8), y el unitario de x es (x). También vale (map list cosas), sin lambda.
; ? F. Cada conjunto de conjuntos, sin el elemento a, con sin-primero.
(map (lambda (c) (sin-primero 'a c)) conjuntos)
; En un conjunto, a aparece una vez o ninguna, así que quitar la primera aparición alcanza. El que no tiene a queda igual, y el unitario (a) queda vacío.
; ? G. El recíproco de cada número de matriz, que es una lista de filas:
;   el resultado es otra matriz de la misma forma.
(map (lambda (fila) (map (lambda (x) (/ 1 x)) fila)) matriz)
; Un map por nivel: el de afuera recorre las filas, y el de adentro, los números de cada fila (como en el ejercicio 5-1-06).
; ? H. La matriz de booleanos de pantalla, que es una matriz de
;   caracteres: #t donde hay un espacio, #f donde hay otro carácter.
(map (lambda (fila) (map (lambda (c) (char=? c #\space)) fila)) pantalla)
; La misma forma que la fila anterior, con otra función adentro. char-whitespace? también reconoce el espacio, y además el tabulador y el fin de línea.
; ? I. El precio del mate en cada tabla de tablas, con valor-de; donde no
;   está, el símbolo no-hay.
(map (lambda (t) (valor-de 'mate t 'no-hay)) tablas)
; La lambda fija la clave y el valor por omisión, y recibe cada tabla: (900 950 no-hay).
;;; predecir
(map (lambda (s) (list-ref s 1)) palabras)     ; ⇒ (luna dos verde)
; list-ref cuenta desde 0: el elemento 1 es el segundo de cada lista.
(map (lambda (s) (list-ref s 0)) palabras)     ; ⇒ (sol uno rojo)
; El elemento 0 es el primero: da lo mismo que (map car palabras).
(map (lambda (s) (list-ref s 2)) palabras)     ; ⇒ error
; La segunda lista, (uno dos), no tiene elemento 2: una sola lista corta hace fallar todo el map.
