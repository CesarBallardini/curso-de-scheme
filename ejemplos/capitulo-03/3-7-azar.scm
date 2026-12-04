; fuentes: L99-P23, TYS-5.3-ej1, CS2500-S23-Lab8-8, HtDP1e-ext-6, DP-ej-piedra-papel-tijera
; El azar con semilla: cada función recibe la semilla y devuelve la nueva
; junto con su resultado, en un par.

; (aleatorio semilla n) da (k . siguiente-semilla), con k entre 0 y n - 1.
(aleatorio 2026 10)                            ; ⇒ (9 . 34067789)
(aleatorio 2026 10)                            ; ⇒ (9 . 34067789)

; k-esimo (sección 1.8), contando desde 1.
; firma: (lista-de a) natural -> a
(define (k-esimo l k)
  (if (= k 1)
      (car l)
      (k-esimo (cdr l) (- k 1))))

; sin-el-k-esimo (ejercicio 3-2-01).
; firma: (lista-de a) natural -> (lista-de a)
(define (sin-el-k-esimo l k)
  (if (= k 1)
      (cdr l)
      (cons (car l) (sin-el-k-esimo (cdr l) (- k 1)))))

; elegido-al-azar: un elemento de una lista no vacía, al azar, y la
; semilla que sigue.
; firma: (lista-no-vacia-de a) semilla -> (par-de a semilla)
(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (k-esimo l (+ 1 (car sorteo))) (cdr sorteo))))

(elegido-al-azar '(mate cafe te) 2026)         ; ⇒ (te . 34067789)

; elegidos-sobre: n elementos distintos de l, al azar, delante de los ya
; elegidos, y la semilla que sigue. Tiene dos acumuladores: elegidos y
; semilla. Invariante: elegidos y l, juntos, tienen los elementos de la
; lista original, sin repetir ninguno.
; firma: (lista-de a) natural semilla (lista-de a)
;        -> (par-de (lista-de a) semilla)
(define (elegidos-sobre l n semilla elegidos)
  (if (= n 0)
      (cons elegidos semilla)
      (let* ((sorteo (aleatorio semilla (length l)))
             (k (+ 1 (car sorteo))))
        (elegidos-sobre (sin-el-k-esimo l k)
                        (- n 1)
                        (cdr sorteo)
                        (cons (k-esimo l k) elegidos)))))

; elegidos-al-azar: n elementos distintos de l, al azar (L-99 P23).
; firma: (lista-de a) natural semilla -> (par-de (lista-de a) semilla)
(define (elegidos-al-azar l n semilla)
  (elegidos-sobre l n semilla '()))

(car (elegidos-al-azar '(a b c d e f g h) 3 2026)) ; ⇒ (d a f)
(car (elegidos-al-azar '(a b c d e f g h) 3 7))    ; ⇒ (b h a)

; Encadenar: el segundo sorteo usa la semilla que dejó el primero.
(let* ((primero (elegidos-al-azar '(a b c d e f g h) 3 2026))
       (segundo (elegidos-al-azar '(a b c d e f g h) 3 (cdr primero))))
  (list (car primero) (car segundo)))          ; ⇒ ((d a f) (g c b))

; numeros-al-azar: n números entre 0 y tope - 1, para probar funciones con
; datos que no se escriben a mano. Recursión sobre el natural n.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

(car (numeros-al-azar 6 100 2026))             ; ⇒ (89 28 70 85 90 46)
