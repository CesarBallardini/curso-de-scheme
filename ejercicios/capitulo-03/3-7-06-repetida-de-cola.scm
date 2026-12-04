; fuentes: PY-fa19-hw09.replicate, CA-7.50
;;; propuesto
; copias, de la sección 3.6, deja un cons pendiente por cada copia.
; copias-sobre: n copias de x delante de hechos, con la llamada recursiva
; en posición de cola.
; Invariante: (copias-sobre x n hechos) = (append (copias x n) hechos)
; copias-de-cola: n copias de x, con copias-sobre.
; (copias-de-cola 'eco 3) ; ⇒ (eco eco eco)

; firma: a natural -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: a natural (lista-de a) -> (lista-de a)
(define (copias-sobre x n hechos)
  ...)

; firma: a natural -> (lista-de a)
(define (copias-de-cola x n)
  ...)
;;; solucion
; firma: a natural -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; Invariante: (copias-sobre x n hechos) = (append (copias x n) hechos)
; firma: a natural (lista-de a) -> (lista-de a)
(define (copias-sobre x n hechos)
  (if (= n 0)
      hechos
      (copias-sobre x (- n 1) (cons x hechos))))

; firma: a natural -> (lista-de a)
(define (copias-de-cola x n)
  (copias-sobre x n '()))
;;; pruebas
(probar "tres ecos" (copias-de-cola 'eco 3) '(eco eco eco))
(probar "cero copias" (copias-de-cola 'eco 0) '())
(probar "copias de una lista" (copias-de-cola '(1 2) 2) '((1 2) (1 2)))
(probar "delante de hechos" (copias-sobre 'a 2 '(b c)) '(a a b c))
(probar "igual que copias" (copias-de-cola 7 5) (copias 7 5))
(probar "cien mil copias" (length (copias-de-cola 'x 100000)) 100000)
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera copias?"                  ; ⇒ recursivo
; La llamada es el segundo argumento de cons: cada copia espera la lista de las que faltan.
"¿Qué proceso genera copias-sobre?"            ; ⇒ iterativo
; El cons se hace en el argumento, antes de llamar; la llamada es la respuesta.
