; fuentes: FRBA-G4-L2
;;; propuesto
; Un monitor mide la frecuencia cardíaca cada 10 minutos: la primera
; medición es la del minuto 0, la segunda la del minuto 10, y así.
; medicion-en: la medición del minuto m (m es múltiplo de 10 y está dentro
; de la lista).
; mediciones-hasta: la lista de las mediciones de los minutos 0 a m, los dos
; incluidos.
; n-esimo y primeros, de la sección, ya están escritas.
; (medicion-en 20) ; ⇒ 81
; (mediciones-hasta 20) ; ⇒ (72 76 81)

(define mediciones '(72 76 81 95 102 88 79))

; firma: (lista-de a) numero -> a
(define (n-esimo l n)
  (if (= n 0)
      (car l)
      (n-esimo (cdr l) (- n 1))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero -> numero
(define (medicion-en m)
  ...)

; firma: numero -> (lista-de numero)
(define (mediciones-hasta m)
  ...)
;;; solucion
(define mediciones '(72 76 81 95 102 88 79))

; firma: (lista-de a) numero -> a
(define (n-esimo l n)
  (if (= n 0)
      (car l)
      (n-esimo (cdr l) (- n 1))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero -> numero
(define (medicion-en m)
  (n-esimo mediciones (quotient m 10)))

; firma: numero -> (lista-de numero)
(define (mediciones-hasta m)
  (primeros (+ (quotient m 10) 1) mediciones))
;;; pruebas
(probar "el minuto 0" (medicion-en 0) 72)
(probar "el minuto 20" (medicion-en 20) 81)
(probar "el minuto 60, el último" (medicion-en 60) 79)
(probar "hasta el minuto 0" (mediciones-hasta 0) '(72))
(probar "hasta el minuto 20" (mediciones-hasta 20) '(72 76 81))
(probar "hasta el minuto 60, todas" (mediciones-hasta 60) mediciones)
(probar "la última de las mediciones hasta m es la del minuto m"
        (car (reverse (mediciones-hasta 40)))
        (medicion-en 40))
