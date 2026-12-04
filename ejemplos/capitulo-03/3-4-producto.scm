; fuentes: ML-3-ej3, ML-3.33, ML-3.34, ML-3.7, ML-3.8, TLS-mandamiento-5, FRSF-guia2-ej2, PDR-RES-001, PDR-RES-002, UA-T2-2.8, HtDP2e-ej-137, FRBA-G4-L1, CS2500-S23-Lab5-2, CS2500-S23-Lab5-mp4, C211-24-Lec13, CS017-F07-HW3, CS017-F07-Lab03, DP-3.2-2, DP-5.2-8
; El molde «acumular»: suma, largo y producto tienen la misma forma. Solo
; cambian el valor para la vacía y la operación que combina el car con el
; resultado del resto.

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de numero) -> numero
(define (producto l)
  (if (null? l)
      1
      (* (car l) (producto (cdr l)))))

(suma '(4 7 2))                                ; ⇒ 13
(largo '(4 7 2))                               ; ⇒ 3
(producto '(4 7 2))                            ; ⇒ 56
(producto '(5))                                ; ⇒ 5
(producto '(3 0 8))                            ; ⇒ 0
(producto '(1/2 2/3 3/4))                      ; ⇒ 1/4

; Para la vacía, el neutro de la operación: (+ x 0) es x, y (* x 1) es x.
(suma '())                                     ; ⇒ 0
(producto '())                                 ; ⇒ 1

; Con 0 en el caso base, la multiplicación pendiente más adentro es por 0,
; y el producto de cualquier lista vale 0.
(define (producto-con-cero l)
  (if (null? l)
      0
      (* (car l) (producto-con-cero (cdr l)))))

(producto-con-cero '(4 7 2))                   ; ⇒ 0

; La ley que obliga a elegir el neutro: reducir una concatenación es
; combinar las reducciones de las dos partes. Con a vacía, la ley pide
; (suma b) = (+ (suma '()) (suma b)), y eso solo vale si (suma '()) es 0.
(define a '(4 7))
(define b '(2 5))
(= (suma (append a b)) (+ (suma a) (suma b)))  ; ⇒ #t
(= (producto (append a b)) (* (producto a) (producto b))) ; ⇒ #t
(= (producto (append '() b)) (* (producto '()) (producto b))) ; ⇒ #t

; Una variación: ¿la lista tiene un solo elemento? Sin largo, que recorre
; la lista entera: alcanza con mirar el primer cdr.
; firma: (lista-de a) -> booleano
(define (un-solo-elemento? l)
  (and (pair? l) (null? (cdr l))))

(un-solo-elemento? '(mate))                    ; ⇒ #t
(un-solo-elemento? '(mate cafe te))            ; ⇒ #f
(un-solo-elemento? '())                        ; ⇒ #f
