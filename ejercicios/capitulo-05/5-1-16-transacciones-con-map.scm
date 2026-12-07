; fuentes: CS3-fa92-mt2-P3, CS3-fa92-mt2-P1
;;; propuesto
; Una transacción de una caja de ahorro es (transaccion mes dia monto):
; el monto es negativo si es un retiro y positivo si es un depósito, y
; nunca es cero. En el formato nuevo, cada una es un movimiento,
; (retiro mes dia monto) o (deposito mes dia monto), con el monto
; siempre positivo. Escribir, sin recursión:
; A. movimiento-de: el movimiento de una transacción.
; B. retiros-y-depositos: la lista de transacciones en el formato
;    nuevo, en el mismo orden, con map.
; C. transacciones-con-signo: al revés, de una lista de movimientos a
;    la lista de transacciones, con map.
; (movimiento-de (crea-transaccion 3 14 -2500))  ; ⇒ (retiro 3 14 2500)

; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

; firma: a -> booleano
(define (transaccion? x)
  (and (pair? x) (eq? (car x) 'transaccion)))

; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

; Las dos variantes del movimiento tienen los campos en el mismo
; lugar: los selectores sirven para las dos.
; firma: natural natural numero -> movimiento
(define (crea-retiro mes dia monto)
  (list 'retiro mes dia monto))

; firma: natural natural numero -> movimiento
(define (crea-deposito mes dia monto)
  (list 'deposito mes dia monto))

; firma: movimiento -> booleano
(define (retiro? m)
  (eq? (car m) 'retiro))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: movimiento -> natural
(define (movimiento-mes m) (cadr m))
; firma: movimiento -> natural
(define (movimiento-dia m) (caddr m))
; firma: movimiento -> numero
(define (movimiento-monto m) (cadddr m))

; firma: transaccion -> movimiento
(define (movimiento-de t)
  ...)

; firma: (lista-de transaccion) -> (lista-de movimiento)
(define (retiros-y-depositos transacciones)
  ...)

; firma: (lista-de movimiento) -> (lista-de transaccion)
(define (transacciones-con-signo movimientos)
  ...)
;;; solucion
; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

; firma: a -> booleano
(define (transaccion? x)
  (and (pair? x) (eq? (car x) 'transaccion)))

; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

; firma: natural natural numero -> movimiento
(define (crea-retiro mes dia monto)
  (list 'retiro mes dia monto))

; firma: natural natural numero -> movimiento
(define (crea-deposito mes dia monto)
  (list 'deposito mes dia monto))

; firma: movimiento -> booleano
(define (retiro? m)
  (eq? (car m) 'retiro))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: movimiento -> natural
(define (movimiento-mes m) (cadr m))
; firma: movimiento -> natural
(define (movimiento-dia m) (caddr m))
; firma: movimiento -> numero
(define (movimiento-monto m) (cadddr m))

; Una transacción, por casos: el signo del monto elige la variante.
; firma: transaccion -> movimiento
(define (movimiento-de t)
  (if (negative? (transaccion-monto t))
      (crea-retiro (transaccion-mes t) (transaccion-dia t) (- (transaccion-monto t)))
      (crea-deposito (transaccion-mes t) (transaccion-dia t) (transaccion-monto t))))

; Toda la lista: map aplica movimiento-de a cada transacción.
; firma: (lista-de transaccion) -> (lista-de movimiento)
(define (retiros-y-depositos transacciones)
  (map movimiento-de transacciones))

; Al revés, con una lambda: un retiro vuelve con el monto negativo.
; firma: (lista-de movimiento) -> (lista-de transaccion)
(define (transacciones-con-signo movimientos)
  (map (lambda (m)
         (crea-transaccion (movimiento-mes m)
                           (movimiento-dia m)
                           (if (retiro? m)
                               (- (movimiento-monto m))
                               (movimiento-monto m))))
       movimientos))
;;; alternativa constructor-elegido
; firma: natural natural numero -> transaccion
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))

; firma: a -> booleano
(define (transaccion? x)
  (and (pair? x) (eq? (car x) 'transaccion)))

; firma: transaccion -> natural
(define (transaccion-mes t) (cadr t))
; firma: transaccion -> natural
(define (transaccion-dia t) (caddr t))
; firma: transaccion -> numero
(define (transaccion-monto t) (cadddr t))

; firma: natural natural numero -> movimiento
(define (crea-retiro mes dia monto)
  (list 'retiro mes dia monto))

; firma: natural natural numero -> movimiento
(define (crea-deposito mes dia monto)
  (list 'deposito mes dia monto))

; firma: movimiento -> booleano
(define (retiro? m)
  (eq? (car m) 'retiro))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: movimiento -> natural
(define (movimiento-mes m) (cadr m))
; firma: movimiento -> natural
(define (movimiento-dia m) (caddr m))
; firma: movimiento -> numero
(define (movimiento-monto m) (cadddr m))

; El if elige el constructor, que es un procedimiento como cualquier
; otro, y abs da el monto positivo en los dos casos.
; firma: transaccion -> movimiento
(define (movimiento-de t)
  ((if (negative? (transaccion-monto t)) crea-retiro crea-deposito)
   (transaccion-mes t)
   (transaccion-dia t)
   (abs (transaccion-monto t))))

; firma: (lista-de transaccion) -> (lista-de movimiento)
(define (retiros-y-depositos transacciones)
  (map movimiento-de transacciones))

; El signo es 1 o -1, y multiplica al monto.
; firma: (lista-de movimiento) -> (lista-de transaccion)
(define (transacciones-con-signo movimientos)
  (map (lambda (m)
         (crea-transaccion (movimiento-mes m)
                           (movimiento-dia m)
                           (* (if (retiro? m) -1 1) (movimiento-monto m))))
       movimientos))
;;; pruebas
(define caja-de-prueba
  (list (crea-transaccion 3 2 120000)
        (crea-transaccion 3 14 -2500)
        (crea-transaccion 3 14 -800)
        (crea-transaccion 4 1 4300)))
(define movimientos-de-prueba
  '((deposito 3 2 120000) (retiro 3 14 2500) (retiro 3 14 800) (deposito 4 1 4300)))

(probar "A: un retiro" (movimiento-de (crea-transaccion 3 14 -2500)) '(retiro 3 14 2500))
(probar "A: un depósito" (movimiento-de (crea-transaccion 4 1 4300)) '(deposito 4 1 4300))
(probar "A: un monto con centavos" (movimiento-de (crea-transaccion 12 31 -1/2)) '(retiro 12 31 1/2))
(probar "A: es un retiro" (retiro? (movimiento-de (crea-transaccion 5 5 -1))) #t)

(probar "B: la lista vacía" (retiros-y-depositos '()) '())
(probar "B: una caja entera, en orden" (retiros-y-depositos caja-de-prueba) movimientos-de-prueba)
(probar "B: dos en el mismo día" (retiros-y-depositos (list (crea-transaccion 7 9 50) (crea-transaccion 7 9 -50)))
        '((deposito 7 9 50) (retiro 7 9 50)))

(probar "C: la lista vacía" (transacciones-con-signo '()) '())
(probar "C: la caja de vuelta" (transacciones-con-signo movimientos-de-prueba) caja-de-prueba)
(probar "C: un retiro vuelve negativo" (transacciones-con-signo (list (crea-retiro 1 10 300))) '((transaccion 1 10 -300)))
(probar "C: ida y vuelta" (transacciones-con-signo (retiros-y-depositos caja-de-prueba)) caja-de-prueba)
(probar-error "C: algo que no es una lista" (transacciones-con-signo (crea-retiro 1 10 300)))
;;; contexto
; Una caja de ahorro y unas funciones sobre ella. Las fechas se
; comparan contando meses de 30 días, como hacen los bancos para los
; intereses.
(define (crea-transaccion mes dia monto)
  (list 'transaccion mes dia monto))
(define (transaccion-mes t) (cadr t))
(define (transaccion-dia t) (caddr t))
(define (transaccion-monto t) (cadddr t))

(define caja
  (list (crea-transaccion 3 2 120000)
        (crea-transaccion 3 14 -2500)
        (crea-transaccion 4 1 4300)
        (crea-transaccion 3 28 -9000)))

(define (dias-entre t1 t2)
  (- (+ (* 30 (transaccion-mes t2)) (transaccion-dia t2))
     (+ (* 30 (transaccion-mes t1)) (transaccion-dia t1))))

(define (posterior t1 t2)
  (if (> (dias-entre t1 t2) 0) t2 t1))

(define (grande? t)
  (> (abs (transaccion-monto t)) 5000))

(define (los-que-cumplen p ts)
  (cond ((null? ts) '())
        ((p (car ts)) (cons (car ts) (los-que-cumplen p (cdr ts))))
        (else (los-que-cumplen p (cdr ts)))))

(define (primera-que-cumple p ts)
  (cond ((null? ts) #f)
        ((p (car ts)) (car ts))
        (else (primera-que-cumple p (cdr ts)))))

(define (misterio-1 ts)
  (if (null? (cdr ts))
      (car ts)
      (posterior (car ts) (misterio-1 (cdr ts)))))

(define (misterio-2 p ts)
  (map transaccion-mes (los-que-cumplen p ts)))

(define (misterio-3 p ts)
  (map transaccion-mes (primera-que-cumple p ts)))

(define (misterio-4 mes)
  (lambda (t) (= (transaccion-mes t) mes)))
;;; clasificar
; opciones: número, booleano, transacción, lista de números, lista de transacciones, procedimiento, error
(dias-entre (car caja) (cadr caja))      ; ⇒ número
; Una resta de dos números: 12 días, del 2 al 14 de marzo.
(posterior (car caja) (cadr caja))       ; ⇒ transacción
; posterior devuelve una de las dos transacciones que recibe: la de fecha más tardía.
(misterio-1 caja)                        ; ⇒ transacción
; La más tardía de toda la caja: posterior entre la primera y la más tardía del resto. Es la del 1 de abril.
(misterio-2 grande? caja)                ; ⇒ lista de números
; Los meses de las transacciones grandes, las de más de 5000: (3 3). map de transaccion-mes da números.
(misterio-3 grande? caja)                ; ⇒ error
; primera-que-cumple devuelve una transacción, no una lista de transacciones: map recorre (transaccion 3 2 120000) y aplica transaccion-mes al símbolo transaccion, que no es un par.
(misterio-4 3)                           ; ⇒ procedimiento
; misterio-4 devuelve una lambda: el predicado «es de marzo».
((misterio-4 3) (car caja))              ; ⇒ booleano
; El predicado, aplicado a una transacción: #t, porque es del 2 de marzo.
(los-que-cumplen (misterio-4 4) caja)    ; ⇒ lista de transacciones
; Las de abril: una lista con una sola transacción.
