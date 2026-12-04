; fuentes: CA-ej-count-combos, CA-7.15, CA-7.17, CA-7.21, 61A-L3.3
;;; propuesto
; En el puesto de premios de una kermés, cada premio cuesta una cantidad
; de boletos, y de cada premio se puede llevar más de uno. Una lista de
; precios tiene el precio de cada premio distinto: dos premios distintos
; del mismo precio aparecen dos veces.
; combinaciones: de cuántas maneras se gastan exactamente monto boletos
; en premios de la lista. Una combinación es cuántos se llevan de cada
; premio: el orden en que se eligen no importa.
; lista-de-precios: la lista de precios de una tabla que asocia cada
; precio con la cantidad de premios distintos que cuestan eso.
; (combinaciones '(5 3 1 1) 5) ; ⇒ 10
; (lista-de-precios '((5 . 1) (3 . 1) (1 . 2))) ; ⇒ (5 3 1 1)

; firma: (lista-de natural) entero -> natural
(define (combinaciones precios monto)
  ...)

; firma: (tabla-de natural natural) -> (lista-de natural)
(define (lista-de-precios tabla)
  ...)

(define premios-de-la-kermes
  '((8 . 2) (6 . 1) (5 . 3) (3 . 2) (2 . 4) (1 . 3)))
;;; solucion
; Con el primer premio, o sin él. Si se lleva, se puede volver a
; llevar: la lista sigue entera y el monto baja. Si no, se sigue con
; el resto de la lista y el mismo monto.
; firma: (lista-de natural) entero -> natural
(define (combinaciones precios monto)
  (cond ((= monto 0) 1)
        ((< monto 0) 0)
        ((null? precios) 0)
        (else (+ (combinaciones precios (- monto (car precios)))
                 (combinaciones (cdr precios) monto)))))

; con-copias: k copias de x delante de l.
; firma: a natural (lista-de a) -> (lista-de a)
(define (con-copias x k l)
  (if (= k 0)
      l
      (cons x (con-copias x (- k 1) l))))

; firma: (tabla-de natural natural) -> (lista-de natural)
(define (lista-de-precios tabla)
  (if (null? tabla)
      '()
      (con-copias (car (car tabla))
                  (cdr (car tabla))
                  (lista-de-precios (cdr tabla)))))

(define premios-de-la-kermes
  '((8 . 2) (6 . 1) (5 . 3) (3 . 2) (2 . 4) (1 . 3)))
;;; alternativa sin-montos-negativos
; Si el primer premio cuesta más que el monto, no se puede llevar: se
; sigue sin él, y nunca se llama con un monto negativo.
; firma: (lista-de natural) natural -> natural
(define (combinaciones precios monto)
  (cond ((= monto 0) 1)
        ((null? precios) 0)
        ((> (car precios) monto) (combinaciones (cdr precios) monto))
        (else (+ (combinaciones precios (- monto (car precios)))
                 (combinaciones (cdr precios) monto)))))

; Las copias del primer precio se arman bajando su cantidad en la tabla.
; firma: (tabla-de natural natural) -> (lista-de natural)
(define (lista-de-precios tabla)
  (cond ((null? tabla) '())
        ((= (cdr (car tabla)) 0) (lista-de-precios (cdr tabla)))
        (else (cons (car (car tabla))
                    (lista-de-precios (cons (cons (car (car tabla))
                                                  (- (cdr (car tabla)) 1))
                                            (cdr tabla)))))))

(define premios-de-la-kermes
  '((8 . 2) (6 . 1) (5 . 3) (3 . 2) (2 . 4) (1 . 3)))
;;; pruebas
(probar "monto 0" (combinaciones '(5 3 1 1) 0) 1)
(probar "monto 0, sin premios" (combinaciones '() 0) 1)
(probar "sin premios" (combinaciones '() 4) 0)
(probar "ninguna alcanza justo" (combinaciones '(3) 7) 0)
(probar "con 5 boletos" (combinaciones '(5 3 1 1) 5) 10)
(probar "monedas de 2 y 1, monto 10" (combinaciones '(2 1) 10) 6)
(probar "el orden de los precios no importa"
        (combinaciones '(1 1 3 5) 5)
        (combinaciones '(5 3 1 1) 5))
(probar "la lista de una tabla"
        (lista-de-precios '((5 . 1) (3 . 1) (1 . 2)))
        '(5 3 1 1))
(probar "la tabla vacía" (lista-de-precios '()) '())
(probar "la kermés"
        (lista-de-precios premios-de-la-kermes)
        '(8 8 6 5 5 5 3 3 2 2 2 2 1 1 1))
(probar "la kermés, de 0 a 8 boletos"
        (map (lambda (m) (combinaciones (lista-de-precios premios-de-la-kermes) m))
             '(0 1 2 3 4 5 6 7 8))
        '(1 3 10 24 55 114 225 420 758))
(probar "un peso en monedas de 25, 10, 5 y 1 centavos" (combinaciones '(25 10 5 1) 100) 242)
(probar "con monedas de 50, también" (combinaciones '(50 25 10 5 1) 100) 292)
;;; clasificar
; ¿Cuánto vale (combinaciones precios monto) en cada caso base?
; opciones: 0, 1
"monto es 0"                                   ; ⇒ 1
; Hay una sola manera de gastar 0 boletos: no llevar nada. Esa combinación vacía es la que termina cada camino que gastó justo.
"monto es negativo"                            ; ⇒ 0
; El último premio que se llevó costaba más de lo que quedaba: ese camino no es una combinación.
"la lista está vacía y monto es mayor que 0"   ; ⇒ 0
; Faltan boletos por gastar y no quedan premios para elegir.
"la lista está vacía y monto es 0"             ; ⇒ 1
; Se gastó justo: no hace falta ningún premio más. Por eso la pregunta por el 0 va antes que la de la lista vacía.
