; fuentes: DP-6.1-4
;;; propuesto
; cadena-repetida, del ejemplo 3-6-repetida, sin recursión: la cadena s
; escrita n veces seguidas. Con intervalo (ya escrita), map y un plegado
; con string-append. Con n igual a 0, la cadena vacía.
; (cadena-repetida "ja" 3)                    ; ⇒ "jajaja"
; (cadena-repetida "-" 0)                     ; ⇒ ""

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: cadena natural -> cadena
(define (cadena-repetida s n)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; La lista de los n números de 1 a n, cada uno cambiado por s, y las n
; copias unidas. string-append recibe dos cadenas y da una: se pasa
; tal cual, con "" para la vacía.
; firma: cadena natural -> cadena
(define (cadena-repetida s n)
  (plegar-derecha string-append "" (map (lambda (i) s) (intervalo 1 n))))
;;; alternativa con-plegar-izquierda
; Sin map: el plegado recorre los números y no los mira; cada uno agrega
; una copia más a lo acumulado.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: cadena natural -> cadena
(define (cadena-repetida s n)
  (plegar-izquierda (lambda (hecha i) (string-append hecha s)) "" (intervalo 1 n)))
;;; alternativa con-apply
; apply, de la sección 1.5: string-append recibe cualquier cantidad de
; cadenas, y apply le pasa las n copias de una vez.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: cadena natural -> cadena
(define (cadena-repetida s n)
  (apply string-append (map (lambda (i) s) (intervalo 1 n))))
;;; pruebas
(probar "tres veces" (cadena-repetida "ja" 3) "jajaja")
(probar "cero veces" (cadena-repetida "-" 0) "")
(probar "una vez" (cadena-repetida "eco" 1) "eco")
(probar "la cadena vacía" (cadena-repetida "" 4) "")
(probar "con espacios" (cadena-repetida "la " 2) "la la ")
(probar "veinte veces" (string-length (cadena-repetida "xyz" 20)) 60)
