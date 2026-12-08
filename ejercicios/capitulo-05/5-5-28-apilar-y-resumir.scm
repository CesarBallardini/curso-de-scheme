; fuentes: CA-9.17, CA-9.18
;;; propuesto
; Las imágenes y los medios del ejercicio 5-5-27, con triangulo-lleno, y
; la curva C de Concrete Abstractions, hecha de segmentos superpuestos.
; A. apilada: la imagen arriba sobre la imagen abajo; #f si sus anchos
;    son distintos. La de arriba se dibuja en un medio que sube cada
;    punto el alto de la de abajo. Primero van las figuras de arriba.
; B. media-vuelta, girada-izquierda, lado-a-lado (#f si los altos son
;    distintos) y molinete, como en el ejercicio 5-5-10: arriba a la
;    izquierda la imagen, arriba a la derecha girada a la derecha, abajo
;    a la derecha media vuelta, abajo a la izquierda girada a la
;    izquierda.
; C. medio-resumen: un medio que da el símbolo l por cada segmento y t
;    por cada triángulo; y resumen: la lista de esos símbolos de una
;    imagen.
; (resumen (curva-c 0 -1/2 0 1/2 3))      ; ⇒ (l l l l l l l l)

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

; Del ejercicio 5-5-27.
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

; La curva C de nivel n entre (x0 . y0) y (x1 . y1): un segmento en el
; nivel 0, y si no, dos curvas C de un nivel menos, superpuestas.
; firma: numero numero numero numero natural -> imagen
(define (curva-c x0 y0 x1 y1 nivel)
  (if (= nivel 0)
      (linea (crea-punto x0 y0) (crea-punto x1 y1))
      (let ((xm (/ (+ x0 x1) 2))
            (ym (/ (+ y0 y1) 2))
            (dx (- x1 x0))
            (dy (- y1 y0)))
        (let ((xa (- xm (/ dy 2)))
              (ya (+ ym (/ dx 2))))
          (superpuesta (curva-c x0 y0 xa ya (- nivel 1))
                       (curva-c xa ya x1 y1 (- nivel 1)))))))

; firma: imagen imagen -> (o-falso imagen)
(define (apilada arriba abajo)
  ...)

; firma: imagen -> imagen
(define (media-vuelta imagen)
  ...)

; firma: imagen -> imagen
(define (girada-izquierda imagen)
  ...)

; firma: imagen imagen -> (o-falso imagen)
(define (lado-a-lado izquierda derecha)
  ...)

; firma: imagen -> imagen
(define (molinete imagen)
  ...)

; firma: simbolo -> (o-falso procedimiento)
(define (medio-resumen mensaje)
  ...)

; firma: imagen -> (lista-de simbolo)
(define (resumen imagen)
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

; Del ejercicio 5-5-27.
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

; La curva C de nivel n entre (x0 . y0) y (x1 . y1): un segmento en el
; nivel 0, y si no, dos curvas C de un nivel menos, superpuestas.
; firma: numero numero numero numero natural -> imagen
(define (curva-c x0 y0 x1 y1 nivel)
  (if (= nivel 0)
      (linea (crea-punto x0 y0) (crea-punto x1 y1))
      (let ((xm (/ (+ x0 x1) 2))
            (ym (/ (+ y0 y1) 2))
            (dx (- x1 x0))
            (dy (- y1 y0)))
        (let ((xa (- xm (/ dy 2)))
              (ya (+ ym (/ dx 2))))
          (superpuesta (curva-c x0 y0 xa ya (- nivel 1))
                       (curva-c xa ya x1 y1 (- nivel 1)))))))

; La de arriba se dibuja en un medio que sube cada punto el alto de la
; de abajo. Primero las figuras de arriba, después las de abajo.
; firma: imagen imagen -> (o-falso imagen)
(define (apilada arriba abajo)
  (if (= (ancho arriba) (ancho abajo))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) (ancho abajo))
              ((eq? mensaje 'alto) (+ (alto arriba) (alto abajo)))
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (append (dibujo-en arriba
                                    (medio-transformado
                                     (lambda (p)
                                       (crea-punto (punto-x p) (+ (punto-y p) (alto abajo))))
                                     medio))
                         (dibujo-en abajo medio))))
              (else #f)))
      #f))

; Los giros, el lado a lado y el molinete del ejercicio 5-5-10, sin
; cambios: solo usan apilada y girada-derecha.
; firma: imagen -> imagen
(define (media-vuelta imagen)
  (girada-derecha (girada-derecha imagen)))

; firma: imagen -> imagen
(define (girada-izquierda imagen)
  (girada-derecha (media-vuelta imagen)))

; firma: imagen imagen -> (o-falso imagen)
(define (lado-a-lado izquierda derecha)
  (if (= (alto izquierda) (alto derecha))
      (girada-derecha (apilada (girada-izquierda derecha)
                               (girada-izquierda izquierda)))
      #f))

; firma: imagen -> imagen
(define (molinete imagen)
  (apilada (lado-a-lado imagen (girada-derecha imagen))
           (lado-a-lado (girada-izquierda imagen) (media-vuelta imagen))))

; Un medio que no dibuja: anota una l por segmento y una t por triángulo.
; firma: simbolo -> (o-falso procedimiento)
(define (medio-resumen mensaje)
  (cond ((eq? mensaje 'segmento) (lambda (p0 p1) 'l))
        ((eq? mensaje 'triangulo) (lambda (p0 p1 p2) 't))
        (else #f)))

; firma: imagen -> (lista-de simbolo)
(define (resumen imagen)
  (dibujo-en imagen medio-resumen))
;;; alternativa sin-girar
; lado-a-lado como apilada, de costado: la de la derecha se dibuja en un
; medio que corre cada punto el ancho de la izquierda. Y el molinete,
; por columnas.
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

; Del ejercicio 5-5-27.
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

; La curva C de nivel n entre (x0 . y0) y (x1 . y1): un segmento en el
; nivel 0, y si no, dos curvas C de un nivel menos, superpuestas.
; firma: numero numero numero numero natural -> imagen
(define (curva-c x0 y0 x1 y1 nivel)
  (if (= nivel 0)
      (linea (crea-punto x0 y0) (crea-punto x1 y1))
      (let ((xm (/ (+ x0 x1) 2))
            (ym (/ (+ y0 y1) 2))
            (dx (- x1 x0))
            (dy (- y1 y0)))
        (let ((xa (- xm (/ dy 2)))
              (ya (+ ym (/ dx 2))))
          (superpuesta (curva-c x0 y0 xa ya (- nivel 1))
                       (curva-c xa ya x1 y1 (- nivel 1)))))))

; firma: imagen imagen -> (o-falso imagen)
(define (apilada arriba abajo)
  (if (= (ancho arriba) (ancho abajo))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) (ancho abajo))
              ((eq? mensaje 'alto) (+ (alto arriba) (alto abajo)))
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (append (dibujo-en arriba
                                    (medio-transformado
                                     (lambda (p)
                                       (crea-punto (punto-x p) (+ (punto-y p) (alto abajo))))
                                     medio))
                         (dibujo-en abajo medio))))
              (else #f)))
      #f))

; firma: imagen -> imagen
(define (media-vuelta imagen)
  (girada-derecha (girada-derecha imagen)))

; firma: imagen -> imagen
(define (girada-izquierda imagen)
  (girada-derecha (media-vuelta imagen)))

; firma: imagen imagen -> (o-falso imagen)
(define (lado-a-lado izquierda derecha)
  (if (= (alto izquierda) (alto derecha))
      (lambda (mensaje)
        (cond ((eq? mensaje 'ancho) (+ (ancho izquierda) (ancho derecha)))
              ((eq? mensaje 'alto) (alto izquierda))
              ((eq? mensaje 'dibujo)
               (lambda (medio)
                 (append (dibujo-en izquierda medio)
                         (dibujo-en derecha
                                    (medio-transformado
                                     (lambda (p)
                                       (crea-punto (+ (punto-x p) (ancho izquierda))
                                                   (punto-y p)))
                                     medio)))))
              (else #f)))
      #f))

; firma: imagen -> imagen
(define (molinete imagen)
  (lado-a-lado (apilada imagen (girada-izquierda imagen))
               (apilada (girada-derecha imagen) (media-vuelta imagen))))

; firma: simbolo -> (o-falso procedimiento)
(define (medio-resumen mensaje)
  (cond ((eq? mensaje 'segmento) (lambda (p0 p1) 'l))
        ((eq? mensaje 'triangulo) (lambda (p0 p1 p2) 't))
        (else #f)))

; firma: imagen -> (lista-de simbolo)
(define (resumen imagen)
  (dibujo-en imagen medio-resumen))
;;; pruebas
; Dos listas de figuras con las mismas figuras, en cualquier orden.
(define (mismas-figuras? a b)
  (and (= (length a) (length b))
       (let todas ((resto a))
         (or (null? resto)
             (and (member (car resto) b) (todas (cdr resto)))))))

(define cuna (triangulo-lleno (crea-punto 0 1) (crea-punto 0 -1) (crea-punto 1 -1)))
(define raya (linea (crea-punto -1 0) (crea-punto 1/2 1)))

(probar "A: cuna sobre raya"
        (dibujo-en (apilada cuna raya) medio-lista)
        '((triangulo (50 . 200) (50 . 100) (100 . 100)) (segmento (0 . 50) (75 . 100))))
(probar "A: el tamaño" (list (ancho (apilada cuna raya)) (alto (apilada cuna raya))) '(100 200))
(probar "A: tres pisos"
        (dibujo-en (apilada (apilada raya raya) cuna) medio-lista)
        '((segmento (0 . 250) (75 . 300)) (segmento (0 . 150) (75 . 200))
          (triangulo (50 . 100) (50 . 0) (100 . 0))))
(probar "A: anchos distintos dan #f" (apilada cuna (girada-derecha (apilada cuna raya))) #f)
(probar "A: un mensaje desconocido da #f" ((apilada cuna raya) 'color) #f)

(probar "B: lado a lado"
        (mismas-figuras? (dibujo-en (lado-a-lado cuna raya) medio-lista)
                         '((triangulo (50 . 100) (50 . 0) (100 . 0))
                           (segmento (100 . 50) (175 . 100))))
        #t)
(probar "B: altos distintos dan #f" (lado-a-lado (apilada cuna cuna) raya) #f)
(probar "B: media vuelta y girada a la izquierda"
        (list (dibujo-en (media-vuelta cuna) medio-lista)
              (dibujo-en (girada-izquierda cuna) medio-lista))
        '(((triangulo (50 . 0) (50 . 100) (0 . 100)))
          ((triangulo (0 . 50) (100 . 50) (100 . 100)))))
(probar "B: el molinete de raya"
        (mismas-figuras? (dibujo-en (molinete raya) medio-lista)
                         '((segmento (0 . 150) (75 . 200)) (segmento (150 . 200) (200 . 125))
                           (segmento (200 . 50) (125 . 0)) (segmento (50 . 0) (0 . 75))))
        #t)
(probar "B: el molinete de cuna"
        (mismas-figuras? (dibujo-en (molinete cuna) medio-lista)
                         '((triangulo (50 . 200) (50 . 100) (100 . 100))
                           (triangulo (200 . 150) (100 . 150) (100 . 100))
                           (triangulo (150 . 0) (150 . 100) (100 . 100))
                           (triangulo (0 . 50) (100 . 50) (100 . 100))))
        #t)
(probar "B: el molinete del molinete mide 400"
        (let ((m (molinete (molinete cuna)))) (list (ancho m) (alto m)))
        '(400 400))

(probar "C: el medio da una letra por figura"
        (list (segmento-en (crea-punto 0 0) (crea-punto 1 1) medio-resumen)
              (triangulo-en (crea-punto 0 0) (crea-punto 1 1) (crea-punto 1 0) medio-resumen)
              (medio-resumen 'color))
        '(l t #f))
(probar "C: una curva C de nivel 3" (resumen (curva-c 0 -1/2 0 1/2 3)) '(l l l l l l l l))
(probar "C: de nivel 6, 64 segmentos" (length (resumen (curva-c 0 -1/2 0 1/2 6))) 64)
(probar "C: apilada, en orden" (resumen (apilada cuna (superpuesta raya raya))) '(t l l))
(probar "C: el molinete de una superpuesta"
        (resumen (molinete (superpuesta raya cuna)))
        '(l t l t l t l t))
