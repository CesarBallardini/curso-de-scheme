; fuentes: TYS-4.4-ej1, TYS-4.4-ej2, TYS-4.4-ej3, TSPL-2.7-ej3, TSPL-2.7-ej5
; and devuelve el valor de su última subforma, o #f si alguna es falsa.
(and 1 2)                        ; ⇒ 2
(and #f 1)                       ; ⇒ #f
(and (> 3 2) (< 3 5))            ; ⇒ #t
(and (> 3 2) 'entre)             ; ⇒ entre

; or devuelve el primer valor verdadero, o #f si no hay ninguno.
(or 1 2)                         ; ⇒ 1
(or #f 1)                        ; ⇒ 1
(or #f (> 1 2))                  ; ⇒ #f
(or (> 1 2) 'ninguno)            ; ⇒ ninguno

; Se detienen en cuanto conocen el resultado: lo que sigue no se evalúa.
(and 1 #f (car '()))             ; ⇒ #f
(or 1 #f (car '()))              ; ⇒ 1

; not es un procedimiento: #t para #f, y #f para todo lo demás.
(not #f)                         ; ⇒ #t
(not 0)                          ; ⇒ #f
(not '())                        ; ⇒ #f
(not (not 'algo))                ; ⇒ #t

; null? pregunta si una lista es vacía.
(null? '())                      ; ⇒ #t
(null? '(a))                     ; ⇒ #f

; Un cdr que no falla con la lista vacía.
(define (resto lista)
  (if (null? lista)
      '()
      (cdr lista)))
(resto '(a b c))                 ; ⇒ (b c)
(resto '(a))                     ; ⇒ ()
(resto '())                      ; ⇒ ()

; and como guarda: el segundo operando solo se evalúa si el primero vale.
(define (empieza-con-a? x)
  (and (pair? x) (eq? (car x) 'a)))
(empieza-con-a? '(a b))          ; ⇒ #t
(empieza-con-a? '(b a))          ; ⇒ #f
(empieza-con-a? '())             ; ⇒ #f
(empieza-con-a? 'a)              ; ⇒ #f
(cdr '())                        ; ⇒ error
