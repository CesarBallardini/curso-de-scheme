; fuentes: TEC-EX-25
;;; propuesto
; Un grafo con pesos: cada fila es (nodo (vecino . peso) ...). El peso
; de cada arista son los minutos de viaje entre dos barrios.
(define barrios
  '((centro (sur . 12) (norte . 15))
    (sur (centro . 12) (puerto . 7))
    (norte (centro . 15) (puerto . 20) (alto . 9))
    (puerto (sur . 7) (norte . 20))
    (alto)))

; nodo?: ¿tiene n una fila en g?
; firma: nodo grafo-con-pesos -> booleano
(define (nodo? n g)
  ...)

; vecinos-con-peso: la lista de pares (vecino . peso) de n; () si n no
; tiene fila.
; firma: nodo grafo-con-pesos -> (tabla-de nodo numero)
(define (vecinos-con-peso n g)
  ...)

; vecinos: solo los nombres de los vecinos de n, en el mismo orden.
; firma: nodo grafo-con-pesos -> (lista-de nodo)
(define (vecinos n g)
  ...)

; vecinos?: ¿hay una arista de a hasta b?
; firma: nodo nodo grafo-con-pesos -> booleano
(define (vecinos? a b g)
  ...)

; peso: el peso de la arista de a hasta b; #f si no hay arista.
; firma: nodo nodo grafo-con-pesos -> numero o #f
(define (peso a b g)
  ...)

; caminos-extendidos: camino está al revés (el último nodo adelante); los
; caminos que lo siguen un paso más, sin volver a un nodo del camino.
; firma: (lista-de nodo) grafo-con-pesos -> (lista-de (lista-de nodo))
(define (caminos-extendidos camino g)
  ...)
;;; solucion
(define barrios
  '((centro (sur . 12) (norte . 15))
    (sur (centro . 12) (puerto . 7))
    (norte (centro . 15) (puerto . 20) (alto . 9))
    (puerto (sur . 7) (norte . 20))
    (alto)))

; firma: nodo grafo-con-pesos -> booleano
(define (nodo? n g)
  (if (assq n g) #t #f))

; La misma búsqueda de vecinos que la lista de adyacencia.
; firma: nodo grafo-con-pesos -> (tabla-de nodo numero)
(define (vecinos-con-peso n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; claves: el primer elemento de cada par.
; firma: (tabla-de nodo numero) -> (lista-de nodo)
(define (claves pares)
  (if (null? pares)
      '()
      (cons (car (car pares)) (claves (cdr pares)))))

; firma: nodo grafo-con-pesos -> (lista-de nodo)
(define (vecinos n g)
  (claves (vecinos-con-peso n g)))

; firma: nodo nodo grafo-con-pesos -> booleano
(define (vecinos? a b g)
  (if (memq b (vecinos a g)) #t #f))

; Los vecinos con peso de a son, a su vez, una tabla: se busca b en ella.
; firma: nodo nodo grafo-con-pesos -> numero o #f
(define (peso a b g)
  (let ((par (assq b (vecinos-con-peso a g))))
    (if par
        (cdr par)
        #f)))

; firma: (lista-de nodo) (lista-de nodo) -> (lista-de (lista-de nodo))
(define (extendidos ns camino)
  (cond ((null? ns) '())
        ((memq (car ns) camino) (extendidos (cdr ns) camino))
        (else (cons (cons (car ns) camino)
                    (extendidos (cdr ns) camino)))))

; firma: (lista-de nodo) grafo-con-pesos -> (lista-de (lista-de nodo))
(define (caminos-extendidos camino g)
  (extendidos (vecinos (car camino) g) camino))
;;; alternativa con-valor-de
(define barrios
  '((centro (sur . 12) (norte . 15))
    (sur (centro . 12) (puerto . 7))
    (norte (centro . 15) (puerto . 20) (alto . 9))
    (puerto (sur . 7) (norte . 20))
    (alto)))

; valor-de, de la sección 3.9: el valor de la clave, o por-omision.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; Con un valor por omisión que no puede ser una lista de vecinos.
; firma: nodo grafo-con-pesos -> booleano
(define (nodo? n g)
  (not (eq? (valor-de n g 'no-esta) 'no-esta)))

; firma: nodo grafo-con-pesos -> (tabla-de nodo numero)
(define (vecinos-con-peso n g)
  (valor-de n g '()))

; firma: nodo grafo-con-pesos -> (lista-de nodo)
(define (vecinos n g)
  (vecinos-desde-pares (vecinos-con-peso n g)))

; firma: (tabla-de nodo numero) -> (lista-de nodo)
(define (vecinos-desde-pares pares)
  (if (null? pares)
      '()
      (cons (car (car pares)) (vecinos-desde-pares (cdr pares)))))

; Hay arista exactamente cuando hay peso.
; firma: nodo nodo grafo-con-pesos -> booleano
(define (vecinos? a b g)
  (if (peso a b g) #t #f))

; firma: nodo nodo grafo-con-pesos -> numero o #f
(define (peso a b g)
  (valor-de b (vecinos-con-peso a g) #f))

; Sin auxiliar: se filtran los vecinos del último nodo.
; firma: (lista-de nodo) grafo-con-pesos -> (lista-de (lista-de nodo))
(define (caminos-extendidos camino g)
  (siguientes (vecinos (car camino) g) camino))

; firma: (lista-de nodo) (lista-de nodo) -> (lista-de (lista-de nodo))
(define (siguientes ns camino)
  (cond ((null? ns) '())
        ((memq (car ns) camino) (siguientes (cdr ns) camino))
        (else (cons (cons (car ns) camino) (siguientes (cdr ns) camino)))))
;;; pruebas
(define barrios-de-prueba
  '((centro (sur . 12) (norte . 15))
    (sur (centro . 12) (puerto . 7))
    (norte (centro . 15) (puerto . 20) (alto . 9))
    (puerto (sur . 7) (norte . 20))
    (alto)))
(define ferry-de-prueba '((isla (costa . 45)) (costa (isla . 50) (faro . 2.5)) (faro)))
(probar "nodo? un barrio" (nodo? 'puerto barrios-de-prueba) #t)
(probar "nodo? uno sin salida también" (nodo? 'alto barrios-de-prueba) #t)
(probar "nodo? uno que no está" (nodo? 'oeste barrios-de-prueba) #f)
(probar "vecinos con peso" (vecinos-con-peso 'sur barrios-de-prueba) '((centro . 12) (puerto . 7)))
(probar "vecinos con peso de uno sin salida" (vecinos-con-peso 'alto barrios-de-prueba) '())
(probar "vecinos con peso de uno que no está" (vecinos-con-peso 'oeste barrios-de-prueba) '())
(probar "vecinos" (vecinos 'norte barrios-de-prueba) '(centro puerto alto))
(probar "vecinos de uno sin salida" (vecinos 'alto barrios-de-prueba) '())
(probar "vecinos? sí" (vecinos? 'norte 'alto barrios-de-prueba) #t)
(probar "vecinos? es dirigido" (vecinos? 'alto 'norte barrios-de-prueba) #f)
(probar "vecinos? no" (vecinos? 'sur 'norte barrios-de-prueba) #f)
(probar "peso" (peso 'sur 'puerto barrios-de-prueba) 7)
(probar "peso de ida y de vuelta" (list (peso 'isla 'costa ferry-de-prueba)
                                        (peso 'costa 'isla ferry-de-prueba))
        '(45 50))
(probar "peso inexacto" (peso 'costa 'faro ferry-de-prueba) 2.5)
(probar "peso sin arista" (peso 'sur 'norte barrios-de-prueba) #f)
(probar "peso desde uno que no está" (peso 'oeste 'sur barrios-de-prueba) #f)
(probar "extender un camino de un nodo" (caminos-extendidos '(sur) barrios-de-prueba)
        '((centro sur) (puerto sur)))
(probar "extender sin volver al camino" (caminos-extendidos '(norte centro) barrios-de-prueba)
        '((puerto norte centro) (alto norte centro)))
(probar "un camino que no se extiende" (caminos-extendidos '(alto norte) barrios-de-prueba) '())
(probar "todos los vecinos ya están" (caminos-extendidos '(puerto sur norte) barrios-de-prueba)
        '())
