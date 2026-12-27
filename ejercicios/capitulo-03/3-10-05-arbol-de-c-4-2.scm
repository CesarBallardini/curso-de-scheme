; fuentes: CA-12.4, CS3-fa04-mt2-P5a
;;; propuesto
; elemento-de-pascal, de la sección 3.10, ya está escrita.
; arbol-de-elemento: el árbol de llamadas de (elemento-de-pascal n k),
; como lista anidada. Una llamada en un borde, que vale 1 sin hacer ninguna
; llamada, es el número 1; cualquier otra es la lista de dos elementos con
; los árboles de sus dos llamadas, en el orden en que las escribe
; elemento-de-pascal.
; llamadas-de-elemento-de-pascal: cuántas veces se llama a
; elemento-de-pascal para calcular (elemento-de-pascal n k), contando la
; primera.
; (arbol-de-elemento 2 1) ; ⇒ (1 1)
; (llamadas-de-elemento-de-pascal 2 1) ; ⇒ 3

; firma: natural natural -> natural
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))

; firma: natural natural -> arbol-de-llamadas
(define (arbol-de-elemento n k)
  ...)

; firma: natural natural -> natural
(define (llamadas-de-elemento-de-pascal n k)
  ...)
;;; solucion
; firma: natural natural -> natural
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))

; Los mismos casos que elemento-de-pascal: donde suma, arma la lista de
; los dos árboles.
; firma: natural natural -> arbol-de-llamadas
(define (arbol-de-elemento n k)
  (if (or (= k 0) (= k n))
      1
      (list (arbol-de-elemento (- n 1) (- k 1))
            (arbol-de-elemento (- n 1) k))))

; Un borde es una llamada; las demás, una más las de sus dos llamadas.
; firma: natural natural -> natural
(define (llamadas-de-elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ 1
         (llamadas-de-elemento-de-pascal (- n 1) (- k 1))
         (llamadas-de-elemento-de-pascal (- n 1) k))))
;;; pruebas
(probar "un borde, columna 0" (arbol-de-elemento 5 0) 1)
(probar "un borde, la última columna" (arbol-de-elemento 5 5) 1)
(probar "fila 2, columna 1" (arbol-de-elemento 2 1) '(1 1))
(probar "fila 3, columna 1" (arbol-de-elemento 3 1) '(1 (1 1)))
(probar "C(4, 2)" (arbol-de-elemento 4 2) '((1 (1 1)) ((1 1) 1)))
(probar "las llamadas de un borde" (llamadas-de-elemento-de-pascal 7 0) 1)
(probar "las llamadas de C(4, 2)" (llamadas-de-elemento-de-pascal 4 2) 11)
(probar "el doble de las hojas, menos 1, en la fila 8"
        (map (lambda (k) (llamadas-de-elemento-de-pascal 8 k)) '(0 1 2 3 4 5 6 7 8))
        (map (lambda (k) (- (* 2 (elemento-de-pascal 8 k)) 1)) '(0 1 2 3 4 5 6 7 8)))
(probar "el centro de la fila 16" (llamadas-de-elemento-de-pascal 16 8) 25739)
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las llamadas de (elemento-de-pascal n 1), según n." ; ⇒ lineal
; C(n, 1) = n hojas, y 2n − 1 llamadas: el árbol es una cadena, con una hoja colgando en cada nivel.
"Las llamadas de (elemento-de-pascal n 2), según n." ; ⇒ cuadrático
; C(n, 2) = n(n − 1)/2 hojas.
"Las llamadas de (elemento-de-pascal n k) con k igual a la mitad de n, el centro de la fila, según n." ; ⇒ exponencial
; El centro de la fila crece algo menos que 2ⁿ: cada dos filas, casi se cuadruplica.
