; fuentes: ML-6-ej2, ML-6.15, TSPL-2.8-ej8, DP-Q6.1-6
; En matemática, x ↦ 2x es «la función que a cada x le hace corresponder
; 2x», sin ponerle nombre. En Scheme se escribe (lambda (x) (* 2 x)).

; Se pasa a map sin nombrarla: la doble y la sucesora, sin nombre.
(map (lambda (x) (* 2 x)) '(1 2 3))            ; ⇒ (2 4 6)
(map (lambda (x) (+ x 1)) '(1 2 3))            ; ⇒ (2 3 4)

; Se aplica en el lugar, como cualquier procedimiento.
((lambda (x) (* 2 x)) 21)                      ; ⇒ 42

; Con nombre es la misma función: define liga el nombre a la lambda.
(define doble (lambda (x) (* 2 x)))
(map doble '(1 2 3))                           ; ⇒ (2 4 6)

; Una lambda de dos parámetros, para map con dos listas.
(map (lambda (x y) (+ (* 10 x) y)) '(1 2 3) '(4 5 6)) ; ⇒ (14 25 36)

; Una lambda puede usar los nombres del lugar donde se escribe: aquí, k.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (multiplicados-por k l)
  (map (lambda (x) (* k x)) l))

(multiplicados-por 3 '(1 2 3))                 ; ⇒ (3 6 9)
(multiplicados-por 1/2 '(4 5))                 ; ⇒ (2 5/2)

; De TSPL: valores-absolutos recorre la lista con su propia recursión.
; firma: (lista-de numero) -> (lista-de numero)
(define (valores-absolutos l)
  (if (null? l)
      '()
      (cons (abs (car l))
            (valores-absolutos (cdr l)))))

(valores-absolutos '(1 -2 3 -4))               ; ⇒ (1 2 3 4)

; abs pasa a ser un parámetro, y sale mapeo. Esta vez se escribe con una
; lambda explícita: mapeo es la función que a f y a l les hace
; corresponder la lista de los f de cada elemento.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define mapeo
  (lambda (f l)
    (if (null? l)
        '()
        (cons (f (car l))
              (mapeo f (cdr l))))))

(mapeo abs '(1 -2 3 -4))                       ; ⇒ (1 2 3 4)
(mapeo (lambda (x) (- x)) '(1 -2 3))           ; ⇒ (-1 2 -3)
(mapeo (lambda (p) (car p)) '((a . 1) (b . 2))) ; ⇒ (a b)

; Y valores-absolutos queda en una línea, sin recursión propia: se lee
; de un vistazo que hace lo mismo con cada elemento.
; firma: (lista-de numero) -> (lista-de numero)
(define (valores-absolutos l)
  (mapeo abs l))

(valores-absolutos '(-7 0 7))                  ; ⇒ (7 0 7)

; Una lambda que solo llama a otra función con el mismo argumento sobra:
; (lambda (x) (abs x)) es abs.
(mapeo (lambda (x) (abs x)) '(-1 2))           ; ⇒ (1 2)
(mapeo abs '(-1 2))                            ; ⇒ (1 2)
