; fuentes: L99-P84
;;; propuesto
; Un grafo con pesos, como en el ejercicio 4-7-09: cada fila es
; (nodo (vecino . peso) ...). Es no dirigido: cada tramo aparece en las
; filas de sus dos extremos. El peso son los kilómetros de fibra óptica
; que hacen falta para unir dos pueblos.
(define red
  '((santa-fe (esperanza . 35) (coronda . 48) (parana . 30) (san-justo . 100))
    (esperanza (santa-fe . 35) (rafaela . 60) (coronda . 70))
    (rafaela (esperanza . 60) (san-justo . 110))
    (san-justo (santa-fe . 100) (rafaela . 110))
    (coronda (santa-fe . 48) (esperanza . 70))
    (parana (santa-fe . 30))))

; Una arista es la lista (desde hasta peso).
; firma: arista -> nodo
(define (arista-desde a)
  (car a))

; firma: arista -> nodo
(define (arista-hasta a)
  (cadr a))

; firma: arista -> numero
(define (arista-peso a)
  (caddr a))

; aristas: todas las aristas del grafo, fila por fila y, dentro de cada
; fila, en el orden de sus vecinos.
; firma: grafo-con-pesos -> (lista-de arista)
(define (aristas g)
  (if (null? g)
      '()
      (append (map (lambda (par) (list (car (car g)) (car par) (cdr par)))
                   (cdr (car g)))
              (aristas (cdr g)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejercicio 5-2-08: el elemento de menor (f x); en un empate, el
; primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; A. ¿Sale la arista a del árbol? Su desde está en adentro, la lista de
;    nodos ya unidos, y su hasta no.
; firma: arista (lista-de nodo) -> booleano
(define (sale-del-arbol? a adentro)
  ...)

; B. Las aristas del árbol de expansión mínima, por el algoritmo de Prim,
;    desde el nodo inicio, en el orden en que se agregan.
; firma: grafo-con-pesos nodo -> (lista-de arista)
(define (arbol-de-expansion-minima g inicio)
  ...)

; C. La suma de los pesos de una lista de aristas.
; firma: (lista-de arista) -> numero
(define (peso-del-arbol arbol)
  ...)
;;; solucion
(define red
  '((santa-fe (esperanza . 35) (coronda . 48) (parana . 30) (san-justo . 100))
    (esperanza (santa-fe . 35) (rafaela . 60) (coronda . 70))
    (rafaela (esperanza . 60) (san-justo . 110))
    (san-justo (santa-fe . 100) (rafaela . 110))
    (coronda (santa-fe . 48) (esperanza . 70))
    (parana (santa-fe . 30))))

; firma: arista -> nodo
(define (arista-desde a)
  (car a))

; firma: arista -> nodo
(define (arista-hasta a)
  (cadr a))

; firma: arista -> numero
(define (arista-peso a)
  (caddr a))

; firma: grafo-con-pesos -> (lista-de arista)
(define (aristas g)
  (if (null? g)
      '()
      (append (map (lambda (par) (list (car (car g)) (car par) (cdr par)))
                   (cdr (car g)))
              (aristas (cdr g)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; and da #f, o el valor de not, que es un booleano.
; firma: arista (lista-de nodo) -> booleano
(define (sale-del-arbol? a adentro)
  (and (memq (arista-desde a) adentro)
       (not (memq (arista-hasta a) adentro))))

; En cada paso: filtrar da las aristas que salen del árbol, y
; argumento-minimo, la más liviana. Su hasta entra al árbol. Cuando
; ninguna sale, el árbol ya une todo lo que se puede alcanzar.
; firma: grafo-con-pesos nodo -> (lista-de arista)
(define (arbol-de-expansion-minima g inicio)
  (let crecido ((adentro (list inicio)) (arbol '()))
    (let ((salientes (filtrar (lambda (a) (sale-del-arbol? a adentro))
                              (aristas g))))
      (if (null? salientes)
          (reverse arbol)
          (let ((elegida (argumento-minimo arista-peso salientes)))
            (crecido (cons (arista-hasta elegida) adentro)
                     (cons elegida arbol)))))))

; firma: (lista-de arista) -> numero
(define (peso-del-arbol arbol)
  (apply + (map arista-peso arbol)))
;;; alternativa primer-orden
; Sin filtrar ni argumento-minimo: una sola recursión recorre las aristas
; y devuelve la más liviana de las que salen, o #f si ninguna sale.
(define red
  '((santa-fe (esperanza . 35) (coronda . 48) (parana . 30) (san-justo . 100))
    (esperanza (santa-fe . 35) (rafaela . 60) (coronda . 70))
    (rafaela (esperanza . 60) (san-justo . 110))
    (san-justo (santa-fe . 100) (rafaela . 110))
    (coronda (santa-fe . 48) (esperanza . 70))
    (parana (santa-fe . 30))))

; firma: arista -> nodo
(define (arista-desde a)
  (car a))

; firma: arista -> nodo
(define (arista-hasta a)
  (cadr a))

; firma: arista -> numero
(define (arista-peso a)
  (caddr a))

; firma: grafo-con-pesos -> (lista-de arista)
(define (aristas g)
  (if (null? g)
      '()
      (append (map (lambda (par) (list (car (car g)) (car par) (cdr par)))
                   (cdr (car g)))
              (aristas (cdr g)))))

; firma: arista (lista-de nodo) -> booleano
(define (sale-del-arbol? a adentro)
  (and (memq (arista-desde a) adentro)
       (not (memq (arista-hasta a) adentro))))

; La del resto gana solo si es estrictamente más liviana: en un empate
; queda la primera, como con argumento-minimo.
; firma: (lista-de arista) (lista-de nodo) -> (o-falso arista)
(define (saliente-mas-liviana l adentro)
  (cond ((null? l) #f)
        ((sale-del-arbol? (car l) adentro)
         (let ((del-resto (saliente-mas-liviana (cdr l) adentro)))
           (if (and del-resto (< (arista-peso del-resto) (arista-peso (car l))))
               del-resto
               (car l))))
        (else (saliente-mas-liviana (cdr l) adentro))))

; firma: grafo-con-pesos nodo -> (lista-de arista)
(define (arbol-de-expansion-minima g inicio)
  (let crecido ((adentro (list inicio)) (arbol '()))
    (let ((elegida (saliente-mas-liviana (aristas g) adentro)))
      (if elegida
          (crecido (cons (arista-hasta elegida) adentro)
                   (cons elegida arbol))
          (reverse arbol)))))

; firma: (lista-de arista) -> numero
(define (peso-del-arbol arbol)
  (if (null? arbol)
      0
      (+ (arista-peso (car arbol)) (peso-del-arbol (cdr arbol)))))
;;; alternativa con-plegar-izquierda
; La búsqueda de la más liviana como un plegado izquierdo: lo acumulado
; es la mejor arista vista hasta ahí, o #f al principio.
(define red
  '((santa-fe (esperanza . 35) (coronda . 48) (parana . 30) (san-justo . 100))
    (esperanza (santa-fe . 35) (rafaela . 60) (coronda . 70))
    (rafaela (esperanza . 60) (san-justo . 110))
    (san-justo (santa-fe . 100) (rafaela . 110))
    (coronda (santa-fe . 48) (esperanza . 70))
    (parana (santa-fe . 30))))

; firma: arista -> nodo
(define (arista-desde a)
  (car a))

; firma: arista -> nodo
(define (arista-hasta a)
  (cadr a))

; firma: arista -> numero
(define (arista-peso a)
  (caddr a))

; firma: grafo-con-pesos -> (lista-de arista)
(define (aristas g)
  (if (null? g)
      '()
      (append (map (lambda (par) (list (car (car g)) (car par) (cdr par)))
                   (cdr (car g)))
              (aristas (cdr g)))))

; De la sección 5.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: arista (lista-de nodo) -> booleano
(define (sale-del-arbol? a adentro)
  (and (memq (arista-desde a) adentro)
       (not (memq (arista-hasta a) adentro))))

; firma: grafo-con-pesos nodo -> (lista-de arista)
(define (arbol-de-expansion-minima g inicio)
  (let crecido ((adentro (list inicio)) (arbol '()))
    (let ((elegida
           (plegar-izquierda
            (lambda (mejor a)
              (if (and (sale-del-arbol? a adentro)
                       (or (not mejor) (< (arista-peso a) (arista-peso mejor))))
                  a
                  mejor))
            #f
            (aristas g))))
      (if elegida
          (crecido (cons (arista-hasta elegida) adentro)
                   (cons elegida arbol))
          (reverse arbol)))))

; firma: (lista-de arista) -> numero
(define (peso-del-arbol arbol)
  (plegar-izquierda (lambda (suma a) (+ suma (arista-peso a))) 0 arbol))
;;; pruebas
(define pueblos-de-prueba
  '((santa-fe (esperanza . 35) (coronda . 48) (parana . 30) (san-justo . 100))
    (esperanza (santa-fe . 35) (rafaela . 60) (coronda . 70))
    (rafaela (esperanza . 60) (san-justo . 110))
    (san-justo (santa-fe . 100) (rafaela . 110))
    (coronda (santa-fe . 48) (esperanza . 70))
    (parana (santa-fe . 30))))
(define salas-de-prueba
  '((hall (aula . 4) (patio . 4) (taller . 6))
    (aula (hall . 4) (taller . 4))
    (taller (aula . 4) (patio . 4) (hall . 6))
    (patio (taller . 4) (hall . 4))))
(define islas-de-prueba
  '((x (y . 2) (z . 9))
    (y (x . 2) (z . 3))
    (z (y . 3) (x . 9))
    (u (v . 1))
    (v (u . 1))))
(probar "A: sale, de adentro hacia afuera"
        (sale-del-arbol? '(santa-fe parana 30) '(esperanza santa-fe)) #t)
(probar "A: no sale, los dos extremos adentro"
        (sale-del-arbol? '(santa-fe esperanza 35) '(esperanza santa-fe)) #f)
(probar "A: no sale, entra desde afuera"
        (sale-del-arbol? '(parana santa-fe 30) '(santa-fe)) #f)
(probar "A: no sale, los dos afuera"
        (sale-del-arbol? '(rafaela san-justo 110) '(santa-fe)) #f)
(probar "B: los pueblos, cinco aristas en cualquier orden"
        (let ((t (arbol-de-expansion-minima pueblos-de-prueba 'santa-fe)))
          (list (length t)
                (map (lambda (e) (if (member e t) #t #f))
                     '((santa-fe parana 30) (santa-fe esperanza 35) (santa-fe coronda 48)
                       (esperanza rafaela 60) (santa-fe san-justo 100)))))
        '(5 (#t #t #t #t #t)))
(probar "B: desde otro pueblo, las mismas aristas, de adentro hacia afuera"
        (let ((t (arbol-de-expansion-minima pueblos-de-prueba 'rafaela)))
          (list (length t)
                (map (lambda (e) (if (member e t) #t #f))
                     '((rafaela esperanza 60) (esperanza santa-fe 35) (santa-fe parana 30)
                       (santa-fe coronda 48) (santa-fe san-justo 100)))))
        '(5 (#t #t #t #t #t)))
(probar "B: empates, la primera en el orden de las aristas"
        (let ((t (arbol-de-expansion-minima salas-de-prueba 'hall)))
          (list (length t)
                (map (lambda (e) (if (member e t) #t #f))
                     '((hall aula 4) (hall patio 4) (aula taller 4)))))
        '(3 (#t #t #t)))
(probar "B: solo la parte que se alcanza desde el inicio"
        (let ((t (arbol-de-expansion-minima islas-de-prueba 'z)))
          (list (length t)
                (map (lambda (e) (if (member e t) #t #f)) '((z y 3) (y x 2)))))
        '(2 (#t #t)))
(probar "B: un grafo de un solo nodo" (arbol-de-expansion-minima '((solo)) 'solo) '())
(probar "C: el peso de una lista de aristas"
        (peso-del-arbol '((a b 7) (b c 1/2) (c d 3))) 21/2)
(probar "C: sin aristas" (peso-del-arbol '()) 0)
(probar "B y C: el peso del árbol de los pueblos"
        (peso-del-arbol (arbol-de-expansion-minima pueblos-de-prueba 'santa-fe)) 273)
(probar "B y C: el mismo peso desde cualquier pueblo"
        (map (lambda (n) (peso-del-arbol (arbol-de-expansion-minima pueblos-de-prueba n)))
             '(parana coronda san-justo))
        '(273 273 273))
(probar "B y C: las salas" (peso-del-arbol (arbol-de-expansion-minima salas-de-prueba 'taller)) 12)
(probar-error "C: una lista que no es de aristas" (peso-del-arbol '(a b c)))
