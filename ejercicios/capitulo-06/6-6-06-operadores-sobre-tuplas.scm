; fuentes: ML-8.16, ML-8.17
;;; propuesto
; Una función de dos argumentos sin currificar recibe un solo argumento,
; un par, y saca de él las componentes. Escribir, sin currificar:
; - y-de-un-par, que recibe un par de booleanos codificados y devuelve
;   su conjunción;
; - o-de-un-par, que devuelve su disyunción;
; - y-de-una-terna, que recibe tres booleanos guardados en el par
;   anidado ((par a) ((par b) c)) y devuelve su conjunción.
;    (como-booleano (y-de-un-par ((par verdadero) falso)))   ; ⇒ #f
;    (como-booleano (o-de-un-par ((par verdadero) falso)))   ; ⇒ #t

; Del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; Del ejercicio 6-6-02.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

; Del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define y-de-un-par
  ...)

; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define o-de-un-par
  ...)

; firma: (par-codificado-de booleano-codificado (par-codificado-de booleano-codificado booleano-codificado)) -> booleano-codificado
(define y-de-una-terna
  ...)
;;; solucion
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Las componentes salen con los selectores y van a la conjunción
; currificada.
; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define y-de-un-par
  (lambda (p) ((y (izquierda p)) (derecha p))))

; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define o-de-un-par
  (lambda (p) ((o (izquierda p)) (derecha p))))

; La derecha de la terna es un par de dos booleanos: su conjunción ya
; está escrita, y falta la de la izquierda con ella.
; firma: (par-codificado-de booleano-codificado (par-codificado-de booleano-codificado booleano-codificado)) -> booleano-codificado
(define y-de-una-terna
  (lambda (t) ((y (izquierda t)) (y-de-un-par (derecha t)))))
;;; alternativa pasando-el-conectivo
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; El par le aplica el selector a sus dos componentes, y el conectivo
; currificado es un selector: ((y a) b).
; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define y-de-un-par
  (lambda (p) (p y)))

; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define o-de-un-par
  (lambda (p) (p o)))

; La terna recibe un selector que nombra la primera componente y el par
; del resto, y al resto se le pasa y.
; firma: (par-codificado-de booleano-codificado (par-codificado-de booleano-codificado booleano-codificado)) -> booleano-codificado
(define y-de-una-terna
  (lambda (t)
    (t (lambda (a)
         (lambda (resto) ((y a) (resto y)))))))
;;; alternativa descurrificando
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; La versión sin currificar de cualquier función currificada de dos
; argumentos: recibe el par y le pasa sus componentes de a una.
; firma: (a -> (b -> c)) -> ((par-codificado-de a b) -> c)
(define descurrificada
  (lambda (f) (lambda (p) ((f (izquierda p)) (derecha p)))))

; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define y-de-un-par
  (descurrificada y))

; firma: (par-codificado-de booleano-codificado booleano-codificado) -> booleano-codificado
(define o-de-un-par
  (descurrificada o))

; La conjunción de la primera con la conjunción del resto, que es un par.
; firma: (par-codificado-de booleano-codificado (par-codificado-de booleano-codificado booleano-codificado)) -> booleano-codificado
(define y-de-una-terna
  (descurrificada (lambda (a) (lambda (resto) ((y a) (y-de-un-par resto))))))
;;; pruebas
(probar "y-de-un-par de dos verdaderos"
        (como-booleano (y-de-un-par ((par verdadero) verdadero)))
        #t)
(probar "y-de-un-par con algún falso"
        (map (lambda (p) (como-booleano (y-de-un-par p)))
             (list ((par verdadero) falso)
                   ((par falso) verdadero)
                   ((par falso) falso)))
        '(#f #f #f))
(probar "o-de-un-par de dos falsos"
        (como-booleano (o-de-un-par ((par falso) falso)))
        #f)
(probar "o-de-un-par con algún verdadero"
        (map (lambda (p) (como-booleano (o-de-un-par p)))
             (list ((par verdadero) verdadero)
                   ((par verdadero) falso)
                   ((par falso) verdadero)))
        '(#t #t #t))
(probar "o-de-un-par devuelve un booleano que elige"
        (((o-de-un-par ((par falso) verdadero)) 'lluvia) 'sol)
        'lluvia)
(probar "y-de-un-par con un par armado a mano"
        (como-booleano (y-de-un-par (lambda (s) ((s verdadero) falso))))
        #f)
(probar "y-de-una-terna de tres verdaderos"
        (como-booleano
         (y-de-una-terna ((par verdadero) ((par verdadero) verdadero))))
        #t)
(probar "y-de-una-terna con un falso en cada lugar"
        (map (lambda (t) (como-booleano (y-de-una-terna t)))
             (list ((par falso) ((par verdadero) verdadero))
                   ((par verdadero) ((par falso) verdadero))
                   ((par verdadero) ((par verdadero) falso))))
        '(#f #f #f))
(probar "y-de-una-terna devuelve un booleano que elige"
        (((y-de-una-terna ((par verdadero) ((par falso) verdadero))) 'lluvia)
         'sol)
        'sol)
;;; clasificar
; Las ecuaciones del contrato del par (secciones 2.7 y 2.8), con PAR,
; IZQUIERDA y DERECHA codificados como en la sección 6.6. Una ecuación
; M = N se cumple si M y N son convertibles (sección 6.5). m, n, k y p
; son variables, y Ω es (λw.(w w) λw.(w w)).
; opciones: se cumple, no se cumple
"(IZQUIERDA ((PAR m) n)) = m"                              ; ⇒ se cumple
; Es la primera ley, demostrada en la sección con M y N en lugar de m y n.
"(DERECHA ((PAR m) n)) = n"                                ; ⇒ se cumple
; La segunda ley: la reducción del ejercicio 6-6-03.
"((PAR (IZQUIERDA p)) (DERECHA p)) = p, con p una variable"  ; ⇒ no se cumple
; El lado izquierdo se reduce a λs.((s (p VERDADERO)) (p FALSO)), que está en forma normal, y p también. Son dos formas normales distintas: por el teorema de Church-Rosser, no son convertibles.
"((PAR (IZQUIERDA p)) (DERECHA p)) = p, con p = ((PAR m) n)"  ; ⇒ se cumple
; Con un par, la ley del rearmado vale: por las dos primeras leyes, el lado izquierdo es ((PAR m) n), que es p. Los dos lados llegan a λs.((s m) n).
"(IZQUIERDA ((PAR m) Ω)) = m"                              ; ⇒ se cumple
; Ω no tiene forma normal, pero el orden normal nunca lo reduce: el selector lo descarta. La ecuación habla de convertibilidad, y hay una cadena de pasos que llega a m.
"(IZQUIERDA p) = (p VERDADERO), con p una variable"         ; ⇒ se cumple
; Un paso β, para cualquier p: IZQUIERDA solo le pasa VERDADERO a lo que reciba, sea o no un par.
"((PAR m) n) = ((PAR n) m)"                                ; ⇒ no se cumple
; Las formas normales son λs.((s m) n) y λs.((s n) m): distintas, porque m y n son variables distintas. El orden de las componentes importa.
"(IZQUIERDA (IZQUIERDA ((PAR ((PAR m) n)) k))) = m"        ; ⇒ se cumple
; La primera ley dos veces: la izquierda del par de afuera es el par de m y n, y su izquierda es m.
