; fuentes: CA-13.25, CA-13.26, CA-13.23
;;; propuesto
; Un índice guarda su comparación, su clave y su árbol rojinegro, y
; quien lo usa no vuelve a pasarlas. Escribir:
; A. con-registro: el índice ind con el registro r agregado, con la
;    inserción rojinegra dada (insertado-rn-por-clave); la comparación y
;    la clave salen del índice. Devuelve un índice nuevo, con la misma
;    comparación y la misma clave.
; B. registro-de-clave: un registro del índice cuya clave es k, el que
;    encuentra la búsqueda de un camino, o #f si no hay ninguno.
; C. registros-de-clave-sobre: los registros del árbol a cuya clave es
;    k, puestos delante de la lista resto, sin append. Con <, están en
;    el subárbol izquierdo, y con >, en el derecho; con =, en los dos,
;    porque al rebalancear una clave igual puede quedar a la izquierda.
;    registros-de-clave: todos los registros del índice con clave k, en
;    cualquier orden.
; (registro-de-clave "Noches de laguna" por-titulo)
; ; ⇒ (107 "Noches de laguna" ibarra 1984 cuentos)
; (registro-de-clave "Rayuela" por-titulo)              ; ⇒ #f
; (registros-de-clave 'ferreyra por-autor)
; ; ⇒ ((103 "La casa de los jacarandás" ferreyra 1995 novela)
; ;    (101 "El faro de arena" ferreyra 1987 novela))
; (registros-de-clave-sobre comparacion-de-simbolos libro-autor 'soria
;                           (indice-arbol por-autor) '(fin))
; ; ⇒ ((104 "Poemas para leer en el colectivo" soria 2003 poemas) fin)

; Las barreras de la sección 8.1 y dos bases (dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))

; firma: libro -> cadena
(define (libro-titulo l) (cadr l))

; firma: libro -> simbolo
(define (libro-autor l) (caddr l))

; firma: libro -> natural
(define (libro-anio l) (cadddr l))

; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))

(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; Del ejemplo 8-8-indices (dadas): las comparaciones de tres vías,
; menor-segun, el árbol rojinegro con la inserción por clave de 5-1-29 y
; la barrera de los índices.
; firma: cadena cadena -> simbolo
(define (comparacion-de-cadenas c1 c2)
  (cond ((string<? c1 c2) '<)
        ((string=? c1 c2) '=)
        (else '>)))

; firma: simbolo simbolo -> simbolo
(define (comparacion-de-simbolos s1 s2)
  (comparacion-de-cadenas (symbol->string s1) (symbol->string s2)))

; firma: (c c -> simbolo) -> (c c -> booleano)
(define (menor-segun comparacion)
  (lambda (k1 k2)
    (eq? (comparacion k1 k2) '<)))

; La barrera de los árboles rojinegros de 4-3-12: (color valor izq der).
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-en-rojo-por-clave menor? clave x a)
  (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
        ((menor? (clave x) (clave (rn-valor a)))
         (balanceado (rn-color a) (rn-valor a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-izq a))
                     (rn-der a)))
        (else
         (balanceado (rn-color a) (rn-valor a)
                     (rn-izq a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-der a))))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-rn-por-clave menor? clave x a)
  (let ((t (insertado-en-rojo-por-clave menor? clave x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))

; La barrera de los índices.
; firma: (c c -> simbolo) (a -> c) (arbol-rn-de a) -> (indice-de a)
(define (crea-indice comparacion clave arbol)
  (list comparacion clave arbol))

; firma: (indice-de a) -> (c c -> simbolo)
(define (indice-comparacion i) (car i))

; firma: (indice-de a) -> (a -> c)
(define (indice-clave i) (cadr i))

; firma: (indice-de a) -> (arbol-rn-de a)
(define (indice-arbol i) (caddr i))

; firma: (c c -> simbolo) (a -> c) -> (indice-de a)
(define (indice-vacio comparacion clave)
  (crea-indice comparacion clave rn-vacio))

; Del ejemplo 8-8-indices (dadas): cargar un árbol con una lista de
; registros, la búsqueda de un camino y los dos índices del barrio.
; firma: (c c -> simbolo) (a -> c) (lista-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (arbol-con-registros comparacion clave registros a)
  (if (null? registros)
      a
      (arbol-con-registros comparacion clave (cdr registros)
                           (insertado-rn-por-clave (menor-segun comparacion) clave
                                                   (car registros) a))))

; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

(define por-titulo
  (crea-indice comparacion-de-cadenas libro-titulo
               (arbol-con-registros comparacion-de-cadenas libro-titulo
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

(define por-autor
  (crea-indice comparacion-de-simbolos libro-autor
               (arbol-con-registros comparacion-de-simbolos libro-autor
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

; firma: a (indice-de a) -> (indice-de a)
(define (con-registro r ind)
  ...)

; firma: c (indice-de a) -> (o-falso a)
(define (registro-de-clave k ind)
  ...)

; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) (lista-de a) -> (lista-de a)
(define (registros-de-clave-sobre comparacion clave k a resto)
  ...)

; firma: c (indice-de a) -> (lista-de a)
(define (registros-de-clave k ind)
  ...)
;;; solucion
; Las barreras de la sección 8.1 y dos bases (dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))

; firma: libro -> cadena
(define (libro-titulo l) (cadr l))

; firma: libro -> simbolo
(define (libro-autor l) (caddr l))

; firma: libro -> natural
(define (libro-anio l) (cadddr l))

; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))

(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; Del ejemplo 8-8-indices (dadas): las comparaciones de tres vías,
; menor-segun, el árbol rojinegro con la inserción por clave de 5-1-29 y
; la barrera de los índices.
; firma: cadena cadena -> simbolo
(define (comparacion-de-cadenas c1 c2)
  (cond ((string<? c1 c2) '<)
        ((string=? c1 c2) '=)
        (else '>)))

; firma: simbolo simbolo -> simbolo
(define (comparacion-de-simbolos s1 s2)
  (comparacion-de-cadenas (symbol->string s1) (symbol->string s2)))

; firma: (c c -> simbolo) -> (c c -> booleano)
(define (menor-segun comparacion)
  (lambda (k1 k2)
    (eq? (comparacion k1 k2) '<)))

; La barrera de los árboles rojinegros de 4-3-12: (color valor izq der).
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-en-rojo-por-clave menor? clave x a)
  (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
        ((menor? (clave x) (clave (rn-valor a)))
         (balanceado (rn-color a) (rn-valor a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-izq a))
                     (rn-der a)))
        (else
         (balanceado (rn-color a) (rn-valor a)
                     (rn-izq a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-der a))))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-rn-por-clave menor? clave x a)
  (let ((t (insertado-en-rojo-por-clave menor? clave x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))

; La barrera de los índices.
; firma: (c c -> simbolo) (a -> c) (arbol-rn-de a) -> (indice-de a)
(define (crea-indice comparacion clave arbol)
  (list comparacion clave arbol))

; firma: (indice-de a) -> (c c -> simbolo)
(define (indice-comparacion i) (car i))

; firma: (indice-de a) -> (a -> c)
(define (indice-clave i) (cadr i))

; firma: (indice-de a) -> (arbol-rn-de a)
(define (indice-arbol i) (caddr i))

; firma: (c c -> simbolo) (a -> c) -> (indice-de a)
(define (indice-vacio comparacion clave)
  (crea-indice comparacion clave rn-vacio))

; Del ejemplo 8-8-indices (dadas): cargar un árbol con una lista de
; registros, la búsqueda de un camino y los dos índices del barrio.
; firma: (c c -> simbolo) (a -> c) (lista-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (arbol-con-registros comparacion clave registros a)
  (if (null? registros)
      a
      (arbol-con-registros comparacion clave (cdr registros)
                           (insertado-rn-por-clave (menor-segun comparacion) clave
                                                   (car registros) a))))

; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

(define por-titulo
  (crea-indice comparacion-de-cadenas libro-titulo
               (arbol-con-registros comparacion-de-cadenas libro-titulo
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

(define por-autor
  (crea-indice comparacion-de-simbolos libro-autor
               (arbol-con-registros comparacion-de-simbolos libro-autor
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

; Insertar en el índice es insertar en su árbol, con la comparación y la
; clave que el índice guarda, y volver a armar el índice.
; firma: a (indice-de a) -> (indice-de a)
(define (con-registro r ind)
  (crea-indice (indice-comparacion ind)
               (indice-clave ind)
               (insertado-rn-por-clave (menor-segun (indice-comparacion ind))
                                       (indice-clave ind)
                                       r
                                       (indice-arbol ind))))

; firma: c (indice-de a) -> (o-falso a)
(define (registro-de-clave k ind)
  (registro-de-clave-en-arbol (indice-comparacion ind) (indice-clave ind)
                              k (indice-arbol ind)))

; Con =, la raíz va adelante de los del izquierdo, y estos, adelante de
; los del derecho puestos sobre resto: cada registro se agrega con un
; cons, y ninguna lista se copia.
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) (lista-de a) -> (lista-de a)
(define (registros-de-clave-sobre comparacion clave k a resto)
  (if (rn-vacio? a)
      resto
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registros-de-clave-sobre comparacion clave k (rn-izq a) resto))
        ((>) (registros-de-clave-sobre comparacion clave k (rn-der a) resto))
        (else (cons (rn-valor a)
                    (registros-de-clave-sobre
                     comparacion clave k (rn-izq a)
                     (registros-de-clave-sobre comparacion clave k (rn-der a)
                                               resto)))))))

; firma: c (indice-de a) -> (lista-de a)
(define (registros-de-clave k ind)
  (registros-de-clave-sobre (indice-comparacion ind) (indice-clave ind)
                            k (indice-arbol ind) '()))
;;; alternativa con-append
; Las barreras de la sección 8.1 y dos bases (dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))

; firma: libro -> cadena
(define (libro-titulo l) (cadr l))

; firma: libro -> simbolo
(define (libro-autor l) (caddr l))

; firma: libro -> natural
(define (libro-anio l) (cadddr l))

; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))

(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; Del ejemplo 8-8-indices (dadas): las comparaciones de tres vías,
; menor-segun, el árbol rojinegro con la inserción por clave de 5-1-29 y
; la barrera de los índices.
; firma: cadena cadena -> simbolo
(define (comparacion-de-cadenas c1 c2)
  (cond ((string<? c1 c2) '<)
        ((string=? c1 c2) '=)
        (else '>)))

; firma: simbolo simbolo -> simbolo
(define (comparacion-de-simbolos s1 s2)
  (comparacion-de-cadenas (symbol->string s1) (symbol->string s2)))

; firma: (c c -> simbolo) -> (c c -> booleano)
(define (menor-segun comparacion)
  (lambda (k1 k2)
    (eq? (comparacion k1 k2) '<)))

; La barrera de los árboles rojinegros de 4-3-12: (color valor izq der).
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-en-rojo-por-clave menor? clave x a)
  (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
        ((menor? (clave x) (clave (rn-valor a)))
         (balanceado (rn-color a) (rn-valor a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-izq a))
                     (rn-der a)))
        (else
         (balanceado (rn-color a) (rn-valor a)
                     (rn-izq a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-der a))))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-rn-por-clave menor? clave x a)
  (let ((t (insertado-en-rojo-por-clave menor? clave x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))

; La barrera de los índices.
; firma: (c c -> simbolo) (a -> c) (arbol-rn-de a) -> (indice-de a)
(define (crea-indice comparacion clave arbol)
  (list comparacion clave arbol))

; firma: (indice-de a) -> (c c -> simbolo)
(define (indice-comparacion i) (car i))

; firma: (indice-de a) -> (a -> c)
(define (indice-clave i) (cadr i))

; firma: (indice-de a) -> (arbol-rn-de a)
(define (indice-arbol i) (caddr i))

; firma: (c c -> simbolo) (a -> c) -> (indice-de a)
(define (indice-vacio comparacion clave)
  (crea-indice comparacion clave rn-vacio))

; Del ejemplo 8-8-indices (dadas): cargar un árbol con una lista de
; registros, la búsqueda de un camino y los dos índices del barrio.
; firma: (c c -> simbolo) (a -> c) (lista-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (arbol-con-registros comparacion clave registros a)
  (if (null? registros)
      a
      (arbol-con-registros comparacion clave (cdr registros)
                           (insertado-rn-por-clave (menor-segun comparacion) clave
                                                   (car registros) a))))

; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

(define por-titulo
  (crea-indice comparacion-de-cadenas libro-titulo
               (arbol-con-registros comparacion-de-cadenas libro-titulo
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

(define por-autor
  (crea-indice comparacion-de-simbolos libro-autor
               (arbol-con-registros comparacion-de-simbolos libro-autor
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

; firma: a (indice-de a) -> (indice-de a)
(define (con-registro r ind)
  (let ((comparacion (indice-comparacion ind))
        (clave (indice-clave ind)))
    (crea-indice comparacion clave
                 (insertado-rn-por-clave (menor-segun comparacion) clave r
                                         (indice-arbol ind)))))

; firma: c (indice-de a) -> (o-falso a)
(define (registro-de-clave k ind)
  (registro-de-clave-en-arbol (indice-comparacion ind) (indice-clave ind)
                              k (indice-arbol ind)))

; La versión con append, como el primer intento de 4-3-06: da los
; mismos registros, pero copia la lista de la izquierda en cada nodo con
; esa clave.
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (lista-de a)
(define (con-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      '()
      (case (comparacion k (clave (rn-valor a)))
        ((<) (con-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (con-clave-en-arbol comparacion clave k (rn-der a)))
        (else (cons (rn-valor a)
                    (append (con-clave-en-arbol comparacion clave k (rn-izq a))
                            (con-clave-en-arbol comparacion clave k (rn-der a))))))))

; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) (lista-de a) -> (lista-de a)
(define (registros-de-clave-sobre comparacion clave k a resto)
  (append (con-clave-en-arbol comparacion clave k a) resto))

; firma: c (indice-de a) -> (lista-de a)
(define (registros-de-clave k ind)
  (con-clave-en-arbol (indice-comparacion ind) (indice-clave ind)
                      k (indice-arbol ind)))
;;; alternativa recorriendo-el-arbol
; Las barreras de la sección 8.1 y dos bases (dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))

; firma: libro -> cadena
(define (libro-titulo l) (cadr l))

; firma: libro -> simbolo
(define (libro-autor l) (caddr l))

; firma: libro -> natural
(define (libro-anio l) (cadddr l))

; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))

(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; Del ejemplo 8-8-indices (dadas): las comparaciones de tres vías,
; menor-segun, el árbol rojinegro con la inserción por clave de 5-1-29 y
; la barrera de los índices.
; firma: cadena cadena -> simbolo
(define (comparacion-de-cadenas c1 c2)
  (cond ((string<? c1 c2) '<)
        ((string=? c1 c2) '=)
        (else '>)))

; firma: simbolo simbolo -> simbolo
(define (comparacion-de-simbolos s1 s2)
  (comparacion-de-cadenas (symbol->string s1) (symbol->string s2)))

; firma: (c c -> simbolo) -> (c c -> booleano)
(define (menor-segun comparacion)
  (lambda (k1 k2)
    (eq? (comparacion k1 k2) '<)))

; La barrera de los árboles rojinegros de 4-3-12: (color valor izq der).
(define rn-vacio '())

; firma: (arbol-rn-de a) -> booleano
(define (rn-vacio? a)
  (null? a))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (crea-rn color v i d)
  (list color v i d))

; firma: (arbol-rn-de a) -> color
(define (rn-color a)
  (car a))

; firma: (arbol-rn-de a) -> a
(define (rn-valor a)
  (cadr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-izq a)
  (caddr a))

; firma: (arbol-rn-de a) -> (arbol-rn-de a)
(define (rn-der a)
  (cadddr a))

; firma: (arbol-rn-de a) -> booleano
(define (rojo? a)
  (and (not (rn-vacio? a))
       (eq? (rn-color a) 'rojo)))

; firma: color a (arbol-rn-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (balanceado color v i d)
  (cond ((and (eq? color 'negro) (rojo? i) (rojo? (rn-izq i)))
         (crea-rn 'rojo (rn-valor i)
                  (crea-rn 'negro (rn-valor (rn-izq i))
                           (rn-izq (rn-izq i)) (rn-der (rn-izq i)))
                  (crea-rn 'negro v (rn-der i) d)))
        ((and (eq? color 'negro) (rojo? i) (rojo? (rn-der i)))
         (crea-rn 'rojo (rn-valor (rn-der i))
                  (crea-rn 'negro (rn-valor i) (rn-izq i) (rn-izq (rn-der i)))
                  (crea-rn 'negro v (rn-der (rn-der i)) d)))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-izq d)))
         (crea-rn 'rojo (rn-valor (rn-izq d))
                  (crea-rn 'negro v i (rn-izq (rn-izq d)))
                  (crea-rn 'negro (rn-valor d) (rn-der (rn-izq d)) (rn-der d))))
        ((and (eq? color 'negro) (rojo? d) (rojo? (rn-der d)))
         (crea-rn 'rojo (rn-valor d)
                  (crea-rn 'negro v i (rn-izq d))
                  (crea-rn 'negro (rn-valor (rn-der d))
                           (rn-izq (rn-der d)) (rn-der (rn-der d)))))
        (else (crea-rn color v i d))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-en-rojo-por-clave menor? clave x a)
  (cond ((rn-vacio? a) (crea-rn 'rojo x rn-vacio rn-vacio))
        ((menor? (clave x) (clave (rn-valor a)))
         (balanceado (rn-color a) (rn-valor a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-izq a))
                     (rn-der a)))
        (else
         (balanceado (rn-color a) (rn-valor a)
                     (rn-izq a)
                     (insertado-en-rojo-por-clave menor? clave x (rn-der a))))))

; firma: (c c -> booleano) (a -> c) a (arbol-rn-de a) -> (arbol-rn-de a)
(define (insertado-rn-por-clave menor? clave x a)
  (let ((t (insertado-en-rojo-por-clave menor? clave x a)))
    (crea-rn 'negro (rn-valor t) (rn-izq t) (rn-der t))))

; La barrera de los índices.
; firma: (c c -> simbolo) (a -> c) (arbol-rn-de a) -> (indice-de a)
(define (crea-indice comparacion clave arbol)
  (list comparacion clave arbol))

; firma: (indice-de a) -> (c c -> simbolo)
(define (indice-comparacion i) (car i))

; firma: (indice-de a) -> (a -> c)
(define (indice-clave i) (cadr i))

; firma: (indice-de a) -> (arbol-rn-de a)
(define (indice-arbol i) (caddr i))

; firma: (c c -> simbolo) (a -> c) -> (indice-de a)
(define (indice-vacio comparacion clave)
  (crea-indice comparacion clave rn-vacio))

; Del ejemplo 8-8-indices (dadas): cargar un árbol con una lista de
; registros, la búsqueda de un camino y los dos índices del barrio.
; firma: (c c -> simbolo) (a -> c) (lista-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (arbol-con-registros comparacion clave registros a)
  (if (null? registros)
      a
      (arbol-con-registros comparacion clave (cdr registros)
                           (insertado-rn-por-clave (menor-segun comparacion) clave
                                                   (car registros) a))))

; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

(define por-titulo
  (crea-indice comparacion-de-cadenas libro-titulo
               (arbol-con-registros comparacion-de-cadenas libro-titulo
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

(define por-autor
  (crea-indice comparacion-de-simbolos libro-autor
               (arbol-con-registros comparacion-de-simbolos libro-autor
                                    (base-libros biblioteca-del-barrio)
                                    rn-vacio)))

; firma: a (indice-de a) -> (indice-de a)
(define (con-registro r ind)
  (crea-indice (indice-comparacion ind)
               (indice-clave ind)
               (insertado-rn-por-clave (menor-segun (indice-comparacion ind))
                                       (indice-clave ind)
                                       r
                                       (indice-arbol ind))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (arbol-rn-de a) -> (lista-de a)
(define (inorden-rn a)
  (if (rn-vacio? a)
      '()
      (append (inorden-rn (rn-izq a))
              (cons (rn-valor a) (inorden-rn (rn-der a))))))

; Todo el árbol como lista, y filtrar, como sin índice: la respuesta es
; la misma, y el costo, el de recorrer todos los registros.
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) (lista-de a) -> (lista-de a)
(define (registros-de-clave-sobre comparacion clave k a resto)
  (append (filtrar (lambda (r) (eq? (comparacion k (clave r)) '=))
                   (inorden-rn a))
          resto))

; firma: c (indice-de a) -> (lista-de a)
(define (registros-de-clave k ind)
  (registros-de-clave-sobre (indice-comparacion ind) (indice-clave ind)
                            k (indice-arbol ind) '()))

; firma: c (indice-de a) -> (o-falso a)
(define (registro-de-clave k ind)
  (let ((todos (registros-de-clave k ind)))
    (if (null? todos) #f (car todos))))
;;; pruebas
(define biblioteca-popular
  (crea-base
   (list (crea-libro 301 "Crónicas del mercado" 'aguirre 1981 'ensayo)
         (crea-libro 302 "La vuelta del ferrocarril" 'aguirre 1956 'novela)
         (crea-libro 303 "Canciones de la ribera" 'soria 1970 'poemas)
         (crea-libro 304 "El inventario de las cosas" 'luna 2010 'novela)
         (crea-libro 305 "Diez cuentos de invierno" 'ibarra 1956 'cuentos)
         (crea-libro 306 "Manual del buen vecino" 'aguirre 1999 'ensayo)
         (crea-libro 307 "Los pájaros del parque" 'luna 2014 'cuentos)
         (crea-libro 308 "Teatro de títeres" 'paz 1988 'teatro)
         (crea-libro 309 "La isla del tesoro escondido" 'quintana 2002 'novela)
         (crea-libro 310 "Viaje al centro del barrio" 'rivas 2020 'historieta)
         (crea-libro 311 "Poemas de la línea 9" 'soria 1977 'poemas)
         (crea-libro 312 "El último tranvía" 'molina 1963 'ensayo))
   (list (crea-socio 51 "Lorena Díaz" 'centro)
         (crea-socio 52 "Martín Rojas" 'guadalupe)
         (crea-socio 53 "Nora Castro" 'candioti)
         (crea-socio 54 "Oscar Peralta" 'alto-verde)
         (crea-socio 55 "Paula Giménez" 'guadalupe))
   (list (crea-prestamo 302 52 3 17)
         (crea-prestamo 305 51 4 11)
         (crea-prestamo 301 53 9 #f)
         (crea-prestamo 309 54 10 24)
         (crea-prestamo 303 52 18 25)
         (crea-prestamo 307 55 20 34)
         (crea-prestamo 305 54 22 29)
         (crea-prestamo 302 51 25 39)
         (crea-prestamo 310 52 28 #f)
         (crea-prestamo 308 53 30 44)
         (crea-prestamo 309 55 33 40)
         (crea-prestamo 304 51 36 50)
         (crea-prestamo 305 52 40 #f)
         (crea-prestamo 312 54 42 49)
         (crea-prestamo 307 51 45 #f)
         (crea-prestamo 308 55 48 62)
         (crea-prestamo 304 54 52 #f)
         (crea-prestamo 302 55 55 69))))

; Ayudas de las pruebas.
(define (prueba-filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (prueba-filtrar p (cdr l))))
        (else (prueba-filtrar p (cdr l)))))
(define (prueba-incluida? a b)
  (cond ((null? a) #t)
        ((member (car a) b) (prueba-incluida? (cdr a) b))
        (else #f)))
; Si dos listas tienen los mismos elementos, sin mirar el orden.
(define (prueba-mismos? a b)
  (and (list? a) (list? b) (= (length a) (length b))
       (prueba-incluida? a b) (prueba-incluida? b a)))
; Los registros de una lista con la clave k, comparados con filtrar.
(define (prueba-con-clave comparacion clave k registros)
  (prueba-filtrar (lambda (r) (eq? (comparacion k (clave r)) '=)) registros))
; El árbol de referencia: los registros insertados en el orden de la lista.
(define (prueba-arbol comparacion clave registros a)
  (if (null? registros)
      a
      (prueba-arbol comparacion clave (cdr registros)
                    (insertado-rn-por-clave (menor-segun comparacion) clave
                                            (car registros) a))))
(define (prueba-indice comparacion clave registros)
  (crea-indice comparacion clave (prueba-arbol comparacion clave registros rn-vacio)))
(define (prueba-inorden a)
  (if (rn-vacio? a)
      '()
      (append (prueba-inorden (rn-izq a))
              (cons (rn-valor a) (prueba-inorden (rn-der a))))))
; rojinegro?, de 4-3-12.
(define (prueba-sin-rojos-seguidos? a)
  (or (rn-vacio? a)
      (and (not (and (rojo? a) (or (rojo? (rn-izq a)) (rojo? (rn-der a)))))
           (prueba-sin-rojos-seguidos? (rn-izq a))
           (prueba-sin-rojos-seguidos? (rn-der a)))))
(define (prueba-altura-negra a)
  (if (rn-vacio? a)
      0
      (let ((izq (prueba-altura-negra (rn-izq a)))
            (der (prueba-altura-negra (rn-der a))))
        (and izq der (= izq der) (+ izq (if (rojo? a) 0 1))))))
(define (prueba-rojinegro? a)
  (and (not (rojo? a))
       (prueba-sin-rojos-seguidos? a)
       (if (prueba-altura-negra a) #t #f)))
; Si las claves de una lista van de menor a mayor (con iguales).
(define (prueba-ordenada? comparacion clave l)
  (or (null? l)
      (null? (cdr l))
      (and (not (eq? (comparacion (clave (cadr l)) (clave (car l))) '<))
           (prueba-ordenada? comparacion clave (cdr l)))))
; Las claves de la lista para las que (bien? k) no da #t: () si todas.
(define (prueba-claves-que-fallan bien? claves)
  (prueba-filtrar (lambda (k) (not (eq? (bien? k) #t))) claves))
(define (prueba-sin-repetidos l)
  (cond ((null? l) '())
        ((member (car l) (cdr l)) (prueba-sin-repetidos (cdr l)))
        (else (cons (car l) (prueba-sin-repetidos (cdr l))))))
(define (prueba-comparacion-de-numeros a b)
  (cond ((< a b) '<) ((= a b) '=) (else '>)))

; El índice cargado con con-registro, en el orden de la lista.
(define (prueba-cargado registros ind)
  (if (null? registros)
      ind
      (prueba-cargado (cdr registros) (con-registro (car registros) ind))))
; Lo que se espera de un índice cargado: los mismos registros, en orden
; de clave, en un árbol rojinegro.
(define (prueba-bien-cargado comparacion clave registros ind)
  (let ((todos (prueba-inorden (indice-arbol ind))))
    (list (prueba-mismos? todos registros)
          (prueba-ordenada? comparacion clave todos)
          (prueba-rojinegro? (indice-arbol ind)))))
(define prueba-identidad (lambda (x) x))
(define (prueba-primeros n l)
  (if (= n 0) '() (cons (car l) (prueba-primeros (- n 1) (cdr l)))))
(define prueba-libros-barrio (base-libros biblioteca-del-barrio))
(define prueba-libros-escolar (base-libros biblioteca-escolar))
(define prueba-libros-popular (base-libros biblioteca-popular))
(define (prueba-titulos l) (map libro-titulo l))
(define (prueba-autores l) (prueba-sin-repetidos (map libro-autor l)))
; Si registro-de-clave da, para cada clave, uno de los registros con esa
; clave, o #f si no hay ninguno.
(define (prueba-uno-bien ind libros)
  (lambda (k)
    (let ((esperados (prueba-con-clave (indice-comparacion ind) (indice-clave ind)
                                       k libros))
          (r (registro-de-clave k ind)))
      (if (null? esperados)
          (eq? r #f)
          (if (member r esperados) #t #f)))))
; Si registros-de-clave da, para cada clave, los registros con esa clave.
(define (prueba-todos-bien ind libros)
  (lambda (k)
    (prueba-mismos? (registros-de-clave k ind)
                    (prueba-con-clave (indice-comparacion ind) (indice-clave ind)
                                      k libros))))
(define prueba-autor-barrio
  (prueba-indice comparacion-de-simbolos libro-autor prueba-libros-barrio))
(define prueba-autor-escolar
  (prueba-indice comparacion-de-simbolos libro-autor prueba-libros-escolar))
(define prueba-autor-popular
  (prueba-indice comparacion-de-simbolos libro-autor prueba-libros-popular))
(define prueba-titulo-escolar
  (prueba-indice comparacion-de-cadenas libro-titulo prueba-libros-escolar))
(define prueba-titulo-popular
  (prueba-indice comparacion-de-cadenas libro-titulo prueba-libros-popular))
(define prueba-anio-popular
  (prueba-indice prueba-comparacion-de-numeros libro-anio prueba-libros-popular))
(probar "A: un registro en el índice vacío"
        (indice-arbol (con-registro (car prueba-libros-barrio)
                                    (indice-vacio comparacion-de-cadenas libro-titulo)))
        (crea-rn 'negro (car prueba-libros-barrio) rn-vacio rn-vacio))
(probar "A: el índice nuevo conserva la clave"
        ((indice-clave (con-registro (car prueba-libros-barrio)
                                     (indice-vacio comparacion-de-cadenas libro-titulo)))
         (cadr prueba-libros-barrio))
        "Cuentos del río Salado")
(probar "A: el índice nuevo conserva la comparación"
        ((indice-comparacion (con-registro (car prueba-libros-barrio)
                                           (indice-vacio comparacion-de-simbolos libro-autor)))
         'soria 'ibarra)
        '>)
(probar "A: el índice viejo queda como estaba"
        (let ((nuevo (con-registro (car prueba-libros-escolar) por-autor)))
          (list (length (prueba-inorden (indice-arbol por-autor)))
                (length (prueba-inorden (indice-arbol nuevo)))))
        '(8 9))
(probar "A: el barrio por título: los mismos libros, en orden, rojinegro"
        (prueba-bien-cargado comparacion-de-cadenas libro-titulo prueba-libros-barrio
                             (prueba-cargado prueba-libros-barrio
                                             (indice-vacio comparacion-de-cadenas libro-titulo)))
        '(#t #t #t))
(probar "A: el barrio por autor, con autores repetidos"
        (prueba-bien-cargado comparacion-de-simbolos libro-autor prueba-libros-barrio
                             (prueba-cargado prueba-libros-barrio
                                             (indice-vacio comparacion-de-simbolos libro-autor)))
        '(#t #t #t))
(probar "A: la escolar por autor, cargada al revés"
        (prueba-bien-cargado comparacion-de-simbolos libro-autor prueba-libros-escolar
                             (prueba-cargado (reverse prueba-libros-escolar)
                                             (indice-vacio comparacion-de-simbolos libro-autor)))
        '(#t #t #t))
(probar "A: la popular por año, con años repetidos"
        (prueba-bien-cargado prueba-comparacion-de-numeros libro-anio prueba-libros-popular
                             (prueba-cargado prueba-libros-popular
                                             (indice-vacio prueba-comparacion-de-numeros
                                                           libro-anio)))
        '(#t #t #t))
(probar "A: 31 números en orden, rojinegro"
        (prueba-rojinegro?
         (indice-arbol (prueba-cargado '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
                                         21 22 23 24 25 26 27 28 29 30 31)
                                       (indice-vacio prueba-comparacion-de-numeros
                                                     prueba-identidad))))
        #t)
(probar "B: cada título del barrio"
        (prueba-claves-que-fallan (prueba-uno-bien por-titulo prueba-libros-barrio)
                                  (prueba-titulos prueba-libros-barrio))
        '())
(probar "B: un título que no está" (registro-de-clave "Rayuela" por-titulo) #f)
(probar "B: el índice vacío"
        (registro-de-clave "Rayuela" (indice-vacio comparacion-de-cadenas libro-titulo))
        #f)
(probar "B: Noches de laguna"
        (registro-de-clave "Noches de laguna" por-titulo)
        (list-ref prueba-libros-barrio 6))
(probar "B: cada título de la escolar y de la popular"
        (append (prueba-claves-que-fallan (prueba-uno-bien prueba-titulo-escolar
                                                           prueba-libros-escolar)
                                          (prueba-titulos prueba-libros-escolar))
                (prueba-claves-que-fallan (prueba-uno-bien prueba-titulo-popular
                                                           prueba-libros-popular)
                                          (prueba-titulos prueba-libros-popular)))
        '())
(probar "B: un autor con varios libros da uno de ellos"
        (prueba-claves-que-fallan (prueba-uno-bien por-autor prueba-libros-barrio)
                                  (prueba-autores prueba-libros-barrio))
        '())
(probar "B: un autor que no está" (registro-de-clave 'borges por-autor) #f)
(probar "B: cada autor y cada año de la popular"
        (append (prueba-claves-que-fallan (prueba-uno-bien prueba-autor-popular
                                                           prueba-libros-popular)
                                          (append (prueba-autores prueba-libros-popular)
                                                  '(borges zapata)))
                (prueba-claves-que-fallan (prueba-uno-bien prueba-anio-popular
                                                           prueba-libros-popular)
                                          '(1956 1963 1970 2020 1900 2025)))
        '())
(probar "C: sobre, ferreyra en el barrio: sus dos libros delante del resto"
        (let ((l (registros-de-clave-sobre comparacion-de-simbolos libro-autor 'ferreyra
                                           (indice-arbol prueba-autor-barrio) '(fin))))
          (list (prueba-mismos? (prueba-primeros 2 l)
                                (list (list-ref prueba-libros-barrio 0)
                                      (list-ref prueba-libros-barrio 2)))
                (list-tail l 2)))
        '(#t (fin)))
(probar "C: sobre, un autor que no está deja el resto"
        (registros-de-clave-sobre comparacion-de-simbolos libro-autor 'borges
                                  (indice-arbol prueba-autor-barrio) '(fin))
        '(fin))
(probar "C: sobre, el árbol vacío deja el resto"
        (registros-de-clave-sobre comparacion-de-simbolos libro-autor 'ibarra
                                  rn-vacio '(a b))
        '(a b))
(probar "C: sobre, molina en la escolar, sobre dos registros"
        (let ((l (registros-de-clave-sobre comparacion-de-simbolos libro-autor 'molina
                                           (indice-arbol prueba-autor-escolar) '(x y))))
          (list (prueba-mismos? (prueba-primeros 2 l)
                                (prueba-con-clave comparacion-de-simbolos libro-autor 'molina
                                                  prueba-libros-escolar))
                (list-tail l 2)))
        '(#t (x y)))
(probar "C: ferreyra en el barrio, con un libro a cada lado"
        (prueba-mismos? (registros-de-clave 'ferreyra prueba-autor-barrio)
                        (list (list-ref prueba-libros-barrio 0)
                              (list-ref prueba-libros-barrio 2)))
        #t)
(probar "C: cada autor del barrio"
        (prueba-claves-que-fallan (prueba-todos-bien por-autor prueba-libros-barrio)
                                  (prueba-autores prueba-libros-barrio))
        '())
(probar "C: cada autor de la escolar"
        (prueba-claves-que-fallan (prueba-todos-bien prueba-autor-escolar prueba-libros-escolar)
                                  (prueba-autores prueba-libros-escolar))
        '())
(probar "C: cada autor de la popular"
        (prueba-claves-que-fallan (prueba-todos-bien prueba-autor-popular prueba-libros-popular)
                                  (prueba-autores prueba-libros-popular))
        '())
(probar "C: un autor que no está" (registros-de-clave 'borges prueba-autor-escolar) '())
(probar "C: el índice vacío"
        (registros-de-clave 'ibarra (indice-vacio comparacion-de-simbolos libro-autor))
        '())
(probar "C: cada título de la escolar, uno solo"
        (prueba-claves-que-fallan (prueba-todos-bien prueba-titulo-escolar prueba-libros-escolar)
                                  (append (prueba-titulos prueba-libros-escolar)
                                          '("Rayuela" "")))
        '())
(probar "C: los años de la popular, con 1956 dos veces"
        (prueba-claves-que-fallan (prueba-todos-bien prueba-anio-popular prueba-libros-popular)
                                  (append (map libro-anio prueba-libros-popular) '(1900 2025)))
        '())
(probar "C: con el índice cargado con con-registro"
        (prueba-claves-que-fallan
         (prueba-todos-bien (prueba-cargado prueba-libros-popular
                                            (indice-vacio comparacion-de-simbolos libro-autor))
                            prueba-libros-popular)
         (prueba-autores prueba-libros-popular))
        '())
(probar "C: veinte libros del mismo autor"
        (let ((muchos (map (lambda (n) (crea-libro n (number->string n) 'paz 2000 'novela))
                           '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20))))
          (prueba-mismos? (registros-de-clave
                           'paz (prueba-indice comparacion-de-simbolos libro-autor muchos))
                          muchos))
        #t)
