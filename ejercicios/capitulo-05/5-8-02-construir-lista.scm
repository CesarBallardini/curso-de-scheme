; fuentes: CS2500-S23-Lab9-7, UNAM-P3-E1, CS017-F17-HW6-2, HtDP2e-ej-270, HtDP2e-ej-288
;;; propuesto
; A. construir-lista: recibe un natural n y una función f, y devuelve la
;    lista (f 0), (f 1), ..., (f (- n 1)), por recursión.
;    (construir-lista 4 (lambda (i) (* i i)))   ; ⇒ (0 1 4 9)
;    (construir-lista 0 (lambda (i) (* i i)))   ; ⇒ ()
; B. Con construir-lista y una lambda sin nombre, sin recursión y sin
;    otras funciones auxiliares:
;    primeros-naturales: los naturales menores que n.
;    (primeros-naturales 4)                     ; ⇒ (0 1 2 3)
;    uno-hasta: los enteros de 1 a n.
;    (uno-hasta 4)                              ; ⇒ (1 2 3 4)
;    reciprocos: 1, 1/2, ..., 1/n, exactos.
;    (reciprocos 4)                             ; ⇒ (1 1/2 1/3 1/4)
;    primeros-pares: los n primeros naturales pares.
;    (primeros-pares 4)                         ; ⇒ (0 2 4 6)
;    matriz-identidad: la matriz identidad de n por n, como lista de
;    filas: 1 en la diagonal y 0 fuera de ella.
;    (matriz-identidad 2)                       ; ⇒ ((1 0) (0 1))

; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  ...)

; firma: natural -> (lista-de natural)
(define (primeros-naturales n)
  ...)

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  ...)

; firma: natural -> (lista-de numero)
(define (reciprocos n)
  ...)

; firma: natural -> (lista-de natural)
(define (primeros-pares n)
  ...)

; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  ...)
;;; solucion
; Un contador i sube desde 0; cuando llega a n, la lista se cierra.
; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  (define (desde i)
    (if (= i n)
        '()
        (cons (f i) (desde (+ i 1)))))
  (desde 0))

; firma: natural -> (lista-de natural)
(define (primeros-naturales n)
  (construir-lista n (lambda (i) i)))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  (construir-lista n (lambda (i) (+ i 1))))

; firma: natural -> (lista-de numero)
(define (reciprocos n)
  (construir-lista n (lambda (i) (/ 1 (+ i 1)))))

; firma: natural -> (lista-de natural)
(define (primeros-pares n)
  (construir-lista n (lambda (i) (* 2 i))))

; La fila i es otra lista construida: 1 en la columna i, 0 en las demás.
; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  (construir-lista n
                   (lambda (i)
                     (construir-lista n (lambda (j) (if (= i j) 1 0))))))
;;; alternativa con-append
; La recursión sobre n: la lista de n es la de n - 1 con (f (- n 1))
; agregado al final. Cada append recorre la lista entera.
; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  (if (= n 0)
      '()
      (append (construir-lista (- n 1) f)
              (list (f (- n 1))))))

; firma: natural -> (lista-de natural)
(define (primeros-naturales n)
  (construir-lista n (lambda (i) i)))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  (construir-lista n (lambda (i) (+ i 1))))

; firma: natural -> (lista-de numero)
(define (reciprocos n)
  (construir-lista n (lambda (i) (/ 1 (+ i 1)))))

; firma: natural -> (lista-de natural)
(define (primeros-pares n)
  (construir-lista n (lambda (i) (* 2 i))))

; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  (construir-lista n
                   (lambda (i)
                     (construir-lista n (lambda (j) (if (= i j) 1 0))))))
;;; alternativa de-cola
; Desde el último índice hacia el primero: cada (f i) va adelante de lo
; ya construido, y la lista sale en orden sin dar vuelta nada.
; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  (let hacia-atras ((i (- n 1)) (hechos '()))
    (if (< i 0)
        hechos
        (hacia-atras (- i 1) (cons (f i) hechos)))))

; firma: natural -> (lista-de natural)
(define (primeros-naturales n)
  (construir-lista n (lambda (i) i)))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  (construir-lista n (lambda (i) (+ i 1))))

; firma: natural -> (lista-de numero)
(define (reciprocos n)
  (construir-lista n (lambda (i) (/ 1 (+ i 1)))))

; firma: natural -> (lista-de natural)
(define (primeros-pares n)
  (construir-lista n (lambda (i) (* 2 i))))

; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  (construir-lista n
                   (lambda (i)
                     (construir-lista n (lambda (j) (if (= i j) 1 0))))))
;;; alternativa con-map
; Con map sobre los índices: construir-lista es mapear f sobre los
; primeros naturales, y estos salen de intervalo, de la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  (map f (intervalo 0 (- n 1))))

; firma: natural -> (lista-de natural)
(define (primeros-naturales n)
  (construir-lista n (lambda (i) i)))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  (construir-lista n (lambda (i) (+ i 1))))

; firma: natural -> (lista-de numero)
(define (reciprocos n)
  (construir-lista n (lambda (i) (/ 1 (+ i 1)))))

; firma: natural -> (lista-de natural)
(define (primeros-pares n)
  (construir-lista n (lambda (i) (* 2 i))))

; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  (construir-lista n
                   (lambda (i)
                     (construir-lista n (lambda (j) (if (= i j) 1 0))))))
;;; pruebas
(probar "A: los cuadrados" (construir-lista 4 (lambda (i) (* i i))) '(0 1 4 9))
(probar "A: n = 0 da la vacía" (construir-lista 0 (lambda (i) (* i i))) '())
(probar "A: con list" (construir-lista 3 list) '((0) (1) (2)))
(probar "A: con el opuesto" (construir-lista 5 -) '(0 -1 -2 -3 -4))
(probar "A: una función constante" (construir-lista 3 (lambda (i) 'sol)) '(sol sol sol))
(probar "A: f recibe los índices en orden"
        (construir-lista 4 (lambda (i) (string-ref "luna" i)))
        '(#\l #\u #\n #\a))
(probar "A: el largo es n" (length (construir-lista 50 (lambda (i) i))) 50)
(probar "B: primeros-naturales" (primeros-naturales 5) '(0 1 2 3 4))
(probar "B: primeros-naturales de 0" (primeros-naturales 0) '())
(probar "B: uno-hasta" (uno-hasta 6) '(1 2 3 4 5 6))
(probar "B: uno-hasta 1" (uno-hasta 1) '(1))
(probar "B: reciprocos, exactos" (reciprocos 5) '(1 1/2 1/3 1/4 1/5))
(probar "B: reciprocos de 0" (reciprocos 0) '())
(probar "B: primeros-pares" (primeros-pares 6) '(0 2 4 6 8 10))
(probar "B: primeros-pares de 1" (primeros-pares 1) '(0))
(probar "B: matriz-identidad de 3"
        (matriz-identidad 3)
        '((1 0 0) (0 1 0) (0 0 1)))
(probar "B: matriz-identidad de 1" (matriz-identidad 1) '((1)))
(probar "B: matriz-identidad de 0" (matriz-identidad 0) '())
(probar-error "A: f tiene que ser una función" (construir-lista 2 5))
