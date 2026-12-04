; fuentes: HtDP2e-ej-260, HtDP2e-ej-484
;;; propuesto
; minimo (3-4-01) nombra con let el mínimo del resto; minimo-sin-let
; escribe la llamada sobre el resto dos veces: una para comparar y otra
; para devolverla. Las dos ya están escritas.
; llamadas-de-minimo: cuántas veces se llama a minimo para calcular
; (minimo l), contando la primera.
; llamadas-de-minimo-sin-let: lo mismo, para minimo-sin-let.
; (llamadas-de-minimo '(3 2 1)) ; ⇒ 3
; (llamadas-de-minimo-sin-let '(3 2 1)) ; ⇒ 7

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (let ((minimo-del-resto (minimo (cdr l))))
        (if (< (car l) minimo-del-resto)
            (car l)
            minimo-del-resto))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo-sin-let l)
  (cond ((null? (cdr l)) (car l))
        ((< (car l) (minimo-sin-let (cdr l))) (car l))
        (else (minimo-sin-let (cdr l)))))

; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo l)
  ...)

; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo-sin-let l)
  ...)
;;; solucion
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (let ((minimo-del-resto (minimo (cdr l))))
        (if (< (car l) minimo-del-resto)
            (car l)
            minimo-del-resto))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo-sin-let l)
  (cond ((null? (cdr l)) (car l))
        ((< (car l) (minimo-sin-let (cdr l))) (car l))
        (else (minimo-sin-let (cdr l)))))

; Con un elemento, una llamada; si no, la llamada más las del resto,
; que se calcula una vez.
; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo l)
  (if (null? (cdr l))
      1
      (+ 1 (llamadas-de-minimo (cdr l)))))

; Los mismos tres casos que minimo-sin-let. Para saber qué rama toma
; hace falta el mínimo del resto: lo da minimo, con el mismo valor y sin
; repetir llamadas. En la tercera rama, el resto se calcula dos veces, y
; las dos cuestan lo mismo: se cuenta una vez y se duplica.
; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo-sin-let l)
  (cond ((null? (cdr l)) 1)
        ((< (car l) (minimo (cdr l)))
         (+ 1 (llamadas-de-minimo-sin-let (cdr l))))
        (else (+ 1 (* 2 (llamadas-de-minimo-sin-let (cdr l)))))))
;;; alternativa con-dos-llamadas
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (let ((minimo-del-resto (minimo (cdr l))))
        (if (< (car l) minimo-del-resto)
            (car l)
            minimo-del-resto))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo-sin-let l)
  (cond ((null? (cdr l)) (car l))
        ((< (car l) (minimo-sin-let (cdr l))) (car l))
        (else (minimo-sin-let (cdr l)))))

; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo l)
  (if (null? (cdr l))
      1
      (+ 1 (llamadas-de-minimo (cdr l)))))

; La cuenta copia la forma de minimo-sin-let, con sus dos llamadas
; sobre el resto: da el mismo número, pero tarda tanto como lo que mide.
; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo-sin-let l)
  (cond ((null? (cdr l)) 1)
        ((< (car l) (minimo-sin-let (cdr l)))
         (+ 1 (llamadas-de-minimo-sin-let (cdr l))))
        (else (+ 1
                 (llamadas-de-minimo-sin-let (cdr l))
                 (llamadas-de-minimo-sin-let (cdr l))))))
;;; alternativa con-el-par
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (let ((minimo-del-resto (minimo (cdr l))))
        (if (< (car l) minimo-del-resto)
            (car l)
            minimo-del-resto))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo-sin-let l)
  (cond ((null? (cdr l)) (car l))
        ((< (car l) (minimo-sin-let (cdr l))) (car l))
        (else (minimo-sin-let (cdr l)))))

; minimo-contado: el par (mínimo . llamadas de minimo).
; firma: (lista-no-vacia-de numero) -> (par-de numero natural)
(define (minimo-contado l)
  (if (null? (cdr l))
      (cons (car l) 1)
      (let ((del-resto (minimo-contado (cdr l))))
        (cons (min (car l) (car del-resto)) (+ 1 (cdr del-resto))))))

; minimo-sin-let-contado: el par (mínimo . llamadas de minimo-sin-let).
; La rama que llama dos veces suma las llamadas de las dos, que son
; iguales: el par del resto se calcula una vez.
; firma: (lista-no-vacia-de numero) -> (par-de numero natural)
(define (minimo-sin-let-contado l)
  (if (null? (cdr l))
      (cons (car l) 1)
      (let ((del-resto (minimo-sin-let-contado (cdr l))))
        (if (< (car l) (car del-resto))
            (cons (car l) (+ 1 (cdr del-resto)))
            (cons (car del-resto) (+ 1 (* 2 (cdr del-resto))))))))

; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo l)
  (cdr (minimo-contado l)))

; firma: (lista-no-vacia-de numero) -> natural
(define (llamadas-de-minimo-sin-let l)
  (cdr (minimo-sin-let-contado l)))
;;; pruebas
; decreciente: (n n-1 ... 1); creciente: (1 2 ... n).
(define (decreciente n)
  (if (= n 0)
      '()
      (cons n (decreciente (- n 1)))))
(define (creciente-desde k n)
  (if (> k n)
      '()
      (cons k (creciente-desde (+ k 1) n))))
(probar "minimo, un elemento" (llamadas-de-minimo '(7)) 1)
(probar "minimo, de mayor a menor" (llamadas-de-minimo '(3 2 1)) 3)
(probar "minimo, doce elementos" (llamadas-de-minimo (decreciente 12)) 12)
(probar "sin let, un elemento" (llamadas-de-minimo-sin-let '(7)) 1)
(probar "sin let, (3 2 1)" (llamadas-de-minimo-sin-let '(3 2 1)) 7)
(probar "sin let, de menor a mayor: n"
        (map (lambda (n) (llamadas-de-minimo-sin-let (creciente-desde 1 n))) '(1 2 3 6 12))
        '(1 2 3 6 12))
(probar "sin let, de mayor a menor: 2^n - 1"
        (map (lambda (n) (llamadas-de-minimo-sin-let (decreciente n))) '(1 2 3 4 5 8 12))
        (map (lambda (n) (- (expt 2 n) 1)) '(1 2 3 4 5 8 12)))
(probar "sin let, todos iguales" (llamadas-de-minimo-sin-let '(4 4 4 4)) 15)
(probar "sin let, mezclada" (llamadas-de-minimo-sin-let '(3 1 4 1 5 9 2 6)) 103)
(probar "sin let, el mínimo adelante" (llamadas-de-minimo-sin-let '(0 9 8 7 6 5)) 32)
;;; clasificar
; ¿Cómo crece la cantidad de llamadas con el largo n de la lista?
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"minimo, con cualquier lista"                  ; ⇒ lineal
; Una llamada por elemento: el let calcula el mínimo del resto una sola vez.
"minimo-sin-let, con la lista de menor a mayor" ; ⇒ lineal
; Cada elemento es menor que el mínimo del resto: la segunda rama devuelve el car, y el resto se calculó una vez.
"minimo-sin-let, con la lista de mayor a menor" ; ⇒ exponencial
; Ningún elemento es menor que el mínimo del resto: la tercera rama vuelve a calcularlo, y cada elemento duplica las llamadas. 2^n − 1.
"minimo-sin-let, con todos los elementos iguales" ; ⇒ exponencial
; (< 4 4) es falso: los iguales caen en la tercera rama, como la lista de mayor a menor.
