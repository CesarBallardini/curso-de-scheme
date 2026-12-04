; fuentes: FRBA-G3-E4
;;; propuesto
; Una materia tiene dos parciales, con notas de 1 a 10. Las constantes
; fijan los umbrales. Sin if ni cond en los tres predicados:
; - muy-baja?: alguna de las dos notas es menor que nota-muy-baja;
; - aprobo?: las dos notas llegan a nota-de-aprobacion;
; - promociono?: las dos llegan a nota-de-promocion.
; situacion: un símbolo, promociona, aprueba, recupera o recursa (recursa
; quien tiene una nota muy baja; recupera quien no aprobó sin nota muy baja).
; (situacion 9 8) ; ⇒ promociona
(define nota-muy-baja 3)
(define nota-de-aprobacion 6)
(define nota-de-promocion 8)

; firma: numero numero -> booleano
(define (muy-baja? n1 n2)
  ...)

; firma: numero numero -> booleano
(define (aprobo? n1 n2)
  ...)

; firma: numero numero -> booleano
(define (promociono? n1 n2)
  ...)

; firma: numero numero -> simbolo
(define (situacion n1 n2)
  ...)
;;; solucion
(define nota-muy-baja 3)
(define nota-de-aprobacion 6)
(define nota-de-promocion 8)

; firma: numero numero -> booleano
(define (muy-baja? n1 n2)
  (or (< n1 nota-muy-baja) (< n2 nota-muy-baja)))

; firma: numero numero -> booleano
(define (aprobo? n1 n2)
  (and (>= n1 nota-de-aprobacion) (>= n2 nota-de-aprobacion)))

; firma: numero numero -> booleano
(define (promociono? n1 n2)
  (and (>= n1 nota-de-promocion) (>= n2 nota-de-promocion)))

; firma: numero numero -> simbolo
(define (situacion n1 n2)
  (cond ((promociono? n1 n2) 'promociona)
        ((aprobo? n1 n2) 'aprueba)
        ((muy-baja? n1 n2) 'recursa)
        (else 'recupera)))
;;; pruebas
(probar "(muy-baja? 2 9)" (muy-baja? 2 9) #t)
(probar "(muy-baja? 4 5)" (muy-baja? 4 5) #f)
(probar "(aprobo? 6 7)" (aprobo? 6 7) #t)
(probar "(aprobo? 6 5)" (aprobo? 6 5) #f)
(probar "(promociono? 8 8)" (promociono? 8 8) #t)
(probar "(promociono? 10 7)" (promociono? 10 7) #f)
(probar "(situacion 9 8)" (situacion 9 8) 'promociona)
(probar "(situacion 10 7)" (situacion 10 7) 'aprueba)
(probar "(situacion 5 7)" (situacion 5 7) 'recupera)
(probar "(situacion 9 2)" (situacion 9 2) 'recursa)
(probar "en el borde: 3 no es muy baja" (situacion 3 3) 'recupera)
