; fuentes: CS3-fa03-mt2-P3
;;; propuesto
; tiradas: las tiradas posibles de dos dados de n caras, como pares
; (a . b) con a menor o igual que b: (1 . 2) está, y (2 . 1) no, porque es
; la misma tirada.
; tiradas-desde genera los pares desde (a . b), en orden: primero todos
; los de a, con b subiendo hasta n; después los de a + 1.
; Completar los tres huecos (...).
; (tiradas 3) ; ⇒ ((1 . 1) (1 . 2) (1 . 3) (2 . 2) (2 . 3) (3 . 3))

; firma: natural natural natural -> (lista-de (par-de natural natural))
(define (tiradas-desde a b n)
  (cond ((> a n) '())
        ((> b n) (tiradas-desde ... ... n))
        (else (cons (cons a b) (tiradas-desde a ... n)))))

; firma: natural -> (lista-de (par-de natural natural))
(define (tiradas n)
  (tiradas-desde 1 1 n))
;;; solucion
; Cuando b pasa de n, se sigue con a + 1, y b vuelve a empezar desde a + 1:
; los b menores ya salieron con un a menor.
; firma: natural natural natural -> (lista-de (par-de natural natural))
(define (tiradas-desde a b n)
  (cond ((> a n) '())
        ((> b n) (tiradas-desde (+ a 1) (+ a 1) n))
        (else (cons (cons a b) (tiradas-desde a (+ b 1) n)))))

; firma: natural -> (lista-de (par-de natural natural))
(define (tiradas n)
  (tiradas-desde 1 1 n))
;;; pruebas
(probar "tres caras" (tiradas 3) '((1 . 1) (1 . 2) (1 . 3) (2 . 2) (2 . 3) (3 . 3)))
(probar "una cara" (tiradas 1) '((1 . 1)))
(probar "dos caras" (tiradas 2) '((1 . 1) (1 . 2) (2 . 2)))
(probar "seis caras" (length (tiradas 6)) 21)
(probar "ninguna cara" (tiradas 0) '())
