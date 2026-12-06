; fuentes: HtDP2e-ej-390, HtDP2e-ej-392, CS2500-F14-Ex2-3, CS3-fa03-mt2-P5, UA-P08-E7
;;; propuesto
; A. Un camino es una lista de los símbolos izq y der: desde la raíz,
; cada símbolo baja al hijo izquierdo o al derecho. Escribir
; subarbol-en, el subárbol al que lleva el camino. Si el camino pide
; un hijo del árbol vacío, es un error.
; (subarbol-en (crea-arbol 8 (crea-hoja 3) arbol-vacio) '(izq))
;   ; ⇒ (3 () ())
; B. Ahora el camino también tiene el símbolo tomar, que guarda el valor
; del nodo donde se está. Escribir valores-tomados, la lista de los
; valores guardados, en el orden del camino.
; (valores-tomados (crea-arbol 8 (crea-hoja 3) arbol-vacio)
;                  '(tomar izq tomar))   ; ⇒ (8 3)
; C. En un bosque, cada lugar es un cruce con dos sendas o un lugar sin
; salida, y puede ser la casa o no. Usando solo crea-cruce,
; crea-sin-salida, casa?, sin-salida?, lugar-izq y lugar-der, escribir
; hay-camino-a-casa?, si desde un lugar se llega a la casa (quizás sin
; moverse), y camino-a-casa, la lista de izq y der que lleva a la casa,
; probando primero por la izquierda, o #f si no hay camino.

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

; Un lugar del bosque: un cruce con dos sendas, o un lugar sin salida.
; Cada lugar lleva una marca: casa o bosque.
; firma: simbolo lugar lugar -> lugar
(define (crea-cruce marca i d)
  (list 'cruce marca i d))

; firma: simbolo -> lugar
(define (crea-sin-salida marca)
  (list 'sin-salida marca))

; firma: lugar -> booleano
(define (casa? l)
  (eq? (cadr l) 'casa))

; firma: lugar -> booleano
(define (sin-salida? l)
  (eq? (car l) 'sin-salida))

; La senda de la izquierda de un cruce (error en un lugar sin salida).
; firma: lugar -> lugar
(define (lugar-izq l)
  (caddr l))

; firma: lugar -> lugar
(define (lugar-der l)
  (cadddr l))

; firma: (arbol-de a) (lista-de simbolo) -> (arbol-de a)
(define (subarbol-en a camino)
  ...)

; firma: (arbol-de a) (lista-de simbolo) -> (lista-de a)
(define (valores-tomados a camino)
  ...)

; firma: lugar -> booleano
(define (hay-camino-a-casa? l)
  ...)

; firma: lugar -> (lista-de simbolo) o #f
(define (camino-a-casa l)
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

; Un lugar del bosque: un cruce con dos sendas, o un lugar sin salida.
; Cada lugar lleva una marca: casa o bosque.
; firma: simbolo lugar lugar -> lugar
(define (crea-cruce marca i d)
  (list 'cruce marca i d))

; firma: simbolo -> lugar
(define (crea-sin-salida marca)
  (list 'sin-salida marca))

; firma: lugar -> booleano
(define (casa? l)
  (eq? (cadr l) 'casa))

; firma: lugar -> booleano
(define (sin-salida? l)
  (eq? (car l) 'sin-salida))

; La senda de la izquierda de un cruce (error en un lugar sin salida).
; firma: lugar -> lugar
(define (lugar-izq l)
  (caddr l))

; firma: lugar -> lugar
(define (lugar-der l)
  (cadddr l))

; subarbol-en: un caso por cada forma del camino. El árbol vacío no
; necesita su propia cláusula: si el camino sigue, arbol-izq o arbol-der
; dan el error.
; firma: (arbol-de a) (lista-de simbolo) -> (arbol-de a)
(define (subarbol-en a camino)
  (cond ((null? camino) a)
        ((eq? (car camino) 'izq) (subarbol-en (arbol-izq a) (cdr camino)))
        (else (subarbol-en (arbol-der a) (cdr camino)))))

; valores-tomados: tomar guarda la raíz y sigue en el mismo nodo.
; firma: (arbol-de a) (lista-de simbolo) -> (lista-de a)
(define (valores-tomados a camino)
  (cond ((null? camino) '())
        ((eq? (car camino) 'tomar)
         (cons (arbol-raiz a) (valores-tomados a (cdr camino))))
        ((eq? (car camino) 'izq) (valores-tomados (arbol-izq a) (cdr camino)))
        (else (valores-tomados (arbol-der a) (cdr camino)))))

; firma: lugar -> booleano
(define (hay-camino-a-casa? l)
  (cond ((casa? l) #t)
        ((sin-salida? l) #f)
        (else (or (hay-camino-a-casa? (lugar-izq l))
                  (hay-camino-a-casa? (lugar-der l))))))

; camino-a-casa: el camino desde la izquierda, si lo hay; si no, desde
; la derecha. La lista vacía cuenta como verdadera: solo #f es falso.
; firma: lugar -> (lista-de simbolo) o #f
(define (camino-a-casa l)
  (cond ((casa? l) '())
        ((sin-salida? l) #f)
        (else
         (let ((por-izq (camino-a-casa (lugar-izq l))))
           (if por-izq
               (cons 'izq por-izq)
               (let ((por-der (camino-a-casa (lugar-der l))))
                 (if por-der
                     (cons 'der por-der)
                     #f)))))))
;;; alternativa cuatro-casos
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

; Un lugar del bosque: un cruce con dos sendas, o un lugar sin salida.
; Cada lugar lleva una marca: casa o bosque.
; firma: simbolo lugar lugar -> lugar
(define (crea-cruce marca i d)
  (list 'cruce marca i d))

; firma: simbolo -> lugar
(define (crea-sin-salida marca)
  (list 'sin-salida marca))

; firma: lugar -> booleano
(define (casa? l)
  (eq? (cadr l) 'casa))

; firma: lugar -> booleano
(define (sin-salida? l)
  (eq? (car l) 'sin-salida))

; La senda de la izquierda de un cruce (error en un lugar sin salida).
; firma: lugar -> lugar
(define (lugar-izq l)
  (caddr l))

; firma: lugar -> lugar
(define (lugar-der l)
  (cadddr l))

; subarbol-en por casos de los dos datos: camino vacío; árbol vacío con
; camino que sigue (el error); y los dos símbolos.
; firma: (arbol-de a) (lista-de simbolo) -> (arbol-de a)
(define (subarbol-en a camino)
  (cond ((null? camino) a)
        ((arbol-vacio? a)
         (error "subarbol-en: el camino sale del árbol" camino))
        ((eq? (car camino) 'izq) (subarbol-en (arbol-izq a) (cdr camino)))
        (else (subarbol-en (arbol-der a) (cdr camino)))))

; valores-tomados: tomar guarda la raíz y sigue en el mismo nodo.
; firma: (arbol-de a) (lista-de simbolo) -> (lista-de a)
(define (valores-tomados a camino)
  (cond ((null? camino) '())
        ((eq? (car camino) 'tomar)
         (cons (arbol-raiz a) (valores-tomados a (cdr camino))))
        ((eq? (car camino) 'izq) (valores-tomados (arbol-izq a) (cdr camino)))
        (else (valores-tomados (arbol-der a) (cdr camino)))))

; firma: lugar -> booleano
(define (hay-camino-a-casa? l)
  (cond ((casa? l) #t)
        ((sin-salida? l) #f)
        (else (or (hay-camino-a-casa? (lugar-izq l))
                  (hay-camino-a-casa? (lugar-der l))))))

; camino-a-casa: el camino desde la izquierda, si lo hay; si no, desde
; la derecha. La lista vacía cuenta como verdadera: solo #f es falso.
; firma: lugar -> (lista-de simbolo) o #f
(define (camino-a-casa l)
  (cond ((casa? l) '())
        ((sin-salida? l) #f)
        (else
         (let ((por-izq (camino-a-casa (lugar-izq l))))
           (if por-izq
               (cons 'izq por-izq)
               (let ((por-der (camino-a-casa (lugar-der l))))
                 (if por-der
                     (cons 'der por-der)
                     #f)))))))
;;; alternativa con-hay-camino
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

; Un lugar del bosque: un cruce con dos sendas, o un lugar sin salida.
; Cada lugar lleva una marca: casa o bosque.
; firma: simbolo lugar lugar -> lugar
(define (crea-cruce marca i d)
  (list 'cruce marca i d))

; firma: simbolo -> lugar
(define (crea-sin-salida marca)
  (list 'sin-salida marca))

; firma: lugar -> booleano
(define (casa? l)
  (eq? (cadr l) 'casa))

; firma: lugar -> booleano
(define (sin-salida? l)
  (eq? (car l) 'sin-salida))

; La senda de la izquierda de un cruce (error en un lugar sin salida).
; firma: lugar -> lugar
(define (lugar-izq l)
  (caddr l))

; firma: lugar -> lugar
(define (lugar-der l)
  (cadddr l))

; subarbol-en: un caso por cada forma del camino. El árbol vacío no
; necesita su propia cláusula: si el camino sigue, arbol-izq o arbol-der
; dan el error.
; firma: (arbol-de a) (lista-de simbolo) -> (arbol-de a)
(define (subarbol-en a camino)
  (cond ((null? camino) a)
        ((eq? (car camino) 'izq) (subarbol-en (arbol-izq a) (cdr camino)))
        (else (subarbol-en (arbol-der a) (cdr camino)))))

; valores-tomados: tomar guarda la raíz y sigue en el mismo nodo.
; firma: (arbol-de a) (lista-de simbolo) -> (lista-de a)
(define (valores-tomados a camino)
  (cond ((null? camino) '())
        ((eq? (car camino) 'tomar)
         (cons (arbol-raiz a) (valores-tomados a (cdr camino))))
        ((eq? (car camino) 'izq) (valores-tomados (arbol-izq a) (cdr camino)))
        (else (valores-tomados (arbol-der a) (cdr camino)))))

; firma: lugar -> booleano
(define (hay-camino-a-casa? l)
  (cond ((casa? l) #t)
        ((sin-salida? l) #f)
        (else (or (hay-camino-a-casa? (lugar-izq l))
                  (hay-camino-a-casa? (lugar-der l))))))

; camino-a-casa preguntando antes por cuál lado hay camino.
; firma: lugar -> (lista-de simbolo) o #f
(define (camino-a-casa l)
  (cond ((casa? l) '())
        ((sin-salida? l) #f)
        ((hay-camino-a-casa? (lugar-izq l))
         (cons 'izq (camino-a-casa (lugar-izq l))))
        ((hay-camino-a-casa? (lugar-der l))
         (cons 'der (camino-a-casa (lugar-der l))))
        (else #f)))
;;; pruebas
; El árbol de las pruebas se arma al llamar a numeros, con la barrera que
; esté definida en ese momento.
(define (numeros)
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 5) arbol-vacio))
              (crea-arbol 12 (crea-hoja 10) arbol-vacio)))
(probar "el camino vacío lleva al árbol entero"
        (subarbol-en (numeros) '()) (numeros))
(probar "izquierda y derecha"
        (subarbol-en (numeros) '(izq der))
        (crea-arbol 6 (crea-hoja 5) arbol-vacio))
(probar "hasta una hoja"
        (subarbol-en (numeros) '(der izq)) (crea-hoja 10))
(probar "el camino puede terminar en un árbol vacío"
        (subarbol-en (numeros) '(der der)) arbol-vacio)
(probar-error "el camino sale del árbol"
              (subarbol-en (numeros) '(der der izq)))
(probar "tomar la raíz, bajar y tomar dos veces más"
        (valores-tomados (numeros) '(tomar izq der tomar izq tomar))
        '(8 6 5))
(probar "sin tomar no se junta nada"
        (valores-tomados (numeros) '(izq izq)) '())
(probar "el camino vacío"
        (valores-tomados (numeros) '()) '())
(probar "tomar dos veces el mismo nodo"
        (valores-tomados (numeros) '(der tomar tomar izq tomar))
        '(12 12 10))
; Un bosque: la casa está al final de der, der, izq.
(define (bosque-1)
  (crea-cruce 'bosque
              (crea-sin-salida 'bosque)
              (crea-cruce 'bosque
                          (crea-sin-salida 'bosque)
                          (crea-cruce 'bosque
                                      (crea-sin-salida 'casa)
                                      (crea-sin-salida 'bosque)))))
; Dos casas: una por la izquierda, lejos, y otra por la derecha, cerca.
; La casa de la izquierda es un cruce.
(define (bosque-2)
  (crea-cruce 'bosque
              (crea-cruce 'bosque
                          (crea-sin-salida 'bosque)
                          (crea-cruce 'casa
                                      (crea-sin-salida 'bosque)
                                      (crea-sin-salida 'bosque)))
              (crea-sin-salida 'casa)))
; Sin casa.
(define (bosque-3)
  (crea-cruce 'bosque
              (crea-sin-salida 'bosque)
              (crea-cruce 'bosque
                          (crea-sin-salida 'bosque)
                          (crea-sin-salida 'bosque))))
(probar "hay camino a la casa"
        (hay-camino-a-casa? (bosque-1)) #t)
(probar "no hay casa"
        (hay-camino-a-casa? (bosque-3)) #f)
(probar "se empieza en casa"
        (hay-camino-a-casa? (crea-cruce 'casa
                                        (crea-sin-salida 'bosque)
                                        (crea-sin-salida 'bosque)))
        #t)
(probar "un lugar sin salida que no es la casa"
        (hay-camino-a-casa? (crea-sin-salida 'bosque)) #f)
(probar "el camino a la casa"
        (camino-a-casa (bosque-1)) '(der der izq))
(probar "primero por la izquierda, aunque sea más largo"
        (camino-a-casa (bosque-2)) '(izq der))
(probar "desde la casa, el camino vacío"
        (camino-a-casa (crea-sin-salida 'casa)) '())
(probar "sin casa, #f"
        (camino-a-casa (bosque-3)) #f)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: izquierda y derecha"
        (subarbol-en (numeros) '(izq der))
        (crea-arbol 6 (crea-hoja 5) arbol-vacio))
(probar "con nil: el camino termina en un árbol vacío"
        (subarbol-en (numeros) '(der der)) 'nil)
(probar "con nil: tomar"
        (valores-tomados (numeros) '(tomar izq der tomar izq tomar))
        '(8 6 5))
; Otra representación del lugar: un árbol de la barrera, con la marca
; como valor; un lugar sin salida es una hoja.
(define (crea-cruce marca i d)
  (crea-arbol marca i d))
(define (crea-sin-salida marca)
  (crea-hoja marca))
(define (casa? l)
  (eq? (arbol-raiz l) 'casa))
(define (sin-salida? l)
  (arbol-vacio? (arbol-izq l)))
(define (lugar-izq l)
  (arbol-izq l))
(define (lugar-der l)
  (arbol-der l))
(probar "con lugares como árboles: hay camino"
        (hay-camino-a-casa? (bosque-1)) #t)
(probar "con lugares como árboles: no hay casa"
        (hay-camino-a-casa? (bosque-3)) #f)
(probar "con lugares como árboles: el camino"
        (camino-a-casa (bosque-1)) '(der der izq))
(probar "con lugares como árboles: primero por la izquierda"
        (camino-a-casa (bosque-2)) '(izq der))
