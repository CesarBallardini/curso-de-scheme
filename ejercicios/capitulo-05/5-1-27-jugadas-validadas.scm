; fuentes: CA-6.2, CA-6.21
;;; propuesto
; La interfaz del juego y dos estrategias, como en el ejemplo
; 5-1-estrategias-de-nim.
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; A. jugada-posible?: si la jugada se puede hacer en el estado: saca de
;    un montón que existe (1 o 2) al menos una ficha y no más de las que
;    tiene.
; firma: estado jugada -> booleano
(define (jugada-posible? estado jugada)
  ...)

; B. primer-intento-valido: el primer intento de la lista que cumple el
;    predicado valida? en el estado, o #f si ninguno lo cumple.
; firma: (lista-de jugada) estado (estado jugada -> booleano) -> jugada o #f
(define (primer-intento-valido intentos estado valida?)
  ...)

; C. jugada-de-la-lista: la estrategia de una persona, que juega los
;    intentos de la lista en orden, salteando los que no son posibles.
;    Devuelve el par (jugada . intentos-que-quedan). La lista tiene algún
;    intento posible en el estado.
; firma: estado (lista-de jugada) -> (par-de jugada (lista-de jugada))
(define (jugada-de-la-lista estado intentos)
  ...)

; D. de-la-computadora: la estrategia simple como estrategia que recibe
;    los intentos: juega lo mismo y devuelve la lista sin tocar.
; firma: (estado -> jugada) -> (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
(define (de-la-computadora estrategia)
  ...)

;    estados-de-la-partida-con-intentos: como estados-de-la-partida, con
;    estrategias que reciben también los intentos; la lista que devuelve
;    cada jugada es la que recibe la siguiente.
; firma: estado (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
;        (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
;        (lista-de jugada) -> (lista-de estado)
(define (estados-de-la-partida-con-intentos estado juega espera intentos)
  ...)
;;; solucion
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; firma: estado jugada -> booleano
(define (jugada-posible? estado jugada)
  (let ((monton (jugada-monton jugada))
        (fichas (jugada-fichas jugada)))
    (and (or (= monton 1) (= monton 2))
         (>= fichas 1)
         (<= fichas (fichas-en estado monton)))))

; firma: (lista-de jugada) estado (estado jugada -> booleano) -> jugada o #f
(define (primer-intento-valido intentos estado valida?)
  (cond ((null? intentos) #f)
        ((valida? estado (car intentos)) (car intentos))
        (else (primer-intento-valido (cdr intentos) estado valida?))))

; firma: estado (lista-de jugada) -> (par-de jugada (lista-de jugada))
(define (jugada-de-la-lista estado intentos)
  (if (jugada-posible? estado (car intentos))
      (cons (car intentos) (cdr intentos))
      (jugada-de-la-lista estado (cdr intentos))))

; firma: (estado -> jugada) -> (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
(define (de-la-computadora estrategia)
  (lambda (estado intentos)
    (cons (estrategia estado) intentos)))

; firma: estado (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
;        (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
;        (lista-de jugada) -> (lista-de estado)
(define (estados-de-la-partida-con-intentos estado juega espera intentos)
  (if (terminado? estado)
      (list estado)
      (let ((eleccion (juega estado intentos)))
        (cons estado
              (estados-de-la-partida-con-intentos (estado-siguiente estado (car eleccion))
                                                  espera
                                                  juega
                                                  (cdr eleccion))))))
;;; alternativa con-la-sublista
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; firma: estado jugada -> booleano
(define (jugada-posible? estado jugada)
  (and (memv (jugada-monton jugada) '(1 2))
       (<= 1 (jugada-fichas jugada) (fichas-en estado (jugada-monton jugada)))))

; desde-el-primer-valido: la lista desde el primer intento que cumple
; valida?, o la lista vacía. Como member, pero con un predicado.
; firma: (lista-de jugada) estado (estado jugada -> booleano) -> (lista-de jugada)
(define (desde-el-primer-valido intentos estado valida?)
  (cond ((null? intentos) '())
        ((valida? estado (car intentos)) intentos)
        (else (desde-el-primer-valido (cdr intentos) estado valida?))))

; firma: (lista-de jugada) estado (estado jugada -> booleano) -> jugada o #f
(define (primer-intento-valido intentos estado valida?)
  (let ((resto (desde-el-primer-valido intentos estado valida?)))
    (if (null? resto) #f (car resto))))

; La lista desde el primer intento posible ya es el par: su car es la
; jugada y su cdr, los intentos que quedan.
; firma: estado (lista-de jugada) -> (par-de jugada (lista-de jugada))
(define (jugada-de-la-lista estado intentos)
  (desde-el-primer-valido intentos estado jugada-posible?))

; firma: (estado -> jugada) -> (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
(define (de-la-computadora estrategia)
  (lambda (estado intentos)
    (cons (estrategia estado) intentos)))

; firma: estado (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
;        (estado (lista-de jugada) -> (par-de jugada (lista-de jugada)))
;        (lista-de jugada) -> (lista-de estado)
(define (estados-de-la-partida-con-intentos estado juega espera intentos)
  (if (terminado? estado)
      (list estado)
      (let* ((eleccion (juega estado intentos))
             (siguiente (estado-siguiente estado (car eleccion))))
        (cons estado
              (estados-de-la-partida-con-intentos siguiente espera juega (cdr eleccion))))))
;;; pruebas
(probar "A: posible" (jugada-posible? (crea-estado 3 5) (crea-jugada 2 1)) #t)
(probar "A: todas las del montón" (jugada-posible? (crea-estado 3 5) (crea-jugada 5 2)) #t)
(probar "A: más de las que hay" (jugada-posible? (crea-estado 3 5) (crea-jugada 4 1)) #f)
(probar "A: ninguna ficha" (jugada-posible? (crea-estado 3 5) (crea-jugada 0 2)) #f)
(probar "A: un montón que no existe" (jugada-posible? (crea-estado 3 5) (crea-jugada 1 3)) #f)
(probar "A: de un montón vacío" (jugada-posible? (crea-estado 0 4) (crea-jugada 1 1)) #f)
(probar "A: fichas negativas" (jugada-posible? (crea-estado 3 5) (crea-jugada -2 1)) #f)

(define intentos-de-prueba (list (crea-jugada 9 1) (crea-jugada 0 2) (crea-jugada 2 2) (crea-jugada 1 1)))
(probar "B: el primero posible" (primer-intento-valido intentos-de-prueba (crea-estado 3 5) jugada-posible?) '(jugada 2 2))
(probar "B: solo el último es posible" (primer-intento-valido intentos-de-prueba (crea-estado 1 0) jugada-posible?) '(jugada 1 1))
(probar "B: ninguno es posible" (primer-intento-valido intentos-de-prueba (crea-estado 0 1) jugada-posible?) #f)
(probar "B: ninguno cumple" (primer-intento-valido (list (crea-jugada 4 1) (crea-jugada 3 2)) (crea-estado 2 2) jugada-posible?) #f)
(probar "B: sin intentos" (primer-intento-valido '() (crea-estado 3 5) jugada-posible?) #f)
(probar "B: otra regla, a lo sumo una ficha"
        (primer-intento-valido intentos-de-prueba (crea-estado 3 5) (lambda (e j) (<= (jugada-fichas j) 1)))
        '(jugada 0 2))
(probar "B: otra regla, posible y a lo sumo dos"
        (primer-intento-valido (list (crea-jugada 3 1) (crea-jugada 2 1)) (crea-estado 3 5)
                               (lambda (e j) (and (<= (jugada-fichas j) 2) (<= (jugada-fichas j) (fichas-en e (jugada-monton j))))))
        '(jugada 2 1))

(probar "C: saltea los imposibles" (jugada-de-la-lista (crea-estado 3 5) intentos-de-prueba) '((jugada 2 2) (jugada 1 1)))
(probar "C: el primero sirve" (jugada-de-la-lista (crea-estado 3 5) (list (crea-jugada 1 1) (crea-jugada 1 2)))
        '((jugada 1 1) (jugada 1 2)))
(probar "C: el último sirve" (jugada-de-la-lista (crea-estado 1 0) intentos-de-prueba) '((jugada 1 1)))

(probar "D: de-la-computadora no toca la lista"
        ((de-la-computadora todas-del-mayor) (crea-estado 3 5) (list (crea-jugada 1 1)))
        '((jugada 5 2) (jugada 1 1)))
(probar "D: la computadora contra sí misma"
        (estados-de-la-partida-con-intentos (crea-estado 3 5) (de-la-computadora una-del-primero)
                                            (de-la-computadora todas-del-mayor) '())
        '((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0)))
(probar "D: la computadora contra una persona"
        (estados-de-la-partida-con-intentos (crea-estado 3 5) (de-la-computadora todas-del-mayor) jugada-de-la-lista
                                            (list (crea-jugada 4 1) (crea-jugada 2 1) (crea-jugada 1 1)))
        '((3 . 5) (3 . 0) (1 . 0) (0 . 0)))
(probar "D: los intentos pasan de turno en turno"
        (estados-de-la-partida-con-intentos (crea-estado 3 3) jugada-de-la-lista (de-la-computadora una-del-primero)
                                            (list (crea-jugada 1 1) (crea-jugada 1 2) (crea-jugada 2 2) (crea-jugada 1 1)))
        '((3 . 3) (2 . 3) (1 . 3) (1 . 2) (0 . 2) (0 . 0)))
(probar "D: dos personas, un solo teclado"
        (estados-de-la-partida-con-intentos (crea-estado 2 2) jugada-de-la-lista jugada-de-la-lista
                                            (list (crea-jugada 2 1) (crea-jugada 3 2) (crea-jugada 1 2) (crea-jugada 1 2)))
        '((2 . 2) (0 . 2) (0 . 1) (0 . 0)))
