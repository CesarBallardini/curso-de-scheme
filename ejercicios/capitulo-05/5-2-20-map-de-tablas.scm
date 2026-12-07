; fuentes: ML-6.30, ML-6.31, ML-6.32
;;; propuesto
; Una tabla de la sección 3.9 es una función finita, pero no es un
; procedimiento: es una lista de pares, y no se puede aplicar ni pasar a
; map como función. valor-de, de la sección 3.9, ya está escrita.
; A. valores-de: la lista de los valores de cada clave de claves en la
;    tabla, con por-omision para las claves que no están. Con map.
; B. funcion-de-tabla: el procedimiento de un argumento que a cada clave
;    le hace corresponder su valor en la tabla, o por-omision.
; C. mapeo-de-tabla: el procedimiento que recibe una lista de claves y
;    devuelve la lista de sus valores en la tabla (o por-omision). Es lo
;    que map hace con un procedimiento, hecho para una tabla.
; D. seleccion-de: el procedimiento que recibe una lista de posiciones
;    de l (desde 0, como list-ref) y devuelve los elementos de l que
;    están en esas posiciones, en el orden de las posiciones.
; (valores-de '(pan sal) '((pan . 1200) (te . 900)) 0) ; ⇒ (1200 0)
; ((mapeo-de-tabla '((pan . 1200) (te . 900)) 0) '(te te)) ; ⇒ (900 900)
; ((seleccion-de '(a b c d)) '(2 0)) ; ⇒ (c a)

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (lista-de c) (tabla-de c v) v -> (lista-de v)
(define (valores-de claves tabla por-omision)
  ...)

; firma: (tabla-de c v) v -> (c -> v)
(define (funcion-de-tabla tabla por-omision)
  ...)

; firma: (tabla-de c v) v -> ((lista-de c) -> (lista-de v))
(define (mapeo-de-tabla tabla por-omision)
  ...)

; firma: (lista-de a) -> ((lista-de natural) -> (lista-de a))
(define (seleccion-de l)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; La lambda convierte la búsqueda de tres argumentos en una función de
; uno, la clave, que es lo que map aplica.
; firma: (lista-de c) (tabla-de c v) v -> (lista-de v)
(define (valores-de claves tabla por-omision)
  (map (lambda (clave) (valor-de clave tabla por-omision)) claves))

; La misma lambda, devuelta en lugar de pasada a map.
; firma: (tabla-de c v) v -> (c -> v)
(define (funcion-de-tabla tabla por-omision)
  (lambda (clave) (valor-de clave tabla por-omision)))

; firma: (tabla-de c v) v -> ((lista-de c) -> (lista-de v))
(define (mapeo-de-tabla tabla por-omision)
  (lambda (claves) (map (funcion-de-tabla tabla por-omision) claves)))

; Una lista es una función finita de las posiciones en los elementos:
; list-ref la aplica.
; firma: (lista-de a) -> ((lista-de natural) -> (lista-de a))
(define (seleccion-de l)
  (lambda (posiciones)
    (map (lambda (i) (list-ref l i)) posiciones)))
;;; alternativa por-tabla
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (tabla-de c v) v -> (c -> v)
(define (funcion-de-tabla tabla por-omision)
  (lambda (clave) (valor-de clave tabla por-omision)))

; valores-de es mapeo-de-tabla aplicada a las claves.
; firma: (tabla-de c v) v -> ((lista-de c) -> (lista-de v))
(define (mapeo-de-tabla tabla por-omision)
  (lambda (claves) (map (funcion-de-tabla tabla por-omision) claves)))

; firma: (lista-de c) (tabla-de c v) v -> (lista-de v)
(define (valores-de claves tabla por-omision)
  ((mapeo-de-tabla tabla por-omision) claves))

; intervalo, de la sección 3.6: los enteros de m a n.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; La lista, escrita como tabla: el par (i . elemento) de cada posición.
; Entonces seleccion-de es mapeo-de-tabla de esa tabla.
; firma: (lista-de a) -> ((lista-de natural) -> (lista-de a))
(define (seleccion-de l)
  (mapeo-de-tabla (map cons (intervalo 0 (- (length l) 1)) l) #f))
;;; pruebas
(define precios '((pan . 1200) (leche . 1500) (yerba . 4300) (fideos . 1100)))

(probar "A: dos claves" (valores-de '(pan fideos) precios 0) '(1200 1100))
(probar "A: una que no está" (valores-de '(leche cafe) precios 0) '(1500 0))
(probar "A: otro valor por omisión" (valores-de '(cafe) precios 'sin-precio) '(sin-precio))
(probar "A: ninguna clave" (valores-de '() precios 0) '())
(probar "A: claves repetidas" (valores-de '(yerba yerba) precios 0) '(4300 4300))
(probar "A: claves que son cadenas"
        (valores-de '("Parana" "Rosario") '(("Rosario" . 3) ("Parana" . 2)) 0) '(2 3))
(probar "B: es un procedimiento" (procedure? (funcion-de-tabla precios 0)) #t)
(probar "B: aplicada a una clave" ((funcion-de-tabla precios 0) 'yerba) 4300)
(probar "B: a una que no está" ((funcion-de-tabla precios -1) 'cafe) -1)
(probar "B: pasada a map" (map (funcion-de-tabla '((1 . uno) (2 . dos)) 'otro) '(2 3 1))
        '(dos otro uno))
(probar "C: es un procedimiento" (procedure? (mapeo-de-tabla precios 0)) #t)
(probar "C: el ejemplo" ((mapeo-de-tabla '((pan . 1200) (te . 900)) 0) '(te te)) '(900 900))
(probar "C: el carrito"
        ((mapeo-de-tabla precios 0) '(leche pan pan fideos)) '(1500 1200 1200 1100))
(probar "C: el total del carrito"
        (apply + ((mapeo-de-tabla precios 0) '(leche pan pan fideos))) 5000)
(probar "C: la misma función, dos listas"
        (let ((dias (mapeo-de-tabla '((1 . 31) (2 . 28) (4 . 30)) 'sin-dato)))
          (list (dias '(1 2)) (dias '(4 13))))
        '((31 28) (30 sin-dato)))
(probar "D: es un procedimiento" (procedure? (seleccion-de '(a b))) #t)
(probar "D: el ejemplo" ((seleccion-de '(a b c d)) '(2 0)) '(c a))
(probar "D: al revés" ((seleccion-de '(a b c d)) '(3 2 1 0)) '(d c b a))
(probar "D: repetidas" ((seleccion-de '("sol" "luna")) '(1 1 0)) '("luna" "luna" "sol"))
(probar "D: ninguna posición" ((seleccion-de '(a b c)) '()) '())
(probar "D: dos columnas de cada fila"
        (map (lambda (fila) ((seleccion-de fila) '(0 2)))
             '((ana 20 rosario) (bruno 31 parana)))
        '((ana rosario) (bruno parana)))
;;; contexto
; valor-de, de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
(define precios '((pan . 1200) (leche . 1500) (yerba . 4300) (fideos . 1100)))
;;; predecir
(valor-de 'yerba precios 0)                    ; ⇒ 4300
; La tabla aplicada a una clave, por medio de valor-de.
(procedure? precios)                           ; ⇒ #f
; precios es una lista de pares: un dato, no un procedimiento.
(precios 'yerba)                               ; ⇒ error
; En el lugar del operador va una lista, y una lista no se puede aplicar.
(map precios '(pan leche))                     ; ⇒ error
; map aplica su primer argumento a cada elemento, y ese argumento tiene que ser un procedimiento. Es el mismo error de la fila anterior.
(map (lambda (x) (valor-de x precios 0)) '(pan leche))
                                               ; ⇒ (1200 1500)
; La lambda es un procedimiento de un argumento que busca en la tabla: es lo que map necesita.
((lambda (x) (valor-de x precios 0)) 'cafe)    ; ⇒ 0
; La misma lambda, aplicada en el lugar a una clave que no está: da el valor por omisión.
(map car precios)                              ; ⇒ (pan leche yerba fideos)
; map sí recorre la tabla, que es una lista: car de cada par da las claves.
(map cdr precios)                              ; ⇒ (1200 1500 4300 1100)
; Y cdr de cada par, los valores.
