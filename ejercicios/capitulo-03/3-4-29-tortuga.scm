; fuentes: C211-24-ps7b
;;; propuesto
; Una tortuga está en un punto (x y) y mira hacia una de cuatro direcciones:
; norte, este, sur u oeste. Un recorrido es una lista de pasos, y cada paso
; es (avanza n), que la mueve n unidades hacia donde mira, o (gira lado),
; con lado izquierda o derecha, que la hace girar un cuarto de vuelta sin
; moverla. El norte es hacia donde crece y.
; largo-del-recorrido: la suma de lo que avanza en todo el recorrido.
; posicion-final: el punto (x y) donde termina una tortuga que empieza en
; (0 0) mirando al norte.
; girada, ya escrita, da la dirección después de un giro.
; (largo-del-recorrido paseo) ; ⇒ 9
; (posicion-final paseo) ; ⇒ (3 4)

(define paseo
  '((avanza 5) (gira derecha) (avanza 3) (gira derecha) (avanza 1)))

; firma: simbolo simbolo -> simbolo
(define (girada direccion lado)
  (if (eq? lado 'derecha)
      (cond ((eq? direccion 'norte) 'este)
            ((eq? direccion 'este) 'sur)
            ((eq? direccion 'sur) 'oeste)
            (else 'norte))
      (cond ((eq? direccion 'norte) 'oeste)
            ((eq? direccion 'oeste) 'sur)
            ((eq? direccion 'sur) 'este)
            (else 'norte))))

; firma: (lista-de paso) -> numero
(define (largo-del-recorrido recorrido)
  ...)

; firma: (lista-de paso) -> punto
(define (posicion-final recorrido)
  ...)
;;; solucion
(define paseo
  '((avanza 5) (gira derecha) (avanza 3) (gira derecha) (avanza 1)))

; firma: simbolo simbolo -> simbolo
(define (girada direccion lado)
  (if (eq? lado 'derecha)
      (cond ((eq? direccion 'norte) 'este)
            ((eq? direccion 'este) 'sur)
            ((eq? direccion 'sur) 'oeste)
            (else 'norte))
      (cond ((eq? direccion 'norte) 'oeste)
            ((eq? direccion 'oeste) 'sur)
            ((eq? direccion 'sur) 'este)
            (else 'norte))))

; firma: paso -> simbolo
(define (accion paso)
  (car paso))

; firma: paso -> a
(define (argumento paso)
  (car (cdr paso)))

; firma: (lista-de paso) -> numero
(define (largo-del-recorrido recorrido)
  (cond ((null? recorrido) 0)
        ((eq? (accion (car recorrido)) 'avanza)
         (+ (argumento (car recorrido)) (largo-del-recorrido (cdr recorrido))))
        (else (largo-del-recorrido (cdr recorrido)))))

; movido: el punto p corrido n unidades hacia la direccion.
; firma: punto simbolo numero -> punto
(define (movido p direccion n)
  (let ((x (car p))
        (y (car (cdr p))))
    (cond ((eq? direccion 'norte) (list x (+ y n)))
          ((eq? direccion 'sur) (list x (- y n)))
          ((eq? direccion 'este) (list (+ x n) y))
          (else (list (- x n) y)))))

; destino: el punto donde termina una tortuga que está en p, mirando hacia
; direccion, después de hacer el recorrido. El punto y la dirección cambian
; de paso en paso, y van como argumentos de la llamada recursiva.
; firma: punto simbolo (lista-de paso) -> punto
(define (destino p direccion recorrido)
  (cond ((null? recorrido) p)
        ((eq? (accion (car recorrido)) 'avanza)
         (destino (movido p direccion (argumento (car recorrido)))
                  direccion
                  (cdr recorrido)))
        (else
         (destino p
                  (girada direccion (argumento (car recorrido)))
                  (cdr recorrido)))))

; firma: (lista-de paso) -> punto
(define (posicion-final recorrido)
  (destino (list 0 0) 'norte recorrido))
;;; pruebas
(probar "largo del paseo" (largo-del-recorrido paseo) 9)
(probar "largo sin avanzar" (largo-del-recorrido '((gira izquierda) (gira derecha))) 0)
(probar "largo del recorrido vacío" (largo-del-recorrido '()) 0)
(probar "posición del paseo" (posicion-final paseo) '(3 4))
(probar "sin pasos, en el origen" (posicion-final '()) '(0 0))
(probar "girar no mueve" (posicion-final '((gira izquierda) (gira izquierda))) '(0 0))
(probar "al oeste" (posicion-final '((gira izquierda) (avanza 4))) '(-4 0))
(probar "un cuadrado vuelve al origen"
        (posicion-final '((avanza 2) (gira derecha) (avanza 2) (gira derecha)
                          (avanza 2) (gira derecha) (avanza 2)))
        '(0 0))
(probar "media vuelta"
        (posicion-final '((avanza 3) (gira izquierda) (gira izquierda) (avanza 1)))
        '(0 2))
