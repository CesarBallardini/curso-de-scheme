; fuentes: UA-P06-E1
;;; propuesto
; pegadas-desde: la cadena s seguida de todas las cadenas de l, en orden,
; con un proceso iterativo.
; Invariante: (pegadas-desde l s) = s seguida de las cadenas de l
; pegadas-de-cola: las cadenas de l, una detrás de otra.
; extremos-desde: el par (menor . mayor) de los números de l junto con
; menor y mayor, con un proceso iterativo y una sola pasada.
; Invariante: el resultado es el par del menor y el mayor entre menor,
; mayor y los números de l.
; extremos: el par (menor . mayor) de una lista no vacía de números.
; (pegadas-de-cola '("cha" "ca" "ri" "ta")) ; ⇒ "chacarita"
; (extremos '(4 9 1 7)) ; ⇒ (1 . 9)

; firma: (lista-de cadena) cadena -> cadena
(define (pegadas-desde l s)
  ...)

; firma: (lista-de cadena) -> cadena
(define (pegadas-de-cola l)
  ...)

; firma: (lista-de numero) numero numero -> (par-de numero numero)
(define (extremos-desde l menor mayor)
  ...)

; firma: (lista-no-vacia-de numero) -> (par-de numero numero)
(define (extremos l)
  ...)
;;; solucion
; Invariante: (pegadas-desde l s) = s seguida de las cadenas de l
; firma: (lista-de cadena) cadena -> cadena
(define (pegadas-desde l s)
  (if (null? l)
      s
      (pegadas-desde (cdr l) (string-append s (car l)))))

; firma: (lista-de cadena) -> cadena
(define (pegadas-de-cola l)
  (pegadas-desde l ""))

; Invariante: el resultado es el par del menor y el mayor entre menor,
; mayor y los números de l.
; firma: (lista-de numero) numero numero -> (par-de numero numero)
(define (extremos-desde l menor mayor)
  (cond ((null? l) (cons menor mayor))
        ((< (car l) menor) (extremos-desde (cdr l) (car l) mayor))
        ((> (car l) mayor) (extremos-desde (cdr l) menor (car l)))
        (else (extremos-desde (cdr l) menor mayor))))

; firma: (lista-no-vacia-de numero) -> (par-de numero numero)
(define (extremos l)
  (extremos-desde (cdr l) (car l) (car l)))
;;; alternativa con-min-y-max
; Con min y max de dos argumentos, una sola llamada recursiva.
; firma: (lista-de cadena) cadena -> cadena
(define (pegadas-desde l s)
  (if (null? l)
      s
      (pegadas-desde (cdr l) (string-append s (car l)))))

; firma: (lista-de cadena) -> cadena
(define (pegadas-de-cola l)
  (pegadas-desde l ""))

; firma: (lista-de numero) numero numero -> (par-de numero numero)
(define (extremos-desde l menor mayor)
  (if (null? l)
      (cons menor mayor)
      (extremos-desde (cdr l) (min menor (car l)) (max mayor (car l)))))

; firma: (lista-no-vacia-de numero) -> (par-de numero numero)
(define (extremos l)
  (extremos-desde (cdr l) (car l) (car l)))
;;; pruebas
(probar "cuatro sílabas" (pegadas-de-cola '("cha" "ca" "ri" "ta")) "chacarita")
(probar "la vacía" (pegadas-de-cola '()) "")
(probar "con cadenas vacías" (pegadas-de-cola '("" "ab" "")) "ab")
(probar "desde una cadena" (pegadas-desde '("b" "c") "a") "abc")
(probar "extremos" (extremos '(4 9 1 7)) '(1 . 9))
(probar "un solo número" (extremos '(5)) '(5 . 5))
(probar "con negativos" (extremos '(-2 -8 3 3)) '(-8 . 3))
(probar "ordenada" (extremos '(1 2 3 4)) '(1 . 4))
(probar "desde menor y mayor" (extremos-desde '(6) 2 5) '(2 . 6))
;;; contexto
; Con string-append al revés: la cadena acumulada va detrás.
(define (pegadas-al-reves-desde l s)
  (if (null? l)
      s
      (pegadas-al-reves-desde (cdr l) (string-append (car l) s))))
;;; predecir
(pegadas-al-reves-desde '("cha" "ca" "ri" "ta") "") ; ⇒ "taricacha"
; Cada cadena nueva va delante de las anteriores: la última queda primera, como los cons de un acumulador.
