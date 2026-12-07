; fuentes: ML-6.21, HtDP2e-ej-506
;;; propuesto
; mapeo-de-cola da lo mismo que mapeo (★ 5-1-01), pero con un proceso
; iterativo, como los de la sección 3.7:
; - mapeo-invertido-sobre: los valores de f en cada elemento de l, al
;   revés, delante de hechos, con la llamada recursiva en cola.
;   Invariante: (mapeo-invertido-sobre f l hechos) =
;               (append (reverse (mapeo f l)) hechos)
; - mapeo-de-cola: con mapeo-invertido-sobre y reverse.
; (mapeo-invertido-sobre - '(1 2 3) '(0)) ; ⇒ (-3 -2 -1 0)
; (mapeo-de-cola - '(1 2 3)) ; ⇒ (-1 -2 -3)

; firma: (a -> b) (lista-de a) (lista-de b) -> (lista-de b)
(define (mapeo-invertido-sobre f l hechos)
  ...)

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-cola f l)
  ...)
;;; solucion
; firma: (a -> b) (lista-de a) (lista-de b) -> (lista-de b)
(define (mapeo-invertido-sobre f l hechos)
  (if (null? l)
      hechos
      (mapeo-invertido-sobre f (cdr l) (cons (f (car l)) hechos))))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-cola f l)
  (reverse (mapeo-invertido-sobre f l '())))
;;; alternativa con-let-nombrado
; El auxiliar dentro de mapeo-de-cola, como un let con nombre (sección
; 3.7): ve a f sin recibirla. invertida-sobre, de la sección 3.7, hace
; la vuelta final, también con un proceso iterativo.
; firma: (a -> b) (lista-de a) (lista-de b) -> (lista-de b)
(define (mapeo-invertido-sobre f l hechos)
  (if (null? l)
      hechos
      (mapeo-invertido-sobre f (cdr l) (cons (f (car l)) hechos))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-cola f l)
  (let recorrido ((resto l) (hechos '()))
    (if (null? resto)
        (invertida-sobre hechos '())
        (recorrido (cdr resto) (cons (f (car resto)) hechos)))))
;;; pruebas
(define (desde-uno-sobre n hechos)
  (if (= n 0)
      hechos
      (desde-uno-sobre (- n 1) (cons n hechos))))
(define larga (desde-uno-sobre 100000 '()))
(probar "al revés, delante de hechos" (mapeo-invertido-sobre - '(1 2 3) '(0)) '(-3 -2 -1 0))
(probar "al revés, la vacía" (mapeo-invertido-sobre abs '() '(x)) '(x))
(probar "al revés, el invariante"
        (mapeo-invertido-sobre (lambda (x) (* 10 x)) '(4 5) '(1 2))
        (append (reverse (map (lambda (x) (* 10 x)) '(4 5))) '(1 2)))
(probar "en orden" (mapeo-de-cola - '(1 2 3)) '(-1 -2 -3))
(probar "la vacía" (mapeo-de-cola abs '()) '())
(probar "un elemento" (mapeo-de-cola car '((a b))) '(a))
(probar "una lambda" (mapeo-de-cola (lambda (x) (* x 10)) '(1 2 3)) '(10 20 30))
(probar "de números a booleanos" (mapeo-de-cola even? '(1 2 3 4)) '(#f #t #f #t))
(probar "lo mismo que map" (mapeo-de-cola length '((a) () (b c))) (map length '((a) () (b c))))
(probar "una lista larga, el primero" (car (mapeo-de-cola - larga)) -1)
(probar "una lista larga, el largo" (length (mapeo-de-cola - larga)) 100000)
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera mapeo-de-cola?"           ; ⇒ iterativo
; mapeo-invertido-sobre llama a sí misma en cola, y reverse también recorre con un proceso iterativo: nada queda pendiente.
"¿Qué proceso genera mapeo, el de 5-1-01?"     ; ⇒ recursivo
; Cada (f (car l)) espera, como primer argumento de cons, el mapeo del resto.
;;; clasificar
; opciones: n, n + 1, 2n, n²
"Con una lista de n elementos, ¿cuántos cons hace mapeo?" ; ⇒ n
; Uno por elemento: el que pone (f (car l)) delante del mapeo del resto.
"¿Cuántos cons hace mapeo-de-cola, contando los de reverse?" ; ⇒ 2n
; n para llenar el acumulador y n más para darlo vuelta.
"¿Cuántas veces aplica f mapeo-de-cola?"       ; ⇒ n
; Una por elemento, igual que mapeo: la vuelta final no aplica f.
"¿Cuántas llamadas a mapeo-invertido-sobre hace mapeo-de-cola?" ; ⇒ n + 1
; Una por elemento, y la última con la lista vacía, que devuelve hechos.
