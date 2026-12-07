; fuentes: MITP-ps5adv-L3, MITP-ps5adv-L5
;;; propuesto
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

; Un plan de estudios: cada fila es una materia y las que hay que tener
; aprobadas para cursarla, sus correlativas directas.
(define correlativas
  '((discreta)
    (algoritmos)
    (arquitectura)
    (sintaxis discreta algoritmos)
    (paradigmas sintaxis algoritmos)
    (operativos arquitectura algoritmos)
    (datos paradigmas)
    (comunicaciones arquitectura)
    (redes operativos comunicaciones)
    (proyecto datos redes)))

; Parte A. Todas las materias que hay que aprobar antes de materia,
; directa o indirectamente, en el orden en que las visita la
; profundidad, sin la materia misma. El plan no tiene ciclos.
; firma: nodo grafo -> (lista-de nodo)
(define (prerrequisitos materia plan)
  ...)

; Parte B. ¿Hay alguna materia que, por una cadena de correlativas,
; termina pidiéndose a sí misma?
; firma: grafo -> booleano
(define (circular? plan)
  ...)
;;; solucion
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

(define correlativas
  '((discreta)
    (algoritmos)
    (arquitectura)
    (sintaxis discreta algoritmos)
    (paradigmas sintaxis algoritmos)
    (operativos arquitectura algoritmos)
    (datos paradigmas)
    (comunicaciones arquitectura)
    (redes operativos comunicaciones)
    (proyecto datos redes)))

; El recorrido en profundidad de la sección.
; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; La materia es la primera que visita el recorrido: se la saca con cdr.
; firma: nodo grafo -> (lista-de nodo)
(define (prerrequisitos materia plan)
  (cdr (reverse (visitados-desde materia plan '()))))

; terminados-desde: dos listas. en-curso son las materias del camino que
; se está siguiendo; terminados, las ya exploradas enteras, de las que se
; sabe que no llevan a un ciclo. Volver a una en curso es un ciclo, y la
; respuesta es #f. Volver a una terminada no lo es: se llegó por otro
; lado, como a la d de un diamante.
; firma: nodo grafo (lista-de nodo) (lista-de nodo) -> (lista-de nodo) o #f
(define (terminados-desde n g en-curso terminados)
  (cond ((memq n en-curso) #f)
        ((memq n terminados) terminados)
        (else
         (let ((despues (terminados-lista (vecinos n g) g (cons n en-curso) terminados)))
           (if despues
               (cons n despues)
               #f)))))

; firma: (lista-de nodo) grafo (lista-de nodo) (lista-de nodo) -> (lista-de nodo) o #f
(define (terminados-lista ns g en-curso terminados)
  (cond ((not terminados) #f)
        ((null? ns) terminados)
        (else (terminados-lista (cdr ns) g en-curso
                                (terminados-desde (car ns) g en-curso terminados)))))

; Se explora desde cada materia, porque puede haber partes sueltas.
; firma: grafo -> booleano
(define (circular? plan)
  (not (terminados-lista (nodos plan) plan '() '())))
;;; alternativa cada-materia
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

(define correlativas
  '((discreta)
    (algoritmos)
    (arquitectura)
    (sintaxis discreta algoritmos)
    (paradigmas sintaxis algoritmos)
    (operativos arquitectura algoritmos)
    (datos paradigmas)
    (comunicaciones arquitectura)
    (redes operativos comunicaciones)
    (proyecto datos redes)))

; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (prerrequisitos materia plan)
  (cdr (reverse (visitados-desde materia plan '()))))

; Más simple y más lento: una materia está en un ciclo si se llega a ella
; desde sus propias correlativas. Un recorrido por materia.
; firma: nodo grafo -> booleano
(define (en-un-ciclo? m plan)
  (if (memq m (visitados-desde-lista (vecinos m plan) plan '())) #t #f))

; firma: (lista-de nodo) grafo -> booleano
(define (alguna-en-un-ciclo? ms plan)
  (and (pair? ms)
       (or (en-un-ciclo? (car ms) plan)
           (alguna-en-un-ciclo? (cdr ms) plan))))

; firma: grafo -> booleano
(define (circular? plan)
  (alguna-en-un-ciclo? (nodos plan) plan))
;;; pruebas
(define correlativas-de-prueba
  '((discreta)
    (algoritmos)
    (arquitectura)
    (sintaxis discreta algoritmos)
    (paradigmas sintaxis algoritmos)
    (operativos arquitectura algoritmos)
    (datos paradigmas)
    (comunicaciones arquitectura)
    (redes operativos comunicaciones)
    (proyecto datos redes)))
(define con-un-ciclo-de-prueba
  '((discreta proyecto)
    (algoritmos)
    (arquitectura)
    (sintaxis discreta algoritmos)
    (paradigmas sintaxis algoritmos)
    (operativos arquitectura algoritmos)
    (datos paradigmas)
    (comunicaciones arquitectura)
    (redes operativos comunicaciones)
    (proyecto datos redes)))
(probar "A: una materia sin correlativas" (prerrequisitos 'discreta correlativas-de-prueba) '())
(probar "A: solo directas" (prerrequisitos 'comunicaciones correlativas-de-prueba)
        '(arquitectura))
(probar "A: directas e indirectas" (prerrequisitos 'paradigmas correlativas-de-prueba)
        '(sintaxis discreta algoritmos))
(probar "A: algoritmos se pide dos veces y aparece una"
        (prerrequisitos 'datos correlativas-de-prueba)
        '(paradigmas sintaxis discreta algoritmos))
(probar "A: el proyecto final pide todas"
        (prerrequisitos 'proyecto correlativas-de-prueba)
        '(datos paradigmas sintaxis discreta algoritmos redes operativos arquitectura comunicaciones))
(probar "B: el plan no es circular" (circular? correlativas-de-prueba) #f)
(probar "B: discreta pide el proyecto, que la pide a ella"
        (circular? con-un-ciclo-de-prueba)
        #t)
(probar "B: una materia que se pide a sí misma" (circular? '((a a))) #t)
(probar "B: un diamante no es un ciclo" (circular? '((a b c) (b d) (c d) (d))) #f)
(probar "B: un ciclo de dos" (circular? '((a b) (b a))) #t)
(probar "B: un ciclo lejos de la primera materia"
        (circular? '((a b) (b c) (c d) (d e) (e c)))
        #t)
(probar "B: dos partes, el ciclo en la segunda"
        (circular? '((x) (y x) (p q) (q r) (r p)))
        #t)
(probar "B: sin materias" (circular? '()) #f)
