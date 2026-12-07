; fuentes: FT98-PS2-C18, FT98-PS2-C19
;;; propuesto
; La línea de ensamblado del ejercicio 4-4-17, con su registro estacion
; y horas-en-paralelo. Escribir:
; A. linea-escalada, que recibe dos factores, fp para los puestos (las
;    estaciones sin ramas) y fu para las uniones (las que tienen ramas),
;    y una línea, y devuelve una línea nueva con las horas de cada puesto
;    multiplicadas por fp y las de cada unión por fu, con ramas-escaladas
;    para una lista de estaciones;
; B. proporcion-de-horas, las horas en paralelo de la línea escalada
;    divididas por las de la original;
; C. costo-de-piezas, que recorre a la vez la línea y dos árboles n-arios
;    de su misma forma, el de las cantidades de piezas de cada estación y
;    el de sus precios, y devuelve el costo de todas las piezas, con
;    costo-de-piezas-ramas;
; D. costos-de-subensambles, un árbol n-ario de la misma forma cuyo valor
;    en cada estación es el par (nombre . costo de las piezas de todo lo
;    que cuelga de ella, ella incluida), con su función para las ramas.
; (proporcion-de-horas 1/2 1 bicicleta)                    ; ⇒ 7/9
; (costo-de-piezas bicicleta cantidades-bici precios-bici) ; ⇒ 311

; Una estación: (estacion nombre horas ramas). ramas es la lista de las
; estaciones cuyos productos recibe y une; un puesto no tiene ramas.
; firma: cadena numero (lista-de estacion) -> estacion
(define (crea-estacion nombre horas ramas)
  (list 'estacion nombre horas ramas))

; firma: estacion -> cadena
(define (estacion-nombre e)
  (cadr e))

; firma: estacion -> numero
(define (estacion-horas e)
  (caddr e))

; firma: estacion -> (lista-de estacion)
(define (estacion-ramas e)
  (cadddr e))

; firma: a -> booleano
(define (estacion? x)
  (and (pair? x) (eq? (car x) 'estacion)))

; Del ejercicio 4-4-17: las horas si todas las ramas trabajan a la vez.
; firma: estacion -> numero
(define (horas-en-paralelo e)
  (+ (estacion-horas e)
     (horas-en-paralelo-ramas (estacion-ramas e))))

; firma: (lista-de estacion) -> numero
(define (horas-en-paralelo-ramas l)
  (if (null? l)
      0
      (max (horas-en-paralelo (car l))
           (horas-en-paralelo-ramas (cdr l)))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define bicicleta
  (crea-estacion
   "armado" 2
   (list (crea-estacion "cuadro" 3
                        (list (crea-estacion "caños" 4 '())
                              (crea-estacion "horquilla" 2 '())))
         (crea-estacion "ruedas" 1
                        (list (crea-estacion "llantas" 3 '())
                              (crea-estacion "rayos" 5 '())
                              (crea-estacion "cubiertas" 1 '())))
         (crea-estacion "manubrio" 1 '()))))

; Las piezas de cada estación, en dos árboles n-arios de la misma forma
; que la línea: cuántas piezas de cada tipo (tornillos y otras) usa, y
; cuánto cuesta cada una.
(define cantidades-bici
  (crea-nodo '(4 2)
             (list (crea-nodo '(2 0)
                              (list (crea-nodo '(0 3) '())
                                    (crea-nodo '(1 1) '())))
                   (crea-nodo '(0 0)
                              (list (crea-nodo '(0 2) '())
                                    (crea-nodo '(0 36) '())
                                    (crea-nodo '(0 2) '())))
                   (crea-nodo '(2 1) '()))))

(define precios-bici
  (crea-nodo '(5 10)
             (list (crea-nodo '(5 10)
                              (list (crea-nodo '(5 20) '())
                                    (crea-nodo '(5 30) '())))
                   (crea-nodo '(5 10)
                              (list (crea-nodo '(5 15) '())
                                    (crea-nodo '(5 1) '())
                                    (crea-nodo '(5 25) '())))
                   (crea-nodo '(5 40) '()))))

; La suma de los productos de dos listas del mismo largo.
; firma: (lista-de numero) (lista-de numero) -> numero
(define (suma-de-productos l1 l2)
  (if (null? l1)
      0
      (+ (* (car l1) (car l2))
         (suma-de-productos (cdr l1) (cdr l2)))))

; firma: numero numero estacion -> estacion
(define (linea-escalada fp fu e)
  ...)

; firma: numero numero (lista-de estacion) -> (lista-de estacion)
(define (ramas-escaladas fp fu l)
  ...)

; firma: numero numero estacion -> numero
(define (proporcion-de-horas fp fu e)
  ...)

; firma: estacion (arbol-nario-de (lista-de numero))
;        (arbol-nario-de (lista-de numero)) -> numero
(define (costo-de-piezas e cantidades precios)
  ...)

; firma: (lista-de estacion) (bosque-de (lista-de numero))
;        (bosque-de (lista-de numero)) -> numero
(define (costo-de-piezas-ramas l bc bp)
  ...)

; firma: estacion (arbol-nario-de (lista-de numero))
;        (arbol-nario-de (lista-de numero))
;        -> (arbol-nario-de (par-de cadena numero))
(define (costos-de-subensambles e cantidades precios)
  ...)

; firma: (lista-de estacion) (bosque-de (lista-de numero))
;        (bosque-de (lista-de numero))
;        -> (bosque-de (par-de cadena numero))
(define (costos-de-subensambles-ramas l bc bp)
  ...)
;;; solucion
; Una estación: (estacion nombre horas ramas). ramas es la lista de las
; estaciones cuyos productos recibe y une; un puesto no tiene ramas.
; firma: cadena numero (lista-de estacion) -> estacion
(define (crea-estacion nombre horas ramas)
  (list 'estacion nombre horas ramas))

; firma: estacion -> cadena
(define (estacion-nombre e)
  (cadr e))

; firma: estacion -> numero
(define (estacion-horas e)
  (caddr e))

; firma: estacion -> (lista-de estacion)
(define (estacion-ramas e)
  (cadddr e))

; firma: a -> booleano
(define (estacion? x)
  (and (pair? x) (eq? (car x) 'estacion)))

; Del ejercicio 4-4-17: las horas si todas las ramas trabajan a la vez.
; firma: estacion -> numero
(define (horas-en-paralelo e)
  (+ (estacion-horas e)
     (horas-en-paralelo-ramas (estacion-ramas e))))

; firma: (lista-de estacion) -> numero
(define (horas-en-paralelo-ramas l)
  (if (null? l)
      0
      (max (horas-en-paralelo (car l))
           (horas-en-paralelo-ramas (cdr l)))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define bicicleta
  (crea-estacion
   "armado" 2
   (list (crea-estacion "cuadro" 3
                        (list (crea-estacion "caños" 4 '())
                              (crea-estacion "horquilla" 2 '())))
         (crea-estacion "ruedas" 1
                        (list (crea-estacion "llantas" 3 '())
                              (crea-estacion "rayos" 5 '())
                              (crea-estacion "cubiertas" 1 '())))
         (crea-estacion "manubrio" 1 '()))))

; Las piezas de cada estación, en dos árboles n-arios de la misma forma
; que la línea: cuántas piezas de cada tipo (tornillos y otras) usa, y
; cuánto cuesta cada una.
(define cantidades-bici
  (crea-nodo '(4 2)
             (list (crea-nodo '(2 0)
                              (list (crea-nodo '(0 3) '())
                                    (crea-nodo '(1 1) '())))
                   (crea-nodo '(0 0)
                              (list (crea-nodo '(0 2) '())
                                    (crea-nodo '(0 36) '())
                                    (crea-nodo '(0 2) '())))
                   (crea-nodo '(2 1) '()))))

(define precios-bici
  (crea-nodo '(5 10)
             (list (crea-nodo '(5 10)
                              (list (crea-nodo '(5 20) '())
                                    (crea-nodo '(5 30) '())))
                   (crea-nodo '(5 10)
                              (list (crea-nodo '(5 15) '())
                                    (crea-nodo '(5 1) '())
                                    (crea-nodo '(5 25) '())))
                   (crea-nodo '(5 40) '()))))

; La suma de los productos de dos listas del mismo largo.
; firma: (lista-de numero) (lista-de numero) -> numero
(define (suma-de-productos l1 l2)
  (if (null? l1)
      0
      (+ (* (car l1) (car l2))
         (suma-de-productos (cdr l1) (cdr l2)))))

; Una estación nueva, con el mismo nombre: un puesto escala con fp, una
; unión con fu, y las ramas se escalan todas.
; firma: numero numero estacion -> estacion
(define (linea-escalada fp fu e)
  (crea-estacion (estacion-nombre e)
                 (* (if (null? (estacion-ramas e)) fp fu)
                    (estacion-horas e))
                 (ramas-escaladas fp fu (estacion-ramas e))))

; firma: numero numero (lista-de estacion) -> (lista-de estacion)
(define (ramas-escaladas fp fu l)
  (if (null? l)
      '()
      (cons (linea-escalada fp fu (car l))
            (ramas-escaladas fp fu (cdr l)))))

; firma: numero numero estacion -> numero
(define (proporcion-de-horas fp fu e)
  (/ (horas-en-paralelo (linea-escalada fp fu e))
     (horas-en-paralelo e)))

; Los tres árboles bajan juntos: la línea dice dónde termina cada rama.
; firma: estacion (arbol-nario-de (lista-de numero))
;        (arbol-nario-de (lista-de numero)) -> numero
(define (costo-de-piezas e cantidades precios)
  (+ (suma-de-productos (nodo-valor cantidades) (nodo-valor precios))
     (costo-de-piezas-ramas (estacion-ramas e)
                            (nodo-hijos cantidades)
                            (nodo-hijos precios))))

; Tres listas del mismo largo, recorridas a la par.
; firma: (lista-de estacion) (bosque-de (lista-de numero))
;        (bosque-de (lista-de numero)) -> numero
(define (costo-de-piezas-ramas l bc bp)
  (if (null? l)
      0
      (+ (costo-de-piezas (car l) (car bc) (car bp))
         (costo-de-piezas-ramas (cdr l) (cdr bc) (cdr bp)))))

; El bosque se calcula una vez, y su costo es la suma de los costos de
; sus raíces, que ya lo incluyen todo.
; firma: estacion (arbol-nario-de (lista-de numero))
;        (arbol-nario-de (lista-de numero))
;        -> (arbol-nario-de (par-de cadena numero))
(define (costos-de-subensambles e cantidades precios)
  (let ((hijos (costos-de-subensambles-ramas (estacion-ramas e)
                                             (nodo-hijos cantidades)
                                             (nodo-hijos precios))))
    (crea-nodo (cons (estacion-nombre e)
                     (+ (suma-de-productos (nodo-valor cantidades)
                                           (nodo-valor precios))
                        (suma-de-costos hijos)))
               hijos)))

; firma: (lista-de estacion) (bosque-de (lista-de numero))
;        (bosque-de (lista-de numero))
;        -> (bosque-de (par-de cadena numero))
(define (costos-de-subensambles-ramas l bc bp)
  (if (null? l)
      '()
      (cons (costos-de-subensambles (car l) (car bc) (car bp))
            (costos-de-subensambles-ramas (cdr l) (cdr bc) (cdr bp)))))

; La suma de los costos de las raíces de un bosque ya calculado.
; firma: (bosque-de (par-de cadena numero)) -> numero
(define (suma-de-costos b)
  (if (null? b)
      0
      (+ (cdr (nodo-valor (car b)))
         (suma-de-costos (cdr b)))))
;;; alternativa recontando
; Una estación: (estacion nombre horas ramas). ramas es la lista de las
; estaciones cuyos productos recibe y une; un puesto no tiene ramas.
; firma: cadena numero (lista-de estacion) -> estacion
(define (crea-estacion nombre horas ramas)
  (list 'estacion nombre horas ramas))

; firma: estacion -> cadena
(define (estacion-nombre e)
  (cadr e))

; firma: estacion -> numero
(define (estacion-horas e)
  (caddr e))

; firma: estacion -> (lista-de estacion)
(define (estacion-ramas e)
  (cadddr e))

; firma: a -> booleano
(define (estacion? x)
  (and (pair? x) (eq? (car x) 'estacion)))

; Del ejercicio 4-4-17: las horas si todas las ramas trabajan a la vez.
; firma: estacion -> numero
(define (horas-en-paralelo e)
  (+ (estacion-horas e)
     (horas-en-paralelo-ramas (estacion-ramas e))))

; firma: (lista-de estacion) -> numero
(define (horas-en-paralelo-ramas l)
  (if (null? l)
      0
      (max (horas-en-paralelo (car l))
           (horas-en-paralelo-ramas (cdr l)))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define bicicleta
  (crea-estacion
   "armado" 2
   (list (crea-estacion "cuadro" 3
                        (list (crea-estacion "caños" 4 '())
                              (crea-estacion "horquilla" 2 '())))
         (crea-estacion "ruedas" 1
                        (list (crea-estacion "llantas" 3 '())
                              (crea-estacion "rayos" 5 '())
                              (crea-estacion "cubiertas" 1 '())))
         (crea-estacion "manubrio" 1 '()))))

; Las piezas de cada estación, en dos árboles n-arios de la misma forma
; que la línea: cuántas piezas de cada tipo (tornillos y otras) usa, y
; cuánto cuesta cada una.
(define cantidades-bici
  (crea-nodo '(4 2)
             (list (crea-nodo '(2 0)
                              (list (crea-nodo '(0 3) '())
                                    (crea-nodo '(1 1) '())))
                   (crea-nodo '(0 0)
                              (list (crea-nodo '(0 2) '())
                                    (crea-nodo '(0 36) '())
                                    (crea-nodo '(0 2) '())))
                   (crea-nodo '(2 1) '()))))

(define precios-bici
  (crea-nodo '(5 10)
             (list (crea-nodo '(5 10)
                              (list (crea-nodo '(5 20) '())
                                    (crea-nodo '(5 30) '())))
                   (crea-nodo '(5 10)
                              (list (crea-nodo '(5 15) '())
                                    (crea-nodo '(5 1) '())
                                    (crea-nodo '(5 25) '())))
                   (crea-nodo '(5 40) '()))))

; La suma de los productos de dos listas del mismo largo.
; firma: (lista-de numero) (lista-de numero) -> numero
(define (suma-de-productos l1 l2)
  (if (null? l1)
      0
      (+ (* (car l1) (car l2))
         (suma-de-productos (cdr l1) (cdr l2)))))

; firma: numero numero estacion -> estacion
(define (linea-escalada fp fu e)
  (crea-estacion (estacion-nombre e)
                 (* (if (null? (estacion-ramas e)) fp fu)
                    (estacion-horas e))
                 (ramas-escaladas fp fu (estacion-ramas e))))

; firma: numero numero (lista-de estacion) -> (lista-de estacion)
(define (ramas-escaladas fp fu l)
  (if (null? l)
      '()
      (cons (linea-escalada fp fu (car l))
            (ramas-escaladas fp fu (cdr l)))))

; firma: numero numero estacion -> numero
(define (proporcion-de-horas fp fu e)
  (/ (horas-en-paralelo (linea-escalada fp fu e))
     (horas-en-paralelo e)))

; firma: estacion (arbol-nario-de (lista-de numero))
;        (arbol-nario-de (lista-de numero)) -> numero
(define (costo-de-piezas e cantidades precios)
  (+ (suma-de-productos (nodo-valor cantidades) (nodo-valor precios))
     (costo-de-piezas-ramas (estacion-ramas e)
                            (nodo-hijos cantidades)
                            (nodo-hijos precios))))

; firma: (lista-de estacion) (bosque-de (lista-de numero))
;        (bosque-de (lista-de numero)) -> numero
(define (costo-de-piezas-ramas l bc bp)
  (if (null? l)
      0
      (+ (costo-de-piezas (car l) (car bc) (car bp))
         (costo-de-piezas-ramas (cdr l) (cdr bc) (cdr bp)))))

; Cada subensamble suma sus piezas y vuelve a recorrer sus ramas con
; costo-de-piezas-ramas: más simple, pero recorre muchas veces lo de
; abajo.
; firma: estacion (arbol-nario-de (lista-de numero))
;        (arbol-nario-de (lista-de numero))
;        -> (arbol-nario-de (par-de cadena numero))
(define (costos-de-subensambles e cantidades precios)
  (crea-nodo (cons (estacion-nombre e)
                   (+ (suma-de-productos (nodo-valor cantidades)
                                         (nodo-valor precios))
                      (costo-de-piezas-ramas (estacion-ramas e)
                                             (nodo-hijos cantidades)
                                             (nodo-hijos precios))))
             (costos-de-subensambles-ramas (estacion-ramas e)
                                           (nodo-hijos cantidades)
                                           (nodo-hijos precios))))

; firma: (lista-de estacion) (bosque-de (lista-de numero))
;        (bosque-de (lista-de numero))
;        -> (bosque-de (par-de cadena numero))
(define (costos-de-subensambles-ramas l bc bp)
  (if (null? l)
      '()
      (cons (costos-de-subensambles (car l) (car bc) (car bp))
            (costos-de-subensambles-ramas (cdr l) (cdr bc) (cdr bp)))))
;;; pruebas
(define bicicleta
  (crea-estacion
   "armado" 2
   (list (crea-estacion "cuadro" 3
                        (list (crea-estacion "caños" 4 '())
                              (crea-estacion "horquilla" 2 '())))
         (crea-estacion "ruedas" 1
                        (list (crea-estacion "llantas" 3 '())
                              (crea-estacion "rayos" 5 '())
                              (crea-estacion "cubiertas" 1 '())))
         (crea-estacion "manubrio" 1 '()))))
(define cantidades-bici
  (crea-nodo '(4 2)
             (list (crea-nodo '(2 0)
                              (list (crea-nodo '(0 3) '())
                                    (crea-nodo '(1 1) '())))
                   (crea-nodo '(0 0)
                              (list (crea-nodo '(0 2) '())
                                    (crea-nodo '(0 36) '())
                                    (crea-nodo '(0 2) '())))
                   (crea-nodo '(2 1) '()))))

(define precios-bici
  (crea-nodo '(5 10)
             (list (crea-nodo '(5 10)
                              (list (crea-nodo '(5 20) '())
                                    (crea-nodo '(5 30) '())))
                   (crea-nodo '(5 10)
                              (list (crea-nodo '(5 15) '())
                                    (crea-nodo '(5 1) '())
                                    (crea-nodo '(5 25) '())))
                   (crea-nodo '(5 40) '()))))
(define widget
  (crea-estacion
   "u1" 1
   (list (crea-estacion "a" 5 '())
         (crea-estacion "u2" 1
                        (list (crea-estacion "b" 2 '())
                              (crea-estacion "u3" 1
                                             (list (crea-estacion "c" 4 '())
                                                   (crea-estacion "d" 3 '())))))
         (crea-estacion "e" 1 '()))))
(define cuadro
  (crea-estacion "cuadro" 3
                 (list (crea-estacion "caños" 4 '())
                       (crea-estacion "horquilla" 2 '()))))
(probar "linea-escalada: los puestos a la mitad, las uniones iguales"
        (linea-escalada 1/2 1 bicicleta)
        (crea-estacion
         "armado" 2
         (list (crea-estacion "cuadro" 3
                              (list (crea-estacion "caños" 2 '())
                                    (crea-estacion "horquilla" 1 '())))
               (crea-estacion "ruedas" 1
                              (list (crea-estacion "llantas" 3/2 '())
                                    (crea-estacion "rayos" 5/2 '())
                                    (crea-estacion "cubiertas" 1/2 '())))
               (crea-estacion "manubrio" 1/2 '()))))
(probar "linea-escalada: con factores 1 la línea no cambia"
        (linea-escalada 1 1 bicicleta)
        bicicleta)
(probar "linea-escalada: un puesto solo usa fp"
        (linea-escalada 2 0 (crea-estacion "corte" 3 '()))
        (crea-estacion "corte" 6 '()))
(probar "linea-escalada: las uniones a un tercio"
        (linea-escalada 1 1/3 cuadro)
        (crea-estacion "cuadro" 1
                       (list (crea-estacion "caños" 4 '())
                             (crea-estacion "horquilla" 2 '()))))
(probar "ramas-escaladas: sin ramas"
        (ramas-escaladas 1/2 1 '())
        '())
(probar "proporcion-de-horas: la bicicleta, puestos a la mitad"
        (proporcion-de-horas 1/2 1 bicicleta)
        7/9)
(probar "proporcion-de-horas: la línea de la fuente, puestos a la mitad"
        (proporcion-de-horas 1/2 1 widget)
        5/7)
(probar "proporcion-de-horas: todo a la mitad tarda la mitad"
        (proporcion-de-horas 1/2 1/2 bicicleta)
        1/2)
(probar "proporcion-de-horas: uniones instantáneas"
        (proporcion-de-horas 1 0 bicicleta)
        5/9)
(probar "costo-de-piezas: la bicicleta"
        (costo-de-piezas bicicleta cantidades-bici precios-bici)
        311)
(probar "costo-de-piezas: un puesto solo"
        (costo-de-piezas (crea-estacion "manubrio" 1 '())
                         (crea-nodo '(2 1) '())
                         (crea-nodo '(5 40) '()))
        50)
(probar "costo-de-piezas: el cuadro"
        (costo-de-piezas cuadro
                         (crea-nodo '(2 0) (list (crea-nodo '(0 3) '())
                                                 (crea-nodo '(1 1) '())))
                         (crea-nodo '(5 10) (list (crea-nodo '(5 20) '())
                                                  (crea-nodo '(5 30) '()))))
        105)
(probar "costo-de-piezas-ramas: sin ramas"
        (costo-de-piezas-ramas '() '() '())
        0)
(probar "costos-de-subensambles: la bicicleta"
        (costos-de-subensambles bicicleta cantidades-bici precios-bici)
        (crea-nodo '("armado" . 311)
                   (list (crea-nodo '("cuadro" . 105)
                                    (list (crea-nodo '("caños" . 60) '())
                                          (crea-nodo '("horquilla" . 35) '())))
                         (crea-nodo '("ruedas" . 116)
                                    (list (crea-nodo '("llantas" . 30) '())
                                          (crea-nodo '("rayos" . 36) '())
                                          (crea-nodo '("cubiertas" . 50) '())))
                         (crea-nodo '("manubrio" . 50) '()))))
(probar "costos-de-subensambles: un puesto solo"
        (costos-de-subensambles (crea-estacion "manubrio" 1 '())
                                (crea-nodo '(2 1) '())
                                (crea-nodo '(5 40) '()))
        (crea-nodo '("manubrio" . 50) '()))
(probar "costos-de-subensambles-ramas: sin ramas"
        (costos-de-subensambles-ramas '() '() '())
        '())
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(define cantidades-cuadro
  (crea-nodo '(2 0) (list (crea-nodo '(0 3) '()) (crea-nodo '(1 1) '()))))
(define precios-cuadro
  (crea-nodo '(5 10) (list (crea-nodo '(5 20) '()) (crea-nodo '(5 30) '()))))
(probar "con otra representación: el árbol se escribe distinto"
        (crea-nodo '(1 1) '())
        '((1 1) ()))
(probar "con otra representación: costo-de-piezas"
        (costo-de-piezas cuadro cantidades-cuadro precios-cuadro)
        105)
(probar "con otra representación: costos-de-subensambles"
        (costos-de-subensambles cuadro cantidades-cuadro precios-cuadro)
        (crea-nodo '("cuadro" . 105)
                   (list (crea-nodo '("caños" . 60) '())
                         (crea-nodo '("horquilla" . 35) '()))))
