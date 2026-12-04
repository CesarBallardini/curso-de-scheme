; fuentes: —
;;; propuesto
; Los números de la lista, del mayor al menor.
(define (de-mayor-a-menor numeros)
  ...)

; Las cadenas de la lista, de la más corta a la más larga. Las de igual
; largo conservan su orden original.
(define (por-largo cadenas)
  ...)
;;; solucion
(define (de-mayor-a-menor numeros)
  (sort numeros >))

(define (mas-corta? a b)
  (< (string-length a) (string-length b)))

(define (por-largo cadenas)
  (sort cadenas mas-corta?))
;;; alternativa con-lambda
(define (de-mayor-a-menor numeros)
  (sort numeros (lambda (a b) (> a b))))

(define (por-largo cadenas)
  (sort cadenas
        (lambda (a b) (< (string-length a) (string-length b)))))
;;; pruebas
(probar "mayor a menor" (de-mayor-a-menor '(4 9 1 7)) '(9 7 4 1))
(probar "mayor a menor, con repetidos" (de-mayor-a-menor '(2 5 2 5 1)) '(5 5 2 2 1))
(probar "mayor a menor, vacía" (de-mayor-a-menor '()) '())
(probar "no cambia el argumento" (let ((l (quote (1 3 2)))) (list (de-mayor-a-menor l) l)) (quote ((3 2 1) (1 3 2))))
(probar "por largo" (por-largo '("manzana" "uva" "pera")) '("uva" "pera" "manzana"))
(probar "por largo, estable" (por-largo '("mate" "sol" "luna" "mar")) '("sol" "mar" "mate" "luna"))
(probar "por largo, vacía" (por-largo '()) '())
