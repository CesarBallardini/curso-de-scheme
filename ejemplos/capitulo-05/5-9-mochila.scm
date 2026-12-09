; fuentes: CA-ej-pick-chocolates, FRBA-M3
; La mejor caja de bombones que no pasa de un peso. De cada clase de
; bombón se pueden poner cuantos se quiera; cada clase tiene su peso en
; gramos y un puntaje de 1 a 10. La mejor caja es la de mayor puntaje
; total. Es el problema de la mochila, con repetición.

; Un bombón es un registro, con la barrera de la sección 4.1.
; firma: simbolo natural-positivo natural -> bombon
(define (crea-bombon nombre peso puntaje)
  (list nombre peso puntaje))

; firma: bombon -> simbolo
(define (bombon-nombre b) (car b))

; firma: bombon -> natural-positivo
(define (bombon-peso b) (cadr b))

; firma: bombon -> natural
(define (bombon-puntaje b) (caddr b))

(define surtido
  (list (crea-bombon 'trufa 13 10)
        (crea-bombon 'menta 7 3)
        (crea-bombon 'almendra 8 6)
        (crea-bombon 'licor 21 3)
        (crea-bombon 'coco 14 1)
        (crea-bombon 'dulce-de-leche 10 7)))

; Una caja es la lista de sus bombones. Su peso y su puntaje son sumas.
; firma: (lista-de bombon) -> natural
(define (peso-de-caja caja)
  (apply + (map bombon-peso caja)))

; firma: (lista-de bombon) -> natural
(define (puntaje-de-caja caja)
  (apply + (map bombon-puntaje caja)))

; firma: (lista-de bombon) -> (lista-de simbolo)
(define (nombres caja)
  (map bombon-nombre caja))

(puntaje-de-caja (list (car surtido) (car surtido))) ; ⇒ 20
(peso-de-caja '())                             ; ⇒ 0

; Primero, generar y probar. cajas-posibles: todas las cajas que no pasan
; del límite, con los bombones en el orden del surtido. Si no hay
; bombones, la única caja es la vacía. Si el primero no entra, se sigue
; sin él. Si entra, hay dos clases de cajas: las que no lo llevan, y las
; que lo llevan al menos una vez: el primero delante de cada caja posible
; con el peso que queda, en la que puede volver a aparecer.
; firma: (lista-de bombon) natural -> (lista-de (lista-de bombon))
(define (cajas-posibles bombones limite)
  (cond ((null? bombones) '(()))
        ((> (bombon-peso (car bombones)) limite)
         (cajas-posibles (cdr bombones) limite))
        (else
         (append (cajas-posibles (cdr bombones) limite)
                 (map (lambda (caja) (cons (car bombones) caja))
                      (cajas-posibles bombones
                                      (- limite (bombon-peso (car bombones)))))))))

(map nombres (cajas-posibles surtido 15))
                                               ; ⇒ (() (dulce-de-leche) (coco) (almendra) (menta) (menta almendra) (menta menta) (trufa))
(length (cajas-posibles surtido 20))           ; ⇒ 13
(length (cajas-posibles surtido 40))           ; ⇒ 105

; argumento-maximo, de la tabla del ejercicio 5-2-08: el elemento de una
; lista no vacía con mayor f; en un empate, el primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; La mejor de todas las posibles.
(nombres (argumento-maximo puntaje-de-caja (cajas-posibles surtido 20)))
                                               ; ⇒ (dulce-de-leche dulce-de-leche)

; Después, sin guardar la lista: mejor-caja hace las mismas dos
; preguntas, pero en cada nodo se queda solo con la mejor de las dos
; ramas: usar el primero (y volver a considerarlo) o descartarlo.
; firma: (lista-de bombon) natural -> (lista-de bombon)
(define (mejor-caja bombones limite)
  (cond ((null? bombones) '())
        ((> (bombon-peso (car bombones)) limite)
         (mejor-caja (cdr bombones) limite))
        (else
         (argumento-maximo
          puntaje-de-caja
          (list (mejor-caja (cdr bombones) limite)
                (cons (car bombones)
                      (mejor-caja bombones
                                  (- limite (bombon-peso (car bombones))))))))))

(nombres (mejor-caja surtido 20))              ; ⇒ (dulce-de-leche dulce-de-leche)
(puntaje-de-caja (mejor-caja surtido 20))      ; ⇒ 14
(nombres (mejor-caja surtido 25))              ; ⇒ (almendra almendra almendra)
(nombres (mejor-caja surtido 30))              ; ⇒ (trufa almendra almendra)
(puntaje-de-caja (mejor-caja surtido 40))      ; ⇒ 30
(mejor-caja surtido 5)                         ; ⇒ ()

; Elegir siempre el bombón de más puntaje por gramo no alcanza: la trufa
; (10 puntos en 13 gramos) va primero, y en los 7 gramos que quedan solo
; entra una menta.
(puntaje-de-caja (list (car surtido) (cadr surtido))) ; ⇒ 13
