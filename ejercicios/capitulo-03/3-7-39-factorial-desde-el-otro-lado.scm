; fuentes: CA-3.1
;;; propuesto
; n! es 1 · 2 · 3 · ... · n. El factorial iterativo de la sección multiplica
; desde n hacia abajo; este multiplica desde 1 hacia arriba.
; producto-por-tramo: a por el producto de los enteros de k a n (si k pasa
; a n, el tramo es vacío y su producto es 1).
; Invariante: (producto-por-tramo a k n) = a · k · (k + 1) · ... · n
; factorial-subiendo: n!, con producto-por-tramo.
; (factorial-subiendo 5) ; ⇒ 120

; firma: natural natural natural -> natural
(define (producto-por-tramo a k n)
  ...)

; firma: natural -> natural
(define (factorial-subiendo n)
  ...)
;;; solucion
; Invariante: (producto-por-tramo a k n) = a · k · (k + 1) · ... · n
; firma: natural natural natural -> natural
(define (producto-por-tramo a k n)
  (if (> k n)
      a
      (producto-por-tramo (* a k) (+ k 1) n)))

; firma: natural -> natural
(define (factorial-subiendo n)
  (producto-por-tramo 1 1 n))
;;; alternativa con-let-con-nombre
; firma: natural natural natural -> natural
(define (producto-por-tramo a k n)
  (if (> k n)
      a
      (producto-por-tramo (* a k) (+ k 1) n)))

; firma: natural -> natural
(define (factorial-subiendo n)
  (let subir ((a 1) (k 1))
    (if (> k n)
        a
        (subir (* a k) (+ k 1)))))
;;; pruebas
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
(probar "5!" (factorial-subiendo 5) 120)
(probar "0!" (factorial-subiendo 0) 1)
(probar "1!" (factorial-subiendo 1) 1)
(probar "20!" (factorial-subiendo 20) (factorial 20))
(probar "un tramo" (producto-por-tramo 1 4 6) 120)
(probar "un tramo vacío" (producto-por-tramo 7 5 4) 7)
(probar "con a" (producto-por-tramo 2 3 4) 24)
;;; contexto
(define (producto-por-tramo a k n)
  (if (> k n)
      a
      (producto-por-tramo (* a k) (+ k 1) n)))
;;; predecir
; La traza de (factorial-subiendo 4): cada renglón cumple el invariante.
(producto-por-tramo 1 1 4)                     ; ⇒ 24
(producto-por-tramo 1 2 4)                     ; ⇒ 24
; a = 1 · 1: el primer factor es 1, que no cambia nada.
(producto-por-tramo 2 3 4)                     ; ⇒ 24
(producto-por-tramo 6 4 4)                     ; ⇒ 24
(producto-por-tramo 24 5 4)                    ; ⇒ 24
; k pasó a n: el tramo es vacío, y la respuesta es a.
