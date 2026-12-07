; fuentes: C211-24-lab11
;;; propuesto
; Una tortuga lleva un lápiz: un avance la mueve hacia adelante y dibuja,
; un giro la hace girar sin moverse, y una bifurcación hace nacer una
; tortuga hija, que sale del mismo lugar con el mismo rumbo, hace su
; propio recorrido, y deja a la madre donde estaba. Escribir:
; A. largo-de-paso y largo-de-recorrido, la suma de las distancias que
;    dibujan todas las tortugas;
; B. paso-agrandado y recorrido-agrandado, el mismo dibujo k veces más
;    grande: las distancias por k, los ángulos iguales;
; C. irradiado, que recibe n, unos grados y un recorrido, y devuelve el
;    recorrido de n tortugas hijas que hacen ese recorrido, con un giro
;    de esos grados después de cada una;
; D. segmentos-de-recorrido, que recibe un recorrido con giros múltiplos
;    de 90, el punto de partida y el rumbo, y devuelve los segmentos que
;    se dibujan, en orden: los de una hija antes que los de su madre.
; (largo-de-recorrido y-griega)                         ; ⇒ 150
; (segmentos-de-recorrido te (crea-punto 0 0) 90)
;   ; ⇒ ((segmento (punto 0 0) (punto 0 4))
;   ;    (segmento (punto 0 4) (punto -2 4))
;   ;    (segmento (punto 0 4) (punto 2 4)))

; Un paso es una de tres variantes: (avance distancia), (giro grados) o
; (bifurcacion recorrido). Un recorrido es una lista de pasos. Un giro
; positivo es hacia la izquierda.
; firma: numero -> paso
(define (crea-avance distancia)
  (list 'avance distancia))

; firma: paso -> numero
(define (avance-distancia p)
  (cadr p))

; firma: a -> booleano
(define (avance? x)
  (and (pair? x) (eq? (car x) 'avance)))

; firma: entero -> paso
(define (crea-giro grados)
  (list 'giro grados))

; firma: paso -> entero
(define (giro-grados p)
  (cadr p))

; firma: a -> booleano
(define (giro? x)
  (and (pair? x) (eq? (car x) 'giro)))

; firma: (lista-de paso) -> paso
(define (crea-bifurcacion recorrido)
  (list 'bifurcacion recorrido))

; firma: paso -> (lista-de paso)
(define (bifurcacion-recorrido p)
  (cadr p))

; firma: a -> booleano
(define (bifurcacion? x)
  (and (pair? x) (eq? (car x) 'bifurcacion)))

; Puntos y segmentos, de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; El punto al que se llega avanzando d desde p, con el rumbo dado en
; grados: 0 mira a la derecha, 90 hacia arriba. Solo para múltiplos de
; 90, para que las coordenadas sigan siendo exactas.
; firma: punto numero entero -> punto
(define (punto-avanzado p d rumbo)
  (let ((r (modulo rumbo 360)))
    (cond ((= r 0) (crea-punto (+ (punto-x p) d) (punto-y p)))
          ((= r 90) (crea-punto (punto-x p) (+ (punto-y p) d)))
          ((= r 180) (crea-punto (- (punto-x p) d) (punto-y p)))
          (else (crea-punto (punto-x p) (- (punto-y p) d))))))

; Una Y: el tronco, una tortuga hija que sale a la izquierda, y la madre
; que sigue a la derecha.
(define y-griega
  (list (crea-avance 50)
        (crea-bifurcacion (list (crea-giro 30) (crea-avance 50)))
        (crea-giro -30)
        (crea-avance 50)))

; Una T, con giros de 90 grados.
(define te
  (list (crea-avance 4)
        (crea-bifurcacion (list (crea-giro 90) (crea-avance 2)))
        (crea-giro -90)
        (crea-avance 2)))

; firma: paso -> numero
(define (largo-de-paso p)
  ...)

; firma: (lista-de paso) -> numero
(define (largo-de-recorrido r)
  ...)

; firma: numero paso -> paso
(define (paso-agrandado k p)
  ...)

; firma: numero (lista-de paso) -> (lista-de paso)
(define (recorrido-agrandado k r)
  ...)

; firma: natural entero (lista-de paso) -> (lista-de paso)
(define (irradiado n grados r)
  ...)

; firma: (lista-de paso) punto entero -> (lista-de segmento)
(define (segmentos-de-recorrido r p rumbo)
  ...)
;;; solucion
; Un paso es una de tres variantes: (avance distancia), (giro grados) o
; (bifurcacion recorrido). Un recorrido es una lista de pasos. Un giro
; positivo es hacia la izquierda.
; firma: numero -> paso
(define (crea-avance distancia)
  (list 'avance distancia))

; firma: paso -> numero
(define (avance-distancia p)
  (cadr p))

; firma: a -> booleano
(define (avance? x)
  (and (pair? x) (eq? (car x) 'avance)))

; firma: entero -> paso
(define (crea-giro grados)
  (list 'giro grados))

; firma: paso -> entero
(define (giro-grados p)
  (cadr p))

; firma: a -> booleano
(define (giro? x)
  (and (pair? x) (eq? (car x) 'giro)))

; firma: (lista-de paso) -> paso
(define (crea-bifurcacion recorrido)
  (list 'bifurcacion recorrido))

; firma: paso -> (lista-de paso)
(define (bifurcacion-recorrido p)
  (cadr p))

; firma: a -> booleano
(define (bifurcacion? x)
  (and (pair? x) (eq? (car x) 'bifurcacion)))

; Puntos y segmentos, de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; El punto al que se llega avanzando d desde p, con el rumbo dado en
; grados: 0 mira a la derecha, 90 hacia arriba. Solo para múltiplos de
; 90, para que las coordenadas sigan siendo exactas.
; firma: punto numero entero -> punto
(define (punto-avanzado p d rumbo)
  (let ((r (modulo rumbo 360)))
    (cond ((= r 0) (crea-punto (+ (punto-x p) d) (punto-y p)))
          ((= r 90) (crea-punto (punto-x p) (+ (punto-y p) d)))
          ((= r 180) (crea-punto (- (punto-x p) d) (punto-y p)))
          (else (crea-punto (punto-x p) (- (punto-y p) d))))))

; Una Y: el tronco, una tortuga hija que sale a la izquierda, y la madre
; que sigue a la derecha.
(define y-griega
  (list (crea-avance 50)
        (crea-bifurcacion (list (crea-giro 30) (crea-avance 50)))
        (crea-giro -30)
        (crea-avance 50)))

; Una T, con giros de 90 grados.
(define te
  (list (crea-avance 4)
        (crea-bifurcacion (list (crea-giro 90) (crea-avance 2)))
        (crea-giro -90)
        (crea-avance 2)))

; Un paso, según su variante; una bifurcación mide lo que dibuja la hija.
; firma: paso -> numero
(define (largo-de-paso p)
  (cond ((avance? p) (avance-distancia p))
        ((giro? p) 0)
        (else (largo-de-recorrido (bifurcacion-recorrido p)))))

; firma: (lista-de paso) -> numero
(define (largo-de-recorrido r)
  (if (null? r)
      0
      (+ (largo-de-paso (car r))
         (largo-de-recorrido (cdr r)))))

; Un paso nuevo, de la misma variante.
; firma: numero paso -> paso
(define (paso-agrandado k p)
  (cond ((avance? p) (crea-avance (* k (avance-distancia p))))
        ((giro? p) p)
        (else (crea-bifurcacion
               (recorrido-agrandado k (bifurcacion-recorrido p))))))

; firma: numero (lista-de paso) -> (lista-de paso)
(define (recorrido-agrandado k r)
  (if (null? r)
      '()
      (cons (paso-agrandado k (car r))
            (recorrido-agrandado k (cdr r)))))

; Una recursión sobre n: una hija y un giro, y después las otras n - 1.
; firma: natural entero (lista-de paso) -> (lista-de paso)
(define (irradiado n grados r)
  (if (= n 0)
      '()
      (cons (crea-bifurcacion r)
            (cons (crea-giro grados)
                  (irradiado (- n 1) grados r)))))

; El lugar y el rumbo de la tortuga viajan como parámetros: un avance
; cambia el lugar, un giro el rumbo, y una bifurcación no cambia nada
; para la madre, que sigue desde el mismo lugar.
; firma: (lista-de paso) punto entero -> (lista-de segmento)
(define (segmentos-de-recorrido r p rumbo)
  (cond ((null? r) '())
        ((avance? (car r))
         (let ((fin (punto-avanzado p (avance-distancia (car r)) rumbo)))
           (cons (crea-segmento p fin)
                 (segmentos-de-recorrido (cdr r) fin rumbo))))
        ((giro? (car r))
         (segmentos-de-recorrido (cdr r) p (+ rumbo (giro-grados (car r)))))
        (else
         (append (segmentos-de-recorrido (bifurcacion-recorrido (car r)) p rumbo)
                 (segmentos-de-recorrido (cdr r) p rumbo)))))
;;; alternativa con-tortuga
; Un paso es una de tres variantes: (avance distancia), (giro grados) o
; (bifurcacion recorrido). Un recorrido es una lista de pasos. Un giro
; positivo es hacia la izquierda.
; firma: numero -> paso
(define (crea-avance distancia)
  (list 'avance distancia))

; firma: paso -> numero
(define (avance-distancia p)
  (cadr p))

; firma: a -> booleano
(define (avance? x)
  (and (pair? x) (eq? (car x) 'avance)))

; firma: entero -> paso
(define (crea-giro grados)
  (list 'giro grados))

; firma: paso -> entero
(define (giro-grados p)
  (cadr p))

; firma: a -> booleano
(define (giro? x)
  (and (pair? x) (eq? (car x) 'giro)))

; firma: (lista-de paso) -> paso
(define (crea-bifurcacion recorrido)
  (list 'bifurcacion recorrido))

; firma: paso -> (lista-de paso)
(define (bifurcacion-recorrido p)
  (cadr p))

; firma: a -> booleano
(define (bifurcacion? x)
  (and (pair? x) (eq? (car x) 'bifurcacion)))

; Puntos y segmentos, de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; El punto al que se llega avanzando d desde p, con el rumbo dado en
; grados: 0 mira a la derecha, 90 hacia arriba. Solo para múltiplos de
; 90, para que las coordenadas sigan siendo exactas.
; firma: punto numero entero -> punto
(define (punto-avanzado p d rumbo)
  (let ((r (modulo rumbo 360)))
    (cond ((= r 0) (crea-punto (+ (punto-x p) d) (punto-y p)))
          ((= r 90) (crea-punto (punto-x p) (+ (punto-y p) d)))
          ((= r 180) (crea-punto (- (punto-x p) d) (punto-y p)))
          (else (crea-punto (punto-x p) (- (punto-y p) d))))))

; Una Y: el tronco, una tortuga hija que sale a la izquierda, y la madre
; que sigue a la derecha.
(define y-griega
  (list (crea-avance 50)
        (crea-bifurcacion (list (crea-giro 30) (crea-avance 50)))
        (crea-giro -30)
        (crea-avance 50)))

; Una T, con giros de 90 grados.
(define te
  (list (crea-avance 4)
        (crea-bifurcacion (list (crea-giro 90) (crea-avance 2)))
        (crea-giro -90)
        (crea-avance 2)))

; Un paso, según su variante; una bifurcación mide lo que dibuja la hija.
; firma: paso -> numero
(define (largo-de-paso p)
  (cond ((avance? p) (avance-distancia p))
        ((giro? p) 0)
        (else (largo-de-recorrido (bifurcacion-recorrido p)))))

; firma: (lista-de paso) -> numero
(define (largo-de-recorrido r)
  (if (null? r)
      0
      (+ (largo-de-paso (car r))
         (largo-de-recorrido (cdr r)))))

; Un paso nuevo, de la misma variante.
; firma: numero paso -> paso
(define (paso-agrandado k p)
  (cond ((avance? p) (crea-avance (* k (avance-distancia p))))
        ((giro? p) p)
        (else (crea-bifurcacion
               (recorrido-agrandado k (bifurcacion-recorrido p))))))

; firma: numero (lista-de paso) -> (lista-de paso)
(define (recorrido-agrandado k r)
  (if (null? r)
      '()
      (cons (paso-agrandado k (car r))
            (recorrido-agrandado k (cdr r)))))

; Una recursión sobre n: una hija y un giro, y después las otras n - 1.
; firma: natural entero (lista-de paso) -> (lista-de paso)
(define (irradiado n grados r)
  (if (= n 0)
      '()
      (cons (crea-bifurcacion r)
            (cons (crea-giro grados)
                  (irradiado (- n 1) grados r)))))

; Una tortuga: (tortuga lugar rumbo).
; firma: punto entero -> tortuga
(define (crea-tortuga lugar rumbo)
  (list 'tortuga lugar rumbo))

; firma: tortuga -> punto
(define (tortuga-lugar t)
  (cadr t))

; firma: tortuga -> entero
(define (tortuga-rumbo t)
  (caddr t))

; La tortuga después de un paso. Una bifurcación no la mueve.
; firma: tortuga paso -> tortuga
(define (tortuga-despues t p)
  (cond ((avance? p)
         (crea-tortuga (punto-avanzado (tortuga-lugar t) (avance-distancia p)
                                       (tortuga-rumbo t))
                       (tortuga-rumbo t)))
        ((giro? p) (crea-tortuga (tortuga-lugar t) (+ (tortuga-rumbo t) (giro-grados p))))
        (else t)))

; Lo que dibuja un paso, dada la tortuga que lo da.
; firma: tortuga paso -> (lista-de segmento)
(define (segmentos-de-paso t p)
  (cond ((avance? p)
         (list (crea-segmento (tortuga-lugar t) (tortuga-lugar (tortuga-despues t p)))))
        ((giro? p) '())
        (else (segmentos-con-tortuga (bifurcacion-recorrido p) t))))

; firma: (lista-de paso) tortuga -> (lista-de segmento)
(define (segmentos-con-tortuga r t)
  (if (null? r)
      '()
      (append (segmentos-de-paso t (car r))
              (segmentos-con-tortuga (cdr r) (tortuga-despues t (car r))))))

; firma: (lista-de paso) punto entero -> (lista-de segmento)
(define (segmentos-de-recorrido r p rumbo)
  (segmentos-con-tortuga r (crea-tortuga p rumbo)))
;;; pruebas
(define y-griega
  (list (crea-avance 50)
        (crea-bifurcacion (list (crea-giro 30) (crea-avance 50)))
        (crea-giro -30)
        (crea-avance 50)))
(define te
  (list (crea-avance 4)
        (crea-bifurcacion (list (crea-giro 90) (crea-avance 2)))
        (crea-giro -90)
        (crea-avance 2)))
(define cuadrado
  (list (crea-avance 2) (crea-giro 90) (crea-avance 2) (crea-giro 90)
        (crea-avance 2) (crea-giro 90) (crea-avance 2)))
(probar "largo-de-recorrido: la Y"
        (largo-de-recorrido y-griega)
        150)
(probar "largo-de-recorrido: el recorrido vacío"
        (largo-de-recorrido '())
        0)
(probar "largo-de-recorrido: una bifurcación dentro de otra"
        (largo-de-recorrido
         (list (crea-bifurcacion (list (crea-avance 3)
                                       (crea-bifurcacion (list (crea-avance 2)))))
               (crea-avance 1)))
        6)
(probar "largo-de-paso: un giro no dibuja"
        (largo-de-paso (crea-giro 45))
        0)
(probar "largo-de-paso: una bifurcación mide lo que dibuja la hija"
        (largo-de-paso (crea-bifurcacion (list (crea-giro 30) (crea-avance 50))))
        50)
(probar "recorrido-agrandado: la Y al doble"
        (recorrido-agrandado 2 y-griega)
        (list (crea-avance 100)
              (crea-bifurcacion (list (crea-giro 30) (crea-avance 100)))
              (crea-giro -30)
              (crea-avance 100)))
(probar "recorrido-agrandado: la T a la mitad"
        (recorrido-agrandado 1/2 te)
        (list (crea-avance 2)
              (crea-bifurcacion (list (crea-giro 90) (crea-avance 1)))
              (crea-giro -90)
              (crea-avance 1)))
(probar "recorrido-agrandado: el largo se multiplica por k"
        (largo-de-recorrido (recorrido-agrandado 3 y-griega))
        450)
(probar "paso-agrandado: un giro no cambia"
        (paso-agrandado 5 (crea-giro -30))
        (crea-giro -30))
(probar "irradiado: dos hijas"
        (irradiado 2 90 (list (crea-avance 3)))
        (list (crea-bifurcacion (list (crea-avance 3))) (crea-giro 90)
              (crea-bifurcacion (list (crea-avance 3))) (crea-giro 90)))
(probar "irradiado: ninguna hija"
        (irradiado 0 15 y-griega)
        '())
(probar "irradiado: el abanico de diez mide diez veces 80"
        (largo-de-recorrido (irradiado 10 -15 (list (crea-avance 80))))
        800)
(probar "segmentos-de-recorrido: la T"
        (segmentos-de-recorrido te (crea-punto 0 0) 90)
        (list (crea-segmento (crea-punto 0 0) (crea-punto 0 4))
              (crea-segmento (crea-punto 0 4) (crea-punto -2 4))
              (crea-segmento (crea-punto 0 4) (crea-punto 2 4))))
(probar "segmentos-de-recorrido: un cuadrado"
        (segmentos-de-recorrido cuadrado (crea-punto 0 0) 0)
        (list (crea-segmento (crea-punto 0 0) (crea-punto 2 0))
              (crea-segmento (crea-punto 2 0) (crea-punto 2 2))
              (crea-segmento (crea-punto 2 2) (crea-punto 0 2))
              (crea-segmento (crea-punto 0 2) (crea-punto 0 0))))
(probar "segmentos-de-recorrido: un giro negativo"
        (segmentos-de-recorrido (list (crea-giro -90) (crea-avance 1)) (crea-punto 5 5) 0)
        (list (crea-segmento (crea-punto 5 5) (crea-punto 5 4))))
(probar "segmentos-de-recorrido: una cruz irradiada"
        (segmentos-de-recorrido (irradiado 4 90 (list (crea-avance 1))) (crea-punto 0 0) 0)
        (list (crea-segmento (crea-punto 0 0) (crea-punto 1 0))
              (crea-segmento (crea-punto 0 0) (crea-punto 0 1))
              (crea-segmento (crea-punto 0 0) (crea-punto -1 0))
              (crea-segmento (crea-punto 0 0) (crea-punto 0 -1))))
(probar "segmentos-de-recorrido: la T a la mitad"
        (segmentos-de-recorrido (recorrido-agrandado 1/2 te) (crea-punto 0 0) 90)
        (list (crea-segmento (crea-punto 0 0) (crea-punto 0 2))
              (crea-segmento (crea-punto 0 2) (crea-punto -1 2))
              (crea-segmento (crea-punto 0 2) (crea-punto 1 2))))
(probar "segmentos-de-recorrido: el recorrido vacío"
        (segmentos-de-recorrido '() (crea-punto 0 0) 90)
        '())
(define (crea-avance distancia)
  (cons 'avance distancia))
(define (avance-distancia p)
  (cdr p))
(define (crea-giro grados)
  (cons 'giro grados))
(define (giro-grados p)
  (cdr p))
(define (crea-bifurcacion recorrido)
  (cons 'bifurcacion recorrido))
(define (bifurcacion-recorrido p)
  (cdr p))
(define te-2
  (list (crea-avance 4)
        (crea-bifurcacion (list (crea-giro 90) (crea-avance 2)))
        (crea-giro -90)
        (crea-avance 2)))
(probar "con los pasos escritos como pares: el paso se escribe distinto"
        (crea-avance 4)
        '(avance . 4))
(probar "con los pasos escritos como pares: largo-de-recorrido"
        (largo-de-recorrido te-2)
        8)
(probar "con los pasos escritos como pares: recorrido-agrandado"
        (recorrido-agrandado 1/2 te-2)
        (list (crea-avance 2)
              (crea-bifurcacion (list (crea-giro 90) (crea-avance 1)))
              (crea-giro -90)
              (crea-avance 1)))
(probar "con los pasos escritos como pares: segmentos-de-recorrido"
        (segmentos-de-recorrido te-2 (crea-punto 0 0) 90)
        (list (crea-segmento (crea-punto 0 0) (crea-punto 0 4))
              (crea-segmento (crea-punto 0 4) (crea-punto -2 4))
              (crea-segmento (crea-punto 0 4) (crea-punto 2 4))))
