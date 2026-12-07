; fuentes: HtDP2e-ej-256, DP-6.1-1
;;; propuesto
; argumento-minimo: recibe una función f, que da un número por cada
; elemento, y una lista no vacía l. Escribir su propósito en el
; comentario y su definición.
; (argumento-minimo abs '(-7 3 -2 5)) ; ⇒ -2

; Propósito: ...
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  ...)
;;; solucion
; Propósito: el elemento de l para el que f da el menor valor. Si el
; menor valor aparece en más de un elemento, el primero de ellos.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))
;;; alternativa iterativa
; Recorre la lista de izquierda a derecha con el mejor elemento visto y
; su valor, así que aplica f una sola vez por elemento. Solo cambia de
; elegido con un valor estrictamente menor: en un empate queda el
; primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (< otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))
;;; alternativa con-argumento-maximo
; El menor valor de f es el mayor valor de su opuesto. Los empates
; siguen yendo al primero, porque argumento-maximo también elige el
; primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (argumento-maximo (lambda (x) (- (f x))) l))
;;; pruebas
(probar "abs: el más cercano a 0" (argumento-minimo abs '(-7 3 -2 5)) -2)
(probar "abs: un empate, el primero" (argumento-minimo abs '(5 -1 1)) -1)
(probar "string-length: la palabra más corta, el primero de un empate"
        (argumento-minimo string-length '("tormenta" "sol" "lago" "mar")) "sol")
(probar "el opuesto, -: el mayor" (argumento-minimo - '(4 -7 2 9)) 9)
(probar "cdr: el par de menor cdr" (argumento-minimo cdr '((a . 5) (b . 2) (c . 8))) '(b . 2))
(probar "una lambda sobre pares: el punto más cercano al origen"
        (argumento-minimo (lambda (p) (+ (* (car p) (car p)) (* (cdr p) (cdr p))))
                          '((3 . 4) (-1 . 2) (0 . -3)))
        '(-1 . 2))
(probar "una lambda: el más cercano a 10, 12 y 8 empatan"
        (argumento-minimo (lambda (x) (abs (- x 10))) '(3 12 8 15)) 12)
(probar "un solo elemento" (argumento-minimo abs '(-8)) -8)
(probar "f constante: el primero" (argumento-minimo (lambda (x) 0) '(c a b)) 'c)
(probar "el mínimo al final" (argumento-minimo (lambda (x) x) '(9 8 7 6 1)) 1)
(probar "valores racionales" (argumento-minimo (lambda (n) (/ 1 n)) '(2 7 3)) 7)
(probar-error "la lista vacía no tiene mínimo" (argumento-minimo abs '()))
;;; contexto
; Propósito: el elemento de l para el que f da el mayor valor. Si el
; mayor valor aparece en más de un elemento, el primero de ellos.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; Productos y precios, como pares (nombre . precio).
(define precios '(("yerba" . 2300) ("pan" . 1800) ("queso" . 6400) ("leche" . 1800)))

(define palabras '("sol" "tormenta" "lago" "nube" "relampago"))
;;; clasificar
; Sobre argumento-maximo, tal como está escrita en el bloque.
; opciones: verdadera, falsa
"(argumento-maximo f l) devuelve el mayor valor que da f sobre l." ; ⇒ falsa
; Devuelve un elemento de l, no un valor de f: (argumento-maximo cdr
; precios) es el par ("queso" . 6400), no 6400.
"Si dos elementos dan el mismo valor máximo, devuelve el primero." ; ⇒ verdadera
; Solo cambia de elegido con un valor estrictamente mayor, (> otro valor).
"Con la lista vacía, da un error." ; ⇒ verdadera
; (car '()) es un error: el contrato pide una lista no vacía, porque la
; vacía no tiene ningún elemento que devolver.
"f puede devolver cadenas: se comparan en orden alfabético." ; ⇒ falsa
; Los valores de f se comparan con >, que solo acepta números.
"Aplica f una sola vez por cada elemento de l." ; ⇒ verdadera
; Guarda el valor del elegido en valor, en lugar de volver a calcular
; (f elegido) en cada vuelta.
;;; escribir
; ? El producto más caro de precios: el par entero.
(argumento-maximo cdr precios)
; Cada elemento es un par (nombre . precio): cdr da el número que se
; compara.
; ? La palabra más larga de palabras.
(argumento-maximo string-length palabras)
; ? El menor número de la lista (4 -7 2 9), con argumento-maximo, sin min.
(argumento-maximo - '(4 -7 2 9))
; El mayor opuesto es el del menor número.
; ? El producto más barato de precios, con argumento-maximo.
(argumento-maximo (lambda (p) (- (cdr p))) precios)
; pan y leche cuestan lo mismo: gana el primero, pan.
; ? El número de la lista (3 12 8 15) más cercano a 10, con argumento-maximo.
(argumento-maximo (lambda (x) (- (abs (- x 10)))) '(3 12 8 15))
; 12 y 8 están a distancia 2: gana el primero, 12.
; ? El mayor de 31 y 17, sin max ni if: los dos números en una lista.
(argumento-maximo (lambda (x) x) (list 31 17))
