; fuentes: 61A-H4.4, CA-7.4, FT96-PS3-T, DP-ej-funcion-como-arreglo, DP-Q4.1-12
; Con un acumulador, una lista armada con cons sale al revés.

; cuadrados (sección 3.5): recursivo, deja un cons pendiente por elemento.
; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l))
            (cuadrados (cdr l)))))

(cuadrados '(1 2 3))                           ; ⇒ (1 4 9)

; El primer intento con acumulador: cada cuadrado va delante de los ya
; hechos. Invariante: el resultado es la lista de los cuadrados de l, al
; revés, delante de hechos.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (cuadrados-invertidos-sobre l hechos)
  (if (null? l)
      hechos
      (cuadrados-invertidos-sobre (cdr l)
                                  (cons (* (car l) (car l)) hechos))))

(cuadrados-invertidos-sobre '(1 2 3) '())      ; ⇒ (9 4 1)

; La traza: el 1 entra primero al acumulador y queda al fondo.
(cuadrados-invertidos-sobre '(2 3) '(1))       ; ⇒ (9 4 1)
(cuadrados-invertidos-sobre '(3) '(4 1))       ; ⇒ (9 4 1)
(cuadrados-invertidos-sobre '() '(9 4 1))      ; ⇒ (9 4 1)

; La corrección inmediata, dar vuelta los argumentos de cons, no arma una
; lista:
; cada par tiene el acumulador en el car y el cuadrado en el cdr.
; firma: (lista-de numero) objeto -> objeto
(define (cuadrados-mal-arreglados l hechos)
  (if (null? l)
      hechos
      (cuadrados-mal-arreglados (cdr l)
                                (cons hechos (* (car l) (car l))))))

(cuadrados-mal-arreglados '(1 2 3) '())        ; ⇒ (((() . 1) . 4) . 9)
(list? (cuadrados-mal-arreglados '(1 2 3) '())) ; ⇒ #f

; Una salida: invertir al final. invertida, el ★ 3-7-01, lo hace en un
; solo recorrido; aquí se usa reverse, que hace lo mismo.
; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados-de-cola l)
  (reverse (cuadrados-invertidos-sobre l '())))

(cuadrados-de-cola '(1 2 3))                   ; ⇒ (1 4 9)

; intervalo (sección 3.6) con un acumulador que sube de m a n: también
; sale al revés.
; firma: entero entero (lista-de entero) -> (lista-de entero)
(define (intervalo-invertido-sobre m n hechos)
  (if (> m n)
      hechos
      (intervalo-invertido-sobre (+ m 1) n (cons m hechos))))

(intervalo-invertido-sobre 1 5 '())            ; ⇒ (5 4 3 2 1)

; La otra salida: recorrer al revés, de n hacia m. El último en entrar,
; m, queda adelante. Invariante: el resultado es el intervalo de m a n
; delante de hechos.
; firma: entero entero (lista-de entero) -> (lista-de entero)
(define (intervalo-sobre m n hechos)
  (if (> m n)
      hechos
      (intervalo-sobre m (- n 1) (cons n hechos))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (intervalo-sobre m n '()))

(intervalo 1 5)                                ; ⇒ (1 2 3 4 5)
(intervalo 4 4)                                ; ⇒ (4)
(intervalo 5 1)                                ; ⇒ ()
(intervalo-sobre 1 3 '(10 11))                 ; ⇒ (1 2 3 10 11)
