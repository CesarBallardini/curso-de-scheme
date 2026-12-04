; fuentes: TLS-multisubst, 61A-L2.2, PDR-RES-009, FRSF-guia2-ej19, HtDP2e-ej-165, COMP210-S03-HW4-1, ML-3.29, 6090-HW5-1
;;; propuesto
; juguetes-renombrados: una lista de nombres de juguetes (cadenas) con
; cada "robot" cambiado por "androide".
; reemplazados: la lista l con cada aparición de viejo cambiada por nuevo.
; (juguetes-renombrados '("pelota" "robot" "trompo")) ; ⇒ ("pelota" "androide" "trompo")
; (reemplazados 0 7 '(7 1 7 2)) ; ⇒ (0 1 0 2)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (juguetes-renombrados l)
  ...)

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  ...)
;;; solucion
; firma: (lista-de cadena) -> (lista-de cadena)
(define (juguetes-renombrados l)
  (cond ((null? l) '())
        ((equal? (car l) "robot")
         (cons "androide" (juguetes-renombrados (cdr l))))
        (else (cons (car l) (juguetes-renombrados (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons nuevo (reemplazados nuevo viejo (cdr l))))
        (else (cons (car l) (reemplazados nuevo viejo (cdr l))))))
;;; alternativa generalizada
; La primera, como caso particular de la segunda.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (if (null? l)
      '()
      (cons (if (equal? (car l) viejo) nuevo (car l))
            (reemplazados nuevo viejo (cdr l)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (juguetes-renombrados l)
  (reemplazados "androide" "robot" l))
;;; pruebas
(probar "juguetes" (juguetes-renombrados '("pelota" "robot" "trompo")) '("pelota" "androide" "trompo"))
(probar "dos robots" (juguetes-renombrados '("robot" "robot")) '("androide" "androide"))
(probar "sin robots" (juguetes-renombrados '("yoyo")) '("yoyo"))
(probar "sin juguetes" (juguetes-renombrados '()) '())
(probar "números" (reemplazados 0 7 '(7 1 7 2)) '(0 1 0 2))
(probar "símbolos" (reemplazados 'te 'mate '(agua mate mate)) '(agua te te))
(probar "no aparece" (reemplazados 'te 'cafe '(agua mate)) '(agua mate))
(probar "la vacía" (reemplazados 1 2 '()) '())
(probar "listas" (reemplazados '() '(1) '((1) 2 (1))) '(() 2 ()))
