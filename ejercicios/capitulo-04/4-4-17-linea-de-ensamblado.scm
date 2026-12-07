; fuentes: FT98-PS2-C13, FT98-PS2-C15, FT98-PS2-C16, FT98-PS2-C17
;;; propuesto
; Una línea de ensamblado es un árbol de estaciones. Cada estación
; tiene un nombre, las horas que tarda y sus ramas: las estaciones
; cuyos productos recibe y une. Un puesto, sin ramas, fabrica una pieza
; desde cero. La raíz entrega el producto terminado. Escribir, cada una
; con su función para una lista de estaciones (sufijo -ramas):
; A. horas-en-serie: las horas si una sola persona hace todas las
;    estaciones, una después de otra;
; B. cantidad-estaciones: cuántas estaciones tiene la línea;
; C. horas-en-paralelo: las horas si todas las ramas trabajan a la vez:
;    una estación empieza cuando terminó la más lenta de sus ramas.
; (horas-en-serie bicicleta)      ; ⇒ 22
; (cantidad-estaciones bicicleta) ; ⇒ 9
; (horas-en-paralelo bicicleta)   ; ⇒ 9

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

; firma: estacion -> numero
(define (horas-en-serie e)
  ...)

; firma: (lista-de estacion) -> numero
(define (horas-en-serie-ramas l)
  ...)

; firma: estacion -> natural
(define (cantidad-estaciones e)
  ...)

; firma: (lista-de estacion) -> natural
(define (cantidad-estaciones-ramas l)
  ...)

; firma: estacion -> numero
(define (horas-en-paralelo e)
  ...)

; firma: (lista-de estacion) -> numero
(define (horas-en-paralelo-ramas l)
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

; Las horas de la estación, más las de todas sus ramas.
; firma: estacion -> numero
(define (horas-en-serie e)
  (+ (estacion-horas e)
     (horas-en-serie-ramas (estacion-ramas e))))

; firma: (lista-de estacion) -> numero
(define (horas-en-serie-ramas l)
  (if (null? l)
      0
      (+ (horas-en-serie (car l))
         (horas-en-serie-ramas (cdr l)))))

; firma: estacion -> natural
(define (cantidad-estaciones e)
  (+ 1 (cantidad-estaciones-ramas (estacion-ramas e))))

; firma: (lista-de estacion) -> natural
(define (cantidad-estaciones-ramas l)
  (if (null? l)
      0
      (+ (cantidad-estaciones (car l))
         (cantidad-estaciones-ramas (cdr l)))))

; La estación espera a la más lenta de sus ramas, y después trabaja.
; firma: estacion -> numero
(define (horas-en-paralelo e)
  (+ (estacion-horas e)
     (horas-en-paralelo-ramas (estacion-ramas e))))

; Las ramas trabajan a la vez: la lista tarda lo que la más lenta. Sin
; ramas, no hay que esperar a nadie: 0.
; firma: (lista-de estacion) -> numero
(define (horas-en-paralelo-ramas l)
  (if (null? l)
      0
      (max (horas-en-paralelo (car l))
           (horas-en-paralelo-ramas (cdr l)))))
;;; alternativa con-listas-de-horas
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

; Las horas de todas las estaciones, en preorden.
; firma: estacion -> (lista-de numero)
(define (horas-de-estaciones e)
  (cons (estacion-horas e)
        (horas-de-estaciones-ramas (estacion-ramas e))))

; firma: (lista-de estacion) -> (lista-de numero)
(define (horas-de-estaciones-ramas l)
  (if (null? l)
      '()
      (append (horas-de-estaciones (car l))
              (horas-de-estaciones-ramas (cdr l)))))

; firma: estacion -> numero
(define (horas-en-serie e)
  (apply + (horas-de-estaciones e)))

; firma: (lista-de estacion) -> numero
(define (horas-en-serie-ramas l)
  (apply + (horas-de-estaciones-ramas l)))

; firma: estacion -> natural
(define (cantidad-estaciones e)
  (length (horas-de-estaciones e)))

; firma: (lista-de estacion) -> natural
(define (cantidad-estaciones-ramas l)
  (length (horas-de-estaciones-ramas l)))

; firma: estacion -> numero
(define (horas-en-paralelo e)
  (+ (estacion-horas e)
     (horas-en-paralelo-ramas (estacion-ramas e))))

; Las horas en paralelo de cada rama, una por rama.
; firma: (lista-de estacion) -> (lista-de numero)
(define (horas-de-cada-rama l)
  (if (null? l)
      '()
      (cons (horas-en-paralelo (car l))
            (horas-de-cada-rama (cdr l)))))

; El 0 adelante hace de máximo de la lista vacía.
; firma: (lista-de estacion) -> numero
(define (horas-en-paralelo-ramas l)
  (apply max (cons 0 (horas-de-cada-rama l))))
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
; La línea de la fuente: cinco puestos y tres uniones de una hora.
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
(probar "horas-en-serie: la bicicleta"
        (horas-en-serie bicicleta)
        22)
(probar "horas-en-serie: un puesto solo"
        (horas-en-serie (crea-estacion "manubrio" 1 '()))
        1)
(probar "horas-en-serie: con medias horas"
        (horas-en-serie (crea-estacion "pegado" 1/2
                                       (list (crea-estacion "corte" 3/2 '())
                                             (crea-estacion "lijado" 1/4 '()))))
        9/4)
(probar "horas-en-serie: la línea de la fuente"
        (horas-en-serie widget)
        18)
(probar "horas-en-serie-ramas: sin ramas, 0 horas"
        (horas-en-serie-ramas '())
        0)
(probar "cantidad-estaciones: la bicicleta"
        (cantidad-estaciones bicicleta)
        9)
(probar "cantidad-estaciones: un puesto solo"
        (cantidad-estaciones (crea-estacion "manubrio" 1 '()))
        1)
(probar "cantidad-estaciones: la línea de la fuente"
        (cantidad-estaciones widget)
        8)
(probar "cantidad-estaciones-ramas: las ramas del armado"
        (cantidad-estaciones-ramas (estacion-ramas bicicleta))
        8)
(probar "horas-en-paralelo: la bicicleta"
        (horas-en-paralelo bicicleta)
        9)
(probar "horas-en-paralelo: un puesto solo"
        (horas-en-paralelo (crea-estacion "rayos" 5 '()))
        5)
(probar "horas-en-paralelo: la línea de la fuente"
        (horas-en-paralelo widget)
        7)
(probar "horas-en-paralelo: la rama más lenta no es la primera"
        (horas-en-paralelo (crea-estacion "ruedas" 1
                                          (list (crea-estacion "llantas" 3 '())
                                                (crea-estacion "rayos" 5 '())
                                                (crea-estacion "cubiertas" 1 '()))))
        6)
(probar "horas-en-paralelo: con medias horas"
        (horas-en-paralelo (crea-estacion "pegado" 1/2
                                          (list (crea-estacion "corte" 3/2 '())
                                                (crea-estacion "lijado" 1/4 '()))))
        2)
(probar "horas-en-paralelo-ramas: sin ramas, 0 horas"
        (horas-en-paralelo-ramas '())
        0)
(define (crea-estacion nombre horas ramas)
  (list 'estacion ramas horas nombre))
(define (estacion-nombre e)
  (cadddr e))
(define (estacion-horas e)
  (caddr e))
(define (estacion-ramas e)
  (cadr e))
(define bicicleta-2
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
(probar "con los campos en otro orden: la estación se escribe distinto"
        (crea-estacion "manubrio" 1 '())
        '(estacion () 1 "manubrio"))
(probar "con los campos en otro orden: horas-en-serie"
        (horas-en-serie bicicleta-2)
        22)
(probar "con los campos en otro orden: cantidad-estaciones"
        (cantidad-estaciones bicicleta-2)
        9)
(probar "con los campos en otro orden: horas-en-paralelo"
        (horas-en-paralelo bicicleta-2)
        9)
