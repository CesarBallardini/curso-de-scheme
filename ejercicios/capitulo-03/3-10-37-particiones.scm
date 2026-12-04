; fuentes: 61A-H3.X1, 61A-H3.X2, 61A-H3.X3
;;; propuesto
; Un entero positivo se escribe como suma de enteros positivos de varias
; maneras, sin importar el orden: 4 es 4, 3 + 1, 2 + 2, 2 + 1 + 1 y
; 1 + 1 + 1 + 1, cinco maneras.
; maneras-de-sumar-hasta: de cuántas maneras se escribe n como suma de
; enteros positivos no mayores que k.
; maneras-de-sumar: de cuántas maneras se escribe n, con cualquier sumando.
; maneras-de-sumar-de-cola: lo mismo que maneras-de-sumar, con un proceso
; que solo hace llamadas de cola: un auxiliar lleva la lista de las
; tareas pendientes, cada una un par (n . k), y cuántas maneras ya
; encontró.
; (maneras-de-sumar 4) ; ⇒ 5
; (maneras-de-sumar-hasta 5 2) ; ⇒ 3

; firma: entero natural -> natural
(define (maneras-de-sumar-hasta n k)
  ...)

; firma: natural -> natural
(define (maneras-de-sumar n)
  ...)

; firma: natural -> natural
(define (maneras-de-sumar-de-cola n)
  ...)
;;; solucion
; O se usa el sumando k, y falta escribir n - k con sumandos hasta k, o
; no se usa, y todos son menores que k. n = 0 es la suma vacía: una
; manera. Un n negativo, o no tener sumandos, ninguna.
; firma: entero natural -> natural
(define (maneras-de-sumar-hasta n k)
  (cond ((= n 0) 1)
        ((or (< n 0) (= k 0)) 0)
        (else (+ (maneras-de-sumar-hasta (- n k) k)
                 (maneras-de-sumar-hasta n (- k 1))))))

; firma: natural -> natural
(define (maneras-de-sumar n)
  (maneras-de-sumar-hasta n n))

; maneras-pendientes: tareas es la lista de pares (n . k) que faltan
; contar; contadas, las maneras ya encontradas. Cada caso termina con
; una llamada de cola: el caso base suma 1, el que no sirve se descarta,
; y el otro reemplaza su tarea por las dos en que se parte.
; firma: (lista-de (par-de entero natural)) natural -> natural
(define (maneras-pendientes tareas contadas)
  (if (null? tareas)
      contadas
      (let ((n (car (car tareas)))
            (k (cdr (car tareas)))
            (resto (cdr tareas)))
        (cond ((= n 0) (maneras-pendientes resto (+ contadas 1)))
              ((or (< n 0) (= k 0)) (maneras-pendientes resto contadas))
              (else (maneras-pendientes
                     (cons (cons (- n k) k) (cons (cons n (- k 1)) resto))
                     contadas))))))

; firma: natural -> natural
(define (maneras-de-sumar-de-cola n)
  (maneras-pendientes (list (cons n n)) 0))
;;; alternativa como-dar-cambio
; combinaciones, del ejercicio 3-10-14: de cuántas maneras se paga
; exactamente monto con monedas de los valores de la lista, repitiendo.
; firma: (lista-de natural) entero -> natural
(define (combinaciones precios monto)
  (cond ((= monto 0) 1)
        ((< monto 0) 0)
        ((null? precios) 0)
        (else (+ (combinaciones precios (- monto (car precios)))
                 (combinaciones (cdr precios) monto)))))

; valores-hasta: la lista (k k-1 ... 1).
; firma: natural -> (lista-de natural)
(define (valores-hasta k)
  (if (= k 0)
      '()
      (cons k (valores-hasta (- k 1)))))

; Escribir n con sumandos hasta k es pagar n con monedas de 1, 2, ..., k.
; firma: entero natural -> natural
(define (maneras-de-sumar-hasta n k)
  (combinaciones (valores-hasta k) n))

; firma: natural -> natural
(define (maneras-de-sumar n)
  (maneras-de-sumar-hasta n n))

; Las tareas pendientes son pares (valores . monto): las llamadas de
; combinaciones que faltan hacer.
; firma: (lista-de (par-de (lista-de natural) entero)) natural -> natural
(define (cambios-pendientes tareas contadas)
  (if (null? tareas)
      contadas
      (let ((valores (car (car tareas)))
            (monto (cdr (car tareas)))
            (resto (cdr tareas)))
        (cond ((= monto 0) (cambios-pendientes resto (+ contadas 1)))
              ((or (< monto 0) (null? valores)) (cambios-pendientes resto contadas))
              (else (cambios-pendientes
                     (cons (cons valores (- monto (car valores)))
                           (cons (cons (cdr valores) monto) resto))
                     contadas))))))

; firma: natural -> natural
(define (maneras-de-sumar-de-cola n)
  (cambios-pendientes (list (cons (valores-hasta n) n)) 0))
;;; pruebas
(probar "del ejemplo" (maneras-de-sumar 4) 5)
(probar "de 0 a 10"
        (map maneras-de-sumar '(0 1 2 3 4 5 6 7 8 9 10))
        '(1 1 2 3 5 7 11 15 22 30 42))
(probar "quince" (maneras-de-sumar 15) 176)
(probar "veinte" (maneras-de-sumar 20) 627)
(probar "sumandos hasta 2" (maneras-de-sumar-hasta 5 2) 3)
(probar "sumandos hasta 3" (maneras-de-sumar-hasta 10 3) 14)
(probar "solo unos" (maneras-de-sumar-hasta 9 1) 1)
(probar "sin sumandos" (maneras-de-sumar-hasta 6 0) 0)
(probar "sumandos más grandes que n" (maneras-de-sumar-hasta 4 9) 5)
(probar "de cola, de 0 a 10"
        (map maneras-de-sumar-de-cola '(0 1 2 3 4 5 6 7 8 9 10))
        '(1 1 2 3 5 7 11 15 22 30 42))
(probar "de cola, veinte" (maneras-de-sumar-de-cola 20) 627)
