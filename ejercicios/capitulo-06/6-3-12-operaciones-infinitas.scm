; fuentes: ML-7.40, ML-7.38, ML-7.29
;;; propuesto
; Operaciones de listas de los capítulos 3 y 5, ahora sobre flujos.
; A. Con mapa-flujo, sin recursión: distribuido-a-izquierda-flujo, el
;    flujo de las listas (x y), para cada y de s, y reemplazados-flujo,
;    el flujo s con cada aparición de viejo cambiada por nuevo.
;    (primeros 2 (distribuido-a-izquierda-flujo 'a (naturales-desde 1)))
;                                               ; ⇒ ((a 1) (a 2))
; B. mapeo-de-tabla-flujo: el procedimiento que recibe un flujo de
;    claves y devuelve el flujo de sus valores en la tabla, o
;    por-omision. seleccion-de-flujo: el procedimiento que recibe una
;    lista de posiciones de s, desde 0, y devuelve la lista de los
;    elementos de s en esas posiciones.
;    ((seleccion-de-flujo (naturales-desde 10)) '(3 0)) ; ⇒ (13 10)
; C. reemplazado-en-flujo: el flujo s con el elemento de la posición k
;    cambiado por x.
;    (primeros 4 (reemplazado-en-flujo (naturales-desde 0) 2 'x))
;                                               ; ⇒ (0 1 x 3)
; D. traspuesta-de-flujos: recibe un flujo de flujos, las filas, y
;    devuelve el flujo de las columnas: su elemento j es el flujo de los
;    elementos j de cada fila.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; Del ejemplo 6-3-flujos.
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; valor-de, de la sección 3.9.
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; A.
; firma: a (flujo-de b) -> (flujo-de (lista a b))
(define (distribuido-a-izquierda-flujo x s)
  ...)

; firma: a a (flujo-de a) -> (flujo-de a)
(define (reemplazados-flujo nuevo viejo s)
  ...)

; B.
; firma: (tabla-de c v) v -> ((flujo-de c) -> (flujo-de v))
(define (mapeo-de-tabla-flujo tabla por-omision)
  ...)

; firma: (flujo-de a) -> ((lista-de natural) -> (lista-de a))
(define (seleccion-de-flujo s)
  ...)

; C.
; firma: (flujo-de a) natural a -> (flujo-de a)
(define (reemplazado-en-flujo s k x)
  ...)

; D.
; firma: (flujo-de (flujo-de a)) -> (flujo-de (flujo-de a))
(define (traspuesta-de-flujos filas)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; A. Las mismas lambdas de las versiones para listas, con mapa-flujo en
; lugar de map.
; firma: a (flujo-de b) -> (flujo-de (lista a b))
(define (distribuido-a-izquierda-flujo x s)
  (mapa-flujo (lambda (y) (list x y)) s))

; firma: a a (flujo-de a) -> (flujo-de a)
(define (reemplazados-flujo nuevo viejo s)
  (mapa-flujo (lambda (y) (if (equal? y viejo) nuevo y)) s))

; B. La tabla es finita y el flujo de claves, infinito: mapa-flujo
; busca cada clave cuando se pide su valor.
; firma: (tabla-de c v) v -> ((flujo-de c) -> (flujo-de v))
(define (mapeo-de-tabla-flujo tabla por-omision)
  (lambda (claves)
    (mapa-flujo (lambda (clave) (valor-de clave tabla por-omision)) claves)))

; La lista de posiciones es finita y el flujo, infinito: map recorre las
; posiciones, y elemento hace de list-ref.
; firma: (flujo-de a) -> ((lista-de natural) -> (lista-de a))
(define (seleccion-de-flujo s)
  (lambda (posiciones)
    (map (lambda (i) (elemento s i)) posiciones)))

; C. La recursión de reemplazado-en, sin caso base para la lista vacía.
; En la posición k va x, y la cola de s sigue prometida.
; firma: (flujo-de a) natural a -> (flujo-de a)
(define (reemplazado-en-flujo s k x)
  (if (= k 0)
      (cons x (delay (cola s)))
      (cons (cabeza s) (delay (reemplazado-en-flujo (cola s) (- k 1) x)))))

; D. La primera columna es el flujo de las cabezas de las filas; las
; demás, la traspuesta de las colas de las filas.
; firma: (flujo-de (flujo-de a)) -> (flujo-de (flujo-de a))
(define (traspuesta-de-flujos filas)
  (cons (mapa-flujo cabeza filas)
        (delay (traspuesta-de-flujos (mapa-flujo cola filas)))))
;;; alternativa con-posiciones
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; emparejar-flujos, del ejemplo 6-3-turnos.
(define (emparejar-flujos a b)
  (cons (cons (cabeza a) (cabeza b))
        (delay (emparejar-flujos (cola a) (cola b)))))

(define (distribuido-a-izquierda-flujo x s)
  (mapa-flujo (lambda (y) (list x y)) s))

(define (reemplazados-flujo nuevo viejo s)
  (mapa-flujo (lambda (y) (if (equal? y viejo) nuevo y)) s))

(define (mapeo-de-tabla-flujo tabla por-omision)
  (lambda (claves)
    (mapa-flujo (lambda (clave) (valor-de clave tabla por-omision)) claves)))

(define (seleccion-de-flujo s)
  (lambda (posiciones)
    (map (lambda (i) (elemento s i)) posiciones)))

; C. Cada elemento, con su posición al lado: en la posición k va x, y en
; las demás, el elemento. Sin recursión propia, como A.
(define (reemplazado-en-flujo s k x)
  (mapa-flujo (lambda (par) (if (= (cdr par) k) x (car par)))
              (emparejar-flujos s (naturales-desde 0))))

; D. La columna j, armada de una vez: el elemento j de cada fila.
(define (traspuesta-de-flujos filas)
  (mapa-flujo (lambda (j)
                (mapa-flujo (lambda (fila) (elemento fila j)) filas))
              (naturales-desde 0)))
;;; pruebas
; Datos de las pruebas: el ciclo de un semáforo, definido a partir de
; sí mismo; los naturales, y una tabla infinita cuyo elemento de la fila
; i y la columna j es 10·i + j.
(define semaforo
  (cons 'verde (delay (cons 'amarillo (delay (cons 'rojo (delay semaforo)))))))
(define numeros
  (let desde ((n 0))
    (cons n (delay (desde (+ n 1))))))
(define filas-de-prueba
  (let fila ((i 0))
    (cons (let columna ((j 0))
            (cons (+ (* 10 i) j) (delay (columna (+ j 1)))))
          (delay (fila (+ i 1))))))

(probar "A: distribuir un símbolo"
        (primeros 3 (distribuido-a-izquierda-flujo 'a numeros))
        '((a 0) (a 1) (a 2)))
(probar "A: distribuir una lista sobre el semáforo"
        (elemento (distribuido-a-izquierda-flujo '(1 2) semaforo) 4)
        '((1 2) amarillo))
(probar "A: reemplazar el rojo"
        (primeros 6 (reemplazados-flujo 'alto 'rojo semaforo))
        '(verde amarillo alto verde amarillo alto))
(probar "A: reemplazar un número que aparece una vez"
        (primeros 5 (reemplazados-flujo 'cero 0 numeros))
        '(cero 1 2 3 4))
(probar "A: no se mira más allá de lo pedido"
        (cabeza (reemplazados-flujo 'x 'y (cons 'y (delay (/ 1 0)))))
        'x)
(probar "B: el flujo de valores de las claves del semáforo"
        (primeros 5 ((mapeo-de-tabla-flujo '((verde . pasar) (rojo . parar)) 'cuidado)
                     semaforo))
        '(pasar cuidado parar pasar cuidado))
(probar "B: valores de claves numéricas, lejos"
        (elemento ((mapeo-de-tabla-flujo '((0 . cero) (1 . uno)) 'otro) numeros) 200)
        'otro)
(probar "B: seleccionar posiciones del semáforo"
        ((seleccion-de-flujo semaforo) '(0 4 8 300))
        '(verde amarillo rojo verde))
(probar "B: seleccionar en cualquier orden y con repetidos"
        ((seleccion-de-flujo numeros) '(5 0 5 120))
        '(5 0 5 120))
(probar "B: ninguna posición"
        ((seleccion-de-flujo numeros) '())
        '())
(probar "C: reemplazar en el medio"
        (primeros 5 (reemplazado-en-flujo numeros 2 'x))
        '(0 1 x 3 4))
(probar "C: reemplazar el primero, sin mirar la cola"
        (cabeza (reemplazado-en-flujo (cons 'a (delay (/ 1 0))) 0 'b))
        'b)
(probar "C: solo esa posición"
        (primeros 7 (reemplazado-en-flujo semaforo 3 'apagado))
        '(verde amarillo rojo apagado amarillo rojo verde))
(probar "C: después del reemplazo, el resto sigue igual"
        (elemento (reemplazado-en-flujo numeros 10 'x) 150)
        150)
(probar "D: la esquina de la tabla, traspuesta"
        (map (lambda (columna) (primeros 3 columna))
             (primeros 3 (traspuesta-de-flujos filas-de-prueba)))
        '((0 10 20) (1 11 21) (2 12 22)))
(probar "D: la columna 5, en la fila 7"
        (elemento (elemento (traspuesta-de-flujos filas-de-prueba) 5) 7)
        75)
(probar "D: trasponer dos veces deja la tabla como estaba"
        (map (lambda (fila) (primeros 4 fila))
             (primeros 3 (traspuesta-de-flujos (traspuesta-de-flujos filas-de-prueba))))
        '((0 1 2 3) (10 11 12 13) (20 21 22 23)))
