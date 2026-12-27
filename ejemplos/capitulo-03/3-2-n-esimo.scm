; fuentes: FRSF-guia2-ej7, HtDP2e-mp-23.3, ML-3-ej1, COMP210-S03-HW6-2, L5-ej13, PDR-RES-004, CHI-EJ-2.1, FRM-examen
; Un número y una lista que bajan juntos: en cada llamada, la lista pierde
; su primer elemento y el número baja en uno.

; n-esimo: el elemento de la posición n, contando desde 0, como list-ref.
; Precondición: 0 <= n < (length l).
; firma: (lista-de a) natural -> a
(define (n-esimo l n)
  (cond ((= n 0) (car l))
        (else (n-esimo (cdr l) (- n 1)))))

(define rios '(parana uruguay salado colorado negro))

(n-esimo rios 0)                               ; ⇒ parana
(n-esimo rios 2)                               ; ⇒ salado
(n-esimo rios 4)                               ; ⇒ negro
(list-ref rios 2)                              ; ⇒ salado

; Fuera de la precondición: la lista se acaba antes de que n llegue a 0, y
; el car de la vacía es un error.
(n-esimo rios 5)                               ; ⇒ error

; n-esimo-o-falso: lo mismo, pero si la lista es corta devuelve #f. Los
; cuatro casos de los dos argumentos (lista vacía o no, n cero o no) se
; resuelven con tres cláusulas: con la vacía, n no importa.
; firma: (lista-de a) natural -> a o #f
(define (n-esimo-o-falso l n)
  (cond ((null? l) #f)
        ((= n 0) (car l))
        (else (n-esimo-o-falso (cdr l) (- n 1)))))

(n-esimo-o-falso rios 2)                       ; ⇒ salado
(n-esimo-o-falso rios 5)                       ; ⇒ #f
(n-esimo-o-falso '() 0)                        ; ⇒ #f

; La respuesta #f es ambigua si la lista puede tener #f como elemento.
(n-esimo-o-falso '(#t #f) 1)                   ; ⇒ #f
