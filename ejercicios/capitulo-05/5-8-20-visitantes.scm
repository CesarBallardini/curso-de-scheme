; fuentes: COMP210-S03-HW8-2, COMP210-S03-HW8-6
;;; propuesto
; Un visitante es un par (caso-base . caso-inductivo) de dos funciones,
; y recorre una lista llevando un parámetro p.
; - El caso base recibe p y da el resultado para la lista vacía.
; - El caso inductivo recibe el primero, el resto, p y recorrido, una
;   función de una lista y un parámetro que recorre esa lista con el
;   mismo visitante. Decide si recorre el resto, y con qué parámetro.
; A. visitada: el resultado de recorrer l con el visitante v, empezando
;    con el parámetro p.
; B. Dos visitantes que cuentan los elementos. Hacia atrás: el largo del
;    resto más uno; p no se usa. Hacia adelante: p es la cuenta hecha.
; C. visitante-del-ultimo: el último elemento; para la vacía, el
;    parámetro con el que se empezó.
; D. visitante-de-plegado-izquierdo: recibe f y devuelve el visitante
;    que pliega por la izquierda con f, desde el parámetro.
; E. visitante-de-insercion: con p un número y una lista ordenada de
;    menor a mayor, la lista con p insertado en orden. Con él,
;    visitante-de-ordenamiento: la lista ordenada, empezando con '().
; (visitada visitante-de-conteo-hacia-atras '(a b c) 'nada)   ; ⇒ 3
; (visitada visitante-de-conteo-hacia-adelante '(a b c) 0)    ; ⇒ 3
; (visitada visitante-del-ultimo '(a b c) 'ninguno)           ; ⇒ c
; (visitada (visitante-de-plegado-izquierdo -) '(1 2 3) 10)   ; ⇒ 4
; (visitada visitante-de-insercion '(1 4 9) 5)                ; ⇒ (1 4 5 9)
; (visitada visitante-de-ordenamiento '(3 1 2) '())           ; ⇒ (1 2 3)

; firma: visitante (lista-de a) p -> r
(define (visitada v l p)
  ...)

; firma: visitante
(define visitante-de-conteo-hacia-atras
  ...)

; firma: visitante
(define visitante-de-conteo-hacia-adelante
  ...)

; firma: visitante
(define visitante-del-ultimo
  ...)

; firma: (b a -> b) -> visitante
(define (visitante-de-plegado-izquierdo f)
  ...)

; firma: visitante
(define visitante-de-insercion
  ...)

; firma: visitante
(define visitante-de-ordenamiento
  ...)
;;; solucion
; A. La vacía va al caso base; si no, el caso inductivo recibe las dos
; partes, el parámetro y la manera de seguir con el mismo visitante.
; firma: visitante (lista-de a) p -> r
(define (visitada v l p)
  (if (null? l)
      ((car v) p)
      ((cdr v) (car l) (cdr l) p
               (lambda (lista q) (visitada v lista q)))))

; B. Hacia atrás: primero se recorre el resto, y después se suma uno.
; firma: visitante
(define visitante-de-conteo-hacia-atras
  (cons (lambda (p) 0)
        (lambda (x resto p recorrido) (+ 1 (recorrido resto p)))))

; Hacia adelante: se suma uno, y el resto se recorre con la cuenta nueva.
; firma: visitante
(define visitante-de-conteo-hacia-adelante
  (cons (lambda (cuenta) cuenta)
        (lambda (x resto cuenta recorrido) (recorrido resto (+ cuenta 1)))))

; C. El parámetro es el último elemento visto.
; firma: visitante
(define visitante-del-ultimo
  (cons (lambda (visto) visto)
        (lambda (x resto visto recorrido) (recorrido resto x))))

; D. El parámetro es lo acumulado.
; firma: (b a -> b) -> visitante
(define (visitante-de-plegado-izquierdo f)
  (cons (lambda (acumulado) acumulado)
        (lambda (x resto acumulado recorrido)
          (recorrido resto (f acumulado x)))))

; E. El parámetro es el número a insertar. Si va antes que el primero,
; la inserción termina sin recorrer el resto.
; firma: visitante
(define visitante-de-insercion
  (cons (lambda (n) (list n))
        (lambda (y resto n recorrido)
          (if (<= n y)
              (cons n (cons y resto))
              (cons y (recorrido resto n))))))

; Hacia atrás: se ordena el resto, y el primero se inserta en él.
; firma: visitante
(define visitante-de-ordenamiento
  (cons (lambda (p) '())
        (lambda (x resto p recorrido)
          (visitada visitante-de-insercion (recorrido resto p) x))))
;;; alternativa con-define-interno
; recorrido se arma una sola vez, con un define interno, como aplicada en
; el ejemplo 5-8-version-repetida. Y el ordenamiento va hacia adelante:
; el parámetro es lo ya ordenado, y cada elemento se inserta en él.
; firma: visitante (lista-de a) p -> r
(define (visitada v l p)
  (define (recorrido lista q)
    (if (null? lista)
        ((car v) q)
        ((cdr v) (car lista) (cdr lista) q recorrido)))
  (recorrido l p))

; firma: visitante
(define visitante-de-conteo-hacia-atras
  (cons (lambda (p) 0)
        (lambda (x resto p recorrido) (+ 1 (recorrido resto p)))))

; firma: visitante
(define visitante-de-conteo-hacia-adelante
  (cons (lambda (cuenta) cuenta)
        (lambda (x resto cuenta recorrido) (recorrido resto (+ cuenta 1)))))

; firma: visitante
(define visitante-del-ultimo
  (cons (lambda (visto) visto)
        (lambda (x resto visto recorrido) (recorrido resto x))))

; firma: (b a -> b) -> visitante
(define (visitante-de-plegado-izquierdo f)
  (cons (lambda (acumulado) acumulado)
        (lambda (x resto acumulado recorrido)
          (recorrido resto (f acumulado x)))))

; firma: visitante
(define visitante-de-insercion
  (cons (lambda (n) (list n))
        (lambda (y resto n recorrido)
          (if (<= n y)
              (cons n (cons y resto))
              (cons y (recorrido resto n))))))

; firma: visitante
(define visitante-de-ordenamiento
  (cons (lambda (ordenada) ordenada)
        (lambda (x resto ordenada recorrido)
          (recorrido resto (visitada visitante-de-insercion ordenada x)))))
;;; pruebas
(probar "A: un visitante que suma hacia adelante"
        (visitada (cons (lambda (p) p)
                        (lambda (x resto p recorrido) (recorrido resto (+ p x))))
                  '(1 2 3)
                  100)
        106)
(probar "A: un visitante que no recorre el resto"
        (visitada (cons (lambda (p) p) (lambda (x resto p recorrido) x)) '(a b) 'vacia)
        'a)
(probar "A: la vacía va al caso base"
        (visitada (cons (lambda (p) (list 'base p)) (lambda (x resto p recorrido) x)) '() 7)
        '(base 7))
(probar "A: recorrido sirve con otra lista"
        (visitada (cons (lambda (p) p)
                        (lambda (x resto p recorrido) (recorrido '() (cons x resto))))
                  '(q r)
                  'nada)
        '(q r))
(probar "B: hacia atrás" (visitada visitante-de-conteo-hacia-atras '(a b c) 'nada) 3)
(probar "B: hacia atrás, la vacía" (visitada visitante-de-conteo-hacia-atras '() 'nada) 0)
(probar "B: hacia adelante" (visitada visitante-de-conteo-hacia-adelante '(a b c) 0) 3)
(probar "B: hacia adelante, desde 10" (visitada visitante-de-conteo-hacia-adelante '(x y) 10) 12)
(probar "B: hacia adelante, la vacía" (visitada visitante-de-conteo-hacia-adelante '() 0) 0)
(probar "C: el último" (visitada visitante-del-ultimo '(a b c) 'ninguno) 'c)
(probar "C: uno solo" (visitada visitante-del-ultimo '((1 2)) 'ninguno) '(1 2))
(probar "C: la vacía da el parámetro" (visitada visitante-del-ultimo '() 'ninguno) 'ninguno)
(probar "D: la resta desde 10"
        (visitada (visitante-de-plegado-izquierdo -) '(1 2 3) 10)
        4)
(probar "D: al revés"
        (visitada (visitante-de-plegado-izquierdo (lambda (acumulado x) (cons x acumulado)))
                  '(1 2 3)
                  '())
        '(3 2 1))
(probar "D: la vacía da el parámetro" (visitada (visitante-de-plegado-izquierdo +) '() 5) 5)
(probar "D: dos visitantes a la vez"
        (let ((suma (visitante-de-plegado-izquierdo +))
              (lista (visitante-de-plegado-izquierdo list)))
          (list (visitada suma '(1 2) 0) (visitada lista '(1 2) 0)))
        '(3 ((0 1) 2)))
(probar "E: inserción en el medio" (visitada visitante-de-insercion '(1 4 9) 5) '(1 4 5 9))
(probar "E: inserción al principio" (visitada visitante-de-insercion '(2 3) 1) '(1 2 3))
(probar "E: inserción al final" (visitada visitante-de-insercion '(2 3) 8) '(2 3 8))
(probar "E: inserción en la vacía" (visitada visitante-de-insercion '() 6) '(6))
(probar "E: ordenar" (visitada visitante-de-ordenamiento '(3 1 2) '()) '(1 2 3))
(probar "E: con repetidos" (visitada visitante-de-ordenamiento '(5 2 5 -1 0) '()) '(-1 0 2 5 5))
(probar "E: ordenar la vacía" (visitada visitante-de-ordenamiento '() '()) '())
(probar-error "E: insertar algo que no es número" (visitada visitante-de-insercion '(1 2) 'x))
;;; clasificar
; opciones: hacia atrás, hacia adelante, sin recorrer el resto
; Cada fila es el caso inductivo de un visitante. Hacia atrás: usa lo
; que da recorrer el resto. Hacia adelante: recorrer el resto es lo
; último que hace, y no queda ninguna cuenta pendiente.
(lambda (x resto p recorrido) (+ x (recorrido resto p)))      ; ⇒ hacia atrás
; La suma espera el valor del recorrido: queda pendiente.
(lambda (x resto p recorrido) (recorrido resto (* p x)))      ; ⇒ hacia adelante
; El producto se hace antes, y viaja en el parámetro.
(lambda (x resto p recorrido) (cons x resto))                 ; ⇒ sin recorrer el resto
; Devuelve la lista como está: el caso inductivo nunca llama a recorrido.
(lambda (x resto p recorrido) (cons (* 2 x) (recorrido resto p)))   ; ⇒ hacia atrás
; Como el mapeo de la sección 5.1: el cons espera la lista del resto.
(lambda (x resto p recorrido) (if (= x p) #t (recorrido resto p)))  ; ⇒ hacia adelante
; Una búsqueda: si lo encuentra, para; si no, sigue con el mismo parámetro, y no queda nada pendiente.
