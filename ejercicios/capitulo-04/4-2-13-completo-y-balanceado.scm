; fuentes: UA06-C6-E3, FRSF-guia2-ej10, FRSF-parcial-2C2024-balanceado
;;; propuesto
; La profundidad de un nodo es la cantidad de aristas desde la raíz (la
; raíz tiene profundidad 0). Escribir tres predicados; el árbol vacío
; cumple los tres.
; - hojas-al-mismo-nivel?: todas las hojas tienen la misma profundidad.
; - completo?: si la altura es h, cada nodo de profundidad h es una hoja
;   y cada nodo de profundidad menor tiene sus dos hijos.
; - balanceado?: en cada nodo, las alturas de sus dos subárboles
;   difieren a lo sumo en 1.
; (completo? (crea-arbol 5 (crea-hoja 2) (crea-hoja 8)))    ; ⇒ #t
; (balanceado? (crea-arbol 5 (crea-hoja 2) arbol-vacio))   ; ⇒ #t

(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; Un nodo solo tiene altura 0; el vacío, -1.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; firma: (arbol-de a) -> booleano
(define (hojas-al-mismo-nivel? a)
  ...)

; firma: (arbol-de a) -> booleano
(define (completo? a)
  ...)

; firma: (arbol-de a) -> booleano
(define (balanceado? a)
  ...)
;;; solucion
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; Un nodo solo tiene altura 0; el vacío, -1.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; hojas-a-profundidad?: si todas las hojas de a están a profundidad p
; contando desde la raíz de a.
; firma: (arbol-de a) entero -> booleano
(define (hojas-a-profundidad? a p)
  (cond ((arbol-vacio? a) #t)
        ((hoja? a) (= p 0))
        (else (and (hojas-a-profundidad? (arbol-izq a) (- p 1))
                   (hojas-a-profundidad? (arbol-der a) (- p 1))))))

; El nodo más hondo es siempre una hoja, a profundidad (altura a): todas
; las hojas tienen que estar ahí.
; firma: (arbol-de a) -> booleano
(define (hojas-al-mismo-nivel? a)
  (hojas-a-profundidad? a (altura a)))

; Completo: los dos hijos completos y de la misma altura.
; firma: (arbol-de a) -> booleano
(define (completo? a)
  (or (arbol-vacio? a)
      (and (= (altura (arbol-izq a)) (altura (arbol-der a)))
           (completo? (arbol-izq a))
           (completo? (arbol-der a)))))

; firma: (arbol-de a) -> booleano
(define (balanceado? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado? (arbol-izq a))
           (balanceado? (arbol-der a)))))
;;; alternativa por-cantidad
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; Un nodo solo tiene altura 0; el vacío, -1.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; hojas-a-profundidad?: si todas las hojas de a están a profundidad p
; contando desde la raíz de a.
; firma: (arbol-de a) entero -> booleano
(define (hojas-a-profundidad? a p)
  (cond ((arbol-vacio? a) #t)
        ((hoja? a) (= p 0))
        (else (and (hojas-a-profundidad? (arbol-izq a) (- p 1))
                   (hojas-a-profundidad? (arbol-der a) (- p 1))))))

; El nodo más hondo es siempre una hoja, a profundidad (altura a): todas
; las hojas tienen que estar ahí.
; firma: (arbol-de a) -> booleano
(define (hojas-al-mismo-nivel? a)
  (hojas-a-profundidad? a (altura a)))

; Completo: tiene todos los nodos que caben en su altura, 2^(h+1) - 1.
; firma: (arbol-de a) -> booleano
(define (completo? a)
  (= (cantidad-nodos a)
     (- (expt 2 (+ (altura a) 1)) 1)))

; firma: (arbol-de a) -> booleano
(define (balanceado? a)
  (or (arbol-vacio? a)
      (and (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)
           (balanceado? (arbol-izq a))
           (balanceado? (arbol-der a)))))
;;; alternativa en-una-pasada
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; Un nodo solo tiene altura 0; el vacío, -1.
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; hojas-a-profundidad?: si todas las hojas de a están a profundidad p
; contando desde la raíz de a.
; firma: (arbol-de a) entero -> booleano
(define (hojas-a-profundidad? a p)
  (cond ((arbol-vacio? a) #t)
        ((hoja? a) (= p 0))
        (else (and (hojas-a-profundidad? (arbol-izq a) (- p 1))
                   (hojas-a-profundidad? (arbol-der a) (- p 1))))))

; El nodo más hondo es siempre una hoja, a profundidad (altura a): todas
; las hojas tienen que estar ahí.
; firma: (arbol-de a) -> booleano
(define (hojas-al-mismo-nivel? a)
  (hojas-a-profundidad? a (altura a)))

; altura-si-completo: la altura de a si es completo, o #f si no lo es.
; Mira cada nodo una sola vez.
; firma: (arbol-de a) -> entero o #f
(define (altura-si-completo a)
  (if (arbol-vacio? a)
      -1
      (let ((hi (altura-si-completo (arbol-izq a)))
            (hd (altura-si-completo (arbol-der a))))
        (if (and hi hd (= hi hd))
            (+ hi 1)
            #f))))

; firma: (arbol-de a) -> booleano
(define (completo? a)
  (if (altura-si-completo a) #t #f))

; altura-si-balanceado: la altura de a si está balanceado, o #f.
; firma: (arbol-de a) -> entero o #f
(define (altura-si-balanceado a)
  (if (arbol-vacio? a)
      -1
      (let ((hi (altura-si-balanceado (arbol-izq a)))
            (hd (altura-si-balanceado (arbol-der a))))
        (if (and hi hd (<= (abs (- hi hd)) 1))
            (+ 1 (max hi hd))
            #f))))

; firma: (arbol-de a) -> booleano
(define (balanceado? a)
  (if (altura-si-balanceado a) #t #f))
;;; pruebas
; Los árboles se arman al llamar a cada función, con la barrera vigente.
(define (lleno)
  (crea-arbol 5 (crea-hoja 2) (crea-hoja 8)))
(define (con-un-hijo)
  (crea-arbol 5 (crea-hoja 2) arbol-vacio))
(define (cadena)
  (crea-arbol 5 (crea-arbol 2 (crea-hoja 1) arbol-vacio) arbol-vacio))
(define (escalon)
  (crea-arbol 5 (crea-arbol 2 (crea-hoja 1) (crea-hoja 3)) (crea-hoja 8)))
(define (huecos)
  (crea-arbol 5
              (crea-arbol 2 (crea-hoja 1) arbol-vacio)
              (crea-arbol 8 arbol-vacio (crea-hoja 9))))
(define (ninguno)
  (crea-arbol 5
              (crea-arbol 2 (crea-arbol 1 (crea-hoja 0) arbol-vacio) arbol-vacio)
              (crea-hoja 8)))
(define (siete)
  (crea-arbol 4
              (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
              (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))
(define (seis)
  (crea-arbol 4
              (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
              (crea-arbol 6 (crea-hoja 5) arbol-vacio)))
(probar "el vacío cumple los tres"
        (list (hojas-al-mismo-nivel? arbol-vacio)
              (completo? arbol-vacio)
              (balanceado? arbol-vacio))
        '(#t #t #t))
(probar "una hoja cumple los tres"
        (list (hojas-al-mismo-nivel? (crea-hoja 3))
              (completo? (crea-hoja 3))
              (balanceado? (crea-hoja 3)))
        '(#t #t #t))
(probar "una raíz con dos hojas cumple los tres"
        (list (hojas-al-mismo-nivel? (lleno)) (completo? (lleno)) (balanceado? (lleno)))
        '(#t #t #t))
(probar "siete nodos llenos cumplen los tres"
        (list (hojas-al-mismo-nivel? (siete)) (completo? (siete)) (balanceado? (siete)))
        '(#t #t #t))
(probar "un solo hijo: mismo nivel y balanceado, no completo"
        (list (hojas-al-mismo-nivel? (con-un-hijo))
              (completo? (con-un-hijo))
              (balanceado? (con-un-hijo)))
        '(#t #f #t))
(probar "una cadena: solo las hojas al mismo nivel"
        (list (hojas-al-mismo-nivel? (cadena)) (completo? (cadena)) (balanceado? (cadena)))
        '(#t #f #f))
(probar "un escalón: solo balanceado"
        (list (hojas-al-mismo-nivel? (escalon)) (completo? (escalon)) (balanceado? (escalon)))
        '(#f #f #t))
(probar "huecos en el último nivel: mismo nivel y balanceado"
        (list (hojas-al-mismo-nivel? (huecos)) (completo? (huecos)) (balanceado? (huecos)))
        '(#t #f #t))
(probar "ninguno de los tres"
        (list (hojas-al-mismo-nivel? (ninguno)) (completo? (ninguno)) (balanceado? (ninguno)))
        '(#f #f #f))
(probar "seis nodos: falta uno para estar completo"
        (list (hojas-al-mismo-nivel? (seis)) (completo? (seis)) (balanceado? (seis)))
        '(#t #f #t))
(probar "desbalanceado más abajo, aunque la raíz esté pareja"
        (balanceado? (crea-arbol 0 (cadena) (cadena)))
        #f)
(probar "parejo en la raíz, incompleto más abajo"
        (completo? (crea-arbol 0 (seis) (siete)))
        #f)
(probar "completo abajo pero no arriba"
        (completo? (crea-arbol 0 (siete) (lleno)))
        #f)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: siete nodos llenos"
        (list (hojas-al-mismo-nivel? (siete)) (completo? (siete)) (balanceado? (siete)))
        '(#t #t #t))
(probar "con nil: una cadena"
        (list (hojas-al-mismo-nivel? (cadena)) (completo? (cadena)) (balanceado? (cadena)))
        '(#t #f #f))
(probar "con nil: un escalón"
        (list (hojas-al-mismo-nivel? (escalon)) (completo? (escalon)) (balanceado? (escalon)))
        '(#f #f #t))
;;; clasificar
; Clasificar cada árbol según cuáles de los tres predicados cumple.
; opciones: los-tres, mismo-nivel-y-balanceado, solo-mismo-nivel, solo-balanceado, ninguno, imposible
(crea-arbol 5 (crea-hoja 2) (crea-hoja 8)) ; ⇒ los-tres
; Las dos hojas están a profundidad 1, el único nodo interno tiene dos hijos y las alturas de los hijos son iguales.
(crea-arbol 5 (crea-hoja 2) arbol-vacio) ; ⇒ mismo-nivel-y-balanceado
; Hay una sola hoja, así que todas están al mismo nivel; las alturas de los hijos son 0 y -1, que difieren en 1; pero la raíz tiene un solo hijo: no es completo.
(crea-arbol 5 (crea-arbol 2 (crea-hoja 1) arbol-vacio) arbol-vacio) ; ⇒ solo-mismo-nivel
; Una sola hoja otra vez, pero en la raíz las alturas son 1 y -1: difieren en 2.
(crea-arbol 5 (crea-arbol 2 (crea-hoja 1) (crea-hoja 3)) (crea-hoja 8)) ; ⇒ solo-balanceado
; Las hojas 1 y 3 están a profundidad 2 y la 8 a profundidad 1; en la raíz las alturas son 1 y 0.
(crea-arbol 5 (crea-arbol 2 (crea-arbol 1 (crea-hoja 0) arbol-vacio) arbol-vacio) (crea-hoja 8)) ; ⇒ ninguno
; La hoja 0 está a profundidad 3 y la 8 a profundidad 1; en la raíz las alturas son 2 y 0.
"Un árbol completo con una hoja más arriba que otra." ; ⇒ imposible
; Completo exige que todas las hojas estén en el último nivel: un árbol completo siempre tiene las hojas al mismo nivel.
"Un árbol completo que no está balanceado." ; ⇒ imposible
; En un árbol completo los dos hijos de cada nodo tienen la misma altura: la diferencia es 0.
