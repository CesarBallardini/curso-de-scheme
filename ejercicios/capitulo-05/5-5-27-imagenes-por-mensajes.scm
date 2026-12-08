; fuentes: CA-ej-imagenes-y-medios, CA-9.14, CA-9.15, CA-9.16
;;; propuesto
; Un punto es un par (x . y). Una imagen es un procedimiento que recibe
; un mensaje: con 'ancho y 'alto responde su tamaño, y con 'dibujo, la
; función que recibe un medio y devuelve la lista de las figuras que la
; imagen dibuja en él. Un medio también recibe un mensaje: con
; 'segmento, la función de dos puntos que da la figura de un segmento;
; con 'triangulo, la de tres puntos que da la de un triángulo lleno.
; Con otro mensaje, imágenes y medios responden #f. El bloque trae las
; funciones que hacen las preguntas, el medio medio-lista, que anota
; cada figura como una lista, medio-transformado, y las imágenes linea,
; superpuesta y girada-derecha.
; A. triangulo-lleno: la imagen de un triángulo lleno de tres puntos con
;    coordenadas de -1 a 1, del tamaño de linea. #f si alguna coordenada
;    se sale de ese rango.
; B. reflejada: la imagen vista en un espejo, del mismo tamaño: lo que
;    estaba a la izquierda queda a la derecha.
; C. a-escala: la imagen agrandada o achicada por un factor: cambian el
;    tamaño y el dibujo.
; (dibujo-en (triangulo-lleno (crea-punto 0 1) (crea-punto 0 -1) (crea-punto 1 -1))
;            medio-lista)
; ⇒ ((triangulo (50 . 100) (50 . 0) (100 . 0)))

; firma: numero numero -> punto
(define (crea-punto x y)
  (cons x y))

; firma: punto -> numero
(define (punto-x p)
  (car p))

; firma: punto -> numero
(define (punto-y p)
  (cdr p))

; El lado de las imágenes básicas, en unidades del medio.
(define lado-basico 100)

; De las coordenadas de -1 a 1 a las del medio, de 0 a lado-basico.
; firma: punto -> punto
(define (punto-en-la-imagen p)
  (crea-punto (* (/ (+ (punto-x p) 1) 2) lado-basico)
              (* (/ (+ (punto-y p) 1) 2) lado-basico)))

; Lo que se le puede pedir a una imagen.
; firma: imagen -> numero
(define (ancho imagen)
  (imagen 'ancho))

; firma: imagen -> numero
(define (alto imagen)
  (imagen 'alto))

; firma: imagen medio -> (lista-de figura)
(define (dibujo-en imagen medio)
  ((imagen 'dibujo) medio))

; Lo que se le puede pedir a un medio.
; firma: punto punto medio -> figura
(define (segmento-en p0 p1 medio)
  ((medio 'segmento) p0 p1))

; firma: punto punto punto medio -> figura
(define (triangulo-en p0 p1 p2 medio)
  ((medio 'triangulo) p0 p1 p2))

; El medio que anota cada figura como una lista.
; firma: simbolo -> (o-falso procedimiento)
(define (medio-lista mensaje)
  (cond ((eq? mensaje 'segmento)
         (lambda (p0 p1) (list 'segmento p0 p1)))
        ((eq? mensaje 'triangulo)
         (lambda (p0 p1 p2) (list 'triangulo p0 p1 p2)))
        (else #f)))

; Un medio sobre otro: mueve cada punto con la transformación y le pasa
; la figura al medio de abajo.
; firma: (punto -> punto) medio -> medio
(define (medio-transformado transformacion base)
  (lambda (mensaje)
    (cond ((eq? mensaje 'segmento)
           (lambda (p0 p1)
             (segmento-en (transformacion p0) (transformacion p1) base)))
          ((eq? mensaje 'triangulo)
           (lambda (p0 p1 p2)
             (triangulo-en (transformacion p0) (transformacion p1)
                           (transformacion p2) base)))
          (else #f))))

; firma: punto punto -> imagen
(define (linea p0 p1)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) lado-basico)
          ((eq? mensaje 'alto) lado-basico)
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (list (segmento-en (punto-en-la-imagen p0) (punto-en-la-imagen p1)
                                medio))))
          (else #f))))

; Dos imágenes del mismo tamaño, una sobre la otra; #f si los tamaños
; no coinciden.
; firma: imagen imagen -> (o-falso imagen)
(define (superpuesta imagen-1 imagen-2)
  (if (and (= (ancho imagen-1) (ancho imagen-2))
           (= (alto imagen-1) (alto imagen-2)))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) (ancho imagen-1))
              ((eq? mensaje 'alto) (alto imagen-1))
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (append (dibujo-en imagen-1 medio) (dibujo-en imagen-2 medio))))
              (else #f)))
      #f))

; Un cuarto de vuelta a la derecha: el punto (x . y) pasa a (y . ancho - x).
; firma: imagen -> imagen
(define (girada-derecha imagen)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) (alto imagen))
          ((eq? mensaje 'alto) (ancho imagen))
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (dibujo-en imagen
                        (medio-transformado
                         (lambda (p)
                           (crea-punto (punto-y p) (- (ancho imagen) (punto-x p))))
                         medio))))
          (else #f))))

; firma: punto punto punto -> (o-falso imagen)
(define (triangulo-lleno p0 p1 p2)
  ...)

; firma: imagen -> imagen
(define (reflejada imagen)
  ...)

; firma: numero imagen -> imagen
(define (a-escala factor imagen)
  ...)
;;; solucion
; firma: numero numero -> punto
(define (crea-punto x y)
  (cons x y))

; firma: punto -> numero
(define (punto-x p)
  (car p))

; firma: punto -> numero
(define (punto-y p)
  (cdr p))

; El lado de las imágenes básicas, en unidades del medio.
(define lado-basico 100)

; De las coordenadas de -1 a 1 a las del medio, de 0 a lado-basico.
; firma: punto -> punto
(define (punto-en-la-imagen p)
  (crea-punto (* (/ (+ (punto-x p) 1) 2) lado-basico)
              (* (/ (+ (punto-y p) 1) 2) lado-basico)))

; Lo que se le puede pedir a una imagen.
; firma: imagen -> numero
(define (ancho imagen)
  (imagen 'ancho))

; firma: imagen -> numero
(define (alto imagen)
  (imagen 'alto))

; firma: imagen medio -> (lista-de figura)
(define (dibujo-en imagen medio)
  ((imagen 'dibujo) medio))

; Lo que se le puede pedir a un medio.
; firma: punto punto medio -> figura
(define (segmento-en p0 p1 medio)
  ((medio 'segmento) p0 p1))

; firma: punto punto punto medio -> figura
(define (triangulo-en p0 p1 p2 medio)
  ((medio 'triangulo) p0 p1 p2))

; El medio que anota cada figura como una lista.
; firma: simbolo -> (o-falso procedimiento)
(define (medio-lista mensaje)
  (cond ((eq? mensaje 'segmento)
         (lambda (p0 p1) (list 'segmento p0 p1)))
        ((eq? mensaje 'triangulo)
         (lambda (p0 p1 p2) (list 'triangulo p0 p1 p2)))
        (else #f)))

; Un medio sobre otro: mueve cada punto con la transformación y le pasa
; la figura al medio de abajo.
; firma: (punto -> punto) medio -> medio
(define (medio-transformado transformacion base)
  (lambda (mensaje)
    (cond ((eq? mensaje 'segmento)
           (lambda (p0 p1)
             (segmento-en (transformacion p0) (transformacion p1) base)))
          ((eq? mensaje 'triangulo)
           (lambda (p0 p1 p2)
             (triangulo-en (transformacion p0) (transformacion p1)
                           (transformacion p2) base)))
          (else #f))))

; firma: punto punto -> imagen
(define (linea p0 p1)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) lado-basico)
          ((eq? mensaje 'alto) lado-basico)
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (list (segmento-en (punto-en-la-imagen p0) (punto-en-la-imagen p1)
                                medio))))
          (else #f))))

; Dos imágenes del mismo tamaño, una sobre la otra; #f si los tamaños
; no coinciden.
; firma: imagen imagen -> (o-falso imagen)
(define (superpuesta imagen-1 imagen-2)
  (if (and (= (ancho imagen-1) (ancho imagen-2))
           (= (alto imagen-1) (alto imagen-2)))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) (ancho imagen-1))
              ((eq? mensaje 'alto) (alto imagen-1))
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (append (dibujo-en imagen-1 medio) (dibujo-en imagen-2 medio))))
              (else #f)))
      #f))

; Un cuarto de vuelta a la derecha: el punto (x . y) pasa a (y . ancho - x).
; firma: imagen -> imagen
(define (girada-derecha imagen)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) (alto imagen))
          ((eq? mensaje 'alto) (ancho imagen))
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (dibujo-en imagen
                        (medio-transformado
                         (lambda (p)
                           (crea-punto (punto-y p) (- (ancho imagen) (punto-x p))))
                         medio))))
          (else #f))))

; firma: punto -> booleano
(define (punto-valido? p)
  (and (<= -1 (punto-x p) 1) (<= -1 (punto-y p) 1)))

; firma: punto punto punto -> (o-falso imagen)
(define (triangulo-lleno p0 p1 p2)
  (if (and (punto-valido? p0) (punto-valido? p1) (punto-valido? p2))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) lado-basico)
              ((eq? mensaje 'alto) lado-basico)
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (list (triangulo-en (punto-en-la-imagen p0) (punto-en-la-imagen p1)
                                     (punto-en-la-imagen p2) medio))))
              (else #f)))
      #f))

; El punto (x . y) pasa a (ancho - x . y).
; firma: imagen -> imagen
(define (reflejada imagen)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) (ancho imagen))
          ((eq? mensaje 'alto) (alto imagen))
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (dibujo-en imagen
                        (medio-transformado
                         (lambda (p)
                           (crea-punto (- (ancho imagen) (punto-x p)) (punto-y p)))
                         medio))))
          (else #f))))

; firma: numero imagen -> imagen
(define (a-escala factor imagen)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) (* factor (ancho imagen)))
          ((eq? mensaje 'alto) (* factor (alto imagen)))
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (dibujo-en imagen
                        (medio-transformado
                         (lambda (p)
                           (crea-punto (* factor (punto-x p)) (* factor (punto-y p))))
                         medio))))
          (else #f))))
;;; alternativa con-transformada
; Las tres imágenes transformadas tienen la misma forma: un tamaño nuevo
; y un medio transformado. imagen-transformada la abstrae.
; firma: numero numero -> punto
(define (crea-punto x y)
  (cons x y))

; firma: punto -> numero
(define (punto-x p)
  (car p))

; firma: punto -> numero
(define (punto-y p)
  (cdr p))

; El lado de las imágenes básicas, en unidades del medio.
(define lado-basico 100)

; De las coordenadas de -1 a 1 a las del medio, de 0 a lado-basico.
; firma: punto -> punto
(define (punto-en-la-imagen p)
  (crea-punto (* (/ (+ (punto-x p) 1) 2) lado-basico)
              (* (/ (+ (punto-y p) 1) 2) lado-basico)))

; Lo que se le puede pedir a una imagen.
; firma: imagen -> numero
(define (ancho imagen)
  (imagen 'ancho))

; firma: imagen -> numero
(define (alto imagen)
  (imagen 'alto))

; firma: imagen medio -> (lista-de figura)
(define (dibujo-en imagen medio)
  ((imagen 'dibujo) medio))

; Lo que se le puede pedir a un medio.
; firma: punto punto medio -> figura
(define (segmento-en p0 p1 medio)
  ((medio 'segmento) p0 p1))

; firma: punto punto punto medio -> figura
(define (triangulo-en p0 p1 p2 medio)
  ((medio 'triangulo) p0 p1 p2))

; El medio que anota cada figura como una lista.
; firma: simbolo -> (o-falso procedimiento)
(define (medio-lista mensaje)
  (cond ((eq? mensaje 'segmento)
         (lambda (p0 p1) (list 'segmento p0 p1)))
        ((eq? mensaje 'triangulo)
         (lambda (p0 p1 p2) (list 'triangulo p0 p1 p2)))
        (else #f)))

; Un medio sobre otro: mueve cada punto con la transformación y le pasa
; la figura al medio de abajo.
; firma: (punto -> punto) medio -> medio
(define (medio-transformado transformacion base)
  (lambda (mensaje)
    (cond ((eq? mensaje 'segmento)
           (lambda (p0 p1)
             (segmento-en (transformacion p0) (transformacion p1) base)))
          ((eq? mensaje 'triangulo)
           (lambda (p0 p1 p2)
             (triangulo-en (transformacion p0) (transformacion p1)
                           (transformacion p2) base)))
          (else #f))))

; firma: punto punto -> imagen
(define (linea p0 p1)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) lado-basico)
          ((eq? mensaje 'alto) lado-basico)
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (list (segmento-en (punto-en-la-imagen p0) (punto-en-la-imagen p1)
                                medio))))
          (else #f))))

; Dos imágenes del mismo tamaño, una sobre la otra; #f si los tamaños
; no coinciden.
; firma: imagen imagen -> (o-falso imagen)
(define (superpuesta imagen-1 imagen-2)
  (if (and (= (ancho imagen-1) (ancho imagen-2))
           (= (alto imagen-1) (alto imagen-2)))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) (ancho imagen-1))
              ((eq? mensaje 'alto) (alto imagen-1))
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (append (dibujo-en imagen-1 medio) (dibujo-en imagen-2 medio))))
              (else #f)))
      #f))

; Un cuarto de vuelta a la derecha: el punto (x . y) pasa a (y . ancho - x).
; firma: imagen -> imagen
(define (girada-derecha imagen)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) (alto imagen))
          ((eq? mensaje 'alto) (ancho imagen))
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (dibujo-en imagen
                        (medio-transformado
                         (lambda (p)
                           (crea-punto (punto-y p) (- (ancho imagen) (punto-x p))))
                         medio))))
          (else #f))))

; firma: punto -> booleano
(define (punto-valido? p)
  (and (<= -1 (punto-x p) 1) (<= -1 (punto-y p) 1)))

; firma: punto punto punto -> (o-falso imagen)
(define (triangulo-lleno p0 p1 p2)
  (if (and (punto-valido? p0) (punto-valido? p1) (punto-valido? p2))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) lado-basico)
              ((eq? mensaje 'alto) lado-basico)
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (list (triangulo-en (punto-en-la-imagen p0) (punto-en-la-imagen p1)
                                     (punto-en-la-imagen p2) medio))))
              (else #f)))
      #f))

; La imagen de ese ancho y ese alto que se dibuja moviendo cada punto con
; la transformación.
; firma: (punto -> punto) numero numero imagen -> imagen
(define (imagen-transformada transformacion nuevo-ancho nuevo-alto imagen)
  (lambda (mensaje)
    (cond ((eq? mensaje 'ancho) nuevo-ancho)
          ((eq? mensaje 'alto) nuevo-alto)
          ((eq? mensaje 'dibujo)
           (lambda (medio)
             (dibujo-en imagen (medio-transformado transformacion medio))))
          (else #f))))

; firma: imagen -> imagen
(define (reflejada imagen)
  (imagen-transformada (lambda (p) (crea-punto (- (ancho imagen) (punto-x p)) (punto-y p)))
                       (ancho imagen)
                       (alto imagen)
                       imagen))

; firma: numero imagen -> imagen
(define (a-escala factor imagen)
  (imagen-transformada (lambda (p) (crea-punto (* factor (punto-x p)) (* factor (punto-y p))))
                       (* factor (ancho imagen))
                       (* factor (alto imagen))
                       imagen))
;;; pruebas
; Otro medio: de cada figura anota solo un vértice.
(define (medio-de-un-vertice mensaje)
  (cond ((eq? mensaje 'segmento) (lambda (p0 p1) p0))
        ((eq? mensaje 'triangulo) (lambda (p0 p1 p2) p2))
        (else #f)))

(define cuna (triangulo-lleno (crea-punto 0 1) (crea-punto 0 -1) (crea-punto 1 -1)))
(define raya (linea (crea-punto -1 0) (crea-punto 1/2 1)))

(probar "A: el dibujo de un triángulo" (dibujo-en cuna medio-lista)
        '((triangulo (50 . 100) (50 . 0) (100 . 0))))
(probar "A: otro triángulo"
        (dibujo-en (triangulo-lleno (crea-punto -1 -1) (crea-punto 1/2 0) (crea-punto -1 1))
                   medio-lista)
        '((triangulo (0 . 0) (75 . 50) (0 . 100))))
(probar "A: su tamaño" (list (ancho cuna) (alto cuna)) '(100 100))
(probar "A: dibuja a través del medio" (dibujo-en cuna medio-de-un-vertice) '((100 . 0)))
(probar "A: un punto fuera del rango da #f"
        (list (triangulo-lleno (crea-punto 0 2) (crea-punto 0 0) (crea-punto 1 0))
              (triangulo-lleno (crea-punto 0 0) (crea-punto 0 1) (crea-punto -3/2 0)))
        '(#f #f))
(probar "A: un mensaje desconocido da #f" (cuna 'color) #f)
(probar "A: se puede girar y superponer"
        (dibujo-en (superpuesta raya (girada-derecha cuna)) medio-lista)
        '((segmento (0 . 50) (75 . 100)) (triangulo (100 . 50) (0 . 50) (0 . 0))))

(probar "B: el triángulo en el espejo" (dibujo-en (reflejada cuna) medio-lista)
        '((triangulo (50 . 100) (50 . 0) (0 . 0))))
(probar "B: del mismo tamaño" (list (ancho (reflejada raya)) (alto (reflejada raya))) '(100 100))
(probar "B: dos espejos devuelven el dibujo"
        (dibujo-en (reflejada (reflejada raya)) medio-lista)
        (dibujo-en raya medio-lista))
(probar "B: refleja cada figura de una superpuesta"
        (dibujo-en (reflejada (superpuesta raya cuna)) medio-lista)
        '((segmento (100 . 50) (25 . 100)) (triangulo (50 . 100) (50 . 0) (0 . 0))))
(probar "B: reflejar la girada no es girar la reflejada"
        (list (dibujo-en (reflejada (girada-derecha cuna)) medio-lista)
              (dibujo-en (girada-derecha (reflejada cuna)) medio-lista))
        '(((triangulo (0 . 50) (100 . 50) (100 . 0)))
          ((triangulo (100 . 50) (0 . 50) (0 . 100)))))
(probar "B: con otro medio" (dibujo-en (reflejada raya) medio-de-un-vertice) '((100 . 50)))

(probar "C: a la mitad" (dibujo-en (a-escala 1/2 cuna) medio-lista)
        '((triangulo (25 . 50) (25 . 0) (50 . 0))))
(probar "C: el tamaño cambia"
        (list (ancho (a-escala 1/4 cuna)) (alto (a-escala 3 raya)))
        '(25 300))
(probar "C: al doble, después del espejo" (dibujo-en (a-escala 2 (reflejada raya)) medio-lista)
        '((segmento (200 . 100) (50 . 200))))
(probar "C: el espejo de la agrandada usa su ancho nuevo"
        (dibujo-en (reflejada (a-escala 2 raya)) medio-lista)
        '((segmento (200 . 100) (50 . 200))))
(probar "C: dos escalas a la vez"
        (let ((chica (a-escala 1/2 raya))
              (grande (a-escala 3 raya)))
          (list (dibujo-en chica medio-de-un-vertice) (dibujo-en grande medio-de-un-vertice)))
        '(((0 . 25)) ((0 . 150))))
