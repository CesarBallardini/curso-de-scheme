; fuentes: FA02-P1-10
;;; propuesto
; El histograma del ejercicio 3-9-30 es una lista de casilleros, cada
; uno con una etiqueta y una cuenta. El tipo abstracto (casillero,
; casillero-etiqueta, casillero-cuenta), histograma-de y sin-primero
; (3.2) ya están escritos.
; casillero-mayor: el casillero de cuenta más grande de un histograma
; no vacío; si empatan, el primero.
; ordenado-por-cuenta: los casilleros de la cuenta mayor a la menor, por
; selección; los que empatan, en el orden del histograma.
; comparaciones-de-casillero-mayor y comparaciones-de-ordenado-por-cuenta:
; cuántas comparaciones entre dos cuentas hace cada una.
; (ordenado-por-cuenta (histograma-de frutas votos))
; ⇒ ((uva . 4) (pera . 3) (kiwi . 1) (manzana . 0))

; firma: simbolo natural -> casillero
(define (casillero etiqueta cuenta)
  (cons etiqueta cuenta))

; firma: casillero -> simbolo
(define (casillero-etiqueta c)
  (car c))

; firma: casillero -> natural
(define (casillero-cuenta c)
  (cdr c))

; firma: (lista-de simbolo) -> (lista-de casillero)
(define (histograma-en-cero etiquetas)
  (if (null? etiquetas)
      '()
      (cons (casillero (car etiquetas) 0)
            (histograma-en-cero (cdr etiquetas)))))

; firma: simbolo (lista-de casillero) -> (lista-de casillero)
(define (incrementado etiqueta histograma)
  (cond ((null? histograma) (list (casillero etiqueta 1)))
        ((equal? (casillero-etiqueta (car histograma)) etiqueta)
         (cons (casillero etiqueta (+ 1 (casillero-cuenta (car histograma))))
               (cdr histograma)))
        (else (cons (car histograma)
                    (incrementado etiqueta (cdr histograma))))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de casillero)
(define (histograma-de etiquetas datos)
  (if (null? datos)
      (histograma-en-cero etiquetas)
      (incrementado (car datos) (histograma-de etiquetas (cdr datos)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define frutas '(manzana pera uva kiwi))
(define votos '(uva pera uva kiwi pera uva pera uva))

; firma: (lista-no-vacia-de casillero) -> casillero
(define (casillero-mayor histograma)
  ...)

; firma: (lista-de casillero) -> (lista-de casillero)
(define (ordenado-por-cuenta histograma)
  ...)

; firma: (lista-no-vacia-de casillero) -> natural
(define (comparaciones-de-casillero-mayor histograma)
  ...)

; firma: (lista-de casillero) -> natural
(define (comparaciones-de-ordenado-por-cuenta histograma)
  ...)
;;; solucion
; firma: simbolo natural -> casillero
(define (casillero etiqueta cuenta)
  (cons etiqueta cuenta))

; firma: casillero -> simbolo
(define (casillero-etiqueta c)
  (car c))

; firma: casillero -> natural
(define (casillero-cuenta c)
  (cdr c))

; firma: (lista-de simbolo) -> (lista-de casillero)
(define (histograma-en-cero etiquetas)
  (if (null? etiquetas)
      '()
      (cons (casillero (car etiquetas) 0)
            (histograma-en-cero (cdr etiquetas)))))

; firma: simbolo (lista-de casillero) -> (lista-de casillero)
(define (incrementado etiqueta histograma)
  (cond ((null? histograma) (list (casillero etiqueta 1)))
        ((equal? (casillero-etiqueta (car histograma)) etiqueta)
         (cons (casillero etiqueta (+ 1 (casillero-cuenta (car histograma))))
               (cdr histograma)))
        (else (cons (car histograma)
                    (incrementado etiqueta (cdr histograma))))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de casillero)
(define (histograma-de etiquetas datos)
  (if (null? datos)
      (histograma-en-cero etiquetas)
      (incrementado (car datos) (histograma-de etiquetas (cdr datos)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define frutas '(manzana pera uva kiwi))
(define votos '(uva pera uva kiwi pera uva pera uva))

; El molde «máximo», como minimo de la sección 3.4: el primero contra el
; mayor del resto. Solo si el del resto es estrictamente mayor gana él:
; en un empate queda el primero.
; firma: (lista-no-vacia-de casillero) -> casillero
(define (casillero-mayor histograma)
  (if (null? (cdr histograma))
      (car histograma)
      (let ((del-resto (casillero-mayor (cdr histograma))))
        (if (> (casillero-cuenta del-resto) (casillero-cuenta (car histograma)))
            del-resto
            (car histograma)))))

; ordenada-por-seleccion del ejercicio 3-6-24, con el mayor en lugar del
; mínimo.
; firma: (lista-de casillero) -> (lista-de casillero)
(define (ordenado-por-cuenta histograma)
  (if (null? histograma)
      '()
      (let ((mayor (casillero-mayor histograma)))
        (cons mayor (ordenado-por-cuenta (sin-primero mayor histograma))))))

; Un casillero solo no se compara; si no, un > más las del resto.
; firma: (lista-no-vacia-de casillero) -> natural
(define (comparaciones-de-casillero-mayor histograma)
  (if (null? (cdr histograma))
      0
      (+ 1 (comparaciones-de-casillero-mayor (cdr histograma)))))

; Las de buscar el mayor, más las de ordenar lo que queda sin él.
; firma: (lista-de casillero) -> natural
(define (comparaciones-de-ordenado-por-cuenta histograma)
  (if (null? histograma)
      0
      (+ (comparaciones-de-casillero-mayor histograma)
         (comparaciones-de-ordenado-por-cuenta
          (sin-primero (casillero-mayor histograma) histograma)))))
;;; alternativa con-el-mejor-hasta-ahora
; firma: simbolo natural -> casillero
(define (casillero etiqueta cuenta)
  (cons etiqueta cuenta))

; firma: casillero -> simbolo
(define (casillero-etiqueta c)
  (car c))

; firma: casillero -> natural
(define (casillero-cuenta c)
  (cdr c))

; firma: (lista-de simbolo) -> (lista-de casillero)
(define (histograma-en-cero etiquetas)
  (if (null? etiquetas)
      '()
      (cons (casillero (car etiquetas) 0)
            (histograma-en-cero (cdr etiquetas)))))

; firma: simbolo (lista-de casillero) -> (lista-de casillero)
(define (incrementado etiqueta histograma)
  (cond ((null? histograma) (list (casillero etiqueta 1)))
        ((equal? (casillero-etiqueta (car histograma)) etiqueta)
         (cons (casillero etiqueta (+ 1 (casillero-cuenta (car histograma))))
               (cdr histograma)))
        (else (cons (car histograma)
                    (incrementado etiqueta (cdr histograma))))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de casillero)
(define (histograma-de etiquetas datos)
  (if (null? datos)
      (histograma-en-cero etiquetas)
      (incrementado (car datos) (histograma-de etiquetas (cdr datos)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define frutas '(manzana pera uva kiwi))
(define votos '(uva pera uva kiwi pera uva pera uva))

; mayor-desde: el mayor entre mejor y los casilleros de resto. El
; acumulador guarda el mejor visto, y solo uno estrictamente mayor lo
; reemplaza.
; firma: casillero (lista-de casillero) -> casillero
(define (mayor-desde mejor resto)
  (cond ((null? resto) mejor)
        ((> (casillero-cuenta (car resto)) (casillero-cuenta mejor))
         (mayor-desde (car resto) (cdr resto)))
        (else (mayor-desde mejor (cdr resto)))))

; firma: (lista-no-vacia-de casillero) -> casillero
(define (casillero-mayor histograma)
  (mayor-desde (car histograma) (cdr histograma)))

; firma: (lista-de casillero) -> (lista-de casillero)
(define (ordenado-por-cuenta histograma)
  (if (null? histograma)
      '()
      (let ((mayor (casillero-mayor histograma)))
        (cons mayor (ordenado-por-cuenta (sin-primero mayor histograma))))))

; Una comparación por cada casillero del resto: el largo menos uno.
; firma: (lista-no-vacia-de casillero) -> natural
(define (comparaciones-de-casillero-mayor histograma)
  (- (length histograma) 1))

; La suma 0 + 1 + ... + (n - 1).
; firma: (lista-de casillero) -> natural
(define (comparaciones-de-ordenado-por-cuenta histograma)
  (let ((n (length histograma)))
    (quotient (* n (- n 1)) 2)))
;;; pruebas
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; histograma-de-prueba: n casilleros c1, c2, ..., con cuentas que se
; repiten de a cinco valores.
; firma: natural -> (lista-de casillero)
(define (histograma-de-prueba n)
  (map (lambda (k)
         (casillero (string->symbol (string-append "c" (number->string k)))
                    (remainder (* k 7) 5)))
       (intervalo 1 n)))

; firma: casillero casillero -> booleano
(define (mas-votado? a b)
  (> (casillero-cuenta a) (casillero-cuenta b)))

(probar "del ejemplo"
        (ordenado-por-cuenta (histograma-de frutas votos))
        '((uva . 4) (pera . 3) (kiwi . 1) (manzana . 0)))
(probar "el mayor" (casillero-mayor (histograma-de frutas votos)) '(uva . 4))
(probar "empate: el primero"
        (casillero-mayor (list (casillero 'a 2) (casillero 'b 5) (casillero 'c 5)))
        '(b . 5))
(probar "el histograma vacío" (ordenado-por-cuenta '()) '())
(probar "empates en el orden del histograma"
        (ordenado-por-cuenta (list (casillero 'a 1) (casillero 'b 3) (casillero 'c 1) (casillero 'd 3)))
        '((b . 3) (d . 3) (a . 1) (c . 1)))
(probar "como sort, que también conserva el orden de los empates"
        (ordenado-por-cuenta (histograma-de-prueba 30))
        (sort (histograma-de-prueba 30) mas-votado?))
(probar "el primero del ordenado es el mayor"
        (car (ordenado-por-cuenta (histograma-de-prueba 17)))
        (casillero-mayor (histograma-de-prueba 17)))
(probar "el mayor: n - 1 comparaciones"
        (map (lambda (n) (comparaciones-de-casillero-mayor (histograma-de-prueba n))) '(1 2 10 40))
        '(0 1 9 39))
(probar "ordenar: n(n - 1)/2 comparaciones"
        (map (lambda (n) (comparaciones-de-ordenado-por-cuenta (histograma-de-prueba n)))
             '(0 1 2 4 10 40))
        (map (lambda (n) (quotient (* n (- n 1)) 2)) '(0 1 2 4 10 40)))
(probar "las mismas con cualquier orden"
        (list (comparaciones-de-ordenado-por-cuenta (histograma-de-prueba 12))
              (comparaciones-de-ordenado-por-cuenta (sort (histograma-de-prueba 12) mas-votado?)))
        '(66 66))
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las comparaciones de casillero-mayor, con n casilleros." ; ⇒ lineal
; n - 1: cada casillero, salvo uno, se compara una vez.
"Las comparaciones de ordenado-por-cuenta, con n casilleros." ; ⇒ cuadrático
; (n - 1) + (n - 2) + ... + 0 = n(n - 1)/2, con cualquier orden de los casilleros.
"Las comparaciones de ordenado-por-cuenta, con n casilleros que ya vienen ordenados." ; ⇒ cuadrático
; La selección no aprovecha el orden: busca el mayor entre todos los que quedan igual.
"Las comparaciones de ordenado-por-cuenta, con un histograma de 26 letras y un texto de n letras." ; ⇒ constante
; Ordenar no mira los datos, solo los casilleros: 26 · 25/2 = 325 comparaciones, sea cual sea el texto. Lo que crece con n es armar el histograma.
