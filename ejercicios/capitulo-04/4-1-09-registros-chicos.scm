; fuentes: CS2500-S23-Lab3-4, CS2500-S23-Lab3-5, CS2500-S23-Lab3-6, CS2500-S23-Lab3-7, CS2500-S23-Lab3-8, CS2500-S23-Lab3-10, CS2500-S23-Lab3-11, HtDP2e-mp-5.8, C211-24-lab4
;;; propuesto
; Ocho registros chicos, cada uno con su constructor, sus selectores y su
; predicado ya escritos. Escribir una función para cada uno, empezando por
; la plantilla del registro y quedándose con los selectores que hacen
; falta. Fuera de los selectores, nada de car ni cdr sobre un registro.
; (apaisada? (crea-foto "rio.jpg" 1600 900)) ; ⇒ #t
; (precio-final (crea-articulo "termo" 2500 20)) ; ⇒ 2000
; (doctorando-con-subsidio (crea-doctorando "Eva" "Ruiz" 900000) 950000)
; ; ⇒ (doctorando "Eva" "Ruiz" 950000)

; Una foto: el archivo, su ancho y su alto en píxeles.
; firma: cadena natural natural -> foto
(define (crea-foto archivo ancho alto)
  (list 'foto archivo ancho alto))

; firma: foto -> cadena
(define (foto-archivo f)
  (cadr f))

; firma: foto -> natural
(define (foto-ancho f)
  (caddr f))

; firma: foto -> natural
(define (foto-alto f)
  (cadddr f))

; firma: a -> booleano
(define (foto? x)
  (and (pair? x) (eq? (car x) 'foto)))

; Un punto del espacio: sus tres coordenadas.
; firma: numero numero numero -> punto-3d
(define (crea-punto-3d x y z)
  (list 'punto-3d x y z))

; firma: punto-3d -> numero
(define (punto-3d-x p)
  (cadr p))

; firma: punto-3d -> numero
(define (punto-3d-y p)
  (caddr p))

; firma: punto-3d -> numero
(define (punto-3d-z p)
  (cadddr p))

; firma: a -> booleano
(define (punto-3d? x)
  (and (pair? x) (eq? (car x) 'punto-3d)))

; Un ayudante de cátedra: su nombre, su materia y sus horas por semana.
; firma: cadena cadena natural -> ayudante
(define (crea-ayudante nombre materia horas)
  (list 'ayudante nombre materia horas))

; firma: ayudante -> cadena
(define (ayudante-nombre a)
  (cadr a))

; firma: ayudante -> cadena
(define (ayudante-materia a)
  (caddr a))

; firma: ayudante -> natural
(define (ayudante-horas a)
  (cadddr a))

; firma: a -> booleano
(define (ayudante? x)
  (and (pair? x) (eq? (car x) 'ayudante)))

; Un artículo de un comercio: su nombre, su precio y el descuento, en por ciento.
; firma: cadena numero numero -> articulo
(define (crea-articulo nombre precio descuento)
  (list 'articulo nombre precio descuento))

; firma: articulo -> cadena
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> numero
(define (articulo-precio a)
  (caddr a))

; firma: articulo -> numero
(define (articulo-descuento a)
  (cadddr a))

; firma: a -> booleano
(define (articulo? x)
  (and (pair? x) (eq? (car x) 'articulo)))

; Un doctorando: su nombre, el de su director y su subsidio mensual.
; firma: cadena cadena natural -> doctorando
(define (crea-doctorando nombre director subsidio)
  (list 'doctorando nombre director subsidio))

; firma: doctorando -> cadena
(define (doctorando-nombre d)
  (cadr d))

; firma: doctorando -> cadena
(define (doctorando-director d)
  (caddr d))

; firma: doctorando -> natural
(define (doctorando-subsidio d)
  (cadddr d))

; firma: a -> booleano
(define (doctorando? x)
  (and (pair? x) (eq? (car x) 'doctorando)))

; Una obra de una biblioteca: título, autor, y el número de tomo si es parte
; de una colección, o #f si no lo es.
; firma: cadena cadena (natural o #f) -> obra
(define (crea-obra titulo autor tomo)
  (list 'obra titulo autor tomo))

; firma: obra -> cadena
(define (obra-titulo o)
  (cadr o))

; firma: obra -> cadena
(define (obra-autor o)
  (caddr o))

; firma: obra -> natural o #f
(define (obra-tomo o)
  (cadddr o))

; firma: a -> booleano
(define (obra? x)
  (and (pair? x) (eq? (car x) 'obra)))

; Un docente: su nombre, su materia y sus años de antigüedad.
; firma: cadena cadena natural -> docente
(define (crea-docente nombre materia antiguedad)
  (list 'docente nombre materia antiguedad))

; firma: docente -> cadena
(define (docente-nombre d)
  (cadr d))

; firma: docente -> cadena
(define (docente-materia d)
  (caddr d))

; firma: docente -> natural
(define (docente-antiguedad d)
  (cadddr d))

; firma: a -> booleano
(define (docente? x)
  (and (pair? x) (eq? (car x) 'docente)))

; Un vehículo: su patente, su marca y su modelo, el año en que se fabricó.
; firma: cadena cadena natural -> vehiculo
(define (crea-vehiculo patente marca modelo)
  (list 'vehiculo patente marca modelo))

; firma: vehiculo -> cadena
(define (vehiculo-patente v)
  (cadr v))

; firma: vehiculo -> cadena
(define (vehiculo-marca v)
  (caddr v))

; firma: vehiculo -> natural
(define (vehiculo-modelo v)
  (cadddr v))

; firma: a -> booleano
(define (vehiculo? x)
  (and (pair? x) (eq? (car x) 'vehiculo)))

; apaisada?: si la foto es más ancha que alta.
; firma: foto -> booleano
(define (apaisada? f)
  ...)

; distancia-al-origen-3d: la distancia del punto al origen.
; firma: punto-3d -> numero
(define (distancia-al-origen-3d p)
  ...)

; horas-mensuales: las horas de un mes de cuatro semanas.
; firma: ayudante -> natural
(define (horas-mensuales a)
  ...)

; precio-final: el precio con el descuento aplicado.
; firma: articulo -> numero
(define (precio-final a)
  ...)

; doctorando-con-subsidio: el mismo doctorando con otro subsidio.
; firma: doctorando natural -> doctorando
(define (doctorando-con-subsidio d monto)
  ...)

; de-coleccion?: si la obra es un tomo de una colección.
; firma: obra -> booleano
(define (de-coleccion? o)
  ...)

; puede-ser-titular?: si tiene diez años de antigüedad o más.
; firma: docente -> booleano
(define (puede-ser-titular? d)
  ...)

; edad-del-vehiculo: los años del vehículo en el año dado.
; firma: vehiculo natural -> natural
(define (edad-del-vehiculo v anio)
  ...)
;;; solucion
; Una foto: el archivo, su ancho y su alto en píxeles.
; firma: cadena natural natural -> foto
(define (crea-foto archivo ancho alto)
  (list 'foto archivo ancho alto))

; firma: foto -> cadena
(define (foto-archivo f)
  (cadr f))

; firma: foto -> natural
(define (foto-ancho f)
  (caddr f))

; firma: foto -> natural
(define (foto-alto f)
  (cadddr f))

; firma: a -> booleano
(define (foto? x)
  (and (pair? x) (eq? (car x) 'foto)))

; Un punto del espacio: sus tres coordenadas.
; firma: numero numero numero -> punto-3d
(define (crea-punto-3d x y z)
  (list 'punto-3d x y z))

; firma: punto-3d -> numero
(define (punto-3d-x p)
  (cadr p))

; firma: punto-3d -> numero
(define (punto-3d-y p)
  (caddr p))

; firma: punto-3d -> numero
(define (punto-3d-z p)
  (cadddr p))

; firma: a -> booleano
(define (punto-3d? x)
  (and (pair? x) (eq? (car x) 'punto-3d)))

; Un ayudante de cátedra: su nombre, su materia y sus horas por semana.
; firma: cadena cadena natural -> ayudante
(define (crea-ayudante nombre materia horas)
  (list 'ayudante nombre materia horas))

; firma: ayudante -> cadena
(define (ayudante-nombre a)
  (cadr a))

; firma: ayudante -> cadena
(define (ayudante-materia a)
  (caddr a))

; firma: ayudante -> natural
(define (ayudante-horas a)
  (cadddr a))

; firma: a -> booleano
(define (ayudante? x)
  (and (pair? x) (eq? (car x) 'ayudante)))

; Un artículo de un comercio: su nombre, su precio y el descuento, en por ciento.
; firma: cadena numero numero -> articulo
(define (crea-articulo nombre precio descuento)
  (list 'articulo nombre precio descuento))

; firma: articulo -> cadena
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> numero
(define (articulo-precio a)
  (caddr a))

; firma: articulo -> numero
(define (articulo-descuento a)
  (cadddr a))

; firma: a -> booleano
(define (articulo? x)
  (and (pair? x) (eq? (car x) 'articulo)))

; Un doctorando: su nombre, el de su director y su subsidio mensual.
; firma: cadena cadena natural -> doctorando
(define (crea-doctorando nombre director subsidio)
  (list 'doctorando nombre director subsidio))

; firma: doctorando -> cadena
(define (doctorando-nombre d)
  (cadr d))

; firma: doctorando -> cadena
(define (doctorando-director d)
  (caddr d))

; firma: doctorando -> natural
(define (doctorando-subsidio d)
  (cadddr d))

; firma: a -> booleano
(define (doctorando? x)
  (and (pair? x) (eq? (car x) 'doctorando)))

; Una obra de una biblioteca: título, autor, y el número de tomo si es parte
; de una colección, o #f si no lo es.
; firma: cadena cadena (natural o #f) -> obra
(define (crea-obra titulo autor tomo)
  (list 'obra titulo autor tomo))

; firma: obra -> cadena
(define (obra-titulo o)
  (cadr o))

; firma: obra -> cadena
(define (obra-autor o)
  (caddr o))

; firma: obra -> natural o #f
(define (obra-tomo o)
  (cadddr o))

; firma: a -> booleano
(define (obra? x)
  (and (pair? x) (eq? (car x) 'obra)))

; Un docente: su nombre, su materia y sus años de antigüedad.
; firma: cadena cadena natural -> docente
(define (crea-docente nombre materia antiguedad)
  (list 'docente nombre materia antiguedad))

; firma: docente -> cadena
(define (docente-nombre d)
  (cadr d))

; firma: docente -> cadena
(define (docente-materia d)
  (caddr d))

; firma: docente -> natural
(define (docente-antiguedad d)
  (cadddr d))

; firma: a -> booleano
(define (docente? x)
  (and (pair? x) (eq? (car x) 'docente)))

; Un vehículo: su patente, su marca y su modelo, el año en que se fabricó.
; firma: cadena cadena natural -> vehiculo
(define (crea-vehiculo patente marca modelo)
  (list 'vehiculo patente marca modelo))

; firma: vehiculo -> cadena
(define (vehiculo-patente v)
  (cadr v))

; firma: vehiculo -> cadena
(define (vehiculo-marca v)
  (caddr v))

; firma: vehiculo -> natural
(define (vehiculo-modelo v)
  (cadddr v))

; firma: a -> booleano
(define (vehiculo? x)
  (and (pair? x) (eq? (car x) 'vehiculo)))

; apaisada?: si la foto es más ancha que alta.
; firma: foto -> booleano
(define (apaisada? f)
  (> (foto-ancho f) (foto-alto f)))

; distancia-al-origen-3d: la distancia del punto al origen.
; firma: punto-3d -> numero
(define (distancia-al-origen-3d p)
  (sqrt (+ (* (punto-3d-x p) (punto-3d-x p))
           (* (punto-3d-y p) (punto-3d-y p))
           (* (punto-3d-z p) (punto-3d-z p)))))

; horas-mensuales: las horas de un mes de cuatro semanas.
; firma: ayudante -> natural
(define (horas-mensuales a)
  (* 4 (ayudante-horas a)))

; precio-final: el precio con el descuento aplicado.
; firma: articulo -> numero
(define (precio-final a)
  (- (articulo-precio a)
     (/ (* (articulo-precio a) (articulo-descuento a)) 100)))

; doctorando-con-subsidio: el mismo doctorando con otro subsidio.
; firma: doctorando natural -> doctorando
(define (doctorando-con-subsidio d monto)
  (crea-doctorando (doctorando-nombre d) (doctorando-director d) monto))

; de-coleccion?: si la obra es un tomo de una colección.
; firma: obra -> booleano
(define (de-coleccion? o)
  (if (obra-tomo o) #t #f))

; puede-ser-titular?: si tiene diez años de antigüedad o más.
; firma: docente -> booleano
(define (puede-ser-titular? d)
  (>= (docente-antiguedad d) 10))

; edad-del-vehiculo: los años del vehículo en el año dado.
; firma: vehiculo natural -> natural
(define (edad-del-vehiculo v anio)
  (- anio (vehiculo-modelo v)))
;;; pruebas
(probar "una foto apaisada" (apaisada? (crea-foto "rio.jpg" 1600 900)) #t)
(probar "una foto vertical" (apaisada? (crea-foto "torre.jpg" 900 1600)) #f)
(probar "una foto cuadrada no es apaisada" (apaisada? (crea-foto "logo.png" 512 512)) #f)
(probar-aprox "la distancia de (1 2 3)" (distancia-al-origen-3d (crea-punto-3d 1 2 3)) 3.7416573867739413 1e-9)
(probar-aprox "con coordenadas negativas" (distancia-al-origen-3d (crea-punto-3d 2 -1 -1)) 2.449489742783178 1e-9)
(probar-aprox "sobre un eje" (distancia-al-origen-3d (crea-punto-3d 0 0 -2.5)) 2.5 1e-9)
(probar "las horas de un mes" (horas-mensuales (crea-ayudante "Leo" "Álgebra" 10)) 40)
(probar "las horas de un mes, otro" (horas-mensuales (crea-ayudante "Mia" "Física" 6)) 24)
(probar "el precio con descuento" (precio-final (crea-articulo "termo" 2500 20)) 2000)
(probar "sin descuento" (precio-final (crea-articulo "mate" 1800 0)) 1800)
(probar "un precio con centavos" (precio-final (crea-articulo "yerba" 999 15)) 16983/20)
(probar "otro subsidio"
        (doctorando-con-subsidio (crea-doctorando "Eva" "Ruiz" 900000) 950000)
        (crea-doctorando "Eva" "Ruiz" 950000))
(probar "el original no cambia"
        (let ((eva (crea-doctorando "Eva" "Ruiz" 900000)))
          (list (doctorando-subsidio (doctorando-con-subsidio eva 950000))
                (doctorando-subsidio eva)))
        '(950000 900000))
(probar "el director se copia"
        (doctorando-director (doctorando-con-subsidio (crea-doctorando "Gael" "Sosa" 800000) 0))
        "Sosa")
(probar "un tomo de una colección" (de-coleccion? (crea-obra "Historia del río" "Ana Paz" 2)) #t)
(probar "una obra suelta" (de-coleccion? (crea-obra "Cuentos del patio" "Luis Gil" #f)) #f)
(probar "el tomo 1 también" (de-coleccion? (crea-obra "Historia del río" "Ana Paz" 1)) #t)
(probar "puede ser titular" (puede-ser-titular? (crea-docente "Rita" "Análisis" 14)) #t)
(probar "justo diez años" (puede-ser-titular? (crea-docente "Omar" "Química" 10)) #t)
(probar "todavía no" (puede-ser-titular? (crea-docente "Ivo" "Lógica" 3)) #f)
(probar "la edad de un vehículo" (edad-del-vehiculo (crea-vehiculo "AB123CD" "Rayo" 2018) 2026) 8)
(probar "un vehículo del año" (edad-del-vehiculo (crea-vehiculo "AF001ZZ" "Turbo" 2026) 2026) 0)
