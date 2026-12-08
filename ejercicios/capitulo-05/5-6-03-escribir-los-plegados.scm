; fuentes: ML-6.82, ML-6.91, C311-a1-17, HtDP2e-ej-251, HtDP2e-ej-252, CA-7.5, CS017-F17-HW6-4, HtDP2e-ej-257, WFM-ej-suma-a-plegar
;;; propuesto
; A. plegar-derecha y plegar-izquierda, sin mirar la sección: f recibe
;    el elemento y el resultado del resto en plegar-derecha, y lo
;    acumulado y el elemento en plegar-izquierda.
;    (plegar-derecha list 'fin '(1 2))         ; ⇒ (1 (2 fin))
;    (plegar-izquierda list 'ini '(1 2))       ; ⇒ ((ini 1) 2)
; B. reduccion-derecha: recibe f y devuelve la función que pliega por la
;    derecha una lista no vacía, con el último elemento como valor de
;    partida.
;    ((reduccion-derecha -) '(10 4 3))         ; ⇒ 9
; C. producto y escena-con-marcas, con un solo plegado cada una.
;    (escena-con-marcas '(1 4))                ; ⇒ (- x - - x - - -)
; D. construir-lista: la lista de (f 0), (f 1), …, (f (- n 1)).
;    (construir-lista 4 (lambda (i) (* i i)))  ; ⇒ (0 1 4 9)

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  ...)

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  ...)

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  ...)

; firma: (lista-de numero) -> numero
(define (producto l)
  ...)

; La escena: ocho lugares, numerados desde 0.
(define escena-vacia '(- - - - - - - -))

; La escena con una x en el lugar i.
; firma: natural (lista-de simbolo) -> (lista-de simbolo)
(define (marcada i escena)
  (if (= i 0)
      (cons 'x (cdr escena))
      (cons (car escena) (marcada (- i 1) (cdr escena)))))

; firma: (lista-de natural) -> (lista-de simbolo)
(define (escena-con-marcas posiciones)
  ...)

; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  ...)
;;; solucion
; A. La vacía da inicial. Si no, plegar-derecha junta el primero con el
; plegado del resto, y plegar-izquierda junta lo acumulado con el
; primero antes de seguir con el resto.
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

; B. La suma y el producto de una lista no vacía terminan en la lista de
; un elemento, que es su propio resultado.
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-derecha f) (cdr l))))))

; C. Las dos cosas que cambian: el valor de la vacía y la cuenta.
; firma: (lista-de numero) -> numero
(define (producto l)
  (plegar-derecha * 1 l))

(define escena-vacia '(- - - - - - - -))

; firma: natural (lista-de simbolo) -> (lista-de simbolo)
(define (marcada i escena)
  (if (= i 0)
      (cons 'x (cdr escena))
      (cons (car escena) (marcada (- i 1) (cdr escena)))))

; firma: (lista-de natural) -> (lista-de simbolo)
(define (escena-con-marcas posiciones)
  (plegar-derecha marcada escena-vacia posiciones))

; D. Un contador i que sube de 0 hasta n; en n, la lista se cierra.
; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  (let desde ((i 0))
    (if (= i n)
        '()
        (cons (f i) (desde (+ i 1))))))
;;; alternativa desde-la-izquierda
; reduccion-derecha a partir de la reducción por la izquierda de la
; lista dada vuelta, con f volteada; construir-lista con intervalo y map.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; plegar-izquierda con un let con nombre: el mismo proceso.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (let recorrido ((acumulado inicial) (resto l))
    (if (null? resto)
        acumulado
        (recorrido (f acumulado (car resto)) (cdr resto)))))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (let ((al-reves (reverse l)))
      (plegar-izquierda (voltear f) (car al-reves) (cdr al-reves)))))

; firma: (lista-de numero) -> numero
(define (producto l)
  (plegar-izquierda * 1 l))

(define escena-vacia '(- - - - - - - -))

; firma: natural (lista-de simbolo) -> (lista-de simbolo)
(define (marcada i escena)
  (if (= i 0)
      (cons 'x (cdr escena))
      (cons (car escena) (marcada (- i 1) (cdr escena)))))

; firma: (lista-de natural) -> (lista-de simbolo)
(define (escena-con-marcas posiciones)
  (plegar-izquierda (voltear marcada) escena-vacia posiciones))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural (natural -> a) -> (lista-de a)
(define (construir-lista n f)
  (map f (intervalo 0 (- n 1))))
;;; pruebas
(probar "A: plegar-derecha anida hacia la derecha"
        (plegar-derecha list 'fin '(1 2 3)) '(1 (2 (3 fin))))
(probar "A: plegar-derecha con la resta" (plegar-derecha - 0 '(10 4 3)) 9)
(probar "A: plegar-derecha con cons rearma la lista" (plegar-derecha cons '() '(a b c)) '(a b c))
(probar "A: plegar-derecha de la vacía" (plegar-derecha + 0 '()) 0)
(probar "A: plegar-izquierda anida hacia la izquierda"
        (plegar-izquierda list 'ini '(1 2 3)) '(((ini 1) 2) 3))
(probar "A: plegar-izquierda con la resta" (plegar-izquierda - 0 '(10 4 3)) -17)
(probar "A: plegar-izquierda da vuelta una lista"
        (plegar-izquierda (lambda (hechos x) (cons x hechos)) '() '(a b c)) '(c b a))
(probar "A: plegar-izquierda de la vacía" (plegar-izquierda * 1 '()) 1)
(probar "B: la suma" ((reduccion-derecha +) '(4 7 2)) 13)
(probar "B: la resta anida hacia la derecha" ((reduccion-derecha -) '(10 4 3)) 9)
(probar "B: list muestra el anidamiento" ((reduccion-derecha list) '(1 2 3 4)) '(1 (2 (3 4))))
(probar "B: un solo elemento, sin aplicar f" ((reduccion-derecha car) '(sol)) 'sol)
(probar "B: dos funciones a la vez, cada una con su f"
        (let ((sumadora (reduccion-derecha +))
              (restadora (reduccion-derecha -)))
          (list (sumadora '(9 3 1)) (restadora '(9 3 1))))
        '(13 7))
(probar "C: el producto" (producto '(2 3 7)) 42)
(probar "C: el producto de la vacía" (producto '()) 1)
(probar "C: dos marcas" (escena-con-marcas '(1 4)) '(- x - - x - - -))
(probar "C: sin marcas" (escena-con-marcas '()) '(- - - - - - - -))
(probar "C: una marca repetida" (escena-con-marcas '(7 0 7)) '(x - - - - - - x))
(probar "D: los cuadrados" (construir-lista 4 (lambda (i) (* i i))) '(0 1 4 9))
(probar "D: n = 0 da la vacía" (construir-lista 0 (lambda (i) (* i i))) '())
(probar "D: con list" (construir-lista 3 list) '((0) (1) (2)))
(probar "D: con el opuesto" (construir-lista 5 -) '(0 -1 -2 -3 -4))
