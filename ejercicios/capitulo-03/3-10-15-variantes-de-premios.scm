; fuentes: CA-7.18, CA-7.19, CA-7.20
;;; propuesto
; combinaciones, del ejercicio 3-10-14, ya está escrita: de cuántas
; maneras se gasta exactamente monto en premios de la lista de precios,
; pudiendo llevar más de uno de cada premio.
; combinaciones-hasta: de cuántas maneras se gastan maximo boletos o
; menos (los que sobran se guardan), pudiendo repetir. La combinación
; vacía cuenta.
; combinaciones-sin-repetir: de cuántas maneras se gasta exactamente
; monto llevando a lo sumo uno de cada premio.
; combinaciones-hasta-sin-repetir: maximo boletos o menos, a lo sumo uno
; de cada premio.
; (combinaciones-hasta '(5 3 1 1) 2) ; ⇒ 6
; (combinaciones-sin-repetir '(5 3 1 1) 5) ; ⇒ 2

; firma: (lista-de natural) entero -> natural
(define (combinaciones precios monto)
  (cond ((= monto 0) 1)
        ((< monto 0) 0)
        ((null? precios) 0)
        (else (+ (combinaciones precios (- monto (car precios)))
                 (combinaciones (cdr precios) monto)))))

; firma: (lista-de natural) entero -> natural
(define (combinaciones-hasta precios maximo)
  ...)

; firma: (lista-de natural) entero -> natural
(define (combinaciones-sin-repetir precios monto)
  ...)

; firma: (lista-de natural) entero -> natural
(define (combinaciones-hasta-sin-repetir precios maximo)
  ...)

(define precios-de-la-kermes '(8 8 6 5 5 5 3 3 2 2 2 2 1 1 1))
;;; solucion
; firma: (lista-de natural) entero -> natural
(define (combinaciones precios monto)
  (cond ((= monto 0) 1)
        ((< monto 0) 0)
        ((null? precios) 0)
        (else (+ (combinaciones precios (- monto (car precios)))
                 (combinaciones (cdr precios) monto)))))

; Cambia el caso de la lista vacía: si no se pasó, lo elegido hasta aquí
; ya es una combinación, aunque sobren boletos.
; firma: (lista-de natural) entero -> natural
(define (combinaciones-hasta precios maximo)
  (cond ((= maximo 0) 1)
        ((< maximo 0) 0)
        ((null? precios) 1)
        (else (+ (combinaciones-hasta precios (- maximo (car precios)))
                 (combinaciones-hasta (cdr precios) maximo)))))

; Cambia la llamada que lleva el primer premio: después de llevarlo, se
; sigue con el resto de la lista, y no se lo puede volver a llevar.
; firma: (lista-de natural) entero -> natural
(define (combinaciones-sin-repetir precios monto)
  (cond ((= monto 0) 1)
        ((< monto 0) 0)
        ((null? precios) 0)
        (else (+ (combinaciones-sin-repetir (cdr precios) (- monto (car precios)))
                 (combinaciones-sin-repetir (cdr precios) monto)))))

; Los dos cambios juntos.
; firma: (lista-de natural) entero -> natural
(define (combinaciones-hasta-sin-repetir precios maximo)
  (cond ((= maximo 0) 1)
        ((< maximo 0) 0)
        ((null? precios) 1)
        (else (+ (combinaciones-hasta-sin-repetir (cdr precios) (- maximo (car precios)))
                 (combinaciones-hasta-sin-repetir (cdr precios) maximo)))))

(define precios-de-la-kermes '(8 8 6 5 5 5 3 3 2 2 2 2 1 1 1))
;;; alternativa sumando-los-exactos
; firma: (lista-de natural) entero -> natural
(define (combinaciones precios monto)
  (cond ((= monto 0) 1)
        ((< monto 0) 0)
        ((null? precios) 0)
        (else (+ (combinaciones precios (- monto (car precios)))
                 (combinaciones (cdr precios) monto)))))

; firma: (lista-de natural) entero -> natural
(define (combinaciones-sin-repetir precios monto)
  (cond ((= monto 0) 1)
        ((< monto 0) 0)
        ((null? precios) 0)
        (else (+ (combinaciones-sin-repetir (cdr precios) (- monto (car precios)))
                 (combinaciones-sin-repetir (cdr precios) monto)))))

; Gastar maximo o menos es gastar justo 0, o justo 1, ..., o justo
; maximo: se suman las combinaciones exactas de cada monto.
; firma: (lista-de natural) entero -> natural
(define (combinaciones-hasta precios maximo)
  (if (< maximo 0)
      0
      (+ (combinaciones precios maximo)
         (combinaciones-hasta precios (- maximo 1)))))

; firma: (lista-de natural) entero -> natural
(define (combinaciones-hasta-sin-repetir precios maximo)
  (if (< maximo 0)
      0
      (+ (combinaciones-sin-repetir precios maximo)
         (combinaciones-hasta-sin-repetir precios (- maximo 1)))))

(define precios-de-la-kermes '(8 8 6 5 5 5 3 3 2 2 2 2 1 1 1))
;;; pruebas
(probar "hasta 0" (combinaciones-hasta '(5 3 1 1) 0) 1)
(probar "hasta 2" (combinaciones-hasta '(5 3 1 1) 2) 6)
(probar "hasta, sin premios" (combinaciones-hasta '() 7) 1)
(probar "hasta, de 0 a 6"
        (map (lambda (m) (combinaciones-hasta '(5 3 1 1) m)) '(0 1 2 3 4 5 6))
        '(1 3 6 11 18 28 42))
(probar "hasta: la suma de las exactas"
        (combinaciones-hasta precios-de-la-kermes 8)
        (apply + (map (lambda (m) (combinaciones precios-de-la-kermes m))
                      '(0 1 2 3 4 5 6 7 8))))
(probar "sin repetir, justo 5" (combinaciones-sin-repetir '(5 3 1 1) 5) 2)
(probar "sin repetir, de 0 a 6"
        (map (lambda (m) (combinaciones-sin-repetir '(5 3 1 1) m)) '(0 1 2 3 4 5 6))
        '(1 2 1 1 2 2 2))
(probar "sin repetir, más que todo junto" (combinaciones-sin-repetir '(5 3 1 1) 11) 0)
(probar "sin repetir, la kermés" (combinaciones-sin-repetir precios-de-la-kermes 8) 118)
(probar "hasta sin repetir, de 0 a 6"
        (map (lambda (m) (combinaciones-hasta-sin-repetir '(5 3 1 1) m)) '(0 1 2 3 4 5 6))
        '(1 3 4 5 7 9 11))
(probar "hasta sin repetir, con boletos de sobra: todos los subconjuntos"
        (combinaciones-hasta-sin-repetir '(5 3 1 1) 100)
        16)
(probar "hasta sin repetir, la kermés" (combinaciones-hasta-sin-repetir precios-de-la-kermes 8) 347)
