; fuentes: CA-ej-josefo, CA-3.9, CA-3.10, CA-3.11, CA-3.12
;;; propuesto
; n personas están en ronda, numeradas desde 1. Sale la que está en la
; posición 3, y la ronda sigue desde la que estaba en la 4, que pasa a ser
; la 1: todas se renumeran, y el problema es el mismo con una persona
; menos. Cuando quedan menos de 3, ya no sale nadie.
; nueva-posicion: la posición, después de renumerar, de quien estaba en la
; posición dada (distinta de 3) en una ronda de n.
; sobrevive?: si quien está en la posición dada de una ronda de n queda
; entre los que no salen. Con if anidados.
; sobrevivientes: la lista de las posiciones que sobreviven en una ronda
; de n, de menor a mayor.
; Primero, la tabla: a qué posición pasan algunas personas.
; (sobrevive? 2 5) ; ⇒ #t
; (sobrevivientes 5) ; ⇒ (2 4)

; firma: natural natural -> natural
(define (nueva-posicion posicion n)
  ...)

; firma: natural natural -> booleano
(define (sobrevive? posicion n)
  ...)

; firma: natural -> (lista-de natural)
(define (sobrevivientes n)
  ...)
;;; solucion
; firma: natural natural -> natural
(define (nueva-posicion posicion n)
  (if (> posicion 3)
      (- posicion 3)
      (+ posicion (- n 3))))

; firma: natural natural -> booleano
(define (sobrevive? posicion n)
  (if (< n 3)
      #t
      (if (= posicion 3)
          #f
          (sobrevive? (nueva-posicion posicion n) (- n 1)))))

; sobrevivientes-sobre: las posiciones de 1 a p que sobreviven, delante de
; hallados. p baja de n a 1, y así la lista sale de menor a mayor.
; Invariante: hallados son las posiciones mayores que p que sobreviven.
; firma: natural natural (lista-de natural) -> (lista-de natural)
(define (sobrevivientes-sobre p n hallados)
  (cond ((= p 0) hallados)
        ((sobrevive? p n) (sobrevivientes-sobre (- p 1) n (cons p hallados)))
        (else (sobrevivientes-sobre (- p 1) n hallados))))

; firma: natural -> (lista-de natural)
(define (sobrevivientes n)
  (sobrevivientes-sobre n n '()))
;;; alternativa con-or-and-not
; sobrevive? como una fórmula: quedan menos de 3, o bien no es la 3 y
; sobrevive en la ronda renumerada. and solo calcula la nueva posición si
; la persona no es la 3.
; firma: natural natural -> natural
(define (nueva-posicion posicion n)
  (if (> posicion 3)
      (- posicion 3)
      (+ posicion (- n 3))))

; firma: natural natural -> booleano
(define (sobrevive? posicion n)
  (or (< n 3)
      (and (not (= posicion 3))
           (sobrevive? (nueva-posicion posicion n) (- n 1)))))

; firma: natural natural (lista-de natural) -> (lista-de natural)
(define (sobrevivientes-sobre p n hallados)
  (cond ((= p 0) hallados)
        ((sobrevive? p n) (sobrevivientes-sobre (- p 1) n (cons p hallados)))
        (else (sobrevivientes-sobre (- p 1) n hallados))))

; firma: natural -> (lista-de natural)
(define (sobrevivientes n)
  (sobrevivientes-sobre n n '()))
;;; pruebas
(probar "la 4 pasa a la 1" (nueva-posicion 4 10) 1)
(probar "la 1 pasa al final" (nueva-posicion 1 10) 8)
(probar "la 2 pasa a la penúltima" (nueva-posicion 2 10) 9)
(probar "la última" (nueva-posicion 10 10) 7)
(probar "la 3 sale" (sobrevive? 3 10) #f)
(probar "con dos personas" (sobrevive? 1 2) #t)
(probar "en una ronda de 5, la 2" (sobrevive? 2 5) #t)
(probar "en una ronda de 5, la 1" (sobrevive? 1 5) #f)
(probar "en una ronda de 5, la 4" (sobrevive? 4 5) #t)
(probar "sobrevivientes de 5" (sobrevivientes 5) '(2 4))
(probar "sobrevivientes de 3" (sobrevivientes 3) '(1 2))
(probar "sobrevivientes de 10" (sobrevivientes 10) '(4 10))
(probar "sobrevivientes de 40" (sobrevivientes 40) '(13 28))
(probar "sobrevivientes de 41" (sobrevivientes 41) '(16 31))
;;; escribir
; ? En una ronda de 10, la posición a la que pasa quien estaba en la 1.
8
; Antes de esa persona quedan, después de renumerar, las 7 que estaban de la 4 a la 10: pasa a la 8, que es n - 2.
; ? En una ronda de 10, la posición a la que pasa quien estaba en la 2.
9
; Una más que la anterior: n - 1.
; ? En una ronda de 10, la posición a la que pasa quien estaba en la 7.
4
; Las que estaban después de la 3 corren tres lugares: 7 - 3.
; ? En una ronda de 4, la posición a la que pasa quien estaba en la 1.
2
; Quedan 3 personas: la 4, que pasa a ser la 1, la 1 y la 2. Es n - 2 otra vez.
