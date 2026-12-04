; fuentes: CS3-sp93-mt2-P2a
;;; propuesto
; Un colectivo da vueltas a una laguna por una ruta circular de vuelta
; kilómetros, y puede ir en los dos sentidos. La tabla paradas da, para
; cada parada, a cuántos kilómetros está de la terminal, medidos en un
; sentido.
; distancia-entre: los kilómetros entre dos paradas por el lado más
; corto de la vuelta. Si una parada no está en la tabla, es un error.
; parada-cercana: la parada más cercana a un punto de la ruta que está
; a km kilómetros de la terminal (0 <= km < vuelta), por el lado más
; corto; si dos están a la misma distancia, la primera de la tabla.
; (distancia-entre 'terminal 'camping paradas vuelta) ; ⇒ 5
; (parada-cercana 30 paradas vuelta)                  ; ⇒ terminal

(define paradas
  '((terminal . 0) (puente . 4) (faro . 9) (club . 15) (mirador . 22) (camping . 27)))

(define vuelta 32)

; firma: simbolo simbolo (tabla-de simbolo natural) natural -> natural
(define (distancia-entre a b paradas vuelta)
  ...)

; firma: natural (tabla-no-vacia-de simbolo natural) natural -> simbolo
(define (parada-cercana km paradas vuelta)
  ...)
;;; solucion
(define paradas
  '((terminal . 0) (puente . 4) (faro . 9) (club . 15) (mirador . 22) (camping . 27)))

(define vuelta 32)

; distancia-en-la-vuelta: los kilómetros entre dos puntos de la ruta,
; dados por su distancia a la terminal, por el lado más corto.
; firma: natural natural natural -> natural
(define (distancia-en-la-vuelta x y vuelta)
  (let ((por-un-lado (abs (- x y))))
    (min por-un-lado (- vuelta por-un-lado))))

; kilometro: a cuántos kilómetros de la terminal está la parada. Si no
; está, assq da #f, y cdr de #f es un error.
; firma: simbolo (tabla-de simbolo natural) -> natural
(define (kilometro parada paradas)
  (cdr (assq parada paradas)))

; firma: simbolo simbolo (tabla-de simbolo natural) natural -> natural
(define (distancia-entre a b paradas vuelta)
  (distancia-en-la-vuelta (kilometro a paradas) (kilometro b paradas) vuelta))

; par-cercano: el par de la parada más cercana; con un empate, el
; primero. La primera parada se compara con la mejor del resto.
; firma: natural (tabla-no-vacia-de simbolo natural) natural -> (par-de simbolo natural)
(define (par-cercano km paradas vuelta)
  (if (null? (cdr paradas))
      (car paradas)
      (let ((del-resto (par-cercano km (cdr paradas) vuelta)))
        (if (<= (distancia-en-la-vuelta km (cdr (car paradas)) vuelta)
                (distancia-en-la-vuelta km (cdr del-resto) vuelta))
            (car paradas)
            del-resto))))

; firma: natural (tabla-no-vacia-de simbolo natural) natural -> simbolo
(define (parada-cercana km paradas vuelta)
  (car (par-cercano km paradas vuelta)))
;;; alternativa con-acumulador
(define paradas
  '((terminal . 0) (puente . 4) (faro . 9) (club . 15) (mirador . 22) (camping . 27)))

(define vuelta 32)

; firma: natural natural natural -> natural
(define (distancia-en-la-vuelta x y vuelta)
  (let ((por-un-lado (abs (- x y))))
    (min por-un-lado (- vuelta por-un-lado))))

; firma: simbolo (tabla-de simbolo natural) -> natural
(define (kilometro parada paradas)
  (cdr (assq parada paradas)))

; firma: simbolo simbolo (tabla-de simbolo natural) natural -> natural
(define (distancia-entre a b paradas vuelta)
  (distancia-en-la-vuelta (kilometro a paradas) (kilometro b paradas) vuelta))

; cercana-desde: la parada más cercana entre mejor y las de paradas.
; Invariante: mejor es el par más cercano de los ya recorridos; con un
; empate, el primero, porque solo se cambia por uno más cercano.
; firma: natural (tabla-de simbolo natural) (par-de simbolo natural) natural -> simbolo
(define (cercana-desde km paradas mejor vuelta)
  (cond ((null? paradas) (car mejor))
        ((< (distancia-en-la-vuelta km (cdr (car paradas)) vuelta)
            (distancia-en-la-vuelta km (cdr mejor) vuelta))
         (cercana-desde km (cdr paradas) (car paradas) vuelta))
        (else (cercana-desde km (cdr paradas) mejor vuelta))))

; firma: natural (tabla-no-vacia-de simbolo natural) natural -> simbolo
(define (parada-cercana km paradas vuelta)
  (cercana-desde km (cdr paradas) (car paradas) vuelta))
;;; pruebas
(probar "por el otro lado es más corto" (distancia-entre 'terminal 'camping paradas vuelta) 5)
(probar "por el lado directo" (distancia-entre 'puente 'club paradas vuelta) 11)
(probar "el orden no importa" (distancia-entre 'club 'puente paradas vuelta) 11)
(probar "cruzando la terminal" (distancia-entre 'puente 'camping paradas vuelta) 9)
(probar "casi la mitad" (distancia-entre 'club 'terminal paradas vuelta) 15)
(probar "la misma parada" (distancia-entre 'faro 'faro paradas vuelta) 0)
(probar-error "una parada que no está" (distancia-entre 'faro 'muelle paradas vuelta))
(probar "otra ruta, justo en la mitad"
        (distancia-entre 'a 'c '((a . 0) (b . 3) (c . 5)) 10)
        5)
(probar "cerca de la terminal, por el otro lado" (parada-cercana 30 paradas vuelta) 'terminal)
(probar "en una parada" (parada-cercana 22 paradas vuelta) 'mirador)
(probar "a la misma distancia de dos: la primera" (parada-cercana 12 paradas vuelta) 'faro)
(probar "entre el mirador y el camping" (parada-cercana 25 paradas vuelta) 'camping)
(probar "una sola parada" (parada-cercana 7 '((unica . 2)) 10) 'unica)
