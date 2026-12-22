; fuentes: CA-ej-key-comparator
; Un índice por título y otro por autor sobre los mismos libros: cada
; uno es un árbol rojinegro de libros, ordenado por una clave, junto con
; la comparación de claves y la función que saca la clave de un libro.
; Es el diccionario de Concrete Abstractions, cap. 13, sin mutación ni
; vectores: insertar devuelve un árbol nuevo.

; Las barreras de la sección 8.1 y la base del barrio.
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

; Una comparación de tres vías: dónde va la primera clave respecto de la
; segunda, con los símbolos <, = o >, como comparacion-de-anios de
; 4-3-06, pero entre dos claves.
; firma: cadena cadena -> simbolo
(define (comparacion-de-cadenas c1 c2)
  (cond ((string<? c1 c2) '<)
        ((string=? c1 c2) '=)
        (else '>)))

(comparacion-de-cadenas "Noches de laguna" "El faro de arena")   ; ⇒ >
(comparacion-de-cadenas "El faro de arena" "El jardín de los números") ; ⇒ <
(comparacion-de-cadenas "Zama" "Zama")                           ; ⇒ =

; El orden es el de los códigos de los caracteres: las mayúsculas van
; antes que las minúsculas, y las letras con tilde, después de la z.
(comparacion-de-cadenas "Zama" "abeja")                          ; ⇒ <
(comparacion-de-cadenas "jardín" "jardinero")                    ; ⇒ >

; Los autores son símbolos: se comparan sus nombres.
; firma: simbolo simbolo -> simbolo
(define (comparacion-de-simbolos s1 s2)
  (comparacion-de-cadenas (symbol->string s1) (symbol->string s2)))

(comparacion-de-simbolos 'ibarra 'molina)    ; ⇒ <
(comparacion-de-simbolos 'soria 'ferreyra)   ; ⇒ >

; La inserción de 5-1-29 recibe un menor estricto; menor-segun lo saca
; de una comparación de tres vías.
; firma: (c c -> simbolo) -> (c c -> booleano)
(define (menor-segun comparacion)
  (lambda (k1 k2)
    (eq? (comparacion k1 k2) '<)))

((menor-segun comparacion-de-simbolos) 'ibarra 'molina)   ; ⇒ #t
((menor-segun comparacion-de-simbolos) 'molina 'molina)   ; ⇒ #f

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

; balanceado, de 4-3-12: un negro con un hijo rojo que tiene un hijo
; rojo se reacomoda en un rojo con dos hijos negros.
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

; La inserción rojinegra con menor? y clave, de 5-1-29: una clave igual
; a la de la raíz va a la derecha, así que se guardan los dos registros.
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

; El árbol a con los registros de una lista agregados, en el orden de la
; lista, ordenados por clave según comparacion.
; firma: (c c -> simbolo) (a -> c) (lista-de a) (arbol-rn-de a) -> (arbol-rn-de a)
(define (arbol-con-registros comparacion clave registros a)
  (if (null? registros)
      a
      (arbol-con-registros comparacion clave (cdr registros)
                           (insertado-rn-por-clave (menor-segun comparacion) clave
                                                   (car registros) a))))

; Un índice: la comparación, la clave y el árbol, que siempre van juntos.
; firma: (c c -> simbolo) (a -> c) (arbol-rn-de a) -> (indice-de a)
(define (crea-indice comparacion clave arbol)
  (list comparacion clave arbol))

; firma: (indice-de a) -> (c c -> simbolo)
(define (indice-comparacion i) (car i))
; firma: (indice-de a) -> (a -> c)
(define (indice-clave i) (cadr i))
; firma: (indice-de a) -> (arbol-rn-de a)
(define (indice-arbol i) (caddr i))

; El índice sin registros.
; firma: (c c -> simbolo) (a -> c) -> (indice-de a)
(define (indice-vacio comparacion clave)
  (crea-indice comparacion clave rn-vacio))

(indice-arbol (indice-vacio comparacion-de-cadenas libro-titulo))  ; ⇒ ()

; Dos índices sobre los mismos ocho libros.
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

; La raíz de cada árbol, y su color.
(rn-valor (indice-arbol por-titulo))
; ⇒ (103 "La casa de los jacarandás" ferreyra 1995 novela)
(rn-valor (indice-arbol por-autor))
; ⇒ (105 "Historia de un puerto" molina 1968 ensayo)
(rn-color (indice-arbol por-autor))   ; ⇒ negro

; El inorden de un árbol rojinegro, como el de 4.2.
; firma: (arbol-rn-de a) -> (lista-de a)
(define (inorden-rn a)
  (if (rn-vacio? a)
      '()
      (append (inorden-rn (rn-izq a))
              (cons (rn-valor a) (inorden-rn (rn-der a))))))

; Un índice también ordena: su inorden va de la clave menor a la mayor.
(map libro-titulo (inorden-rn (indice-arbol por-titulo)))
; ⇒ ("Cuentos del río Salado" "El faro de arena" "El jardín de los números" "Historia de un puerto" "La casa de los jacarandás" "Las islas de enfrente" "Noches de laguna" "Poemas para leer en el colectivo")
(map libro-autor (inorden-rn (indice-arbol por-autor)))
; ⇒ (ferreyra ferreyra ibarra ibarra molina molina quintana soria)
(map libro-codigo (inorden-rn (indice-arbol por-autor)))
; ⇒ (101 103 102 107 105 108 106 104)

; El registro con la clave k, buscado en un solo camino: se compara k
; con la clave de la raíz y se sigue por un lado, hasta encontrarlo o
; llegar al árbol vacío. Si hay varios con esa clave, da el primero que
; encuentra, el más alto del camino; si no hay ninguno, #f.
; firma: (c c -> simbolo) (a -> c) c (arbol-rn-de a) -> (o-falso a)
(define (registro-de-clave-en-arbol comparacion clave k a)
  (if (rn-vacio? a)
      #f
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registro-de-clave-en-arbol comparacion clave k (rn-izq a)))
        ((>) (registro-de-clave-en-arbol comparacion clave k (rn-der a)))
        (else (rn-valor a)))))

(registro-de-clave-en-arbol comparacion-de-cadenas libro-titulo
                            "Noches de laguna" (indice-arbol por-titulo))
; ⇒ (107 "Noches de laguna" ibarra 1984 cuentos)
(registro-de-clave-en-arbol comparacion-de-cadenas libro-titulo
                            "Rayuela" (indice-arbol por-titulo))
; ⇒ #f
(registro-de-clave-en-arbol comparacion-de-simbolos libro-autor
                            'ibarra (indice-arbol por-autor))
; ⇒ (102 "Cuentos del río Salado" ibarra 1979 cuentos)

; La traza de la búsqueda de "Noches de laguna": la raíz es "La casa de
; los jacarandás", y "Noches…" va después, así que la búsqueda sigue por
; la derecha, cuya raíz es el buscado. Dos comparaciones, en lugar de
; las siete que hace recorrer la lista hasta el séptimo libro.
(comparacion-de-cadenas "Noches de laguna"
                        (libro-titulo (rn-valor (indice-arbol por-titulo))))
; ⇒ >
(libro-titulo (rn-valor (rn-der (indice-arbol por-titulo))))
; ⇒ "Noches de laguna"
