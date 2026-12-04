; fuentes: CS3-su98-mt1-P1
;;; contexto
(define frase '(hoy (no me) quiero salir de ((casa)) temprano))
;;; predecir
(list '(frase))                          ; ⇒ ((frase))
(length frase)                           ; ⇒ 7
(truncate (/ (length frase) 2))          ; ⇒ 3
(remainder (/ 7 2))                      ; ⇒ error
(max '(3 -8 5))                          ; ⇒ error
(expt 10 2)                              ; ⇒ 100
(/)                                      ; ⇒ error
(cadr frase)                             ; ⇒ (no me)
(cdr '(1 2))                             ; ⇒ (2)
(mitad frase)                            ; ⇒ error
(list-ref frase 5)                       ; ⇒ ((casa))
(memv 'de frase)                         ; ⇒ (de ((casa)) temprano)
(member (list (list 'casa)) frase)       ; ⇒ (((casa)) temprano)
(cadadr frase)                           ; ⇒ me
(list-tail frase 5)                      ; ⇒ (((casa)) temprano)
(list-tail frase 8)                      ; ⇒ error
(length (cadr frase))                    ; ⇒ 2
(cons '(1 (2)) '((3)))                   ; ⇒ ((1 (2)) (3))
(list '(1 (2)) '((3)))                   ; ⇒ ((1 (2)) ((3)))
(append '(1 (2)) '((3)))                 ; ⇒ (1 (2) (3))
(if (> 2 5) (+2 5) (* 2 5))              ; ⇒ 10
(and (> 2 5) (+ 2 5) (* 2 5))            ; ⇒ #f
(or (> 2 5) (+ 2 5) (* 2 5))             ; ⇒ 7
; contraejemplo
(cond (> 2 5) (+ 2 5) (* 2 5))           ; ⇒ 5
; La trampa: cada lista es una cláusula. La primera, (> 2 5), tiene como
; prueba el procedimiento >, que no es #f, y vale su última expresión, 5.
; Una cláusula con dos expresiones es un begin implícito, que la Parte I
; no usa: la fila está marcada como contraejemplo.
(let* ((frase 'palabra) (palabra 'frase)) (list frase palabra)) ; ⇒ (palabra frase)
(let ((frase 'palabra) (palabra frase)) (list frase (length palabra))) ; ⇒ (palabra 7)
