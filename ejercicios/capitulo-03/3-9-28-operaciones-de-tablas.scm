; fuentes: ML-4.71, ML-4.74, ML-4.76, ML-4.77, ML-4.79, ML-4.80
;;; propuesto
; Salvo tabla-de-pares, cada función recibe tablas sin pares tapados, y
; devuelve una tabla sin pares tapados.
; tabla-de-pares: la tabla de una lista de pares en la que una clave
; puede repetirse; vale el primer par de cada clave.
; recorrido: el conjunto de los valores de la tabla.
; restringida-a: la tabla con solo los pares cuya clave está en claves.
; sin-clave-por-restriccion: la tabla sin el par de la clave, escrita con
; restringida-a.
; superpuesta: la tabla con las claves de f y las de g; el valor de una
; clave de f es el de f, y el de las otras, el de g.
; (tabla-de-pares '((a . 1) (b . 2) (a . 3))) ; ⇒ ((a . 1) (b . 2))
; (recorrido '((ana . 7) (bruno . 9) (carla . 7))) ; ⇒ (7 9)
; (restringida-a '((a . 1) (b . 2) (c . 3)) '(c a)) ; ⇒ ((a . 1) (c . 3))
; (superpuesta '((a . 5) (d . 4)) '((a . 1) (b . 2)))
; ; ⇒ ((a . 5) (b . 2) (d . 4))
; Los resultados pueden tener los pares en otro orden.

; Ya están escritas: valor-de, sobrescrita, sin-clave y dominio, del
; texto; pertenece? (3.2), sin-todos (3.5) y sin-repetidos (3-8-01).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (lista-de (par-de c v)) -> (tabla-de c v)
(define (tabla-de-pares pares)
  ...)

; firma: (tabla-de c v) -> (conjunto-de v)
(define (recorrido tabla)
  ...)

; firma: (tabla-de c v) (conjunto-de c) -> (tabla-de c v)
(define (restringida-a tabla claves)
  ...)

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave-por-restriccion clave tabla)
  ...)

; firma: (tabla-de c v) (tabla-de c v) -> (tabla-de c v)
(define (superpuesta f g)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; La regla de MacLennan: la tabla de (x . y) seguido de s es la de s
; con y sobrescrito en x. El primer par se aplica último, y por eso
; gana.
; firma: (lista-de (par-de c v)) -> (tabla-de c v)
(define (tabla-de-pares pares)
  (if (null? pares)
      '()
      (sobrescrita (car (car pares))
                   (cdr (car pares))
                   (tabla-de-pares (cdr pares)))))

; valores: el cdr de cada par, con repetidos.
; firma: (tabla-de c v) -> (lista-de v)
(define (valores tabla)
  (if (null? tabla)
      '()
      (cons (cdr (car tabla)) (valores (cdr tabla)))))

; firma: (tabla-de c v) -> (conjunto-de v)
(define (recorrido tabla)
  (sin-repetidos (valores tabla)))

; El molde «filtrar»: se quedan los pares cuya clave está en claves.
; firma: (tabla-de c v) (conjunto-de c) -> (tabla-de c v)
(define (restringida-a tabla claves)
  (cond ((null? tabla) '())
        ((pertenece? (car (car tabla)) claves)
         (cons (car tabla) (restringida-a (cdr tabla) claves)))
        (else (restringida-a (cdr tabla) claves))))

; Se restringe a todas las claves de la tabla menos esa.
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave-por-restriccion clave tabla)
  (restringida-a tabla (sin-todos clave (dominio tabla))))

; Cada par de f se sobrescribe sobre la superposición del resto de f
; con g: el valor de f reemplaza al de g, o se agrega.
; firma: (tabla-de c v) (tabla-de c v) -> (tabla-de c v)
(define (superpuesta f g)
  (if (null? f)
      g
      (sobrescrita (car (car f))
                   (cdr (car f))
                   (superpuesta (cdr f) g))))
;;; alternativa como-sin-repetidos
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; sin-pares-de: la lista sin ningún par de la clave.
; firma: c (lista-de (par-de c v)) -> (lista-de (par-de c v))
(define (sin-pares-de clave pares)
  (cond ((null? pares) '())
        ((equal? (car (car pares)) clave) (sin-pares-de clave (cdr pares)))
        (else (cons (car pares) (sin-pares-de clave (cdr pares))))))

; Como sin-repetidos: el primer par se queda, y del resto se quitan los
; de su clave. Los pares quedan en el orden de su primera aparición.
; firma: (lista-de (par-de c v)) -> (tabla-de c v)
(define (tabla-de-pares pares)
  (if (null? pares)
      '()
      (cons (car pares)
            (tabla-de-pares (sin-pares-de (car (car pares)) (cdr pares))))))

; Cada valor se agrega solo si no está en el recorrido del resto.
; firma: (tabla-de c v) -> (conjunto-de v)
(define (recorrido tabla)
  (cond ((null? tabla) '())
        ((pertenece? (cdr (car tabla)) (recorrido (cdr tabla)))
         (recorrido (cdr tabla)))
        (else (cons (cdr (car tabla)) (recorrido (cdr tabla))))))

; firma: (tabla-de c v) (conjunto-de c) -> (tabla-de c v)
(define (restringida-a tabla claves)
  (cond ((null? tabla) '())
        ((pertenece? (car (car tabla)) claves)
         (cons (car tabla) (restringida-a (cdr tabla) claves)))
        (else (restringida-a (cdr tabla) claves))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave-por-restriccion clave tabla)
  (restringida-a tabla (sin-todos clave (dominio tabla))))

; diferencia, de la sección 3.8: los elementos de a que no están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; Los pares de f, y de g solo los de las claves que f no tiene.
; firma: (tabla-de c v) (tabla-de c v) -> (tabla-de c v)
(define (superpuesta f g)
  (append f (restringida-a g (diferencia (dominio g) (dominio f)))))
;;; pruebas
; misma-tabla?: si f y g son la misma función: cada clave de una es
; clave de la otra, con el mismo valor.
(define (mismos-valores? claves f g)
  (or (null? claves)
      (let ((en-f (assoc (car claves) f))
            (en-g (assoc (car claves) g)))
        (and en-g
             (equal? (cdr en-f) (cdr en-g))
             (mismos-valores? (cdr claves) f g)))))
(define (misma-tabla? f g)
  (and (mismos-valores? (dominio f) f g)
       (mismos-valores? (dominio g) g f)))
; sin-tapados?: si ninguna clave aparece dos veces.
(define (sin-tapados? tabla)
  (= (length (dominio tabla)) (length (sin-repetidos (dominio tabla)))))
(define precios '((yerba . 3000) (azucar . 1200) (te . 900)))
(probar "tabla-de-pares: la vacía" (tabla-de-pares '()) '())
(probar "tabla-de-pares: gana el primero"
        (misma-tabla? (tabla-de-pares '((a . 1) (b . 2) (a . 3))) '((a . 1) (b . 2)))
        #t)
(probar "tabla-de-pares: sin tapados"
        (length (tabla-de-pares '((a . 1) (b . 2) (a . 3) (b . 4) (a . 5))))
        2)
(probar "tabla-de-pares: la regla de MacLennan"
        (misma-tabla? (tabla-de-pares '((c . 9) (a . 1) (c . 3) (b . 2)))
                      (sobrescrita 'c 9 (tabla-de-pares '((a . 1) (c . 3) (b . 2)))))
        #t)
(probar "recorrido: con un valor repetido"
        (sort (recorrido '((ana . 7) (bruno . 9) (carla . 7))) <)
        '(7 9))
(probar "recorrido: de la vacía" (recorrido '()) '())
(probar "recorrido: de símbolos"
        (length (recorrido '((ana . rosario) (bruno . parana) (carla . rosario) (dario . salta))))
        3)
(probar "restringida-a: dos claves"
        (misma-tabla? (restringida-a precios '(te yerba)) '((yerba . 3000) (te . 900)))
        #t)
(probar "restringida-a: claves que no están"
        (restringida-a precios '(cafe mate))
        '())
(probar "restringida-a: a todo el dominio"
        (misma-tabla? (restringida-a precios (dominio precios)) precios)
        #t)
(probar "restringida-a: a ninguna clave" (restringida-a precios '()) '())
(probar "sin-clave-por-restriccion: como sin-clave"
        (misma-tabla? (sin-clave-por-restriccion 'azucar precios) (sin-clave 'azucar precios))
        #t)
(probar "sin-clave-por-restriccion: una clave que no está"
        (misma-tabla? (sin-clave-por-restriccion 'cafe precios) precios)
        #t)
(probar "sin-clave-por-restriccion: la clave ya no está"
        (valor-de 'yerba (sin-clave-por-restriccion 'yerba precios) 0)
        0)
(probar "superpuesta: f manda"
        (misma-tabla? (superpuesta '((yerba . 3300) (cafe . 5000)) precios)
                      '((yerba . 3300) (cafe . 5000) (azucar . 1200) (te . 900)))
        #t)
(probar "superpuesta: sin tapados"
        (sin-tapados? (superpuesta '((yerba . 3300) (cafe . 5000)) precios))
        #t)
(probar "superpuesta: sobre la vacía"
        (misma-tabla? (superpuesta precios '()) precios)
        #t)
(probar "superpuesta: la vacía encima"
        (misma-tabla? (superpuesta '() precios) precios)
        #t)
(probar "superpuesta: el valor de g en una clave que f no tiene"
        (valor-de 'azucar (superpuesta '((yerba . 3300)) precios) 0)
        1200)
;;; contexto
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; mismos-valores?: si cada clave de la lista tiene el mismo valor en f
; y en g. assoc encuentra el primer par: el que vale.
; firma: (lista-de c) (tabla-de c v) (tabla-de c v) -> booleano
(define (mismos-valores? claves f g)
  (or (null? claves)
      (let ((en-f (assoc (car claves) f))
            (en-g (assoc (car claves) g)))
        (and en-g
             (equal? (cdr en-f) (cdr en-g))
             (mismos-valores? (cdr claves) f g)))))

; misma-tabla?: si f y g son la misma función, aunque sus listas sean
; distintas: cada clave de una es clave de la otra, con el mismo valor.
; firma: (tabla-de c v) (tabla-de c v) -> booleano
(define (misma-tabla? f g)
  (and (mismos-valores? (dominio f) f g)
       (mismos-valores? (dominio g) g f)))

; La superposición más corta: la lista de f delante de la de g. Deja
; pares tapados, pero como función es la misma que superpuesta.
; firma: (tabla-de c v) (tabla-de c v) -> (tabla-de c v)
(define (superpuesta-con-append f g)
  (append f g))

(define feria '((tomate . 900) (papa . 600)))
(define almacen '((papa . 700) (yerba . 3000)))
(define kiosco '((yerba . 3200) (alfajor . 800)))
;;; predecir
; Las propiedades de la superposición, con superpuesta-con-append.
(valor-de 'papa (superpuesta-con-append feria almacen) 0) ; ⇒ 600
; La papa está en las dos tablas: manda la primera, la feria.
(valor-de 'papa (superpuesta-con-append almacen feria) 0) ; ⇒ 700
; Con las tablas cambiadas de lugar, manda el almacén.
(misma-tabla? (superpuesta-con-append feria almacen)
              (superpuesta-con-append almacen feria)) ; ⇒ #f
; Por la papa, la superposición no es conmutativa.
(misma-tabla? (superpuesta-con-append feria kiosco)
              (superpuesta-con-append kiosco feria)) ; ⇒ #t
; La feria y el kiosco no tienen claves en común: con dominios disjuntos, el orden no importa.
(misma-tabla? (superpuesta-con-append feria (superpuesta-con-append almacen kiosco))
              (superpuesta-con-append (superpuesta-con-append feria almacen) kiosco)) ; ⇒ #t
; Es asociativa: en los dos casos, cada clave toma el valor de la primera tabla que la tiene, en el orden feria, almacén, kiosco.
(misma-tabla? (superpuesta-con-append feria '()) feria) ; ⇒ #t
; La tabla vacía no agrega nada.
(misma-tabla? (superpuesta-con-append '() feria) feria) ; ⇒ #t
; Ni encima ni debajo: la vacía es el neutro.
(length (superpuesta-con-append feria almacen)) ; ⇒ 4
; Cuatro pares para tres claves: la papa del almacén quedó tapada. superpuesta no deja ese par.
