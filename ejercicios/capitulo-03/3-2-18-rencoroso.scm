; fuentes: P2-4
;;; propuesto
; En el dilema del prisionero, cada jugador coopera o traiciona en cada
; ronda. La historia de un rival es la lista de sus jugadas, la más reciente
; primero: (traiciona coopera coopera) dice que traicionó en la última ronda.
; jugada-del-rencoroso: la jugada de una estrategia que coopera, salvo que el
; rival haya traicionado en las dos últimas rondas: entonces traiciona.
; (jugada-del-rencoroso '(traiciona traiciona coopera)) ; ⇒ traiciona
; (jugada-del-rencoroso '(traiciona coopera traiciona)) ; ⇒ coopera

; firma: (lista-de simbolo) -> simbolo
(define (jugada-del-rencoroso historia)
  ...)
;;; solucion
; firma: (lista-de simbolo) -> simbolo
(define (jugada-del-rencoroso historia)
  (cond ((null? historia) 'coopera)
        ((null? (cdr historia)) 'coopera)
        ((and (eq? (car historia) 'traiciona)
              (eq? (car (cdr historia)) 'traiciona))
         'traiciona)
        (else 'coopera)))
;;; alternativa con-primeros
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (lista-de simbolo) -> simbolo
(define (jugada-del-rencoroso historia)
  (if (equal? (primeros 2 historia) '(traiciona traiciona))
      'traiciona
      'coopera))
;;; pruebas
(probar "dos traiciones seguidas" (jugada-del-rencoroso '(traiciona traiciona coopera)) 'traiciona)
(probar "la anterior fue cooperar" (jugada-del-rencoroso '(traiciona coopera traiciona)) 'coopera)
(probar "la última fue cooperar" (jugada-del-rencoroso '(coopera traiciona traiciona)) 'coopera)
(probar "la primera ronda" (jugada-del-rencoroso '()) 'coopera)
(probar "una sola traición" (jugada-del-rencoroso '(traiciona)) 'coopera)
(probar "exactamente dos traiciones" (jugada-del-rencoroso '(traiciona traiciona)) 'traiciona)
(probar "siempre cooperó" (jugada-del-rencoroso '(coopera coopera coopera)) 'coopera)
