; fuentes: CS2500-F14-Ex1-4a, CS2500-F14-Ex1-4b, CHI-EJ-4.3, C211-24-lab5
;;; propuesto
; Un tren es una lista de vehículos, y un vehículo es uno de cuatro:
; - (locomotora carbon): las toneladas de carbón que lleva;
; - (pasajeros pisos asientos ocupados): un coche simple (1 piso) o doble
;   (2 pisos), con sus asientos y cuántos van ocupados;
; - (dormitorio camas ocupadas): un coche cama;
; - (carga capacidad toneladas): un vagón de carga, con las toneladas que
;   admite y las que lleva.
; Los constructores, los predicados y los selectores ya están escritos.
; Escribir:
; - todos-simples?: si ningún coche de pasajeros tiene dos pisos (el tren
;   pasa por un puente bajo);
; - asientos-libres: los asientos sin ocupar de los coches de pasajeros;
; - plazas: cuántas personas puede llevar el tren, sumando asientos y
;   camas;
; - carbon-total: las toneladas de carbón de todas sus locomotoras;
; - pasajeros-sin-cama: cuántos viajan sentados;
; - carga-promedio: las toneladas promedio de sus vagones de carga, o 0 si
;   no tiene ninguno.
; Una lanzadera es (lanzadera empresa tren), y una empresa, (empresa
; nombre provincia). Escribir además:
; - plazas-en-provincia: las plazas de todas las lanzaderas de una lista
;   cuya empresa es de esa provincia.
; (asientos-libres (list (crea-locomotora 10) (crea-pasajeros 1 60 45))) ; ⇒ 15

; etiqueta: el único car que se aplica a un vehículo cualquiera.
; firma: vehiculo -> simbolo
(define (etiqueta v)
  (car v))

; firma: numero -> vehiculo
(define (crea-locomotora carbon)
  (list 'locomotora carbon))

; firma: vehiculo -> booleano
(define (locomotora? v)
  (eq? (etiqueta v) 'locomotora))

; firma: vehiculo -> numero
(define (locomotora-carbon v)
  (cadr v))

; firma: natural natural natural -> vehiculo
(define (crea-pasajeros pisos asientos ocupados)
  (list 'pasajeros pisos asientos ocupados))

; firma: vehiculo -> booleano
(define (pasajeros? v)
  (eq? (etiqueta v) 'pasajeros))

; firma: vehiculo -> natural
(define (pasajeros-pisos v)
  (cadr v))

; firma: vehiculo -> natural
(define (pasajeros-asientos v)
  (caddr v))

; firma: vehiculo -> natural
(define (pasajeros-ocupados v)
  (cadddr v))

; firma: natural natural -> vehiculo
(define (crea-dormitorio camas ocupadas)
  (list 'dormitorio camas ocupadas))

; firma: vehiculo -> booleano
(define (dormitorio? v)
  (eq? (etiqueta v) 'dormitorio))

; firma: vehiculo -> natural
(define (dormitorio-camas v)
  (cadr v))

; firma: vehiculo -> natural
(define (dormitorio-ocupadas v)
  (caddr v))

; firma: numero numero -> vehiculo
(define (crea-carga capacidad toneladas)
  (list 'carga capacidad toneladas))

; firma: vehiculo -> booleano
(define (carga? v)
  (eq? (etiqueta v) 'carga))

; firma: vehiculo -> numero
(define (carga-capacidad v)
  (cadr v))

; firma: vehiculo -> numero
(define (carga-toneladas v)
  (caddr v))

; firma: cadena simbolo -> empresa
(define (crea-empresa nombre provincia)
  (list 'empresa nombre provincia))

; firma: empresa -> cadena
(define (empresa-nombre e)
  (cadr e))

; firma: empresa -> simbolo
(define (empresa-provincia e)
  (caddr e))

; firma: empresa (lista-de vehiculo) -> lanzadera
(define (crea-lanzadera empresa tren)
  (list 'lanzadera empresa tren))

; firma: lanzadera -> empresa
(define (lanzadera-empresa l)
  (cadr l))

; firma: lanzadera -> (lista-de vehiculo)
(define (lanzadera-tren l)
  (caddr l))

; firma: (lista-de vehiculo) -> booleano
(define (todos-simples? tren)
  ...)

; firma: (lista-de vehiculo) -> natural
(define (asientos-libres tren)
  ...)

; firma: (lista-de vehiculo) -> natural
(define (plazas tren)
  ...)

; firma: (lista-de vehiculo) -> numero
(define (carbon-total tren)
  ...)

; firma: (lista-de vehiculo) -> natural
(define (pasajeros-sin-cama tren)
  ...)

; firma: (lista-de vehiculo) -> numero
(define (carga-promedio tren)
  ...)

; firma: simbolo (lista-de lanzadera) -> natural
(define (plazas-en-provincia provincia lanzaderas)
  ...)
;;; solucion
; firma: vehiculo -> simbolo
(define (etiqueta v)
  (car v))

; firma: numero -> vehiculo
(define (crea-locomotora carbon)
  (list 'locomotora carbon))

; firma: vehiculo -> booleano
(define (locomotora? v)
  (eq? (etiqueta v) 'locomotora))

; firma: vehiculo -> numero
(define (locomotora-carbon v)
  (cadr v))

; firma: natural natural natural -> vehiculo
(define (crea-pasajeros pisos asientos ocupados)
  (list 'pasajeros pisos asientos ocupados))

; firma: vehiculo -> booleano
(define (pasajeros? v)
  (eq? (etiqueta v) 'pasajeros))

; firma: vehiculo -> natural
(define (pasajeros-pisos v)
  (cadr v))

; firma: vehiculo -> natural
(define (pasajeros-asientos v)
  (caddr v))

; firma: vehiculo -> natural
(define (pasajeros-ocupados v)
  (cadddr v))

; firma: natural natural -> vehiculo
(define (crea-dormitorio camas ocupadas)
  (list 'dormitorio camas ocupadas))

; firma: vehiculo -> booleano
(define (dormitorio? v)
  (eq? (etiqueta v) 'dormitorio))

; firma: vehiculo -> natural
(define (dormitorio-camas v)
  (cadr v))

; firma: vehiculo -> natural
(define (dormitorio-ocupadas v)
  (caddr v))

; firma: numero numero -> vehiculo
(define (crea-carga capacidad toneladas)
  (list 'carga capacidad toneladas))

; firma: vehiculo -> booleano
(define (carga? v)
  (eq? (etiqueta v) 'carga))

; firma: vehiculo -> numero
(define (carga-capacidad v)
  (cadr v))

; firma: vehiculo -> numero
(define (carga-toneladas v)
  (caddr v))

; firma: cadena simbolo -> empresa
(define (crea-empresa nombre provincia)
  (list 'empresa nombre provincia))

; firma: empresa -> cadena
(define (empresa-nombre e)
  (cadr e))

; firma: empresa -> simbolo
(define (empresa-provincia e)
  (caddr e))

; firma: empresa (lista-de vehiculo) -> lanzadera
(define (crea-lanzadera empresa tren)
  (list 'lanzadera empresa tren))

; firma: lanzadera -> empresa
(define (lanzadera-empresa l)
  (cadr l))

; firma: lanzadera -> (lista-de vehiculo)
(define (lanzadera-tren l)
  (caddr l))

; Un coche doble es uno de pasajeros con dos pisos; los demás vehículos
; son simples.
; firma: vehiculo -> booleano
(define (doble? v)
  (and (pasajeros? v) (= (pasajeros-pisos v) 2)))

; firma: (lista-de vehiculo) -> booleano
(define (todos-simples? tren)
  (cond ((null? tren) #t)
        ((doble? (car tren)) #f)
        (else (todos-simples? (cdr tren)))))

; Las sumas sobre el tren tienen todas la misma forma: lo que aporta el
; primer vehículo, según su variante, más lo del resto.
; firma: vehiculo -> natural
(define (asientos-libres-de v)
  (if (pasajeros? v)
      (- (pasajeros-asientos v) (pasajeros-ocupados v))
      0))

; firma: (lista-de vehiculo) -> natural
(define (asientos-libres tren)
  (if (null? tren)
      0
      (+ (asientos-libres-de (car tren)) (asientos-libres (cdr tren)))))

; Una cláusula de case por variante.
; firma: vehiculo -> natural
(define (plazas-de v)
  (case (etiqueta v)
    ((pasajeros) (pasajeros-asientos v))
    ((dormitorio) (dormitorio-camas v))
    ((locomotora carga) 0)))

; firma: (lista-de vehiculo) -> natural
(define (plazas tren)
  (if (null? tren)
      0
      (+ (plazas-de (car tren)) (plazas (cdr tren)))))

; firma: (lista-de vehiculo) -> numero
(define (carbon-total tren)
  (cond ((null? tren) 0)
        ((locomotora? (car tren))
         (+ (locomotora-carbon (car tren)) (carbon-total (cdr tren))))
        (else (carbon-total (cdr tren)))))

; firma: (lista-de vehiculo) -> natural
(define (pasajeros-sin-cama tren)
  (cond ((null? tren) 0)
        ((pasajeros? (car tren))
         (+ (pasajeros-ocupados (car tren)) (pasajeros-sin-cama (cdr tren))))
        (else (pasajeros-sin-cama (cdr tren)))))

; El promedio necesita dos números: la suma y la cantidad.
; firma: (lista-de vehiculo) -> numero
(define (toneladas-de-carga tren)
  (cond ((null? tren) 0)
        ((carga? (car tren))
         (+ (carga-toneladas (car tren)) (toneladas-de-carga (cdr tren))))
        (else (toneladas-de-carga (cdr tren)))))

; firma: (lista-de vehiculo) -> natural
(define (vagones-de-carga tren)
  (cond ((null? tren) 0)
        ((carga? (car tren)) (+ 1 (vagones-de-carga (cdr tren))))
        (else (vagones-de-carga (cdr tren)))))

; firma: (lista-de vehiculo) -> numero
(define (carga-promedio tren)
  (if (= (vagones-de-carga tren) 0)
      0
      (/ (toneladas-de-carga tren) (vagones-de-carga tren))))

; Dos selectores seguidos llegan a la provincia, y plazas da las de su
; tren.
; firma: lanzadera simbolo -> booleano
(define (de-la-provincia? l provincia)
  (eq? (empresa-provincia (lanzadera-empresa l)) provincia))

; firma: simbolo (lista-de lanzadera) -> natural
(define (plazas-en-provincia provincia lanzaderas)
  (cond ((null? lanzaderas) 0)
        ((de-la-provincia? (car lanzaderas) provincia)
         (+ (plazas (lanzadera-tren (car lanzaderas)))
            (plazas-en-provincia provincia (cdr lanzaderas))))
        (else (plazas-en-provincia provincia (cdr lanzaderas)))))
;;; alternativa un-aporte-por-variante
; firma: vehiculo -> simbolo
(define (etiqueta v)
  (car v))

; firma: numero -> vehiculo
(define (crea-locomotora carbon)
  (list 'locomotora carbon))

; firma: vehiculo -> booleano
(define (locomotora? v)
  (eq? (etiqueta v) 'locomotora))

; firma: vehiculo -> numero
(define (locomotora-carbon v)
  (cadr v))

; firma: natural natural natural -> vehiculo
(define (crea-pasajeros pisos asientos ocupados)
  (list 'pasajeros pisos asientos ocupados))

; firma: vehiculo -> booleano
(define (pasajeros? v)
  (eq? (etiqueta v) 'pasajeros))

; firma: vehiculo -> natural
(define (pasajeros-pisos v)
  (cadr v))

; firma: vehiculo -> natural
(define (pasajeros-asientos v)
  (caddr v))

; firma: vehiculo -> natural
(define (pasajeros-ocupados v)
  (cadddr v))

; firma: natural natural -> vehiculo
(define (crea-dormitorio camas ocupadas)
  (list 'dormitorio camas ocupadas))

; firma: vehiculo -> booleano
(define (dormitorio? v)
  (eq? (etiqueta v) 'dormitorio))

; firma: vehiculo -> natural
(define (dormitorio-camas v)
  (cadr v))

; firma: vehiculo -> natural
(define (dormitorio-ocupadas v)
  (caddr v))

; firma: numero numero -> vehiculo
(define (crea-carga capacidad toneladas)
  (list 'carga capacidad toneladas))

; firma: vehiculo -> booleano
(define (carga? v)
  (eq? (etiqueta v) 'carga))

; firma: vehiculo -> numero
(define (carga-capacidad v)
  (cadr v))

; firma: vehiculo -> numero
(define (carga-toneladas v)
  (caddr v))

; firma: cadena simbolo -> empresa
(define (crea-empresa nombre provincia)
  (list 'empresa nombre provincia))

; firma: empresa -> cadena
(define (empresa-nombre e)
  (cadr e))

; firma: empresa -> simbolo
(define (empresa-provincia e)
  (caddr e))

; firma: empresa (lista-de vehiculo) -> lanzadera
(define (crea-lanzadera empresa tren)
  (list 'lanzadera empresa tren))

; firma: lanzadera -> empresa
(define (lanzadera-empresa l)
  (cadr l))

; firma: lanzadera -> (lista-de vehiculo)
(define (lanzadera-tren l)
  (caddr l))

; Cada medida es un aporte por vehículo, con una cláusula de case por
; variante, y una suma sobre el tren. Las siete sumas son iguales salvo
; por el aporte: el capítulo 5 las escribe una sola vez.
; firma: vehiculo -> natural
(define (pisos-de-mas v)
  (case (etiqueta v)
    ((pasajeros) (- (pasajeros-pisos v) 1))
    ((locomotora dormitorio carga) 0)))

; firma: vehiculo -> natural
(define (asientos-libres-de v)
  (case (etiqueta v)
    ((pasajeros) (- (pasajeros-asientos v) (pasajeros-ocupados v)))
    ((locomotora dormitorio carga) 0)))

; firma: vehiculo -> natural
(define (plazas-de v)
  (case (etiqueta v)
    ((pasajeros) (pasajeros-asientos v))
    ((dormitorio) (dormitorio-camas v))
    ((locomotora carga) 0)))

; firma: vehiculo -> numero
(define (carbon-de v)
  (case (etiqueta v)
    ((locomotora) (locomotora-carbon v))
    ((pasajeros dormitorio carga) 0)))

; firma: vehiculo -> natural
(define (sentados-en v)
  (case (etiqueta v)
    ((pasajeros) (pasajeros-ocupados v))
    ((locomotora dormitorio carga) 0)))

; firma: vehiculo -> numero
(define (toneladas-de v)
  (case (etiqueta v)
    ((carga) (carga-toneladas v))
    ((locomotora pasajeros dormitorio) 0)))

; firma: vehiculo -> natural
(define (vagones-de-carga-en v)
  (case (etiqueta v)
    ((carga) 1)
    ((locomotora pasajeros dormitorio) 0)))

; todos-simples?: la suma de los pisos de más es 0.
; firma: (lista-de vehiculo) -> natural
(define (suma-de-pisos-de-mas tren)
  (if (null? tren) 0 (+ (pisos-de-mas (car tren)) (suma-de-pisos-de-mas (cdr tren)))))

; firma: (lista-de vehiculo) -> booleano
(define (todos-simples? tren)
  (= (suma-de-pisos-de-mas tren) 0))

; firma: (lista-de vehiculo) -> natural
(define (asientos-libres tren)
  (if (null? tren) 0 (+ (asientos-libres-de (car tren)) (asientos-libres (cdr tren)))))

; firma: (lista-de vehiculo) -> natural
(define (plazas tren)
  (if (null? tren) 0 (+ (plazas-de (car tren)) (plazas (cdr tren)))))

; firma: (lista-de vehiculo) -> numero
(define (carbon-total tren)
  (if (null? tren) 0 (+ (carbon-de (car tren)) (carbon-total (cdr tren)))))

; firma: (lista-de vehiculo) -> natural
(define (pasajeros-sin-cama tren)
  (if (null? tren) 0 (+ (sentados-en (car tren)) (pasajeros-sin-cama (cdr tren)))))

; firma: (lista-de vehiculo) -> numero
(define (toneladas-de-carga tren)
  (if (null? tren) 0 (+ (toneladas-de (car tren)) (toneladas-de-carga (cdr tren)))))

; firma: (lista-de vehiculo) -> natural
(define (vagones-de-carga tren)
  (if (null? tren) 0 (+ (vagones-de-carga-en (car tren)) (vagones-de-carga (cdr tren)))))

; firma: (lista-de vehiculo) -> numero
(define (carga-promedio tren)
  (let ((vagones (vagones-de-carga tren)))
    (if (= vagones 0)
        0
        (/ (toneladas-de-carga tren) vagones))))

; firma: simbolo (lista-de lanzadera) -> natural
(define (plazas-en-provincia provincia lanzaderas)
  (cond ((null? lanzaderas) 0)
        ((eq? (empresa-provincia (lanzadera-empresa (car lanzaderas))) provincia)
         (+ (plazas (lanzadera-tren (car lanzaderas)))
            (plazas-en-provincia provincia (cdr lanzaderas))))
        (else (plazas-en-provincia provincia (cdr lanzaderas)))))
;;; pruebas
(define expreso
  (list (crea-locomotora 12)
        (crea-pasajeros 1 60 45)
        (crea-pasajeros 2 120 100)
        (crea-dormitorio 20 18)
        (crea-carga 40 30)
        (crea-carga 40 25)
        (crea-locomotora 10)))
(define local
  (list (crea-locomotora 6) (crea-pasajeros 1 50 50) (crea-pasajeros 1 50 12)))
(define carguero
  (list (crea-locomotora 15) (crea-carga 60 60) (crea-carga 60 0) (crea-carga 60 50)))

(probar "un tren con un coche doble" (todos-simples? expreso) #f)
(probar "un tren de coches simples" (todos-simples? local) #t)
(probar "un tren sin coches de pasajeros" (todos-simples? carguero) #t)
(probar "asientos libres" (asientos-libres expreso) 35)
(probar "asientos libres del local" (asientos-libres local) 38)
(probar "sin asientos" (asientos-libres carguero) 0)
(probar "plazas, con asientos y camas" (plazas expreso) 200)
(probar "plazas del local" (plazas local) 100)
(probar "carbón de dos locomotoras" (carbon-total expreso) 22)
(probar "carbón de una" (carbon-total carguero) 15)
(probar "pasajeros sin cama" (pasajeros-sin-cama expreso) 145)
(probar "pasajeros sin cama del carguero" (pasajeros-sin-cama carguero) 0)
(probar "carga promedio, un racional" (carga-promedio expreso) 55/2)
(probar "carga promedio con un vagón vacío" (carga-promedio carguero) 110/3)
(probar "sin vagones de carga" (carga-promedio local) 0)
(probar "un tren vacío" (list (asientos-libres '()) (plazas '()) (carga-promedio '())) '(0 0 0))

(define austral (crea-empresa "Austral" 'chubut))
(define andina (crea-empresa "Andina" 'mendoza))
(define lanzaderas
  (list (crea-lanzadera austral local)
        (crea-lanzadera andina expreso)
        (crea-lanzadera austral (list (crea-locomotora 4) (crea-dormitorio 30 2)))))

(probar "plazas de una provincia con dos lanzaderas" (plazas-en-provincia 'chubut lanzaderas) 130)
(probar "plazas de otra provincia" (plazas-en-provincia 'mendoza lanzaderas) 200)
(probar "una provincia sin lanzaderas" (plazas-en-provincia 'salta lanzaderas) 0)
