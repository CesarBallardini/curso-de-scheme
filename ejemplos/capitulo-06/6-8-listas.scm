; fuentes: L13-ej1, ML-2.26, ML-6.17
; Inducción sobre listas: los dos casos de la demostración son los dos
; casos de la lista, la vacía y el cons. Las formas comprueban cada paso
; en un caso; la demostración vale para todas las listas.

; largo, de la sección 3.1.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; mapeo, de la sección 5.1.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; 1. largo cuenta los elementos: una lista escrita con n elementos tiene
; largo n. Una lista de n elementos es el cons del primero y de la lista
; de los otros n - 1.
(largo (list 'tala 'ceibo 'sauce))             ; ⇒ 3
(equal? (list 'tala 'ceibo 'sauce)
        (cons 'tala (list 'ceibo 'sauce)))     ; ⇒ #t

; 2. mapeo conserva el largo: (largo (mapeo f l)) = (largo l).
; El caso base, l = '():
(largo (mapeo cuadrado '()))                   ; ⇒ 0
(largo '())                                    ; ⇒ 0

; El paso, con l = (cons x r), x = 3 y r = (1 4). Cada forma es un
; renglón de la cadena de igualdades, con su justificación:
(define x 3)
(define r '(1 4))
(largo (mapeo cuadrado (cons x r)))            ; ⇒ 3
; definición de mapeo:
(largo (cons (cuadrado x) (mapeo cuadrado r))) ; ⇒ 3
; definición de largo:
(+ 1 (largo (mapeo cuadrado r)))               ; ⇒ 3
; hipótesis inductiva, (largo (mapeo cuadrado r)) = (largo r):
(+ 1 (largo r))                                ; ⇒ 3
; definición de largo, leída de derecha a izquierda:
(largo (cons x r))                             ; ⇒ 3

; 3. mapeo hace lo que promete: aplicada a una lista escrita con n
; elementos, da la lista de las imágenes, en el mismo orden.
(mapeo cuadrado (list 1 2 3))                  ; ⇒ (1 4 9)
(list (cuadrado 1) (cuadrado 2) (cuadrado 3))  ; ⇒ (1 4 9)

; 4. Las dos ecuaciones de mapeo alcanzan. mapeo-por-plegado, con
; plegar-derecha de la sección 5.6, cumple las mismas dos ecuaciones,
;   (mapeo f '())        = '()
;   (mapeo f (cons x r)) = (cons (f x) (mapeo f r)),
; y por eso, por inducción sobre la lista, da lo mismo que mapeo.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-por-plegado f l)
  (plegar-derecha (lambda (x resto) (cons (f x) resto)) '() l))

(mapeo-por-plegado cuadrado '())               ; ⇒ ()
(mapeo-por-plegado cuadrado (cons x r))        ; ⇒ (9 1 16)
(cons (cuadrado x) (mapeo-por-plegado cuadrado r)) ; ⇒ (9 1 16)

; 5. Probar en muchas listas. numeros-al-azar es la de la sección 3.7.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; listas-al-azar: una lista de cantidad listas, de largos entre 0 y 7, con
; números entre 0 y 99.
; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))

(listas-al-azar 3 2026)
; ⇒ ((28 70 85 90 46) (73 19 71 16 59 49) (73 37 52 1 60 71))

; Los dos lados de la propiedad 2, en 200 listas al azar: dan lo mismo.
(define listas (listas-al-azar 200 2026))
(equal? (map (lambda (l) (largo (mapeo cuadrado l))) listas)
        (map largo listas))                    ; ⇒ #t
