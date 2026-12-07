; fuentes: CA-ej-nim-estrategia-simple, CA-ej-nim-partida
; El juego de dos montones de la sección 4.1: en cada turno se sacan una
; o más fichas de un montón, y gana quien saca la última. El estado es un
; par, y una jugada, un registro; los dos, con su interfaz.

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

; Una estrategia es una función del estado a la jugada que elige. Recibe
; un estado que no está terminado.

; una-del-primero: una ficha del primer montón que tiene alguna.
; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; todas-del-mayor: todas las fichas del montón más grande.
; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

(una-del-primero (crea-estado 3 5))            ; ⇒ (jugada 1 1)
(una-del-primero (crea-estado 0 5))            ; ⇒ (jugada 1 2)
(todas-del-mayor (crea-estado 3 5))            ; ⇒ (jugada 5 2)

; La partida recibe las dos estrategias. En cada turno juega la primera,
; y en la llamada siguiente las dos cambian de lugar.
; firma: estado (estado -> jugada) (estado -> jugada) -> (lista-de estado)
(define (estados-de-la-partida estado juega espera)
  (if (terminado? estado)
      (list estado)
      (cons estado
            (estados-de-la-partida (estado-siguiente estado (juega estado))
                                   espera
                                   juega))))

(define inicio (crea-estado 3 5))

(estados-de-la-partida inicio una-del-primero todas-del-mayor)
                                   ; ⇒ ((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0))
(estados-de-la-partida inicio todas-del-mayor una-del-primero)
                                   ; ⇒ ((3 . 5) (3 . 0) (2 . 0) (0 . 0))

; ganadora: 1 o 2. Gana quien hizo la última jugada: con una cantidad
; impar de jugadas, la primera.
; firma: estado (estado -> jugada) (estado -> jugada) -> natural
(define (ganadora estado primera segunda)
  (if (odd? (- (length (estados-de-la-partida estado primera segunda)) 1))
      1
      2))

(ganadora inicio una-del-primero todas-del-mayor)    ; ⇒ 2
(ganadora inicio todas-del-mayor una-del-primero)    ; ⇒ 1

; Las estrategias se guardan en una lista como cualquier valor: contra
; una-del-primero, quién gana con cada una, empezando.
(map (lambda (e) (ganadora inicio e una-del-primero))
     (list una-del-primero todas-del-mayor))         ; ⇒ (2 1)

; El estado inicial no cambió.
inicio                                               ; ⇒ (3 . 5)
