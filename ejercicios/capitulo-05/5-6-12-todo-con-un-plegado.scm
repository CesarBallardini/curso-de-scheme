; fuentes: HtDP2e-ej-291, COMP210-S03-HW8-5, MK-F-1..11, PRE-3.1b, ST98-PS4-T1, CS017-F17-HW6-5
;;; propuesto
; plegar-derecha, plegar-izquierda, reduccion-izquierda (del ejercicio
; 5-6-02) y mapeo-aplanado (de la sección 5.2) ya están escritas.
; Ninguna de las funciones pedidas se llama a sí misma, y cada una usa
; un solo plegado (o una sola llamada a mapeo-aplanado).
; Con plegar-derecha:
; A. filtrar: los elementos de l que cumplen p, en su orden.
; B. cuantos-cumplen: cuántos elementos de l cumplen p; suma-segun: la
;    suma de los valores de f en los elementos de l.
; C. tomar-mientras: los primeros elementos de l, mientras cumplen p.
; D. concatenada: los elementos de l1 seguidos de los de l2.
; E. valor-del-polinomio: el valor en x del polinomio de coeficientes
;    a0 a1 ... an, por la regla de Horner: a0 + x (a1 + x (a2 + ...)).
; F. valores-en: la lista de los valores de las funciones de fs en x.
; G. mejores-notas: la mejor nota de cada alumno de un curso, dado como
;    una lista de listas de notas (ninguna vacía).
; H. unidos: (op x1 (op x2 ... (op xn-1 xn))), para una lista no vacía.
; Con plegar-izquierda:
; I. rechazados: los elementos de l que no cumplen p, en su orden.
; J. multiplo-de-alguno?: si n es múltiplo de alguno de los divisores;
;    aprobado?: si todas las notas son 4 o más.
; Con reduccion-izquierda, sin valor inicial:
; K. cabeza: el primer elemento de una lista no vacía.
; L. maximo-segun: el elemento de una lista no vacía con el mayor valor
;    de f; en un empate, el primero.
; Con mapeo-aplanado:
; M. positivos-y-negativos: cada número de l seguido de su opuesto.
; Dificultad (3), con un solo plegado:
; N. cremallera-con: (f x1 y1) (f x2 y2) ..., hasta que se acaba la
;    más corta de l1 y l2. Sin map de dos listas.
; O. repartida: la lista de dos listas, los elementos de l en lugar
;    impar (primero, tercero, ...) y los de lugar par, en su orden.
; (filtrar even? '(3 8 5 2))                         ; ⇒ (8 2)
; (valor-del-polinomio 3 '(4 0 -1 2))                ; ⇒ 49
; (unidos - '(10 4 3))                               ; ⇒ 9
; (rechazados even? '(3 8 5 2))                      ; ⇒ (3 5)
; (maximo-segun string-length '("ala" "nube" "sol" "dato")) ; ⇒ "nube"
; (cremallera-con + '(1 2 3) '(10 20 30))            ; ⇒ (11 22 33)
; (repartida '(a b c d e))                           ; ⇒ ((a c e) (b d))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  ...)

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  ...)

; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  ...)

; firma: numero (lista-de numero) -> numero
(define (valor-del-polinomio x coeficientes)
  ...)

; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  ...)

; firma: (lista-de (lista-no-vacia-de numero)) -> (lista-de numero)
(define (mejores-notas curso)
  ...)

; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (unidos op l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  ...)

; firma: entero (lista-de natural-positivo) -> booleano
(define (multiplo-de-alguno? n divisores)
  ...)

; firma: (lista-de numero) -> booleano
(define (aprobado? notas)
  ...)

; firma: (lista-no-vacia-de a) -> a
(define (cabeza l)
  ...)

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (positivos-y-negativos l)
  ...)

; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (cremallera-con f l1 l2)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartida l)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; A. El elemento entra adelante de lo que quedó del resto si cumple.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (plegar-derecha (lambda (x resto) (if (p x) (cons x resto) resto)) '() l))

; B. Contar es sumar 1 por cada uno que cumple; sumar según f, sumar
; el valor de f en cada uno.
; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (plegar-derecha (lambda (x n) (if (p x) (+ n 1) n)) 0 l))

; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  (plegar-derecha (lambda (x suma) (+ (f x) suma)) 0 l))

; C. Como filtrar, pero el primero que no cumple corta: se descarta lo
; que dio el resto.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  (plegar-derecha (lambda (x resto) (if (p x) (cons x resto) '())) '() l))

; D. l1 se rearma sobre l2 en lugar de sobre la vacía.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (plegar-derecha cons l2 l1))

; E. Cada coeficiente se suma a x por el valor de los que siguen.
; firma: numero (lista-de numero) -> numero
(define (valor-del-polinomio x coeficientes)
  (plegar-derecha (lambda (a resto) (+ a (* x resto))) 0 coeficientes))

; F. El valor de cada función va adelante de los de las demás.
; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  (plegar-derecha (lambda (f resto) (cons (f x) resto)) '() fs))

; G. La mejor nota de cada alumno, adelante de las de los demás.
; firma: (lista-de (lista-no-vacia-de numero)) -> (lista-de numero)
(define (mejores-notas curso)
  (plegar-derecha (lambda (notas resto) (cons (apply max notas) resto))
                  '()
                  curso))

; H. El resultado va envuelto en una lista: la vacía dice que todavía
; no hay ninguno, y el último elemento queda solo.
; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (unidos op l)
  (car (plegar-derecha (lambda (x r)
                         (if (null? r)
                             (list x)
                             (list (op x (car r)))))
                       '()
                       l)))

; I. Por la izquierda, los que quedan se juntan al revés, y se dan
; vuelta al final.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (reverse (plegar-izquierda (lambda (hechos x) (if (p x) hechos (cons x hechos)))
                             '()
                             l)))

; J. Lo acumulado es la respuesta para los ya vistos.
; firma: entero (lista-de natural-positivo) -> booleano
(define (multiplo-de-alguno? n divisores)
  (plegar-izquierda (lambda (ya d) (or ya (= 0 (remainder n d)))) #f divisores))

; firma: (lista-de numero) -> booleano
(define (aprobado? notas)
  (plegar-izquierda (lambda (ya nota) (and ya (>= nota 4))) #t notas))

; K. De dos, el primero: lo acumulado, que empezó siendo el primero.
; firma: (lista-no-vacia-de a) -> a
(define (cabeza l)
  ((reduccion-izquierda (lambda (primero x) primero)) l))

; L. De dos, el de mayor f; el que ya estaba gana los empates.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  ((reduccion-izquierda (lambda (mejor x) (if (> (f x) (f mejor)) x mejor))) l))

; M. Cada número da una lista de dos, y mapeo-aplanado las une.
; firma: (lista-de numero) -> (lista-de numero)
(define (positivos-y-negativos l)
  (mapeo-aplanado (lambda (x) (list x (- x))) l))

; N. Lo acumulado es un par: lo que falta recorrer de l2 y los
; resultados ya hechos, al revés. Cuando l2 se acaba, nada cambia.
; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (cremallera-con f l1 l2)
  (reverse
   (cdr (plegar-izquierda (lambda (estado x)
                            (let ((ys (car estado)) (hechos (cdr estado)))
                              (if (null? ys)
                                  estado
                                  (cons (cdr ys) (cons (f x (car ys)) hechos)))))
                          (cons l2 '())
                          l1))))

; O. Cada elemento va al frente de la primera lista, y las dos listas
; del resto cambian de lugar: lo que era impar pasa a ser par.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartida l)
  (plegar-derecha (lambda (x par) (list (cons x (cadr par)) (car par)))
                  '(() ())
                  l))
;;; alternativa otras-formas
; Otros plegados para las mismas funciones: filtrar y rechazados con la
; otra dirección, unidos y cremallera-con con un plegado cuyo resultado
; es una función, y mapeo-aplanado como plegado.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (plegar-derecha (lambda (x resto) (append (f x) resto)) '() l))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (reverse (plegar-izquierda (lambda (hechos x) (if (p x) (cons x hechos) hechos))
                             '()
                             l)))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (plegar-izquierda (lambda (n x) (if (p x) (+ n 1) n)) 0 l))

; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  (plegar-derecha + 0 (map f l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  (plegar-derecha (lambda (x resto) (if (p x) (cons x resto) '())) '() l))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (plegar-izquierda (lambda (hechos x) (cons x hechos)) l2 (reverse l1)))

; firma: numero (lista-de numero) -> numero
(define (valor-del-polinomio x coeficientes)
  (plegar-izquierda (lambda (resto a) (+ a (* x resto))) 0 (reverse coeficientes)))

; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  (map (lambda (f) (f x)) fs))

; firma: (lista-de (lista-no-vacia-de numero)) -> (lista-de numero)
(define (mejores-notas curso)
  (plegar-derecha (lambda (notas resto)
                    (cons ((reduccion-izquierda max) notas) resto))
                  '()
                  curso))

; El plegado del resto de la lista da una función que espera el
; elemento anterior y lo une con lo que sigue.
; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (unidos op l)
  ((plegar-derecha (lambda (x k) (lambda (anterior) (op anterior (k x))))
                   (lambda (x) x)
                   (cdr l))
   (car l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (plegar-derecha (lambda (x resto) (if (p x) resto (cons x resto))) '() l))

; firma: entero (lista-de natural-positivo) -> booleano
(define (multiplo-de-alguno? n divisores)
  (plegar-derecha (lambda (d resto) (or (= 0 (remainder n d)) resto)) #f divisores))

; firma: (lista-de numero) -> booleano
(define (aprobado? notas)
  (plegar-derecha (lambda (nota resto) (and (>= nota 4) resto)) #t notas))

; firma: (lista-no-vacia-de a) -> a
(define (cabeza l)
  ((reduccion-izquierda (lambda (primero x) primero)) l))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  ((reduccion-izquierda (lambda (mejor x) (if (> (f x) (f mejor)) x mejor))) l))

; firma: (lista-de numero) -> (lista-de numero)
(define (positivos-y-negativos l)
  (mapeo-aplanado (lambda (x) (list x (- x))) l))

; El plegado de l1 da una función que espera lo que queda de l2.
; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (cremallera-con f l1 l2)
  ((plegar-derecha (lambda (x k)
                     (lambda (ys)
                       (if (null? ys)
                           '()
                           (cons (f x (car ys)) (k (cdr ys))))))
                   (lambda (ys) '())
                   l1)
   l2))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartida l)
  (plegar-derecha (lambda (x par) (list (cons x (cadr par)) (car par)))
                  '(() ())
                  l))
;;; alternativa con-recursion
; Las mismas funciones con su propia recursión, como en los capítulos 3
; a 5: la versión que el plegado resume. Pasan las mismas pruebas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (cond ((null? l) 0)
        ((p (car l)) (+ 1 (cuantos-cumplen p (cdr l))))
        (else (cuantos-cumplen p (cdr l)))))

; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  (if (null? l)
      0
      (+ (f (car l)) (suma-segun f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (tomar-mientras p (cdr l))))
        (else '())))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: numero (lista-de numero) -> numero
(define (valor-del-polinomio x coeficientes)
  (if (null? coeficientes)
      0
      (+ (car coeficientes) (* x (valor-del-polinomio x (cdr coeficientes))))))

; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  (if (null? fs)
      '()
      (cons ((car fs) x) (valores-en (cdr fs) x))))

; firma: (lista-de (lista-no-vacia-de numero)) -> (lista-de numero)
(define (mejores-notas curso)
  (if (null? curso)
      '()
      (cons (apply max (car curso)) (mejores-notas (cdr curso)))))

; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (unidos op l)
  (if (null? (cdr l))
      (car l)
      (op (car l) (unidos op (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (cond ((null? l) '())
        ((p (car l)) (rechazados p (cdr l)))
        (else (cons (car l) (rechazados p (cdr l))))))

; firma: entero (lista-de natural-positivo) -> booleano
(define (multiplo-de-alguno? n divisores)
  (and (pair? divisores)
       (or (= 0 (remainder n (car divisores)))
           (multiplo-de-alguno? n (cdr divisores)))))

; firma: (lista-de numero) -> booleano
(define (aprobado? notas)
  (or (null? notas)
      (and (>= (car notas) 4) (aprobado? (cdr notas)))))

; firma: (lista-no-vacia-de a) -> a
(define (cabeza l)
  (car l))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (maximo-segun f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (maximo-segun f (cdr l))))
        (if (> (f del-resto) (f (car l))) del-resto (car l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (positivos-y-negativos l)
  (if (null? l)
      '()
      (cons (car l) (cons (- (car l)) (positivos-y-negativos (cdr l))))))

; firma: (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (cremallera-con f l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (f (car l1) (car l2)) (cremallera-con f (cdr l1) (cdr l2)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartida l)
  (if (null? l)
      '(() ())
      (let ((del-resto (repartida (cdr l))))
        (list (cons (car l) (cadr del-resto)) (car del-resto)))))
;;; pruebas
(probar "A: pares" (filtrar even? '(3 8 5 2)) '(8 2))
(probar "A: la vacía" (filtrar odd? '()) '())
(probar "A: una lambda" (filtrar (lambda (s) (> (string-length s) 2)) '("ya" "sol" "a" "nube")) '("sol" "nube"))
(probar "A: ninguno cumple" (filtrar negative? '(1 2 3)) '())

(probar "B: contar" (cuantos-cumplen odd? '(3 8 5 2)) 2)
(probar "B: contar en la vacía" (cuantos-cumplen odd? '()) 0)
(probar "B: contar con una lambda" (cuantos-cumplen (lambda (x) (> x 10)) '(12 4 30 10)) 2)
(probar "B: sumar largos" (suma-segun string-length '("sol" "" "nube")) 7)
(probar "B: sumar en la vacía" (suma-segun abs '()) 0)
(probar "B: sumar valores absolutos" (suma-segun abs '(-3 4 -5)) 12)
(probar "B: sumar la identidad" (suma-segun (lambda (x) x) '(1/2 1/3)) 5/6)

(probar "C: corta en el primero que no cumple" (tomar-mientras odd? '(3 5 4 7)) '(3 5))
(probar "C: todos cumplen" (tomar-mientras odd? '(1 3)) '(1 3))
(probar "C: el primero ya no cumple" (tomar-mientras (lambda (x) (> x 2)) '(1 9 8)) '())
(probar "C: la vacía" (tomar-mientras even? '()) '())

(probar "D: dos listas" (concatenada '(a b) '(c d)) '(a b c d))
(probar "D: la primera vacía" (concatenada '() '(c d)) '(c d))
(probar "D: la segunda vacía" (concatenada '(a b) '()) '(a b))
(probar "D: listas de listas" (concatenada '((1)) '((2) 3)) '((1) (2) 3))

(probar "E: 4 - x^2 + 2x^3 en 3" (valor-del-polinomio 3 '(4 0 -1 2)) 49)
(probar "E: sin coeficientes" (valor-del-polinomio 5 '()) 0)
(probar "E: una constante" (valor-del-polinomio 100 '(7)) 7)
(probar "E: en 0 queda a0" (valor-del-polinomio 0 '(6 1 1)) 6)
(probar "E: 1 + x + x^2 en 1/2" (valor-del-polinomio 1/2 '(1 1 1)) 7/4)

(probar "F: tres funciones" (valores-en (list abs - (lambda (x) (+ x 3))) -2) '(2 2 1))
(probar "F: ninguna" (valores-en '() 8) '())
(probar "F: sobre una lista" (valores-en (list car cdr length) '(a b)) '(a (b) 2))

(probar "G: tres alumnos" (mejores-notas '((7 5 9) (4 6 2) (10 8))) '(9 6 10))
(probar "G: sin alumnos" (mejores-notas '()) '())
(probar "G: una nota cada uno" (mejores-notas '((3) (8))) '(3 8))

(probar "H: la resta se anida a la derecha" (unidos - '(10 4 3)) 9)
(probar "H: list muestra el anidamiento" (unidos list '(1 2 3)) '(1 (2 3)))
(probar "H: un solo elemento" (unidos + '(42)) 42)
(probar "H: un solo elemento, sin aplicar op" (unidos car '(sol)) 'sol)
(probar "H: cadenas" (unidos (lambda (a b) (string-append a "," b)) '("x" "y" "z")) "x,y,z")
(probar "H: una op que devuelve la vacía" (unidos (lambda (a b) '()) '(1 2 3)) '())

(probar "I: impares" (rechazados even? '(3 8 5 2)) '(3 5))
(probar "I: la vacía" (rechazados even? '()) '())
(probar "I: el orden se conserva" (rechazados (lambda (x) (> x 5)) '(4 9 1 7 3)) '(4 1 3))
(probar "I: todos cumplen" (rechazados symbol? '(a b)) '())

(probar "J: múltiplo de 7" (multiplo-de-alguno? 21 '(2 5 7)) #t)
(probar "J: de ninguno" (multiplo-de-alguno? 22 '(3 5 7)) #f)
(probar "J: sin divisores" (multiplo-de-alguno? 10 '()) #f)
(probar "J: del primero" (multiplo-de-alguno? 9 '(3 4)) #t)
(probar "J: aprobado" (aprobado? '(7 4 9)) #t)
(probar "J: desaprobado" (aprobado? '(8 3 10)) #f)
(probar "J: sin notas" (aprobado? '()) #t)
(probar "J: la última baja" (aprobado? '(10 10 2)) #f)

(probar "K: símbolos" (cabeza '(sol luna)) 'sol)
(probar "K: un elemento" (cabeza '(7)) 7)
(probar "K: listas" (cabeza '((1 2) (3))) '(1 2))

(probar "L: la más larga" (maximo-segun string-length '("ala" "sol" "nube")) "nube")
(probar "L: en un empate, la primera" (maximo-segun string-length '("ala" "nube" "sol" "dato")) "nube")
(probar "L: el mayor valor absoluto" (maximo-segun abs '(3 -8 5)) -8)
(probar "L: con el opuesto, el menor" (maximo-segun - '(3 1 2)) 1)
(probar "L: un elemento" (maximo-segun abs '(-4)) -4)
(probar "L: la lista más larga" (maximo-segun length '((a) (b c) ())) '(b c))

(probar "M: dos números" (positivos-y-negativos '(4 -1)) '(4 -4 -1 1))
(probar "M: la vacía" (positivos-y-negativos '()) '())
(probar "M: el cero" (positivos-y-negativos '(0 2)) '(0 0 2 -2))

(probar "N: sumas" (cremallera-con + '(1 2 3) '(10 20 30)) '(11 22 33))
(probar "N: la segunda más corta" (cremallera-con list '(1 2 3) '(a)) '((1 a)))
(probar "N: la primera más corta" (cremallera-con cons '(x) '(a b)) '((x . a)))
(probar "N: cadenas" (cremallera-con string-append '("ho" "ch") '("la" "au")) '("hola" "chau"))
(probar "N: vacías" (cremallera-con - '() '(1 2)) '())

(probar "O: cinco elementos" (repartida '(a b c d e)) '((a c e) (b d)))
(probar "O: la vacía" (repartida '()) '(() ()))
(probar "O: uno solo" (repartida '(z)) '((z) ()))
(probar "O: cuatro números" (repartida '(1 2 3 4)) '((1 3) (2 4)))
