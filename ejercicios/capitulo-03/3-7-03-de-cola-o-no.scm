; fuentes: 61A-MT1-1.P4, CS3-fa96-mt2-P1b, CS3-fa00-f-P1e, CS3-fa03-mt2-P2c, UA06-C3-E1, 6090-Q1-12, CA-3.13
; Para cada procedimiento, decidir si genera un proceso iterativo o uno
; recursivo, mirando dónde quedan sus llamadas recursivas.
;;; contexto
; firma: natural (lista-de natural) -> (lista-de natural)
(define (cuenta-regresiva-sobre n hechos)
  (if (= n 0)
      hechos
      (cuenta-regresiva-sobre (- n 1) (cons n hechos))))

; firma: natural -> natural
(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))

; firma: (lista-de numero) -> booleano
(define (todos-pares? l)
  (if (null? l)
      #t
      (if (even? (car l))
          (todos-pares? (cdr l))
          #f)))

; firma: (lista-de numero) -> natural
(define (cantidad-de-ceros l)
  (cond ((null? l) 0)
        ((= (car l) 0) (+ 1 (cantidad-de-ceros (cdr l))))
        (else (cantidad-de-ceros (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (maximo (cdr l))))
        (if (> (car l) del-resto) (car l) del-resto))))

; firma: natural -> natural
(define (cantidad-de-cifras n)
  (if (< n 10)
      1
      (+ 1 (cantidad-de-cifras (quotient n 10)))))

; firma: natural natural -> natural
(define (cantidad-de-cifras-desde n c)
  (if (< n 10)
      c
      (cantidad-de-cifras-desde (quotient n 10) (+ c 1))))

; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l)) (cuadrados (cdr l)))))

; firma: (lista-de numero) -> booleano
(define (creciente? l)
  (or (null? l)
      (null? (cdr l))
      (and (< (car l) (car (cdr l)))
           (creciente? (cdr l)))))

; firma: natural natural -> (lista-de (lista natural natural))
(define (combinaciones-desde n i)
  (if (> i n)
      '()
      (cons (list n i) (combinaciones-desde n (+ i 1)))))

; mayor-divisor-impar: divide por 2 mientras el número sea par.
; firma: natural -> natural
(define (mayor-divisor-impar n)
  (if (even? n)
      (mayor-divisor-impar (quotient n 2))
      n))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de numero) -> numero
(define (suma-de-cuadrados l)
  (suma (cuadrados l)))
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera cuenta-regresiva-sobre?"  ; ⇒ iterativo
; La única llamada recursiva es la alternativa del if: su valor es el valor de cuenta-regresiva-sobre. El cons se hace antes de la llamada, como argumento, y no queda pendiente.
"¿Qué proceso genera suma-hasta?"              ; ⇒ recursivo
; Al valor de la llamada todavía hay que sumarle n: cada capa deja una suma pendiente.
"¿Qué proceso genera todos-pares??"            ; ⇒ iterativo
; La llamada está en la alternativa de un if que está, a su vez, en la alternativa de otro if: las dos son posiciones de cola.
"¿Qué proceso genera cantidad-de-ceros?"       ; ⇒ recursivo
; La llamada del else está en cola, pero la de la segunda cláusula no: con una lista que tiene ceros, quedan sumas pendientes. Alcanza con una llamada que no esté en cola.
"¿Qué proceso genera maximo?"                  ; ⇒ recursivo
; La llamada da el valor de una variable del let, y no el cuerpo: después hay que comparar.
"¿Qué proceso genera cantidad-de-cifras?"      ; ⇒ recursivo
; Al valor de la llamada hay que sumarle 1.
"¿Qué proceso genera cantidad-de-cifras-desde?" ; ⇒ iterativo
; La suma se hace en el argumento c, antes de llamar: la llamada es la respuesta.
"¿Qué proceso genera cuadrados?"               ; ⇒ recursivo
; Cada cuadrado espera, con su cons, a que vuelva la lista del resto.
"¿Qué proceso genera creciente??"              ; ⇒ iterativo
; La llamada es la última expresión del and, que es la última expresión del or: las dos son posiciones de cola.
"¿Qué proceso genera combinaciones-desde?"     ; ⇒ recursivo
; Es el auxiliar del ejercicio 3-6-40: la llamada es el segundo argumento de cons.
"¿Qué proceso genera mayor-divisor-impar?"     ; ⇒ iterativo
; Dividir por 2 se hace en el argumento; el valor de la llamada es la respuesta.
"¿Qué proceso genera suma-de-cuadrados?"       ; ⇒ recursivo
; suma-de-cuadrados no se llama a sí misma, pero llama a suma y a cuadrados, que dejan operaciones pendientes. El proceso es el de las funciones que hacen el trabajo.
