; fuentes: C211-24-lab6
;;; propuesto
; Un vagón es una lista (tipo peso): el tipo es locomotora, pasajeros o
; carga, y el peso está en toneladas. Un tren es una lista de vagones.
; cantidad-de-vagones: cuántos vagones tiene el tren.
; peso-total: la suma de los pesos de sus vagones.
; lleva-pasajeros?: si alguno de sus vagones es de pasajeros.
; vagones-de-carga: la lista de los vagones de carga, en orden.
; (peso-total tren-mixto) ; ⇒ 334

(define tren-mixto
  '((locomotora 120) (pasajeros 42) (carga 80) (pasajeros 40) (carga 52)))

; firma: vagon -> simbolo
(define (tipo v)
  (car v))

; firma: vagon -> numero
(define (peso v)
  (car (cdr v)))

; firma: (lista-de vagon) -> numero
(define (cantidad-de-vagones tren)
  ...)

; firma: (lista-de vagon) -> numero
(define (peso-total tren)
  ...)

; firma: (lista-de vagon) -> booleano
(define (lleva-pasajeros? tren)
  ...)

; firma: (lista-de vagon) -> (lista-de vagon)
(define (vagones-de-carga tren)
  ...)
;;; solucion
(define tren-mixto
  '((locomotora 120) (pasajeros 42) (carga 80) (pasajeros 40) (carga 52)))

; firma: vagon -> simbolo
(define (tipo v)
  (car v))

; firma: vagon -> numero
(define (peso v)
  (car (cdr v)))

; firma: (lista-de vagon) -> numero
(define (cantidad-de-vagones tren)
  (if (null? tren)
      0
      (+ 1 (cantidad-de-vagones (cdr tren)))))

; firma: (lista-de vagon) -> numero
(define (peso-total tren)
  (if (null? tren)
      0
      (+ (peso (car tren)) (peso-total (cdr tren)))))

; firma: (lista-de vagon) -> booleano
(define (lleva-pasajeros? tren)
  (cond ((null? tren) #f)
        ((eq? (tipo (car tren)) 'pasajeros) #t)
        (else (lleva-pasajeros? (cdr tren)))))

; firma: (lista-de vagon) -> (lista-de vagon)
(define (vagones-de-carga tren)
  (cond ((null? tren) '())
        ((eq? (tipo (car tren)) 'carga)
         (cons (car tren) (vagones-de-carga (cdr tren))))
        (else (vagones-de-carga (cdr tren)))))
;;; pruebas
(probar "cantidad" (cantidad-de-vagones tren-mixto) 5)
(probar "cantidad de un tren vacío" (cantidad-de-vagones '()) 0)
(probar "peso total" (peso-total tren-mixto) 334)
(probar "peso de una locomotora sola" (peso-total '((locomotora 120))) 120)
(probar "peso de un tren vacío" (peso-total '()) 0)
(probar "lleva pasajeros" (lleva-pasajeros? tren-mixto) #t)
(probar "un tren de carga" (lleva-pasajeros? '((locomotora 120) (carga 80))) #f)
(probar "un tren vacío no lleva pasajeros" (lleva-pasajeros? '()) #f)
(probar "vagones de carga" (vagones-de-carga tren-mixto) '((carga 80) (carga 52)))
(probar "sin vagones de carga" (vagones-de-carga '((locomotora 120) (pasajeros 42))) '())
