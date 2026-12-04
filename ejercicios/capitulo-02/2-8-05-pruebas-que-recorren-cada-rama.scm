; fuentes: CS3-fa91-mt1-P3d, HtDP2e-ej-50, CS2500-F16-Ex1-3
;;; propuesto
; 1. La diferencia de alturas ya está escrita. Escribir casos-de-alturas,
;    una lista de casos que recorra las tres cláusulas del cond. Cada caso
;    es una lista (altura-a altura-b resultado), con el resultado calculado
;    a mano; por ejemplo, ((1 . 72) (1 . 65) (primero . 7)).

; Una altura es un par (metros . centímetros).
; firma: (par-de numero numero) -> numero
(define (en-centimetros altura)
  (+ (* 100 (car altura)) (cdr altura)))

; firma: (par-de numero numero) (par-de numero numero) -> (par-de simbolo numero)
; propósito: quién es más alto, primero o segundo (o iguales), y por cuántos centímetros.
(define (diferencia-de-alturas a b)
  (let ((ca (en-centimetros a))
        (cb (en-centimetros b)))
    (cond ((> ca cb) (cons 'primero (- ca cb)))
          ((< ca cb) (cons 'segundo (- cb ca)))
          (else (cons 'iguales 0)))))

(define casos-de-alturas
  '(((1 . 72) (1 . 65) (primero . 7))
    ...))

; 2. Escribir sensacion, que recibe una temperatura en grados y devuelve el
;    símbolo frio por debajo de 12, templado desde 12 y por debajo de 25, y
;    calor desde 25. Después, casos-de-sensacion: cada caso es una lista
;    (grados resultado), con uno por cláusula y uno en cada borde.

; firma: numero -> simbolo
(define (sensacion grados)
  ...)

(define casos-de-sensacion
  '(...))
;;; solucion
; Una altura es un par (metros . centímetros).
; firma: (par-de numero numero) -> numero
(define (en-centimetros altura)
  (+ (* 100 (car altura)) (cdr altura)))

; firma: (par-de numero numero) (par-de numero numero) -> (par-de simbolo numero)
; propósito: quién es más alto, primero o segundo (o iguales), y por cuántos centímetros.
(define (diferencia-de-alturas a b)
  (let ((ca (en-centimetros a))
        (cb (en-centimetros b)))
    (cond ((> ca cb) (cons 'primero (- ca cb)))
          ((< ca cb) (cons 'segundo (- cb ca)))
          (else (cons 'iguales 0)))))

(define casos-de-alturas
  '(((1 . 72) (1 . 65) (primero . 7))
    ((1 . 58) (1 . 80) (segundo . 22))
    ((1 . 70) (1 . 70) (iguales . 0))
    ((2 . 0) (1 . 99) (primero . 1))))

; firma: numero -> simbolo
; propósito: la sensación que corresponde a una temperatura en grados.
(define (sensacion grados)
  (cond ((< grados 12) 'frio)
        ((< grados 25) 'templado)
        (else 'calor)))

(define casos-de-sensacion
  '((3 frio)
    (18 templado)
    (31 calor)
    (11.9 frio)
    (12 templado)
    (24.9 templado)
    (25 calor)
    (-5 frio)))
;;; pruebas
(define (todos? cumple? lista)
  (or (null? lista)
      (and (cumple? (car lista)) (todos? cumple? (cdr lista)))))
(define (alguno? cumple? lista)
  (and (pair? lista)
       (or (cumple? (car lista)) (alguno? cumple? (cdr lista)))))
(define (diferencia-esperada a b)
  (let ((ca (+ (* 100 (car a)) (cdr a)))
        (cb (+ (* 100 (car b)) (cdr b))))
    (cond ((> ca cb) (cons 'primero (- ca cb)))
          ((< ca cb) (cons 'segundo (- cb ca)))
          (else (cons 'iguales 0)))))
(define (sensacion-esperada grados)
  (cond ((< grados 12) 'frio)
        ((< grados 25) 'templado)
        (else 'calor)))
(define (quien caso) (car (caddr caso)))

(probar "cada caso de alturas tiene el resultado correcto"
        (todos? (lambda (caso)
                  (equal? (diferencia-esperada (car caso) (cadr caso)) (caddr caso)))
                casos-de-alturas)
        #t)
(probar "un caso recorre la cláusula del primero más alto"
        (alguno? (lambda (caso) (eq? (quien caso) 'primero)) casos-de-alturas)
        #t)
(probar "un caso recorre la cláusula del segundo más alto"
        (alguno? (lambda (caso) (eq? (quien caso) 'segundo)) casos-de-alturas)
        #t)
(probar "un caso recorre la cláusula de las alturas iguales"
        (alguno? (lambda (caso) (eq? (quien caso) 'iguales)) casos-de-alturas)
        #t)
(probar "(sensacion 5)" (sensacion 5) 'frio)
(probar "(sensacion 12), en el borde" (sensacion 12) 'templado)
(probar "(sensacion 20)" (sensacion 20) 'templado)
(probar "(sensacion 25), en el borde" (sensacion 25) 'calor)
(probar "(sensacion 11.5)" (sensacion 11.5) 'frio)
(probar "(sensacion 40)" (sensacion 40) 'calor)
(probar "cada caso de sensación tiene el resultado correcto"
        (todos? (lambda (caso) (eq? (sensacion-esperada (car caso)) (cadr caso)))
                casos-de-sensacion)
        #t)
(probar "un caso por cláusula: frio, templado y calor"
        (list (alguno? (lambda (caso) (eq? (cadr caso) 'frio)) casos-de-sensacion)
              (alguno? (lambda (caso) (eq? (cadr caso) 'templado)) casos-de-sensacion)
              (alguno? (lambda (caso) (eq? (cadr caso) 'calor)) casos-de-sensacion))
        '(#t #t #t))
(probar "un caso en el borde de 12 grados"
        (alguno? (lambda (caso) (= (car caso) 12)) casos-de-sensacion)
        #t)
(probar "un caso en el borde de 25 grados"
        (alguno? (lambda (caso) (= (car caso) 25)) casos-de-sensacion)
        #t)
