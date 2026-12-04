; fuentes: CA-15.9
;;; propuesto
; Un tablero de monedas es una lista de filas, y cada fila una lista de
; los símbolos cara y ceca. Las filas y las columnas se numeran desde 0.
; volteado: el tablero nuevo, con la moneda de la fila i y la columna j
; dada vuelta, y también sus vecinas de arriba, abajo, izquierda y
; derecha que existan.
; (volteado '((cara cara) (cara cara)) 0 0) ; ⇒ ((ceca ceca) (ceca cara))

; firma: tablero numero numero -> tablero
(define (volteado t i j)
  ...)
;;; solucion
; firma: simbolo -> simbolo
(define (dada-vuelta m)
  (if (eq? m 'cara) 'ceca 'cara))

; tocada?: si la moneda (f, c) es la (i, j) o una de sus cuatro vecinas.
; firma: numero numero numero numero -> booleano
(define (tocada? f c i j)
  (<= (+ (abs (- f i)) (abs (- c j))) 1))

; La fila f, desde la columna c: cada moneda tocada se da vuelta.
; firma: (lista-de simbolo) numero numero numero numero -> (lista-de simbolo)
(define (fila-volteada fila f c i j)
  (if (null? fila)
      '()
      (cons (if (tocada? f c i j) (dada-vuelta (car fila)) (car fila))
            (fila-volteada (cdr fila) f (+ c 1) i j))))

; El tablero desde la fila f.
; firma: tablero numero numero numero -> tablero
(define (volteado-desde t f i j)
  (if (null? t)
      '()
      (cons (fila-volteada (car t) f 0 i j)
            (volteado-desde (cdr t) (+ f 1) i j))))

; firma: tablero numero numero -> tablero
(define (volteado t i j)
  (volteado-desde t 0 i j))
;;; pruebas
(define todas-caras '((cara cara cara) (cara cara cara) (cara cara cara)))
(probar "en una esquina" (volteado '((cara cara) (cara cara)) 0 0) '((ceca ceca) (ceca cara)))
(probar "en el centro" (volteado todas-caras 1 1) '((cara ceca cara) (ceca ceca ceca) (cara ceca cara)))
(probar "en un borde" (volteado todas-caras 2 1) '((cara cara cara) (cara ceca cara) (ceca ceca ceca)))
(probar "dos veces vuelve" (volteado (volteado todas-caras 1 2) 1 2) todas-caras)
(probar "una sola moneda" (volteado '((ceca)) 0 0) '((cara)))
