; fuentes: ML-4.66, ML-4.67, ML-4.68, ML-4.69
;;; propuesto
; Las operaciones de la sección ya están escritas. Cada regla de las
; tablas se escribe como un predicado que dice si la regla se cumple
; para los datos que recibe (k, j: claves; v: un valor; t: una tabla;
; d: un valor por omisión):
; vacia-da-por-omision?: buscar k en la tabla vacía da el valor por
; omisión.
; encuentra-lo-puesto?: buscar k en t extendida con k y v da v.
; respeta-las-otras?: extender t con k y v no cambia lo que se encuentra
; al buscar otra clave j. Si j es k, la regla no habla de ese caso, y el
; predicado da #t.
; quitar-deshace-extender?: quitar k de t extendida con k y v devuelve
; una lista igual a t.
; El botón Verificar los prueba con estas operaciones, que cumplen las
; cuatro reglas, y con versiones equivocadas, en las que alguna regla falla.
; (encuentra-lo-puesto? 'ana 'anita '((bruno . beto)) 'nada) ; ⇒ #t

(define tabla-vacia '())

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c v -> booleano
(define (vacia-da-por-omision? k d)
  ...)

; firma: c v (tabla-de c v) v -> booleano
(define (encuentra-lo-puesto? k v t d)
  ...)

; firma: c c v (tabla-de c v) v -> booleano
(define (respeta-las-otras? j k v t d)
  ...)

; firma: c v (tabla-de c v) -> booleano
(define (quitar-deshace-extender? k v t)
  ...)
;;; solucion
(define tabla-vacia '())

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; (valor-de k tabla-vacia d) es d
; firma: c v -> booleano
(define (vacia-da-por-omision? k d)
  (equal? (valor-de k tabla-vacia d) d))

; (valor-de k (extendida k v t) d) es v
; firma: c v (tabla-de c v) v -> booleano
(define (encuentra-lo-puesto? k v t d)
  (equal? (valor-de k (extendida k v t) d) v))

; (valor-de j (extendida k v t) d) es (valor-de j t d), si j no es k
; firma: c c v (tabla-de c v) v -> booleano
(define (respeta-las-otras? j k v t d)
  (or (equal? j k)
      (equal? (valor-de j (extendida k v t) d)
              (valor-de j t d))))

; (sin-clave k (extendida k v t)) es t
; firma: c v (tabla-de c v) -> booleano
(define (quitar-deshace-extender? k v t)
  (equal? (sin-clave k (extendida k v t)) t))
;;; pruebas
(define apodos '((ana . anita) (bruno . beto) (carla . caro)))

(probar "la vacía, con las operaciones de la sección" (vacia-da-por-omision? 'ana 'nada) #t)
(probar "lo puesto, con una clave nueva" (encuentra-lo-puesto? 'dario 'dari apodos 'nada) #t)
(probar "lo puesto, con una clave que ya estaba" (encuentra-lo-puesto? 'bruno 'bruni apodos 'nada) #t)
(probar "lo puesto, en la vacía" (encuentra-lo-puesto? 'ana 'anita '() 'nada) #t)
(probar "las otras, con otra clave" (respeta-las-otras? 'carla 'bruno 'bruni apodos 'nada) #t)
(probar "las otras, con una clave que falta" (respeta-las-otras? 'eva 'bruno 'bruni apodos 'nada) #t)
(probar "las otras, con la misma clave" (respeta-las-otras? 'bruno 'bruno 'bruni apodos 'nada) #t)
(probar "las otras, con claves que son listas"
        (respeta-las-otras? (list 1 2) (list 2 1) 'b '(((1 2) . a)) 'nada)
        #t)
(probar "quitar, con una clave nueva" (quitar-deshace-extender? 'dario 'dari apodos) #t)
(probar "quitar, con una clave que ya estaba" (quitar-deshace-extender? 'bruno 'bruni apodos) #t)

; Mutante 1: un valor-de que nunca encuentra nada.
(define (valor-de clave tabla por-omision)
  por-omision)
(probar "un valor-de que nunca encuentra" (encuentra-lo-puesto? 'ana 'anita '() 'nada) #f)

; Mutante 2: un valor-de que se queda con el último par de la clave.
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave)
         (valor-de clave (cdr tabla) (cdr (car tabla))))
        (else (valor-de clave (cdr tabla) por-omision))))
(probar "un valor-de que da el par tapado" (encuentra-lo-puesto? 'bruno 'bruni apodos 'nada) #f)

; Mutante 3: un valor-de que no mira la clave y da el primer valor.
(define (valor-de clave tabla por-omision)
  (if (null? tabla)
      por-omision
      (cdr (car tabla))))
(probar "un valor-de que no mira la clave" (respeta-las-otras? 'carla 'bruno 'bruni apodos 'nada) #f)

; Mutante 4: un valor-de que da #f en lugar del valor por omisión.
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) #f)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
(probar "un valor-de que olvida el valor por omisión" (vacia-da-por-omision? 'ana 'nada) #f)

; Mutante 5: un extendida que agrega al final. Primero vuelve valor-de.
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
(define (extendida clave valor tabla)
  (append tabla (list (cons clave valor))))
(probar "un extendida que no tapa" (encuentra-lo-puesto? 'bruno 'bruni apodos 'nada) #f)
(probar "un extendida al final, y quitar" (quitar-deshace-extender? 'bruno 'bruni apodos) #f)

; Mutante 6: un sin-clave que quita todos los pares de la clave.
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (sin-clave clave (cdr tabla)))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))
(probar "un sin-clave que quita de más" (quitar-deshace-extender? 'bruno 'bruni apodos) #f)
(probar "un sin-clave que quita de más, con una clave nueva"
        (quitar-deshace-extender? 'dario 'dari apodos)
        #t)
;;; contexto
; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

(define apodos '((ana . anita) (bruno . beto) (carla . caro)))
;;; predecir
(extendida 'ana 'anita (sin-clave 'ana apodos)) ; ⇒ ((ana . anita) (bruno . beto) (carla . caro))
; La primera clave, con el mismo valor: el par sale de adelante y vuelve al mismo lugar.
(extendida 'bruno 'beto (sin-clave 'bruno apodos)) ; ⇒ ((bruno . beto) (ana . anita) (carla . caro))
; El mismo valor, pero el par vuelve adelante: la lista es otra, y la función, la misma.
(extendida 'bruno 'bruni (sin-clave 'bruno apodos)) ; ⇒ ((bruno . bruni) (ana . anita) (carla . caro))
; Con otro valor, ni la lista ni la función son las de apodos.
(valor-de 'bruno (extendida 'bruno 'bruni (sin-clave 'bruno apodos)) 'nada) ; ⇒ bruni
; Basta una clave con otro valor para refutar la regla: es un contraejemplo.
(extendida 'dario 'dari (sin-clave 'dario apodos)) ; ⇒ ((dario . dari) (ana . anita) (bruno . beto) (carla . caro))
; Una clave que no estaba: quitarla no hace nada, y extender agrega un par.
(sin-clave 'bruno (extendida 'bruno 'bruni apodos)) ; ⇒ ((ana . anita) (bruno . beto) (carla . caro))
; Al revés sí vale: quitar lo que se acaba de extender devuelve apodos, porque extendida no tiró nada.
(sin-clave 'bruno (sobrescrita 'bruno 'bruni apodos)) ; ⇒ ((ana . anita) (carla . caro))
; Con sobrescrita no: el par viejo de Bruno se perdió al sobrescribir, y quitar el nuevo no lo trae de vuelta.
;;; clasificar
; opciones: siempre, solo si la clave estaba con ese mismo valor, nunca
"¿Cuándo es (extendida k v (sin-clave k t)) la misma función que t?" ; ⇒ solo si la clave estaba con ese mismo valor
; Si k no estaba, el resultado tiene una clave más; si estaba con otro valor, k cambia de valor. Si estaba con v, cada clave tiene el mismo valor que en t, aunque la lista pueda tener otro orden.
