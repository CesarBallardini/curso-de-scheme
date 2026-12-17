; fuentes: DP-ej-grafo-y-o
;;; propuesto
; Un grafo Y/O: una tabla de la sección 3.9 con una fila
; (problema tipo hijo ...) por problema que se parte en otros. Si el tipo
; es y, el problema se resuelve resolviendo todos sus hijos; si es o,
; resolviendo uno cualquiera. Un problema sin fila no se parte: está
; resuelto si figura en la lista de lo que ya se tiene, y si no, no
; tiene solución. El grafo no tiene ciclos.
(define taller
  '((mesa o mesa-comprada mesa-hecha)
    (mesa-comprada y dinero flete)
    (mesa-hecha y tablero patas armado)
    (tablero o madera-nueva puerta-vieja)
    (patas o patas-torneadas caballetes)
    (patas-torneadas y listones torno)
    (caballetes y listones clavos)
    (armado y tornillos taladro)
    (flete o camioneta camioneta-prestada)))

; Lo que hay en el taller.
(define a-mano '(puerta-vieja listones clavos tornillos taladro))

; La barrera del grafo (dada), con valor-de, de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; conector: la lista (tipo hijo ...) de un problema, o #f si el problema
; no tiene fila en el grafo.
; firma: problema grafo -> (o-falso conector)
(define (conector problema grafo)
  (valor-de problema grafo #f))

; firma: conector -> simbolo
(define (conector-tipo c)
  (car c))

; firma: conector -> (lista-de problema)
(define (conector-hijos c)
  (cdr c))

; todos? y alguno?, de la sección 5.4 (dados).
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; El árbol n-ario de la sección 4.4 (dado): un nodo es su valor y la
; lista de sus hijos.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; A. resoluble?: #t si el problema se puede resolver con lo que hay en
;    resueltos. Un problema que está en resueltos está resuelto, tenga o
;    no fila en el grafo. Escribirla con todos? y alguno?.
;    (resoluble? 'mesa taller a-mano)          ; ⇒ #t
;    (resoluble? 'mesa-comprada taller a-mano) ; ⇒ #f
; firma: problema grafo (lista-de problema) -> booleano
(define (resoluble? problema grafo resueltos)
  ...)

; B. plan-de-solucion: el árbol de los problemas elegidos, o #f si el
;    problema no es resoluble. Un problema que está en resueltos es una
;    hoja. Un nodo y tiene un hijo por cada uno de sus hijos del grafo,
;    en el mismo orden. Un nodo o tiene un solo hijo: el plan del primero
;    de sus hijos del grafo que es resoluble.
;    (plan-de-solucion 'patas taller a-mano)
;    ; ⇒ (patas (caballetes (listones) (clavos)))
; firma: problema grafo (lista-de problema) -> (o-falso (arbol-nario-de problema))
(define (plan-de-solucion problema grafo resueltos)
  ...)

; C. insumos-del-plan: las hojas del plan, de izquierda a derecha: lo
;    que se usa de lo que había. Si algo se usa dos veces, aparece dos
;    veces.
;    (insumos-del-plan '(patas (caballetes (listones) (clavos)))) ; ⇒ (listones clavos)
; firma: (arbol-nario-de problema) -> (lista-de problema)
(define (insumos-del-plan plan)
  ...)
;;; solucion
(define taller
  '((mesa o mesa-comprada mesa-hecha)
    (mesa-comprada y dinero flete)
    (mesa-hecha y tablero patas armado)
    (tablero o madera-nueva puerta-vieja)
    (patas o patas-torneadas caballetes)
    (patas-torneadas y listones torno)
    (caballetes y listones clavos)
    (armado y tornillos taladro)
    (flete o camioneta camioneta-prestada)))

(define a-mano '(puerta-vieja listones clavos tornillos taladro))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; conector: la lista (tipo hijo ...) de un problema, o #f si el problema
; no tiene fila en el grafo.
; firma: problema grafo -> (o-falso conector)
(define (conector problema grafo)
  (valor-de problema grafo #f))

; firma: conector -> simbolo
(define (conector-tipo c)
  (car c))

; firma: conector -> (lista-de problema)
(define (conector-hijos c)
  (cdr c))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; Cuatro casos, en este orden: ya está resuelto; no está y no se parte;
; se parte con y, y hacen falta todos; se parte con o, y alcanza con
; alguno.
; firma: problema grafo (lista-de problema) -> booleano
(define (resoluble? problema grafo resueltos)
  (let ((c (conector problema grafo)))
    (cond ((memq problema resueltos) #t)
          ((not c) #f)
          ((eq? (conector-tipo c) 'y)
           (todos? (lambda (hijo) (resoluble? hijo grafo resueltos))
                   (conector-hijos c)))
          (else
           (alguno? (lambda (hijo) (resoluble? hijo grafo resueltos))
                    (conector-hijos c))))))

; Los mismos cuatro casos, pero cada uno arma un árbol en lugar de
; responder #t.
; primer-plan: el plan del primer problema de la lista que tiene alguno,
; o #f. or devuelve el primer valor que no es #f.
; firma: (lista-de problema) grafo (lista-de problema) -> (o-falso (arbol-nario-de problema))
(define (primer-plan problemas grafo resueltos)
  (if (null? problemas)
      #f
      (or (plan-de-solucion (car problemas) grafo resueltos)
          (primer-plan (cdr problemas) grafo resueltos))))

; firma: problema grafo (lista-de problema) -> (o-falso (arbol-nario-de problema))
(define (plan-de-solucion problema grafo resueltos)
  (let ((c (conector problema grafo)))
    (cond ((memq problema resueltos) (crea-nodo problema '()))
          ((not c) #f)
          ((eq? (conector-tipo c) 'y)
           (let ((planes (map (lambda (hijo) (plan-de-solucion hijo grafo resueltos))
                              (conector-hijos c))))
             (if (todos? (lambda (plan) (if plan #t #f)) planes)
                 (crea-nodo problema planes)
                 #f)))
          (else
           (let ((plan (primer-plan (conector-hijos c) grafo resueltos)))
             (if plan
                 (crea-nodo problema (list plan))
                 #f))))))

; Las hojas de un árbol n-ario, con el par de funciones de la sección
; 4.4: una para el árbol y otra para el bosque.
; firma: (arbol-nario-de problema) -> (lista-de problema)
(define (insumos-del-plan plan)
  (if (null? (nodo-hijos plan))
      (list (nodo-valor plan))
      (insumos-del-bosque (nodo-hijos plan))))

; firma: (bosque-de problema) -> (lista-de problema)
(define (insumos-del-bosque planes)
  (if (null? planes)
      '()
      (append (insumos-del-plan (car planes))
              (insumos-del-bosque (cdr planes)))))
;;; alternativa con-agenda
(define taller
  '((mesa o mesa-comprada mesa-hecha)
    (mesa-comprada y dinero flete)
    (mesa-hecha y tablero patas armado)
    (tablero o madera-nueva puerta-vieja)
    (patas o patas-torneadas caballetes)
    (patas-torneadas y listones torno)
    (caballetes y listones clavos)
    (armado y tornillos taladro)
    (flete o camioneta camioneta-prestada)))

(define a-mano '(puerta-vieja listones clavos tornillos taladro))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; conector: la lista (tipo hijo ...) de un problema, o #f si el problema
; no tiene fila en el grafo.
; firma: problema grafo -> (o-falso conector)
(define (conector problema grafo)
  (valor-de problema grafo #f))

; firma: conector -> simbolo
(define (conector-tipo c)
  (car c))

; firma: conector -> (lista-de problema)
(define (conector-hijos c)
  (cdr c))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; resolubles?: la agenda es la lista de los problemas que falta
; resolver, y hay que resolverlos todos. Un problema resuelto sale de la
; agenda. Un nodo y pone todos sus hijos en la agenda a la vez. Un nodo o
; prueba con un hijo por vez, cada uno adelante del resto de la agenda:
; si con uno no se puede, alguno? sigue con el otro, y el resto de la
; agenda está intacto porque nadie lo modificó.
; firma: (lista-de problema) grafo (lista-de problema) -> booleano
(define (resolubles? agenda grafo resueltos)
  (if (null? agenda)
      #t
      (let ((c (conector (car agenda) grafo)))
        (cond ((memq (car agenda) resueltos)
               (resolubles? (cdr agenda) grafo resueltos))
              ((not c) #f)
              ((eq? (conector-tipo c) 'y)
               (resolubles? (append (conector-hijos c) (cdr agenda))
                            grafo
                            resueltos))
              (else
               (alguno? (lambda (hijo)
                          (resolubles? (cons hijo (cdr agenda)) grafo resueltos))
                        (conector-hijos c)))))))

; firma: problema grafo (lista-de problema) -> booleano
(define (resoluble? problema grafo resueltos)
  (resolubles? (list problema) grafo resueltos))

; primer-plan: el plan del primer problema de la lista que tiene alguno,
; o #f. or devuelve el primer valor que no es #f.
; firma: (lista-de problema) grafo (lista-de problema) -> (o-falso (arbol-nario-de problema))
(define (primer-plan problemas grafo resueltos)
  (if (null? problemas)
      #f
      (or (plan-de-solucion (car problemas) grafo resueltos)
          (primer-plan (cdr problemas) grafo resueltos))))

; firma: problema grafo (lista-de problema) -> (o-falso (arbol-nario-de problema))
(define (plan-de-solucion problema grafo resueltos)
  (let ((c (conector problema grafo)))
    (cond ((memq problema resueltos) (crea-nodo problema '()))
          ((not c) #f)
          ((eq? (conector-tipo c) 'y)
           (let ((planes (map (lambda (hijo) (plan-de-solucion hijo grafo resueltos))
                              (conector-hijos c))))
             (if (todos? (lambda (plan) (if plan #t #f)) planes)
                 (crea-nodo problema planes)
                 #f)))
          (else
           (let ((plan (primer-plan (conector-hijos c) grafo resueltos)))
             (if plan
                 (crea-nodo problema (list plan))
                 #f))))))

; firma: (arbol-nario-de problema) -> (lista-de problema)
(define (insumos-del-plan plan)
  (if (null? (nodo-hijos plan))
      (list (nodo-valor plan))
      (insumos-del-bosque (nodo-hijos plan))))

; firma: (bosque-de problema) -> (lista-de problema)
(define (insumos-del-bosque planes)
  (if (null? planes)
      '()
      (append (insumos-del-plan (car planes))
              (insumos-del-bosque (cdr planes)))))
;;; alternativa elegir-y-despues-armar
(define taller
  '((mesa o mesa-comprada mesa-hecha)
    (mesa-comprada y dinero flete)
    (mesa-hecha y tablero patas armado)
    (tablero o madera-nueva puerta-vieja)
    (patas o patas-torneadas caballetes)
    (patas-torneadas y listones torno)
    (caballetes y listones clavos)
    (armado y tornillos taladro)
    (flete o camioneta camioneta-prestada)))

(define a-mano '(puerta-vieja listones clavos tornillos taladro))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; conector: la lista (tipo hijo ...) de un problema, o #f si el problema
; no tiene fila en el grafo.
; firma: problema grafo -> (o-falso conector)
(define (conector problema grafo)
  (valor-de problema grafo #f))

; firma: conector -> simbolo
(define (conector-tipo c)
  (car c))

; firma: conector -> (lista-de problema)
(define (conector-hijos c)
  (cdr c))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: problema grafo (lista-de problema) -> booleano
(define (resoluble? problema grafo resueltos)
  (let ((c (conector problema grafo)))
    (cond ((memq problema resueltos) #t)
          ((not c) #f)
          ((eq? (conector-tipo c) 'y)
           (todos? (lambda (hijo) (resoluble? hijo grafo resueltos))
                   (conector-hijos c)))
          (else
           (alguno? (lambda (hijo) (resoluble? hijo grafo resueltos))
                    (conector-hijos c))))))

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; El plan pregunta primero con resoluble?, y arma el árbol sabiendo que
; se puede: en un nodo y todos los hijos tienen plan, y en un nodo o el
; primero de los resolubles lo tiene. Es más corto de leer y hace más
; trabajo: cada problema se recorre una vez para preguntar y otra para
; armar, en cada nivel.
; firma: problema grafo (lista-de problema) -> (arbol-nario-de problema)
(define (plan-seguro problema grafo resueltos)
  (let ((c (conector problema grafo)))
    (cond ((memq problema resueltos) (crea-nodo problema '()))
          ((eq? (conector-tipo c) 'y)
           (crea-nodo problema
                      (map (lambda (hijo) (plan-seguro hijo grafo resueltos))
                           (conector-hijos c))))
          (else
           (crea-nodo problema
                      (list (plan-seguro
                             (car (filtrar (lambda (hijo) (resoluble? hijo grafo resueltos))
                                           (conector-hijos c)))
                             grafo
                             resueltos)))))))

; firma: problema grafo (lista-de problema) -> (o-falso (arbol-nario-de problema))
(define (plan-de-solucion problema grafo resueltos)
  (if (resoluble? problema grafo resueltos)
      (plan-seguro problema grafo resueltos)
      #f))

; firma: (arbol-nario-de problema) -> (lista-de problema)
(define (insumos-del-plan plan)
  (if (null? (nodo-hijos plan))
      (list (nodo-valor plan))
      (insumos-del-bosque (nodo-hijos plan))))

; firma: (bosque-de problema) -> (lista-de problema)
(define (insumos-del-bosque planes)
  (if (null? planes)
      '()
      (append (insumos-del-plan (car planes))
              (insumos-del-bosque (cdr planes)))))
;;; pruebas
(define prueba-taller
  '((mesa o mesa-comprada mesa-hecha)
    (mesa-comprada y dinero flete)
    (mesa-hecha y tablero patas armado)
    (tablero o madera-nueva puerta-vieja)
    (patas o patas-torneadas caballetes)
    (patas-torneadas y listones torno)
    (caballetes y listones clavos)
    (armado y tornillos taladro)
    (flete o camioneta camioneta-prestada)))
(define prueba-viaje
  '((llegar o en-auto en-tren a-dedo)
    (en-auto y auto nafta ruta-abierta)
    (auto o auto-propio auto-prestado)
    (nafta o tanque-lleno dinero)
    (en-tren y pasaje llegar-a-la-estacion)
    (pasaje o dinero abono)
    (llegar-a-la-estacion o colectivo bicicleta)
    (colectivo y dinero)
    (a-dedo y paciencia cartel ruta-abierta)))
(probar "A: la mesa, con lo que hay en el taller" (resoluble? 'mesa prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #t)
(probar "A: comprarla no se puede" (resoluble? 'mesa-comprada prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #f)
(probar "A: un problema que ya está resuelto" (resoluble? 'clavos prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #t)
(probar "A: un problema sin fila que no está resuelto" (resoluble? 'torno prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #f)
(probar "A: un nodo y con todos sus hijos" (resoluble? 'caballetes prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #t)
(probar "A: un nodo y al que le falta uno" (resoluble? 'patas-torneadas prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #f)
(probar "A: un nodo o con el segundo hijo" (resoluble? 'tablero prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #t)
(probar "A: un nodo o sin ninguno" (resoluble? 'flete prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #f)
(probar "A: sin nada a mano" (resoluble? 'mesa prueba-taller '()) #f)
(probar "A: sin taladro no se arma" (resoluble? 'mesa prueba-taller '(puerta-vieja listones clavos tornillos)) #f)
(probar "A: con dinero y camioneta se compra" (resoluble? 'mesa prueba-taller '(dinero camioneta-prestada)) #t)
(probar "A: un problema resuelto aunque tenga fila" (resoluble? 'mesa-hecha prueba-taller '(mesa-hecha)) #t)
(probar "A: un problema que no está en ningún lado" (resoluble? 'silla prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #f)
(probar "A: otro grafo, en auto" (resoluble? 'llegar prueba-viaje '(auto-prestado dinero ruta-abierta)) #t)
(probar "A: otro grafo, en tren" (resoluble? 'llegar prueba-viaje '(abono bicicleta)) #t)
(probar "A: otro grafo, a dedo con la ruta cortada" (resoluble? 'llegar prueba-viaje '(paciencia cartel)) #f)
(probar "A: otro grafo, el dinero sirve para dos cosas" (resoluble? 'llegar prueba-viaje '(dinero)) #t)
(probar "B: las patas" (plan-de-solucion 'patas prueba-taller '(puerta-vieja listones clavos tornillos taladro)) '(patas (caballetes (listones) (clavos))))
(probar "B: la mesa entera" (plan-de-solucion 'mesa prueba-taller '(puerta-vieja listones clavos tornillos taladro)) '(mesa (mesa-hecha (tablero (puerta-vieja)) (patas (caballetes (listones) (clavos))) (armado (tornillos) (taladro)))))
(probar "B: un problema resuelto es una hoja" (plan-de-solucion 'clavos prueba-taller '(puerta-vieja listones clavos tornillos taladro)) '(clavos))
(probar "B: sin plan" (plan-de-solucion 'mesa-comprada prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #f)
(probar "B: un problema sin fila que no está resuelto" (plan-de-solucion 'torno prueba-taller '(puerta-vieja listones clavos tornillos taladro)) #f)
(probar "B: un nodo o elige el primero resoluble" (plan-de-solucion 'tablero prueba-taller '(madera-nueva puerta-vieja)) '(tablero (madera-nueva)))
(probar "B: con todo a mano, las primeras opciones" (plan-de-solucion 'mesa prueba-taller '(dinero camioneta camioneta-prestada puerta-vieja listones clavos tornillos taladro)) '(mesa (mesa-comprada (dinero) (flete (camioneta)))))
(probar "B: con torno, las patas torneadas" (plan-de-solucion 'mesa prueba-taller '(puerta-vieja listones clavos tornillos taladro torno)) '(mesa (mesa-hecha (tablero (puerta-vieja)) (patas (patas-torneadas (listones) (torno))) (armado (tornillos) (taladro)))))
(probar "B: sin nada a mano" (plan-de-solucion 'mesa prueba-taller '()) #f)
(probar "B: un problema resuelto aunque tenga fila" (plan-de-solucion 'mesa prueba-taller '(mesa-hecha)) '(mesa (mesa-hecha)))
(probar "B: otro grafo, en auto" (plan-de-solucion 'llegar prueba-viaje '(auto-prestado dinero ruta-abierta)) '(llegar (en-auto (auto (auto-prestado)) (nafta (dinero)) (ruta-abierta))))
(probar "B: otro grafo, en tren" (plan-de-solucion 'llegar prueba-viaje '(abono bicicleta)) '(llegar (en-tren (pasaje (abono)) (llegar-a-la-estacion (bicicleta)))))
(probar "B: otro grafo, sin plan" (plan-de-solucion 'llegar prueba-viaje '(paciencia cartel)) #f)
(probar "B: otro grafo, el dinero en dos hojas" (plan-de-solucion 'llegar prueba-viaje '(dinero)) '(llegar (en-tren (pasaje (dinero)) (llegar-a-la-estacion (colectivo (dinero))))))
(probar "B: otro grafo, con todo" (plan-de-solucion 'llegar prueba-viaje '(auto-prestado dinero ruta-abierta abono bicicleta paciencia cartel)) '(llegar (en-auto (auto (auto-prestado)) (nafta (dinero)) (ruta-abierta))))
(probar "C: los insumos de las patas" (insumos-del-plan '(patas (caballetes (listones) (clavos)))) '(listones clavos))
(probar "C: los de la mesa entera" (insumos-del-plan '(mesa (mesa-hecha (tablero (puerta-vieja)) (patas (caballetes (listones) (clavos))) (armado (tornillos) (taladro))))) '(puerta-vieja listones clavos tornillos taladro))
(probar "C: un plan de una hoja" (insumos-del-plan '(clavos)) '(clavos))
(probar "C: un insumo que se usa dos veces" (insumos-del-plan '(llegar (en-tren (pasaje (dinero)) (llegar-a-la-estacion (colectivo (dinero)))))) '(dinero dinero))
(probar "C: un plan de un solo camino" (insumos-del-plan '(a (b (c (d))))) '(d))
(probar "C: los insumos del plan que arma la parte B" (insumos-del-plan (plan-de-solucion 'llegar prueba-viaje '(auto-prestado dinero ruta-abierta))) '(auto-prestado dinero ruta-abierta))
