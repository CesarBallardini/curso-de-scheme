; fuentes: ML-6.84, ML-6.92
;;; propuesto
; A. reduccion-por-mitades: recibe una función f de dos argumentos y una
;    lista no vacía l. Con un solo elemento, lo devuelve. Si no, parte l
;    con partida-al-medio, del ejercicio 5-6-29, reduce cada mitad de la
;    misma manera y aplica f a los dos resultados.
; B. niveles-de-reduccion: cuántos niveles de llamadas anidadas hace
;    reduccion-por-mitades con una lista no vacía l: 0 si tiene un solo
;    elemento, y si no, uno más que el mayor de los niveles de sus dos
;    mitades.
; (reduccion-por-mitades + '(1 2 3 4 10))      ; ⇒ 20
; (reduccion-por-mitades list '(1 2 3 4))      ; ⇒ ((1 2) (3 4))
; (niveles-de-reduccion '(a b c d e f g h))    ; ⇒ 3

; Del ejercicio 5-6-29, con primeros y sin-los-primeros, de la
; sección 5.3.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-al-medio l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (reduccion-por-mitades f l)
  ...)

; firma: (lista-no-vacia-de a) -> natural
(define (niveles-de-reduccion l)
  ...)
;;; solucion
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-al-medio l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

; Con dos o más elementos, las dos mitades tienen al menos uno: la
; recursión siempre recibe listas no vacías.
; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (reduccion-por-mitades f l)
  (if (null? (cdr l))
      (car l)
      (let ((mitades (partida-al-medio l)))
        (f (reduccion-por-mitades f (car mitades))
           (reduccion-por-mitades f (cdr mitades))))))

; La misma forma: un elemento no hace ninguna llamada más; si no, las
; dos mitades se reducen un nivel más abajo, y manda la más honda.
; firma: (lista-no-vacia-de a) -> natural
(define (niveles-de-reduccion l)
  (if (null? (cdr l))
      0
      (let ((mitades (partida-al-medio l)))
        (+ 1 (max (niveles-de-reduccion (car mitades))
                  (niveles-de-reduccion (cdr mitades)))))))
;;; alternativa niveles-como-reduccion
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-al-medio l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (reduccion-por-mitades f l)
  (if (null? (cdr l))
      (car l)
      (let ((mitades (partida-al-medio l)))
        (f (reduccion-por-mitades f (car mitades))
           (reduccion-por-mitades f (cdr mitades))))))

; Los niveles son ellos mismos una reducción por mitades: cada elemento
; vale 0, y cada aplicación de f suma un nivel al más hondo de los dos.
; firma: (lista-no-vacia-de a) -> natural
(define (niveles-de-reduccion l)
  (reduccion-por-mitades (lambda (izq der) (+ 1 (max izq der)))
                         (map (lambda (x) 0) l)))
;;; pruebas
(probar "A: la suma" (reduccion-por-mitades + '(1 2 3 4 10)) 20)
(probar "A: el máximo" (reduccion-por-mitades max '(3 5 1 8 6 7)) 8)
(probar "A: un solo elemento" (reduccion-por-mitades + '(42)) 42)
(probar "A: un solo elemento, sin aplicar f" (reduccion-por-mitades car '(sol)) 'sol)
(probar "A: list muestra el árbol de las cuentas" (reduccion-por-mitades list '(1 2 3 4)) '((1 2) (3 4)))
(probar "A: con un largo impar" (reduccion-por-mitades list '(1 2 3 4 5)) '((1 2) (3 (4 5))))
(probar "A: append conserva el orden" (reduccion-por-mitades append '((a) (b c) () (d))) '(a b c d))
(probar "A: cadenas" (reduccion-por-mitades string-append '("re" "du" "cir")) "reducir")
(probar "A: la resta no es asociativa: otro resultado" (reduccion-por-mitades - '(10 4 3 2)) 5)
(probar "A: la división tampoco" (reduccion-por-mitades / '(120 2 3 4)) 80)
(probar "A: dos funciones a la vez"
        (list (reduccion-por-mitades + '(9 3 1)) (reduccion-por-mitades * '(9 3 1)))
        '(13 27))
(probar "B: un elemento" (niveles-de-reduccion '(a)) 0)
(probar "B: dos elementos" (niveles-de-reduccion '(a b)) 1)
(probar "B: ocho elementos" (niveles-de-reduccion '(a b c d e f g h)) 3)
(probar "B: cinco elementos" (niveles-de-reduccion '(1 2 3 4 5)) 3)
(probar "B: mil elementos" (niveles-de-reduccion (vector->list (make-vector 1000 0))) 10)
(probar "B: 1024 elementos" (niveles-de-reduccion (vector->list (make-vector 1024 0))) 10)
(probar "B: 1025 elementos" (niveles-de-reduccion (vector->list (make-vector 1025 0))) 11)
;;; clasificar
; opciones: verdadero, falso
"Con + y una lista no vacía de números, reduccion-por-mitades da lo mismo que plegar-derecha con + y 0." ; ⇒ verdadero
; + es asociativa: el resultado no depende de cómo se agrupen las sumas, y 0 es su neutro, así que agregarlo al final tampoco cambia nada.
"Con -, reduccion-por-mitades da lo mismo que reduccion-izquierda, del ejercicio 5-6-02." ; ⇒ falso
; Con (10 4 3 2), la reducción por mitades calcula (- (- 10 4) (- 3 2)), que es 5, y por la izquierda, (- (- (- 10 4) 3) 2), que es 1. La resta no es asociativa: agrupar distinto cambia el resultado.
"Con append, que es asociativa pero no conmutativa, reduccion-por-mitades da la misma lista que plegar-derecha con append y '()." ; ⇒ verdadero
; partida-al-medio deja las mitades contiguas y en orden, así que la cuenta solo agrupa distinto, sin cambiar el orden de las listas. Para eso alcanza con que append sea asociativa.
"Con append, partir con mitades-alternadas en lugar de partida-al-medio da la misma lista." ; ⇒ falso
; Las mitades alternadas cambian el orden: con ((a) (b) (c) (d)) la cuenta sería (append (append '(a) '(c)) (append '(b) '(d))), que da (a c b d). Con mitades alternadas, f tiene que ser además conmutativa.
"Con un valor inicial v usado en cada lista de un elemento, (f v x) en lugar de x, la reducción por mitades da lo mismo que plegar-derecha con v, para toda f asociativa." ; ⇒ falso
; En el plegado, v entra una sola vez, al final. Aquí entraría una vez por cada elemento: con + y v igual a 1, cada elemento sumaría 1 de más. No hay un lugar único donde poner el valor inicial, y por eso no hay una acumulación que corresponda a la reducción por mitades.
"Si el valor inicial es el neutro de f, como 0 para + o '() para append, agregarlo donde sea no cambia el resultado." ; ⇒ verdadero
; Juntar el neutro con cualquier valor deja el valor igual, las veces que sea. Con un neutro, la reducción por mitades sí sirve para la lista vacía: devuelve el neutro.
"Si las dos mitades se redujeran a la vez, en paralelo, y partir tardara un paso, el tiempo crecería como el logaritmo del largo de la lista." ; ⇒ verdadero
; El tiempo sería el de los niveles: niveles-de-reduccion da 10 con mil elementos, y cada vez que el largo se duplica, un nivel más.
"Sin paralelo, reduccion-por-mitades aplica f menos veces que plegar-derecha." ; ⇒ falso
; Cada aplicación de f junta dos resultados en uno: de n elementos a uno hacen falta n - 1 aplicaciones, de cualquier manera que se agrupen. Además, partir la lista cuesta: partida-al-medio recorre cada mitad.
