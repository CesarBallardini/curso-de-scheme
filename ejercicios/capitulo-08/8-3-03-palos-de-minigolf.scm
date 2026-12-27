; fuentes: FRBA-P2020 Minigolfito
;;; propuesto
; Un jugador: (nombre fuerza precision), con la fuerza y la precisión
; como números naturales.
; firma: cadena natural natural -> jugador
(define (crea-jugador nombre fuerza precision)
  (list nombre fuerza precision))

; firma: jugador -> cadena
(define (jugador-nombre j) (car j))
; firma: jugador -> natural
(define (jugador-fuerza j) (cadr j))
; firma: jugador -> natural
(define (jugador-precision j) (caddr j))

; Un tiro: (velocidad precision altura), tres naturales. Un tiro rasante
; tiene altura 0.
; firma: natural natural natural -> tiro
(define (crea-tiro velocidad precision altura)
  (list velocidad precision altura))

; firma: tiro -> natural
(define (tiro-velocidad t) (car t))
; firma: tiro -> natural
(define (tiro-precision t) (cadr t))
; firma: tiro -> natural
(define (tiro-altura t) (caddr t))

; Tres jugadores. Los nombres son inventados.
(define rocio (crea-jugador "Rocío" 10 95))
(define tomas (crea-jugador "Tomás" 25 40))
(define lia (crea-jugador "Lía" 9 62))

; Un palo es una función del jugador al tiro que sale. Dos palos (dados):
; el putter da un tiro lento, rasante y con el doble de la precisión del
; jugador; la madera, uno rápido, alto y con la mitad.
; firma: jugador -> tiro
(define (putter j)
  (crea-tiro 12 (* 2 (jugador-precision j)) 0))

; firma: jugador -> tiro
(define (madera j)
  (crea-tiro 90 (quotient (jugador-precision j) 2) 3))

; Un obstáculo es una función del tiro al tiro que sigue después de
; superarlo, o al símbolo detenido si el tiro no lo supera. Un obstáculo
; (dado): el túnel con rampa lo supera un tiro rasante de precisión
; mayor que 85, que sale con el doble de velocidad, precisión 100 y
; altura 0.
; firma: tiro -> (tiro o simbolo)
(define (tunel-con-rampa t)
  (if (and (= (tiro-altura t) 0) (> (tiro-precision t) 85))
      (crea-tiro (* 2 (tiro-velocidad t)) 100 0)
      'detenido))

; filtrar, de la sección 5.4, plegar-izquierda, de la 5.6, y
; el-mayor-segun, del ejercicio 8-2-01 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (if (null? registros)
      #f
      (plegar-izquierda (lambda (mejor r)
                          (if (> (criterio r) (criterio mejor)) r mejor))
                        (car registros)
                        (cdr registros))))

; A. hierro: recibe n, de 1 a 10, y devuelve el palo «hierro n», que da
;    un tiro de velocidad igual a la fuerza del jugador multiplicada por
;    n, precisión igual al cociente entero de la del jugador dividida por
;    n, y altura n - 3 (0 si n es 3 o menos). palos: la bolsa entera, el
;    putter, la madera y los hierros del 1 al 10, en ese orden.
;    ((hierro 5) tomas) ; ⇒ (125 8 2)
; firma: natural -> (jugador -> tiro)
(define (hierro n)
  ...)

; firma: (lista-de (jugador -> tiro))
(define palos
  ...)

; B. laguna: recibe el largo de una laguna y devuelve el obstáculo. Lo
;    supera un tiro de velocidad mayor que 70 y altura de 1 a 3, que
;    sigue con la misma velocidad y precisión, y con la altura dividida
;    por el largo (cociente entero). hoyo: lo supera un tiro rasante de
;    velocidad de 6 a 25 y precisión de 90 o más, que queda en el hoyo,
;    quieto: (0 0 0).
;    ((laguna 2) (crea-tiro 90 47 3)) ; ⇒ (90 47 1)
;    (hoyo (crea-tiro 30 100 0))      ; ⇒ detenido
; firma: natural -> (tiro -> (tiro o simbolo))
(define (laguna largo)
  ...)

; firma: tiro -> (tiro o simbolo)
(define (hoyo t)
  ...)

; C. palos-utiles: los palos de la lista con los que el jugador supera
;    el obstáculo, en el orden de la lista.
;    (map (lambda (palo) (palo rocio)) (palos-utiles rocio hoyo palos))
;    ; ⇒ ((12 190 0) (10 95 0))
; firma: jugador (tiro -> (tiro o simbolo)) (lista-de (jugador -> tiro))
;        -> (lista-de (jugador -> tiro))
(define (palos-utiles jugador obstaculo palos)
  ...)

; D. tomados-mientras: los primeros elementos de la lista que cumplen el
;    predicado, hasta el primero que no lo cumple.
;    (tomados-mientras even? '(2 8 5 4)) ; ⇒ (2 8)
;    obstaculos-superados: cuántos obstáculos seguidos supera un tiro,
;    desde el primero; cada obstáculo recibe el tiro que dejó el
;    anterior.
;    (obstaculos-superados (putter rocio) (list tunel-con-rampa hoyo)) ; ⇒ 2
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomados-mientras p l)
  ...)

; firma: tiro (lista-de (tiro -> (tiro o simbolo))) -> natural
(define (obstaculos-superados tiro obstaculos)
  ...)

; E. palo-mas-util: el palo con el que el jugador supera más obstáculos
;    seguidos de la lista; si hay varios, el primero de los palos. Se
;    supone que la lista de palos no está vacía.
;    ((palo-mas-util tomas (list (laguna 2) (laguna 3)) palos) tomas)
;    ; ⇒ (90 20 3)
; firma: jugador (lista-de (tiro -> (tiro o simbolo))) (lista-de (jugador -> tiro))
;        -> (jugador -> tiro)
(define (palo-mas-util jugador obstaculos palos)
  ...)
;;; solucion
; Un jugador: (nombre fuerza precision), con la fuerza y la precisión
; como números naturales.
; firma: cadena natural natural -> jugador
(define (crea-jugador nombre fuerza precision)
  (list nombre fuerza precision))

; firma: jugador -> cadena
(define (jugador-nombre j) (car j))
; firma: jugador -> natural
(define (jugador-fuerza j) (cadr j))
; firma: jugador -> natural
(define (jugador-precision j) (caddr j))

; Un tiro: (velocidad precision altura), tres naturales. Un tiro rasante
; tiene altura 0.
; firma: natural natural natural -> tiro
(define (crea-tiro velocidad precision altura)
  (list velocidad precision altura))

; firma: tiro -> natural
(define (tiro-velocidad t) (car t))
; firma: tiro -> natural
(define (tiro-precision t) (cadr t))
; firma: tiro -> natural
(define (tiro-altura t) (caddr t))

; Un palo es una función del jugador al tiro que sale. Dos palos (dados):
; el putter da un tiro lento, rasante y con el doble de la precisión del
; jugador; la madera, uno rápido, alto y con la mitad.
; firma: jugador -> tiro
(define (putter j)
  (crea-tiro 12 (* 2 (jugador-precision j)) 0))

; firma: jugador -> tiro
(define (madera j)
  (crea-tiro 90 (quotient (jugador-precision j) 2) 3))

; Un obstáculo es una función del tiro al tiro que sigue después de
; superarlo, o al símbolo detenido si el tiro no lo supera. Un obstáculo
; (dado): el túnel con rampa lo supera un tiro rasante de precisión
; mayor que 85, que sale con el doble de velocidad, precisión 100 y
; altura 0.
; firma: tiro -> (tiro o simbolo)
(define (tunel-con-rampa t)
  (if (and (= (tiro-altura t) 0) (> (tiro-precision t) 85))
      (crea-tiro (* 2 (tiro-velocidad t)) 100 0)
      'detenido))

; filtrar, de la sección 5.4, plegar-izquierda, de la 5.6, y
; el-mayor-segun, del ejercicio 8-2-01 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (if (null? registros)
      #f
      (plegar-izquierda (lambda (mejor r)
                          (if (> (criterio r) (criterio mejor)) r mejor))
                        (car registros)
                        (cdr registros))))

; Una fábrica de palos: n queda guardado en la lambda.
; firma: natural -> (jugador -> tiro)
(define (hierro n)
  (lambda (j)
    (crea-tiro (* (jugador-fuerza j) n)
               (quotient (jugador-precision j) n)
               (max 0 (- n 3)))))

; firma: (lista-de (jugador -> tiro))
(define palos
  (cons putter (cons madera (map hierro '(1 2 3 4 5 6 7 8 9 10)))))

; firma: natural -> (tiro -> (tiro o simbolo))
(define (laguna largo)
  (lambda (t)
    (if (and (> (tiro-velocidad t) 70)
             (<= 1 (tiro-altura t) 3))
        (crea-tiro (tiro-velocidad t)
                   (tiro-precision t)
                   (quotient (tiro-altura t) largo))
        'detenido)))

; firma: tiro -> (tiro o simbolo)
(define (hoyo t)
  (if (and (<= 6 (tiro-velocidad t) 25)
           (= (tiro-altura t) 0)
           (>= (tiro-precision t) 90))
      (crea-tiro 0 0 0)
      'detenido))

; supera?: si el obstáculo deja pasar el tiro.
; firma: (tiro -> (tiro o simbolo)) tiro -> booleano
(define (supera? obstaculo tiro)
  (not (eq? (obstaculo tiro) 'detenido)))

; firma: jugador (tiro -> (tiro o simbolo)) (lista-de (jugador -> tiro))
;        -> (lista-de (jugador -> tiro))
(define (palos-utiles jugador obstaculo palos)
  (filtrar (lambda (palo) (supera? obstaculo (palo jugador))) palos))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomados-mientras p l)
  (if (or (null? l) (not (p (car l))))
      '()
      (cons (car l) (tomados-mientras p (cdr l)))))

; El tiro cambia de un obstáculo al siguiente, así que la recursión lleva
; el tiro nuevo: no alcanza con preguntar a cada obstáculo por el tiro
; del principio.
; firma: tiro (lista-de (tiro -> (tiro o simbolo))) -> natural
(define (obstaculos-superados tiro obstaculos)
  (if (null? obstaculos)
      0
      (let ((siguiente ((car obstaculos) tiro)))
        (if (eq? siguiente 'detenido)
            0
            (+ 1 (obstaculos-superados siguiente (cdr obstaculos)))))))

; El mayor según la cantidad de obstáculos que supera el tiro del palo:
; el-mayor-segun ya se queda con el primero en un empate.
; firma: jugador (lista-de (tiro -> (tiro o simbolo))) (lista-de (jugador -> tiro))
;        -> (jugador -> tiro)
(define (palo-mas-util jugador obstaculos palos)
  (el-mayor-segun (lambda (palo) (obstaculos-superados (palo jugador) obstaculos))
                  palos))
;;; alternativa con-tomados-mientras
; Un jugador: (nombre fuerza precision), con la fuerza y la precisión
; como números naturales.
; firma: cadena natural natural -> jugador
(define (crea-jugador nombre fuerza precision)
  (list nombre fuerza precision))

; firma: jugador -> cadena
(define (jugador-nombre j) (car j))
; firma: jugador -> natural
(define (jugador-fuerza j) (cadr j))
; firma: jugador -> natural
(define (jugador-precision j) (caddr j))

; Un tiro: (velocidad precision altura), tres naturales. Un tiro rasante
; tiene altura 0.
; firma: natural natural natural -> tiro
(define (crea-tiro velocidad precision altura)
  (list velocidad precision altura))

; firma: tiro -> natural
(define (tiro-velocidad t) (car t))
; firma: tiro -> natural
(define (tiro-precision t) (cadr t))
; firma: tiro -> natural
(define (tiro-altura t) (caddr t))

; Un palo es una función del jugador al tiro que sale. Dos palos (dados):
; el putter da un tiro lento, rasante y con el doble de la precisión del
; jugador; la madera, uno rápido, alto y con la mitad.
; firma: jugador -> tiro
(define (putter j)
  (crea-tiro 12 (* 2 (jugador-precision j)) 0))

; firma: jugador -> tiro
(define (madera j)
  (crea-tiro 90 (quotient (jugador-precision j) 2) 3))

; Un obstáculo es una función del tiro al tiro que sigue después de
; superarlo, o al símbolo detenido si el tiro no lo supera. Un obstáculo
; (dado): el túnel con rampa lo supera un tiro rasante de precisión
; mayor que 85, que sale con el doble de velocidad, precisión 100 y
; altura 0.
; firma: tiro -> (tiro o simbolo)
(define (tunel-con-rampa t)
  (if (and (= (tiro-altura t) 0) (> (tiro-precision t) 85))
      (crea-tiro (* 2 (tiro-velocidad t)) 100 0)
      'detenido))

; filtrar, de la sección 5.4, plegar-izquierda, de la 5.6, y
; el-mayor-segun, del ejercicio 8-2-01 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (if (null? registros)
      #f
      (plegar-izquierda (lambda (mejor r)
                          (if (> (criterio r) (criterio mejor)) r mejor))
                        (car registros)
                        (cdr registros))))

; Una fábrica de palos: n queda guardado en la lambda.
; firma: natural -> (jugador -> tiro)
(define (hierro n)
  (lambda (j)
    (crea-tiro (* (jugador-fuerza j) n)
               (quotient (jugador-precision j) n)
               (max 0 (- n 3)))))

; firma: (lista-de (jugador -> tiro))
(define palos
  (cons putter (cons madera (map hierro '(1 2 3 4 5 6 7 8 9 10)))))

; firma: natural -> (tiro -> (tiro o simbolo))
(define (laguna largo)
  (lambda (t)
    (if (and (> (tiro-velocidad t) 70)
             (<= 1 (tiro-altura t) 3))
        (crea-tiro (tiro-velocidad t)
                   (tiro-precision t)
                   (quotient (tiro-altura t) largo))
        'detenido)))

; firma: tiro -> (tiro o simbolo)
(define (hoyo t)
  (if (and (<= 6 (tiro-velocidad t) 25)
           (= (tiro-altura t) 0)
           (>= (tiro-precision t) 90))
      (crea-tiro 0 0 0)
      'detenido))

; supera?: si el obstáculo deja pasar el tiro.
; firma: (tiro -> (tiro o simbolo)) tiro -> booleano
(define (supera? obstaculo tiro)
  (not (eq? (obstaculo tiro) 'detenido)))

; firma: jugador (tiro -> (tiro o simbolo)) (lista-de (jugador -> tiro))
;        -> (lista-de (jugador -> tiro))
(define (palos-utiles jugador obstaculo palos)
  (filtrar (lambda (palo) (supera? obstaculo (palo jugador))) palos))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomados-mientras p l)
  (if (or (null? l) (not (p (car l))))
      '()
      (cons (car l) (tomados-mientras p (cdr l)))))

; Los resultados de los obstáculos, uno tras otro: cada uno recibe el
; que dejó el anterior, y después de un detenido todos son detenido.
; firma: tiro (lista-de (tiro -> (tiro o simbolo))) -> (lista-de (tiro o simbolo))
(define (resultados tiro obstaculos)
  (if (null? obstaculos)
      '()
      (let ((siguiente (if (eq? tiro 'detenido)
                           'detenido
                           ((car obstaculos) tiro))))
        (cons siguiente (resultados siguiente (cdr obstaculos))))))

; Los obstáculos superados son los resultados del principio que no son
; detenido.
; firma: tiro (lista-de (tiro -> (tiro o simbolo))) -> natural
(define (obstaculos-superados tiro obstaculos)
  (length (tomados-mientras (lambda (r) (not (eq? r 'detenido)))
                            (resultados tiro obstaculos))))

; El mayor según la cantidad de obstáculos que supera el tiro del palo:
; el-mayor-segun ya se queda con el primero en un empate.
; firma: jugador (lista-de (tiro -> (tiro o simbolo))) (lista-de (jugador -> tiro))
;        -> (jugador -> tiro)
(define (palo-mas-util jugador obstaculos palos)
  (el-mayor-segun (lambda (palo) (obstaculos-superados (palo jugador) obstaculos))
                  palos))
;;; alternativa mas-util-recursivo
; Un jugador: (nombre fuerza precision), con la fuerza y la precisión
; como números naturales.
; firma: cadena natural natural -> jugador
(define (crea-jugador nombre fuerza precision)
  (list nombre fuerza precision))

; firma: jugador -> cadena
(define (jugador-nombre j) (car j))
; firma: jugador -> natural
(define (jugador-fuerza j) (cadr j))
; firma: jugador -> natural
(define (jugador-precision j) (caddr j))

; Un tiro: (velocidad precision altura), tres naturales. Un tiro rasante
; tiene altura 0.
; firma: natural natural natural -> tiro
(define (crea-tiro velocidad precision altura)
  (list velocidad precision altura))

; firma: tiro -> natural
(define (tiro-velocidad t) (car t))
; firma: tiro -> natural
(define (tiro-precision t) (cadr t))
; firma: tiro -> natural
(define (tiro-altura t) (caddr t))

; Un palo es una función del jugador al tiro que sale. Dos palos (dados):
; el putter da un tiro lento, rasante y con el doble de la precisión del
; jugador; la madera, uno rápido, alto y con la mitad.
; firma: jugador -> tiro
(define (putter j)
  (crea-tiro 12 (* 2 (jugador-precision j)) 0))

; firma: jugador -> tiro
(define (madera j)
  (crea-tiro 90 (quotient (jugador-precision j) 2) 3))

; Un obstáculo es una función del tiro al tiro que sigue después de
; superarlo, o al símbolo detenido si el tiro no lo supera. Un obstáculo
; (dado): el túnel con rampa lo supera un tiro rasante de precisión
; mayor que 85, que sale con el doble de velocidad, precisión 100 y
; altura 0.
; firma: tiro -> (tiro o simbolo)
(define (tunel-con-rampa t)
  (if (and (= (tiro-altura t) 0) (> (tiro-precision t) 85))
      (crea-tiro (* 2 (tiro-velocidad t)) 100 0)
      'detenido))

; filtrar, de la sección 5.4, plegar-izquierda, de la 5.6, y
; el-mayor-segun, del ejercicio 8-2-01 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (if (null? registros)
      #f
      (plegar-izquierda (lambda (mejor r)
                          (if (> (criterio r) (criterio mejor)) r mejor))
                        (car registros)
                        (cdr registros))))

; Una fábrica de palos: n queda guardado en la lambda.
; firma: natural -> (jugador -> tiro)
(define (hierro n)
  (lambda (j)
    (crea-tiro (* (jugador-fuerza j) n)
               (quotient (jugador-precision j) n)
               (max 0 (- n 3)))))

; firma: (lista-de (jugador -> tiro))
(define palos
  (cons putter (cons madera (map hierro '(1 2 3 4 5 6 7 8 9 10)))))

; firma: natural -> (tiro -> (tiro o simbolo))
(define (laguna largo)
  (lambda (t)
    (if (and (> (tiro-velocidad t) 70)
             (<= 1 (tiro-altura t) 3))
        (crea-tiro (tiro-velocidad t)
                   (tiro-precision t)
                   (quotient (tiro-altura t) largo))
        'detenido)))

; firma: tiro -> (tiro o simbolo)
(define (hoyo t)
  (if (and (<= 6 (tiro-velocidad t) 25)
           (= (tiro-altura t) 0)
           (>= (tiro-precision t) 90))
      (crea-tiro 0 0 0)
      'detenido))

; supera?: si el obstáculo deja pasar el tiro.
; firma: (tiro -> (tiro o simbolo)) tiro -> booleano
(define (supera? obstaculo tiro)
  (not (eq? (obstaculo tiro) 'detenido)))

; firma: jugador (tiro -> (tiro o simbolo)) (lista-de (jugador -> tiro))
;        -> (lista-de (jugador -> tiro))
(define (palos-utiles jugador obstaculo palos)
  (filtrar (lambda (palo) (supera? obstaculo (palo jugador))) palos))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomados-mientras p l)
  (if (or (null? l) (not (p (car l))))
      '()
      (cons (car l) (tomados-mientras p (cdr l)))))

; El tiro cambia de un obstáculo al siguiente, así que la recursión lleva
; el tiro nuevo: no alcanza con preguntar a cada obstáculo por el tiro
; del principio.
; firma: tiro (lista-de (tiro -> (tiro o simbolo))) -> natural
(define (obstaculos-superados tiro obstaculos)
  (if (null? obstaculos)
      0
      (let ((siguiente ((car obstaculos) tiro)))
        (if (eq? siguiente 'detenido)
            0
            (+ 1 (obstaculos-superados siguiente (cdr obstaculos)))))))

; Con recursión, sin el-mayor-segun: el mejor del resto se compara con
; el primero, que gana los empates (>=).
; firma: jugador (lista-de (tiro -> (tiro o simbolo))) (lista-de (jugador -> tiro))
;        -> (jugador -> tiro)
(define (palo-mas-util jugador obstaculos palos)
  (if (null? (cdr palos))
      (car palos)
      (let ((del-resto (palo-mas-util jugador obstaculos (cdr palos))))
        (if (>= (obstaculos-superados ((car palos) jugador) obstaculos)
                (obstaculos-superados (del-resto jugador) obstaculos))
            (car palos)
            del-resto))))
;;; pruebas
(define rocio (crea-jugador "Rocío" 10 95))
(define tomas (crea-jugador "Tomás" 25 40))
(define lia (crea-jugador "Lía" 9 62))
(define bruno (crea-jugador "Bruno" 15 88))
(define eva (crea-jugador "Eva" 6 100))
(probar "hierro devuelve un procedimiento" (procedure? (hierro 3)) #t)
(probar "laguna devuelve un procedimiento" (procedure? (laguna 2)) #t)
(probar "hierro 1 con rocio" ((hierro 1) rocio) (crea-tiro 10 95 0))
(probar "hierro 3 con rocio" ((hierro 3) rocio) (crea-tiro 30 31 0))
(probar "hierro 5 con tomas" ((hierro 5) tomas) (crea-tiro 125 8 2))
(probar "hierro 7 con lia" ((hierro 7) lia) (crea-tiro 63 8 4))
(probar "hierro 10 con bruno" ((hierro 10) bruno) (crea-tiro 150 8 7))
(probar "hierro 4 con eva" ((hierro 4) eva) (crea-tiro 24 25 1))
(probar "la bolsa tiene 12 palos" (length palos) 12)
(probar "los tiros de toda la bolsa con rocio" (map (lambda (palo) (palo rocio)) palos) (list (crea-tiro 12 190 0) (crea-tiro 90 47 3) (crea-tiro 10 95 0) (crea-tiro 20 47 0) (crea-tiro 30 31 0) (crea-tiro 40 23 1) (crea-tiro 50 19 2) (crea-tiro 60 15 3) (crea-tiro 70 13 4) (crea-tiro 80 11 5) (crea-tiro 90 10 6) (crea-tiro 100 9 7)))
(probar "los tiros de toda la bolsa con eva" (map (lambda (palo) (palo eva)) palos) (list (crea-tiro 12 200 0) (crea-tiro 90 50 3) (crea-tiro 6 100 0) (crea-tiro 12 50 0) (crea-tiro 18 33 0) (crea-tiro 24 25 1) (crea-tiro 30 20 2) (crea-tiro 36 16 3) (crea-tiro 42 14 4) (crea-tiro 48 12 5) (crea-tiro 54 11 6) (crea-tiro 60 10 7)))
(probar "laguna 2 con el tiro (90, 47, 3)" ((laguna 2) (crea-tiro 90 47 3)) (crea-tiro 90 47 1))
(probar "laguna 3 con el tiro (90, 47, 1)" ((laguna 3) (crea-tiro 90 47 1)) (crea-tiro 90 47 0))
(probar "laguna 1 con el tiro (71, 10, 2)" ((laguna 1) (crea-tiro 71 10 2)) (crea-tiro 71 10 2))
(probar "laguna 2 con el tiro (70, 10, 2)" ((laguna 2) (crea-tiro 70 10 2)) 'detenido)
(probar "laguna 2 con el tiro (90, 47, 4)" ((laguna 2) (crea-tiro 90 47 4)) 'detenido)
(probar "laguna 2 con el tiro (90, 47, 0)" ((laguna 2) (crea-tiro 90 47 0)) 'detenido)
(probar "laguna 2 con el tiro (125, 8, 2)" ((laguna 2) (crea-tiro 125 8 2)) (crea-tiro 125 8 1))
(probar "hoyo con el tiro (24, 100, 0)" (hoyo (crea-tiro 24 100 0)) (crea-tiro 0 0 0))
(probar "hoyo con el tiro (25, 90, 0)" (hoyo (crea-tiro 25 90 0)) (crea-tiro 0 0 0))
(probar "hoyo con el tiro (6, 95, 0)" (hoyo (crea-tiro 6 95 0)) (crea-tiro 0 0 0))
(probar "hoyo con el tiro (5, 95, 0)" (hoyo (crea-tiro 5 95 0)) 'detenido)
(probar "hoyo con el tiro (26, 100, 0)" (hoyo (crea-tiro 26 100 0)) 'detenido)
(probar "hoyo con el tiro (12, 89, 0)" (hoyo (crea-tiro 12 89 0)) 'detenido)
(probar "hoyo con el tiro (12, 100, 1)" (hoyo (crea-tiro 12 100 1)) 'detenido)
(probar "palos-utiles de rocio para tunel-con-rampa" (map (lambda (palo) (palo rocio)) (palos-utiles rocio tunel-con-rampa palos)) (list (crea-tiro 12 190 0) (crea-tiro 10 95 0)))
(probar "palos-utiles de rocio para (laguna 2)" (map (lambda (palo) (palo rocio)) (palos-utiles rocio (laguna 2) palos)) (list (crea-tiro 90 47 3)))
(probar "palos-utiles de rocio para hoyo" (map (lambda (palo) (palo rocio)) (palos-utiles rocio hoyo palos)) (list (crea-tiro 12 190 0) (crea-tiro 10 95 0)))
(probar "palos-utiles de tomas para tunel-con-rampa" (map (lambda (palo) (palo tomas)) (palos-utiles tomas tunel-con-rampa palos)) '())
(probar "palos-utiles de tomas para (laguna 2)" (map (lambda (palo) (palo tomas)) (palos-utiles tomas (laguna 2) palos)) (list (crea-tiro 90 20 3) (crea-tiro 100 10 1) (crea-tiro 125 8 2) (crea-tiro 150 6 3)))
(probar "palos-utiles de tomas para hoyo" (map (lambda (palo) (palo tomas)) (palos-utiles tomas hoyo palos)) '())
(probar "palos-utiles de lia para tunel-con-rampa" (map (lambda (palo) (palo lia)) (palos-utiles lia tunel-con-rampa palos)) (list (crea-tiro 12 124 0)))
(probar "palos-utiles de lia para (laguna 2)" (map (lambda (palo) (palo lia)) (palos-utiles lia (laguna 2) palos)) (list (crea-tiro 90 31 3)))
(probar "palos-utiles de lia para hoyo" (map (lambda (palo) (palo lia)) (palos-utiles lia hoyo palos)) (list (crea-tiro 12 124 0)))
(probar "palos-utiles de bruno para tunel-con-rampa" (map (lambda (palo) (palo bruno)) (palos-utiles bruno tunel-con-rampa palos)) (list (crea-tiro 12 176 0) (crea-tiro 15 88 0)))
(probar "palos-utiles de bruno para (laguna 2)" (map (lambda (palo) (palo bruno)) (palos-utiles bruno (laguna 2) palos)) (list (crea-tiro 90 44 3) (crea-tiro 75 17 2) (crea-tiro 90 14 3)))
(probar "palos-utiles de bruno para hoyo" (map (lambda (palo) (palo bruno)) (palos-utiles bruno hoyo palos)) (list (crea-tiro 12 176 0)))
(probar "palos-utiles de eva para tunel-con-rampa" (map (lambda (palo) (palo eva)) (palos-utiles eva tunel-con-rampa palos)) (list (crea-tiro 12 200 0) (crea-tiro 6 100 0)))
(probar "palos-utiles de eva para (laguna 2)" (map (lambda (palo) (palo eva)) (palos-utiles eva (laguna 2) palos)) (list (crea-tiro 90 50 3)))
(probar "palos-utiles de eva para hoyo" (map (lambda (palo) (palo eva)) (palos-utiles eva hoyo palos)) (list (crea-tiro 12 200 0) (crea-tiro 6 100 0)))
(probar "palos-utiles de una bolsa vacía" (palos-utiles rocio hoyo '()) '())
(probar "tomados-mientras" (tomados-mientras even? '(2 8 5 4)) '(2 8))
(probar "tomados-mientras cuando el primero no cumple" (tomados-mientras even? '(3 8 4)) '())
(probar "tomados-mientras cuando todos cumplen" (tomados-mientras even? '(2 8 4)) '(2 8 4))
(probar "tomados-mientras de la lista vacía" (tomados-mientras even? '()) '())
(probar "tomados-mientras con símbolos" (tomados-mientras symbol? '(a b 3 c)) '(a b))
(probar "obstaculos-superados por el putter de Rocío en (list tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 12 190 0) (list tunel-con-rampa hoyo)) 2)
(probar "obstaculos-superados por el putter de Rocío en (list (laguna 2) (laguna 3) tunel-con-rampa)" (obstaculos-superados (crea-tiro 12 190 0) (list (laguna 2) (laguna 3) tunel-con-rampa)) 0)
(probar "obstaculos-superados por el putter de Rocío en (list tunel-con-rampa tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 12 190 0) (list tunel-con-rampa tunel-con-rampa hoyo)) 2)
(probar "obstaculos-superados por el putter de Rocío en (list (laguna 2) (laguna 2) hoyo)" (obstaculos-superados (crea-tiro 12 190 0) (list (laguna 2) (laguna 2) hoyo)) 0)
(probar "obstaculos-superados por el putter de Rocío en (list hoyo tunel-con-rampa)" (obstaculos-superados (crea-tiro 12 190 0) (list hoyo tunel-con-rampa)) 1)
(probar "obstaculos-superados por el putter de Rocío en (list (laguna 1) (laguna 1) (laguna 1))" (obstaculos-superados (crea-tiro 12 190 0) (list (laguna 1) (laguna 1) (laguna 1))) 0)
(probar "obstaculos-superados por la madera de Rocío en (list tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 90 47 3) (list tunel-con-rampa hoyo)) 0)
(probar "obstaculos-superados por la madera de Rocío en (list (laguna 2) (laguna 3) tunel-con-rampa)" (obstaculos-superados (crea-tiro 90 47 3) (list (laguna 2) (laguna 3) tunel-con-rampa)) 2)
(probar "obstaculos-superados por la madera de Rocío en (list tunel-con-rampa tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 90 47 3) (list tunel-con-rampa tunel-con-rampa hoyo)) 0)
(probar "obstaculos-superados por la madera de Rocío en (list (laguna 2) (laguna 2) hoyo)" (obstaculos-superados (crea-tiro 90 47 3) (list (laguna 2) (laguna 2) hoyo)) 2)
(probar "obstaculos-superados por la madera de Rocío en (list hoyo tunel-con-rampa)" (obstaculos-superados (crea-tiro 90 47 3) (list hoyo tunel-con-rampa)) 0)
(probar "obstaculos-superados por la madera de Rocío en (list (laguna 1) (laguna 1) (laguna 1))" (obstaculos-superados (crea-tiro 90 47 3) (list (laguna 1) (laguna 1) (laguna 1))) 3)
(probar "obstaculos-superados por el hierro 1 de Eva en (list tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 6 100 0) (list tunel-con-rampa hoyo)) 2)
(probar "obstaculos-superados por el hierro 1 de Eva en (list (laguna 2) (laguna 3) tunel-con-rampa)" (obstaculos-superados (crea-tiro 6 100 0) (list (laguna 2) (laguna 3) tunel-con-rampa)) 0)
(probar "obstaculos-superados por el hierro 1 de Eva en (list tunel-con-rampa tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 6 100 0) (list tunel-con-rampa tunel-con-rampa hoyo)) 3)
(probar "obstaculos-superados por el hierro 1 de Eva en (list (laguna 2) (laguna 2) hoyo)" (obstaculos-superados (crea-tiro 6 100 0) (list (laguna 2) (laguna 2) hoyo)) 0)
(probar "obstaculos-superados por el hierro 1 de Eva en (list hoyo tunel-con-rampa)" (obstaculos-superados (crea-tiro 6 100 0) (list hoyo tunel-con-rampa)) 1)
(probar "obstaculos-superados por el hierro 1 de Eva en (list (laguna 1) (laguna 1) (laguna 1))" (obstaculos-superados (crea-tiro 6 100 0) (list (laguna 1) (laguna 1) (laguna 1))) 0)
(probar "obstaculos-superados por el hierro 5 de Tomás en (list tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 125 8 2) (list tunel-con-rampa hoyo)) 0)
(probar "obstaculos-superados por el hierro 5 de Tomás en (list (laguna 2) (laguna 3) tunel-con-rampa)" (obstaculos-superados (crea-tiro 125 8 2) (list (laguna 2) (laguna 3) tunel-con-rampa)) 2)
(probar "obstaculos-superados por el hierro 5 de Tomás en (list tunel-con-rampa tunel-con-rampa hoyo)" (obstaculos-superados (crea-tiro 125 8 2) (list tunel-con-rampa tunel-con-rampa hoyo)) 0)
(probar "obstaculos-superados por el hierro 5 de Tomás en (list (laguna 2) (laguna 2) hoyo)" (obstaculos-superados (crea-tiro 125 8 2) (list (laguna 2) (laguna 2) hoyo)) 2)
(probar "obstaculos-superados por el hierro 5 de Tomás en (list hoyo tunel-con-rampa)" (obstaculos-superados (crea-tiro 125 8 2) (list hoyo tunel-con-rampa)) 0)
(probar "obstaculos-superados por el hierro 5 de Tomás en (list (laguna 1) (laguna 1) (laguna 1))" (obstaculos-superados (crea-tiro 125 8 2) (list (laguna 1) (laguna 1) (laguna 1))) 3)
(probar "obstaculos-superados sin obstáculos" (obstaculos-superados (crea-tiro 12 190 0) '()) 0)
(probar "palo-mas-util devuelve un procedimiento" (procedure? (palo-mas-util rocio (list tunel-con-rampa hoyo) palos)) #t)
(probar "palo-mas-util de rocio en (list tunel-con-rampa hoyo)" ((palo-mas-util rocio (list tunel-con-rampa hoyo) palos) rocio) (crea-tiro 12 190 0))
(probar "palo-mas-util de rocio en (list (laguna 2) (laguna 3) tunel-con-rampa)" ((palo-mas-util rocio (list (laguna 2) (laguna 3) tunel-con-rampa) palos) rocio) (crea-tiro 90 47 3))
(probar "palo-mas-util de rocio en (list tunel-con-rampa tunel-con-rampa hoyo)" ((palo-mas-util rocio (list tunel-con-rampa tunel-con-rampa hoyo) palos) rocio) (crea-tiro 12 190 0))
(probar "palo-mas-util de rocio en (list (laguna 2) (laguna 2) hoyo)" ((palo-mas-util rocio (list (laguna 2) (laguna 2) hoyo) palos) rocio) (crea-tiro 90 47 3))
(probar "palo-mas-util de rocio en (list hoyo tunel-con-rampa)" ((palo-mas-util rocio (list hoyo tunel-con-rampa) palos) rocio) (crea-tiro 12 190 0))
(probar "palo-mas-util de rocio en (list (laguna 1) (laguna 1) (laguna 1))" ((palo-mas-util rocio (list (laguna 1) (laguna 1) (laguna 1)) palos) rocio) (crea-tiro 90 47 3))
(probar "palo-mas-util de tomas en (list tunel-con-rampa hoyo)" ((palo-mas-util tomas (list tunel-con-rampa hoyo) palos) tomas) (crea-tiro 12 80 0))
(probar "palo-mas-util de tomas en (list (laguna 2) (laguna 3) tunel-con-rampa)" ((palo-mas-util tomas (list (laguna 2) (laguna 3) tunel-con-rampa) palos) tomas) (crea-tiro 90 20 3))
(probar "palo-mas-util de tomas en (list tunel-con-rampa tunel-con-rampa hoyo)" ((palo-mas-util tomas (list tunel-con-rampa tunel-con-rampa hoyo) palos) tomas) (crea-tiro 12 80 0))
(probar "palo-mas-util de tomas en (list (laguna 2) (laguna 2) hoyo)" ((palo-mas-util tomas (list (laguna 2) (laguna 2) hoyo) palos) tomas) (crea-tiro 90 20 3))
(probar "palo-mas-util de tomas en (list hoyo tunel-con-rampa)" ((palo-mas-util tomas (list hoyo tunel-con-rampa) palos) tomas) (crea-tiro 12 80 0))
(probar "palo-mas-util de tomas en (list (laguna 1) (laguna 1) (laguna 1))" ((palo-mas-util tomas (list (laguna 1) (laguna 1) (laguna 1)) palos) tomas) (crea-tiro 90 20 3))
(probar "palo-mas-util de lia en (list tunel-con-rampa hoyo)" ((palo-mas-util lia (list tunel-con-rampa hoyo) palos) lia) (crea-tiro 12 124 0))
(probar "palo-mas-util de lia en (list (laguna 2) (laguna 3) tunel-con-rampa)" ((palo-mas-util lia (list (laguna 2) (laguna 3) tunel-con-rampa) palos) lia) (crea-tiro 90 31 3))
(probar "palo-mas-util de lia en (list tunel-con-rampa tunel-con-rampa hoyo)" ((palo-mas-util lia (list tunel-con-rampa tunel-con-rampa hoyo) palos) lia) (crea-tiro 12 124 0))
(probar "palo-mas-util de lia en (list (laguna 2) (laguna 2) hoyo)" ((palo-mas-util lia (list (laguna 2) (laguna 2) hoyo) palos) lia) (crea-tiro 90 31 3))
(probar "palo-mas-util de lia en (list hoyo tunel-con-rampa)" ((palo-mas-util lia (list hoyo tunel-con-rampa) palos) lia) (crea-tiro 12 124 0))
(probar "palo-mas-util de lia en (list (laguna 1) (laguna 1) (laguna 1))" ((palo-mas-util lia (list (laguna 1) (laguna 1) (laguna 1)) palos) lia) (crea-tiro 90 31 3))
(probar "palo-mas-util de bruno en (list tunel-con-rampa hoyo)" ((palo-mas-util bruno (list tunel-con-rampa hoyo) palos) bruno) (crea-tiro 12 176 0))
(probar "palo-mas-util de bruno en (list (laguna 2) (laguna 3) tunel-con-rampa)" ((palo-mas-util bruno (list (laguna 2) (laguna 3) tunel-con-rampa) palos) bruno) (crea-tiro 90 44 3))
(probar "palo-mas-util de bruno en (list tunel-con-rampa tunel-con-rampa hoyo)" ((palo-mas-util bruno (list tunel-con-rampa tunel-con-rampa hoyo) palos) bruno) (crea-tiro 12 176 0))
(probar "palo-mas-util de bruno en (list (laguna 2) (laguna 2) hoyo)" ((palo-mas-util bruno (list (laguna 2) (laguna 2) hoyo) palos) bruno) (crea-tiro 90 44 3))
(probar "palo-mas-util de bruno en (list hoyo tunel-con-rampa)" ((palo-mas-util bruno (list hoyo tunel-con-rampa) palos) bruno) (crea-tiro 12 176 0))
(probar "palo-mas-util de bruno en (list (laguna 1) (laguna 1) (laguna 1))" ((palo-mas-util bruno (list (laguna 1) (laguna 1) (laguna 1)) palos) bruno) (crea-tiro 90 44 3))
(probar "palo-mas-util de eva en (list tunel-con-rampa hoyo)" ((palo-mas-util eva (list tunel-con-rampa hoyo) palos) eva) (crea-tiro 12 200 0))
(probar "palo-mas-util de eva en (list (laguna 2) (laguna 3) tunel-con-rampa)" ((palo-mas-util eva (list (laguna 2) (laguna 3) tunel-con-rampa) palos) eva) (crea-tiro 90 50 3))
(probar "palo-mas-util de eva en (list tunel-con-rampa tunel-con-rampa hoyo)" ((palo-mas-util eva (list tunel-con-rampa tunel-con-rampa hoyo) palos) eva) (crea-tiro 6 100 0))
(probar "palo-mas-util de eva en (list (laguna 2) (laguna 2) hoyo)" ((palo-mas-util eva (list (laguna 2) (laguna 2) hoyo) palos) eva) (crea-tiro 90 50 3))
(probar "palo-mas-util de eva en (list hoyo tunel-con-rampa)" ((palo-mas-util eva (list hoyo tunel-con-rampa) palos) eva) (crea-tiro 12 200 0))
(probar "palo-mas-util de eva en (list (laguna 1) (laguna 1) (laguna 1))" ((palo-mas-util eva (list (laguna 1) (laguna 1) (laguna 1)) palos) eva) (crea-tiro 90 50 3))
(probar "palo-mas-util entre los hierros, con un empate" ((palo-mas-util tomas (list (laguna 2) (laguna 3) tunel-con-rampa) (map hierro '(1 2 3 4 5 6 7 8 9 10))) tomas) (crea-tiro 125 8 2))
(probar "palo-mas-util con un solo palo" ((palo-mas-util lia (list hoyo) (list madera)) lia) (crea-tiro 90 31 3))
