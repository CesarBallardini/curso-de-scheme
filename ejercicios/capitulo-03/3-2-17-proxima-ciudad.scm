; fuentes: CS3-sp93-mt2-P2c
;;; propuesto
; Un recorrido circular es una lista de ciudades sin repetidos: después de
; la última se vuelve a la primera.
; proxima-ciudad: la ciudad que sigue a c en el recorrido. Precondición: c
; está en el recorrido. Usar member, llamándola a lo sumo dos veces.
; (proxima-ciudad 'parana '(rosario santa-fe parana cordoba)) ; ⇒ cordoba
; (proxima-ciudad 'cordoba '(rosario santa-fe parana cordoba)) ; ⇒ rosario

; firma: simbolo (lista-de simbolo) -> simbolo
(define (proxima-ciudad c recorrido)
  ...)
;;; solucion
; firma: simbolo (lista-de simbolo) -> simbolo
(define (proxima-ciudad c recorrido)
  (let ((desde-c (member c recorrido)))
    (if (null? (cdr desde-c))
        (car recorrido)
        (car (cdr desde-c)))))
;;; pruebas
(define ruta '(rosario santa-fe parana cordoba))
(probar "en el medio" (proxima-ciudad 'parana ruta) 'cordoba)
(probar "la primera" (proxima-ciudad 'rosario ruta) 'santa-fe)
(probar "la última vuelve a la primera" (proxima-ciudad 'cordoba ruta) 'rosario)
(probar "un recorrido de una sola ciudad" (proxima-ciudad 'salta '(salta)) 'salta)
(probar "un recorrido de dos" (proxima-ciudad 'tandil '(azul tandil)) 'azul)
