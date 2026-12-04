; fuentes: L99-P20, TLS-rempick
;;; propuesto
; sin-el-k-esimo: la lista l sin su elemento de la posición k, contando
; desde 1, como k-esimo de la sección 1.8. Precondición: 1 <= k <= (length l).
; (sin-el-k-esimo '(do re mi fa) 2) ; ⇒ (do mi fa)
; (sin-el-k-esimo '(do re mi fa) 1) ; ⇒ (re mi fa)

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-el-k-esimo l k)
  ...)
;;; solucion
; firma: (lista-de a) numero -> (lista-de a)
(define (sin-el-k-esimo l k)
  (cond ((= k 1) (cdr l))
        (else (cons (car l) (sin-el-k-esimo (cdr l) (- k 1))))))
;;; alternativa con-uno
; firma: numero -> booleano
(define (uno? n)
  (= n 1))

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-el-k-esimo l k)
  (if (uno? k)
      (cdr l)
      (cons (car l) (sin-el-k-esimo (cdr l) (- k 1)))))
;;; alternativa con-append
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (= n 0)
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (lista-de a) numero -> (lista-de a)
(define (sin-el-k-esimo l k)
  (append (primeros (- k 1) l) (list-tail l k)))
;;; pruebas
(probar "el segundo" (sin-el-k-esimo '(do re mi fa) 2) '(do mi fa))
(probar "el primero" (sin-el-k-esimo '(do re mi fa) 1) '(re mi fa))
(probar "el último" (sin-el-k-esimo '(do re mi fa) 4) '(do re mi))
(probar "de una lista de uno" (sin-el-k-esimo '(sol) 1) '())
(probar "solo esa posición, aunque se repita el valor"
        (sin-el-k-esimo '(la si la si) 3)
        '(la si si))
(probar "elementos que son listas"
        (sin-el-k-esimo '((1 2) (3) (4 5)) 2)
        '((1 2) (4 5)))
(probar "el largo baja en uno"
        (length (sin-el-k-esimo '(a b c d e f g) 5))
        6)
