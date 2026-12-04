; fuentes: HtDP2e-ej-7
;;; propuesto
; Un grupo sale a caminar si no llueve, y también si llueve pero no es
; día hábil (entonces va al cine). se-sale? recibe dos booleanos, llueve y
; dia-habil, y responde si el grupo sale. Escribirlo sin if ni cond.
(define (se-sale? llueve dia-habil)
  ...)
;;; solucion
(define (se-sale? llueve dia-habil)
  (or (not llueve) (not dia-habil)))
;;; pruebas
(probar "llueve un día hábil" (se-sale? #t #t) #f)
(probar "llueve un feriado" (se-sale? #t #f) #t)
(probar "no llueve, día hábil" (se-sale? #f #t) #t)
(probar "no llueve, feriado" (se-sale? #f #f) #t)
