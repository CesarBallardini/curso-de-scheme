; fuentes: CS3-fa03-mt2-P1.7, 61A-MT1-2.P1a-2, CS3-fa03-mt2-P1.4
;;; propuesto
(define (es-fruta? x)
  (eq? x (or 'manzana 'pera 'banana)))

; Parte B. Escribir fruta?, que responde #t si x es manzana, pera o
; banana, y #f si no.
(define (fruta? x)
  ...)
;;; solucion
(define (es-fruta? x)
  (eq? x (or 'manzana 'pera 'banana)))

(define (fruta? x)
  (or (eq? x 'manzana) (eq? x 'pera) (eq? x 'banana)))
;;; alternativa con-memq
(define (es-fruta? x)
  (eq? x (or 'manzana 'pera 'banana)))

(define (fruta? x)
  (if (memq x '(manzana pera banana)) #t #f))
;;; pruebas
(probar "B: manzana" (fruta? 'manzana) #t)
(probar "B: pera" (fruta? 'pera) #t)
(probar "B: banana" (fruta? 'banana) #t)
(probar "B: zapallo" (fruta? 'zapallo) #f)
;;; contexto
(define (es-fruta? x)
  (eq? x (or 'manzana 'pera 'banana)))
;;; predecir
; Parte A. Predecir el valor de cada expresión.
(cond ('falso 'primera) (else 'segunda)) ; ⇒ primera
(cond ((eq? 'a 'b) 1) ('b 2) (else 3))   ; ⇒ 2
(if 'nada 'si 'no)                       ; ⇒ si
(cond (#f 1) ('() 2) (else 3))           ; ⇒ 2
(or 'pera 'manzana)                      ; ⇒ pera
(cond ((> 3 5)) ((+ 2 3)) (else 'nada))  ; ⇒ 5
;;; predecir
; Con este predicado, que quiere decir si x es una de tres frutas:
(es-fruta? 'manzana)                     ; ⇒ #t
(es-fruta? 'pera)                        ; ⇒ #f
