; fuentes: UA-P07-E5
;;; propuesto
; El nivel de una hoja es 1 si es un elemento de la lista, 2 si es un
; elemento de una sublista, y así, como en profundidad.
; mezcladas: dos listas de la misma forma; el resultado tiene esa forma,
; con las hojas de l1 que están en el nivel n o más arriba, y las de l2
; que están más abajo.
; (mezcladas '((a (b)) c) '((1 (2)) 3) 2) ; ⇒ ((a (2)) c)
; pares-de-hojas: las dos listas se recorren juntas; donde las dos tienen
; una hoja, va el par de las dos hojas; donde las dos tienen una
; sublista, va la lista de los pares de las sublistas; donde una tiene
; una hoja y la otra una sublista, no va nada; y termina cuando se acaba
; cualquiera de las dos.
; (pares-de-hojas '(a (b c) (d)) '((x) (y) (z))) ; ⇒ (((b . y)) ((d . z)))
; sumadas-hoja-a-hoja: dos listas de números de la misma forma; el
; resultado tiene esa forma, y cada hoja es la suma de las dos.
; (sumadas-hoja-a-hoja '(1 (2 3)) '(10 (20 30))) ; ⇒ (11 (22 33))

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) (lista-de s-expresion) natural -> (lista-de s-expresion)
(define (mezcladas l1 l2 n)
  ...)

; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (pares-de-hojas l1 l2)
  ...)

; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (sumadas-hoja-a-hoja l1 l2)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las dos listas tienen la misma forma: se pregunta por l1, y l2 se
; recorre al mismo paso. Una hoja de este nivel viene de l1 si n es al
; menos 1. Las hojas de una sublista están un nivel más abajo: para
; ellas, el límite queda un nivel más cerca, n - 1.
; firma: (lista-de s-expresion) (lista-de s-expresion) natural -> (lista-de s-expresion)
(define (mezcladas l1 l2 n)
  (cond ((null? l1) '())
        ((atomo? (car l1))
         (cons (if (>= n 1) (car l1) (car l2))
               (mezcladas (cdr l1) (cdr l2) n)))
        (else (cons (mezcladas (car l1) (car l2) (- n 1))
                    (mezcladas (cdr l1) (cdr l2) n)))))

; Las dos formas pueden diferir: cinco preguntas.
; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (pares-de-hojas l1 l2)
  (cond ((or (null? l1) (null? l2)) '())
        ((and (atomo? (car l1)) (atomo? (car l2)))
         (cons (cons (car l1) (car l2))
               (pares-de-hojas (cdr l1) (cdr l2))))
        ((or (atomo? (car l1)) (atomo? (car l2)))
         (pares-de-hojas (cdr l1) (cdr l2)))
        (else (cons (pares-de-hojas (car l1) (car l2))
                    (pares-de-hojas (cdr l1) (cdr l2))))))

; Como mezcladas, con la misma forma; en la hoja, la suma.
; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (sumadas-hoja-a-hoja l1 l2)
  (cond ((null? l1) '())
        ((atomo? (car l1))
         (cons (+ (car l1) (car l2))
               (sumadas-hoja-a-hoja (cdr l1) (cdr l2))))
        (else (cons (sumadas-hoja-a-hoja (car l1) (car l2))
                    (sumadas-hoja-a-hoja (cdr l1) (cdr l2))))))
;;; alternativa con-nivel
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; El nivel de las hojas de l1 y l2 viaja como un parámetro más: empieza
; en 1 y crece al bajar por el car.
; firma: (lista-de s-expresion) (lista-de s-expresion) natural natural -> (lista-de s-expresion)
(define (mezcladas-en-nivel l1 l2 n nivel)
  (cond ((null? l1) '())
        ((atomo? (car l1))
         (cons (if (<= nivel n) (car l1) (car l2))
               (mezcladas-en-nivel (cdr l1) (cdr l2) n nivel)))
        (else (cons (mezcladas-en-nivel (car l1) (car l2) n (+ nivel 1))
                    (mezcladas-en-nivel (cdr l1) (cdr l2) n nivel)))))

; firma: (lista-de s-expresion) (lista-de s-expresion) natural -> (lista-de s-expresion)
(define (mezcladas l1 l2 n)
  (mezcladas-en-nivel l1 l2 n 1))

; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (pares-de-hojas l1 l2)
  (cond ((or (null? l1) (null? l2)) '())
        ((and (atomo? (car l1)) (atomo? (car l2)))
         (cons (cons (car l1) (car l2))
               (pares-de-hojas (cdr l1) (cdr l2))))
        ((or (atomo? (car l1)) (atomo? (car l2)))
         (pares-de-hojas (cdr l1) (cdr l2)))
        (else (cons (pares-de-hojas (car l1) (car l2))
                    (pares-de-hojas (cdr l1) (cdr l2))))))

; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (sumadas-hoja-a-hoja l1 l2)
  (cond ((null? l1) '())
        ((atomo? (car l1))
         (cons (+ (car l1) (car l2))
               (sumadas-hoja-a-hoja (cdr l1) (cdr l2))))
        (else (cons (sumadas-hoja-a-hoja (car l1) (car l2))
                    (sumadas-hoja-a-hoja (cdr l1) (cdr l2))))))
;;; pruebas
(define cielo '(((sol luna) ((mar))) (rio) nube))
(define numeros '(((1 2) ((3))) (4) 5))
(probar "hasta el nivel 2" (mezcladas cielo numeros 2) '(((1 2) ((3))) (rio) nube))
(probar "hasta el nivel 1" (mezcladas cielo numeros 1) '(((1 2) ((3))) (4) nube))
(probar "hasta el nivel 3" (mezcladas cielo numeros 3) '(((sol luna) ((3))) (rio) nube))
(probar "ninguna de la primera" (mezcladas cielo numeros 0) numeros)
(probar "todas de la primera" (mezcladas cielo numeros 4) cielo)
(probar "al revés" (mezcladas numeros cielo 2) '(((sol luna) ((mar))) (4) 5))
(probar "listas planas" (mezcladas '(a b) '(1 2) 1) '(a b))
(probar "mezclar vacías" (mezcladas '() '() 3) '())
(probar "hojas y sublistas"
        (pares-de-hojas '(a (b c) (d)) '((x) (y) (z)))
        '(((b . y)) ((d . z))))
(probar "dos listas planas" (pares-de-hojas '(a b) '(x y)) '((a . x) (b . y)))
(probar "una sublista contra una hoja"
        (pares-de-hojas '(a (b) (c)) '(x y (z)))
        '((a . x) ((c . z))))
(probar "largos distintos" (pares-de-hojas '(a b c) '(x y)) '((a . x) (b . y)))
(probar "con la vacía" (pares-de-hojas '(a b) '()) '())
(probar "la misma forma"
        (pares-de-hojas '((1 2) 3) '((uno dos) tres))
        '(((1 . uno) (2 . dos)) (3 . tres)))
(probar "sumar anidadas"
        (sumadas-hoja-a-hoja '((1 2) 3 (4 (5))) '((10 20) 30 (40 (50))))
        '((11 22) 33 (44 (55))))
(probar "sumar planas" (sumadas-hoja-a-hoja '(1 2 3) '(4 5 6)) '(5 7 9))
(probar "sumar con negativos y fracciones"
        (sumadas-hoja-a-hoja '((1/2) -3) '((1/2) 3))
        '((1) 0))
(probar "sumar vacías" (sumadas-hoja-a-hoja '() '()) '())
;;; clasificar
; opciones: de la primera, de la segunda
; Con l1 = (((sol luna) ((mar))) (rio) nube), l2 = (((1 2) ((3))) (4) 5) y n = 2, ¿de qué lista viene cada hoja del resultado?
"La hoja que ocupa el lugar de nube." ; ⇒ de la primera
; nube es un elemento de la lista: está en el nivel 1, que no pasa de 2.
"La hoja que ocupa el lugar de rio." ; ⇒ de la primera
; rio está adentro de una sublista: nivel 2, el límite.
"La hoja que ocupa el lugar de sol." ; ⇒ de la segunda
; sol está dos sublistas adentro: nivel 3. En su lugar va el 1.
"La hoja que ocupa el lugar de mar." ; ⇒ de la segunda
; mar está en el nivel 4. En su lugar va el 3.
