; fuentes: CA-13.27
;;; propuesto
; A. con-registros: el índice ind con todos los registros de la lista
;    agregados, con un plegado, sin recursión explícita.
;    indice-por-titulo e indice-por-autor: el índice de los libros de
;    una base por título (comparacion-de-cadenas) y por autor
;    (comparacion-de-simbolos).
; B. Contar comparaciones: cuántas veces se llama a la comparación.
;    comparaciones-del-primero: las de registro-de-clave. En el árbol
;    vacío, 0; si no, 1 por la raíz, y con < o > se suman las del
;    subárbol izquierdo o derecho; con =, nada más.
;    comparaciones-de-todos: las de registros-de-clave. En el árbol
;    vacío, 0; si no, 1 por la raíz, más las del izquierdo con <, las
;    del derecho con >, y las de los dos con =.
;    comparaciones-en-la-lista: las de buscar en una lista, registro por
;    registro, el primero con la clave k: 1 por cada registro mirado,
;    hasta el primero con esa clave inclusive, o todos si no hay.
; (registros-de-clave 'molina (indice-por-autor biblioteca-del-barrio))
; ; ⇒ los dos libros de molina, en algún orden
; (comparaciones-en-la-lista 'molina comparacion-de-simbolos libro-autor
;                            (base-libros biblioteca-del-barrio))
; ; ⇒ 5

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

; Los plegados de la sección 5.6 (dados).
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; La búsqueda de un camino, del ejemplo 8-8-indices, y la solución de
; 8-8-01 (dadas).
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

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

; firma: (lista-de a) (indice-de a) -> (indice-de a)
(define (con-registros registros ind)
  ...)

; firma: base -> (indice-de libro)
(define (indice-por-titulo b)
  ...)

; firma: base -> (indice-de libro)
(define (indice-por-autor b)
  ...)

; firma: c (indice-de a) -> natural
(define (comparaciones-del-primero k ind)
  ...)

; firma: c (indice-de a) -> natural
(define (comparaciones-de-todos k ind)
  ...)

; firma: c (c c -> simbolo) (a -> c) (lista-de a) -> natural
(define (comparaciones-en-la-lista k comparacion clave lista)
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

; Los plegados de la sección 5.6 (dados).
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; La búsqueda de un camino, del ejemplo 8-8-indices, y la solución de
; 8-8-01 (dadas).
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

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

; con-registro ya recibe el registro y el índice en el orden en que
; plegar-derecha le pasa el elemento y lo acumulado: los registros
; entran del último al primero.
; firma: (lista-de a) (indice-de a) -> (indice-de a)
(define (con-registros registros ind)
  (plegar-derecha con-registro ind registros))

; firma: base -> (indice-de libro)
(define (indice-por-titulo b)
  (con-registros (base-libros b)
                 (indice-vacio comparacion-de-cadenas libro-titulo)))

; firma: base -> (indice-de libro)
(define (indice-por-autor b)
  (con-registros (base-libros b)
                 (indice-vacio comparacion-de-simbolos libro-autor)))

; Las comparaciones de registro-de-clave-en-arbol: una por nodo del
; camino, hasta el primero con la clave.
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> natural
(define (comparaciones-de-un-camino comparacion clave k a)
  (if (rn-vacio? a)
      0
      (case (comparacion k (clave (rn-valor a)))
        ((<) (+ 1 (comparaciones-de-un-camino comparacion clave k (rn-izq a))))
        ((>) (+ 1 (comparaciones-de-un-camino comparacion clave k (rn-der a))))
        (else 1))))

; firma: c (indice-de a) -> natural
(define (comparaciones-del-primero k ind)
  (comparaciones-de-un-camino (indice-comparacion ind) (indice-clave ind)
                              k (indice-arbol ind)))

; Las de registros-de-clave-sobre: con =, los dos subárboles.
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> natural
(define (comparaciones-de-la-recuperacion comparacion clave k a)
  (if (rn-vacio? a)
      0
      (case (comparacion k (clave (rn-valor a)))
        ((<) (+ 1 (comparaciones-de-la-recuperacion comparacion clave k (rn-izq a))))
        ((>) (+ 1 (comparaciones-de-la-recuperacion comparacion clave k (rn-der a))))
        (else (+ 1
                 (comparaciones-de-la-recuperacion comparacion clave k (rn-izq a))
                 (comparaciones-de-la-recuperacion comparacion clave k (rn-der a)))))))

; firma: c (indice-de a) -> natural
(define (comparaciones-de-todos k ind)
  (comparaciones-de-la-recuperacion (indice-comparacion ind) (indice-clave ind)
                                    k (indice-arbol ind)))

; Como libro-de-codigo de la 8.1, pero contando.
; firma: c (c c -> simbolo) (a -> c) (lista-de a) -> natural
(define (comparaciones-en-la-lista k comparacion clave lista)
  (cond ((null? lista) 0)
        ((eq? (comparacion k (clave (car lista))) '=) 1)
        (else (+ 1 (comparaciones-en-la-lista k comparacion clave (cdr lista))))))
;;; alternativa en-orden-de-la-lista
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

; Los plegados de la sección 5.6 (dados).
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; La búsqueda de un camino, del ejemplo 8-8-indices, y la solución de
; 8-8-01 (dadas).
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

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

; Con plegar-izquierda los registros entran en el orden de la lista; la
; función recibe lo acumulado primero, así que hace falta una lambda que
; dé vuelta los argumentos.
; firma: (lista-de a) (indice-de a) -> (indice-de a)
(define (con-registros registros ind)
  (plegar-izquierda (lambda (i r) (con-registro r i)) ind registros))

; firma: base -> (indice-de libro)
(define (indice-por-titulo b)
  (con-registros (base-libros b)
                 (indice-vacio comparacion-de-cadenas libro-titulo)))

; firma: base -> (indice-de libro)
(define (indice-por-autor b)
  (con-registros (base-libros b)
                 (indice-vacio comparacion-de-simbolos libro-autor)))

; Una sola función de árbol para las dos cuentas: con = suma las de los
; dos lados si todos? es #t, y nada más si es #f.
; firma: booleano (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> natural
(define (comparaciones-en-arbol todos? comparacion clave k a)
  (if (rn-vacio? a)
      0
      (let ((lado (comparacion k (clave (rn-valor a)))))
        (+ 1
           (cond ((eq? lado '<)
                  (comparaciones-en-arbol todos? comparacion clave k (rn-izq a)))
                 ((eq? lado '>)
                  (comparaciones-en-arbol todos? comparacion clave k (rn-der a)))
                 (todos?
                  (+ (comparaciones-en-arbol todos? comparacion clave k (rn-izq a))
                     (comparaciones-en-arbol todos? comparacion clave k (rn-der a))))
                 (else 0))))))

; firma: c (indice-de a) -> natural
(define (comparaciones-del-primero k ind)
  (comparaciones-en-arbol #f (indice-comparacion ind) (indice-clave ind)
                          k (indice-arbol ind)))

; firma: c (indice-de a) -> natural
(define (comparaciones-de-todos k ind)
  (comparaciones-en-arbol #t (indice-comparacion ind) (indice-clave ind)
                          k (indice-arbol ind)))

; Con un acumulador, la cuenta hecha hasta aquí (sección 3.7).
; firma: c (c c -> simbolo) (a -> c) (lista-de a) -> natural
(define (comparaciones-en-la-lista k comparacion clave lista)
  (let mirar ((resto lista) (cuenta 0))
    (cond ((null? resto) cuenta)
          ((eq? (comparacion k (clave (car resto))) '=) (+ cuenta 1))
          (else (mirar (cdr resto) (+ cuenta 1))))))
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

(define prueba-identidad (lambda (x) x))
(define prueba-libros-barrio (base-libros biblioteca-del-barrio))
(define prueba-libros-escolar (base-libros biblioteca-escolar))
(define prueba-libros-popular (base-libros biblioteca-popular))
(define (prueba-autores l) (prueba-sin-repetidos (map libro-autor l)))
(define (prueba-bien-cargado comparacion clave registros ind)
  (let ((todos (prueba-inorden (indice-arbol ind))))
    (list (prueba-mismos? todos registros)
          (prueba-ordenada? comparacion clave todos)
          (prueba-rojinegro? (indice-arbol ind)))))
(define (prueba-todos-bien ind libros)
  (lambda (k)
    (prueba-mismos? (registros-de-clave k ind)
                    (prueba-con-clave (indice-comparacion ind) (indice-clave ind)
                                      k libros))))
; Las cuentas de referencia, sobre el árbol de cualquier índice.
(define (prueba-cuenta todos? comparacion clave k a)
  (if (rn-vacio? a)
      0
      (let ((lado (comparacion k (clave (rn-valor a)))))
        (cond ((eq? lado '<) (+ 1 (prueba-cuenta todos? comparacion clave k (rn-izq a))))
              ((eq? lado '>) (+ 1 (prueba-cuenta todos? comparacion clave k (rn-der a))))
              (todos? (+ 1 (prueba-cuenta todos? comparacion clave k (rn-izq a))
                         (prueba-cuenta todos? comparacion clave k (rn-der a))))
              (else 1)))))
(define (prueba-cuentas-bien ind)
  (lambda (k)
    (and (= (comparaciones-del-primero k ind)
            (prueba-cuenta #f (indice-comparacion ind) (indice-clave ind) k
                           (indice-arbol ind)))
         (= (comparaciones-de-todos k ind)
            (prueba-cuenta #t (indice-comparacion ind) (indice-clave ind) k
                           (indice-arbol ind))))))
; El árbol de las seis inserciones de 4-3-12, como índice de números.
(define prueba-seis
  (crea-indice prueba-comparacion-de-numeros prueba-identidad
               (crea-rn 'negro 20 (crea-rn 'negro 10 '() '())
                        (crea-rn 'rojo 35 (crea-rn 'negro 30 '() '())
                                 (crea-rn 'negro 40 '() (crea-rn 'rojo 50 '() '()))))))
(define prueba-autor-barrio
  (prueba-indice comparacion-de-simbolos libro-autor prueba-libros-barrio))
; Una base de n libros, cada uno de un autor distinto.
(define (prueba-libros-generados n)
  (if (= n 0)
      '()
      (cons (crea-libro n (string-append "Libro " (number->string n))
                        (string->symbol (string-append "autor" (number->string n)))
                        2000 'novela)
            (prueba-libros-generados (- n 1)))))
(define prueba-libros-200 (reverse (prueba-libros-generados 200)))
(define prueba-base-200 (crea-base prueba-libros-200 '() '()))
(define prueba-autor-200 (indice-por-autor prueba-base-200))
(probar "A: sin registros, el mismo índice"
        (indice-arbol (con-registros '() (indice-vacio comparacion-de-cadenas libro-titulo)))
        '())
(probar "A: un registro"
        (indice-arbol (con-registros (list (car prueba-libros-barrio))
                                     (indice-vacio comparacion-de-cadenas libro-titulo)))
        (crea-rn 'negro (car prueba-libros-barrio) '() '()))
(probar "A: el barrio por título: los mismos libros, en orden, rojinegro"
        (prueba-bien-cargado comparacion-de-cadenas libro-titulo prueba-libros-barrio
                             (indice-por-titulo biblioteca-del-barrio))
        '(#t #t #t))
(probar "A: el barrio por autor"
        (prueba-bien-cargado comparacion-de-simbolos libro-autor prueba-libros-barrio
                             (indice-por-autor biblioteca-del-barrio))
        '(#t #t #t))
(probar "A: la escolar por título y por autor"
        (append (prueba-bien-cargado comparacion-de-cadenas libro-titulo prueba-libros-escolar
                                     (indice-por-titulo biblioteca-escolar))
                (prueba-bien-cargado comparacion-de-simbolos libro-autor prueba-libros-escolar
                                     (indice-por-autor biblioteca-escolar)))
        '(#t #t #t #t #t #t))
(probar "A: la popular por título y por autor"
        (append (prueba-bien-cargado comparacion-de-cadenas libro-titulo prueba-libros-popular
                                     (indice-por-titulo biblioteca-popular))
                (prueba-bien-cargado comparacion-de-simbolos libro-autor prueba-libros-popular
                                     (indice-por-autor biblioteca-popular)))
        '(#t #t #t #t #t #t))
(probar "A: la clave del índice por autor"
        ((indice-clave (indice-por-autor biblioteca-del-barrio)) (car prueba-libros-barrio))
        'ferreyra)
(probar "A: la comparación del índice por título"
        ((indice-comparacion (indice-por-titulo biblioteca-del-barrio)) "Zama" "Rayuela")
        '>)
(probar "A: una base sin libros"
        (indice-arbol (indice-por-titulo (crea-base '() '() '())))
        '())
(probar "A: los libros de la escolar agregados al índice del barrio"
        (prueba-bien-cargado comparacion-de-simbolos libro-autor
                             (append prueba-libros-barrio prueba-libros-escolar)
                             (con-registros prueba-libros-escolar
                                            (indice-por-autor biblioteca-del-barrio)))
        '(#t #t #t))
(probar "A: cada autor de la popular, recuperado del índice"
        (prueba-claves-que-fallan (prueba-todos-bien (indice-por-autor biblioteca-popular)
                                                     prueba-libros-popular)
                                  (append (prueba-autores prueba-libros-popular) '(borges)))
        '())
(probar "A: 200 libros por autor"
        (prueba-bien-cargado comparacion-de-simbolos libro-autor prueba-libros-200
                             prueba-autor-200)
        '(#t #t #t))
(probar "B: del primero, la raíz" (comparaciones-del-primero 20 prueba-seis) 1)
(probar "B: del primero, una hoja" (comparaciones-del-primero 30 prueba-seis) 3)
(probar "B: del primero, el más bajo" (comparaciones-del-primero 50 prueba-seis) 4)
(probar "B: del primero, uno que no está" (comparaciones-del-primero 25 prueba-seis) 3)
(probar "B: del primero, el índice vacío"
        (comparaciones-del-primero 'paz (indice-vacio comparacion-de-simbolos libro-autor))
        0)
(probar "B: de todos, la raíz sigue por los dos lados"
        (comparaciones-de-todos 20 prueba-seis)
        4)
(probar "B: de todos, uno que no está" (comparaciones-de-todos 60 prueba-seis) 4)
(probar "B: de todos, el índice vacío"
        (comparaciones-de-todos 'paz (indice-vacio comparacion-de-simbolos libro-autor))
        0)
(probar "B: el barrio por autor: molina, ibarra y borges, el primero"
        (map (lambda (k) (comparaciones-del-primero k prueba-autor-barrio))
             '(molina ibarra borges))
        '(1 3 3))
(probar "B: el barrio por autor: molina y ferreyra, todos"
        (map (lambda (k) (comparaciones-de-todos k prueba-autor-barrio))
             '(molina ferreyra))
        '(6 4))
(probar "B: las cuentas, en los índices que arma indice-por-autor"
        (append (prueba-claves-que-fallan (prueba-cuentas-bien
                                           (indice-por-autor biblioteca-escolar))
                                          (append (prueba-autores prueba-libros-escolar)
                                                  '(aaa zzz)))
                (prueba-claves-que-fallan (prueba-cuentas-bien
                                           (indice-por-autor biblioteca-popular))
                                          (append (prueba-autores prueba-libros-popular)
                                                  '(aaa zzz))))
        '())
(probar "B: las cuentas, en el índice por título de la popular"
        (prueba-claves-que-fallan (prueba-cuentas-bien (indice-por-titulo biblioteca-popular))
                                  (append (map libro-titulo prueba-libros-popular)
                                          '("Rayuela")))
        '())
(probar "B: en la lista, molina es el quinto"
        (comparaciones-en-la-lista 'molina comparacion-de-simbolos libro-autor
                                   prueba-libros-barrio)
        5)
(probar "B: en la lista, el primero"
        (comparaciones-en-la-lista 'ferreyra comparacion-de-simbolos libro-autor
                                   prueba-libros-barrio)
        1)
(probar "B: en la lista, uno que no está las mira todas"
        (comparaciones-en-la-lista 'borges comparacion-de-simbolos libro-autor
                                   prueba-libros-popular)
        12)
(probar "B: en la lista vacía"
        (comparaciones-en-la-lista 'borges comparacion-de-simbolos libro-autor '())
        0)
(probar "B: en la lista, por título"
        (comparaciones-en-la-lista "Noches de laguna" comparacion-de-cadenas libro-titulo
                                   prueba-libros-barrio)
        7)
(probar "B: 200 libros: el último autor, en la lista y en el índice"
        (list (comparaciones-en-la-lista 'autor200 comparacion-de-simbolos libro-autor
                                         prueba-libros-200)
              (<= (comparaciones-del-primero 'autor200 prueba-autor-200) 15))
        '(200 #t))
(probar "B: 200 libros: ningún camino del índice pasa de 15 comparaciones"
        (<= (apply max (map (lambda (l) (comparaciones-del-primero (libro-autor l)
                                                                   prueba-autor-200))
                            prueba-libros-200))
            15)
        #t)
(probar "B: 200 libros: las cuentas, autor por autor"
        (prueba-claves-que-fallan (prueba-cuentas-bien prueba-autor-200)
                                  (map libro-autor prueba-libros-200))
        '())
