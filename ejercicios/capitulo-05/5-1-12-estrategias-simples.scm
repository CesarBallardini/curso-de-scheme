; fuentes: CA-6.15, CA-6.18, CA-6.25
;;; propuesto
; La interfaz del juego, como en el ejemplo 5-1-estrategias-de-nim.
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

; firma: estado (estado -> jugada) (estado -> jugada) -> (lista-de estado)
(define (estados-de-la-partida estado juega espera)
  (if (terminado? estado)
      (list estado)
      (cons estado
            (estados-de-la-partida (estado-siguiente estado (juega estado))
                                   espera
                                   juega))))

; firma: estado (estado -> jugada) (estado -> jugada) -> natural
(define (ganadora estado primera segunda)
  (if (odd? (- (length (estados-de-la-partida estado primera segunda)) 1))
      1
      2))

; A. todas-del-primero: todas las fichas del primer montón que tiene
;    alguna. Recibe un estado no terminado.
; (todas-del-primero (crea-estado 0 4)) ; ⇒ (jugada 4 2)
; firma: estado -> jugada
(define (todas-del-primero estado)
  ...)

; B. diferencia-del-mayor: saca del montón mayor la diferencia entre los
;    dos, y así los deja iguales. Si ya están iguales, saca una ficha del
;    primero. Recibe un estado no terminado.
; (diferencia-del-mayor (crea-estado 3 5)) ; ⇒ (jugada 2 2)
; firma: estado -> jugada
(define (diferencia-del-mayor estado)
  ...)

; C. comparador-de-estados: recibe una comparación de números y devuelve
;    el predicado que compara dos estados por su total de fichas.
; ((comparador-de-estados <) (crea-estado 3 7) (crea-estado 1 12)) ; ⇒ #t
; firma: (numero numero -> booleano) -> (estado estado -> booleano)
(define (comparador-de-estados comparacion)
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

; firma: estado (estado -> jugada) (estado -> jugada) -> (lista-de estado)
(define (estados-de-la-partida estado juega espera)
  (if (terminado? estado)
      (list estado)
      (cons estado
            (estados-de-la-partida (estado-siguiente estado (juega estado))
                                   espera
                                   juega))))

; firma: estado (estado -> jugada) (estado -> jugada) -> natural
(define (ganadora estado primera segunda)
  (if (odd? (- (length (estados-de-la-partida estado primera segunda)) 1))
      1
      2))

; firma: estado -> jugada
(define (todas-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; firma: estado -> jugada
(define (diferencia-del-mayor estado)
  (let ((a (fichas-en estado 1))
        (b (fichas-en estado 2)))
    (cond ((> a b) (crea-jugada (- a b) 1))
          ((< a b) (crea-jugada (- b a) 2))
          (else (crea-jugada 1 1)))))

; firma: (numero numero -> booleano) -> (estado estado -> booleano)
(define (comparador-de-estados comparacion)
  (lambda (e1 e2)
    (comparacion (total-de-fichas e1) (total-de-fichas e2))))
;;; alternativa con-una-del-primero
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

; firma: estado (estado -> jugada) (estado -> jugada) -> (lista-de estado)
(define (estados-de-la-partida estado juega espera)
  (if (terminado? estado)
      (list estado)
      (cons estado
            (estados-de-la-partida (estado-siguiente estado (juega estado))
                                   espera
                                   juega))))

; firma: estado (estado -> jugada) (estado -> jugada) -> natural
(define (ganadora estado primera segunda)
  (if (odd? (- (length (estados-de-la-partida estado primera segunda)) 1))
      1
      2))

; todas-del-primero arma la jugada con el montón que eligió
; una-del-primero: la cantidad es la que tiene ese montón.
; firma: estado -> jugada
(define (todas-del-primero estado)
  (let ((monton (jugada-monton (una-del-primero estado))))
    (crea-jugada (fichas-en estado monton) monton)))

; Con montones iguales, la jugada de una-del-primero: otra estrategia
; usada como valor.
; firma: estado -> jugada
(define (diferencia-del-mayor estado)
  (let ((diferencia (- (fichas-en estado 1) (fichas-en estado 2))))
    (cond ((> diferencia 0) (crea-jugada diferencia 1))
          ((< diferencia 0) (crea-jugada (- diferencia) 2))
          (else (una-del-primero estado)))))

; Con un define interno que nombra el predicado antes de devolverlo.
; firma: (numero numero -> booleano) -> (estado estado -> booleano)
(define (comparador-de-estados comparacion)
  (define (comparados e1 e2)
    (comparacion (total-de-fichas e1) (total-de-fichas e2)))
  comparados)
;;; pruebas
(probar "A: el primero tiene fichas" (todas-del-primero (crea-estado 3 5)) '(jugada 3 1))
(probar "A: el primero está vacío" (todas-del-primero (crea-estado 0 4)) '(jugada 4 2))
(probar "A: no mira cuál es mayor" (todas-del-primero (crea-estado 1 9)) '(jugada 1 1))
(probar "A: con el segundo vacío" (todas-del-primero (crea-estado 6 0)) '(jugada 6 1))
(probar "A: termina en dos turnos o menos" (estados-de-la-partida (crea-estado 2 3) todas-del-primero todas-del-primero)
        '((2 . 3) (0 . 3) (0 . 0)))

(probar "B: el segundo es mayor" (diferencia-del-mayor (crea-estado 3 5)) '(jugada 2 2))
(probar "B: el primero es mayor" (diferencia-del-mayor (crea-estado 7 2)) '(jugada 5 1))
(probar "B: uno vacío, todo el otro" (diferencia-del-mayor (crea-estado 0 4)) '(jugada 4 2))
(probar "B: iguales, una del primero" (diferencia-del-mayor (crea-estado 4 4)) '(jugada 1 1))
(probar "B: deja los montones iguales" (estado-siguiente (crea-estado 9 14) (diferencia-del-mayor (crea-estado 9 14)))
        '(9 . 9))
(probar "B: empezando con montones distintos, gana" (ganadora (crea-estado 3 5) diferencia-del-mayor una-del-primero) 1)
(probar "B: gana también contra todas-del-mayor" (ganadora (crea-estado 6 2) diferencia-del-mayor todas-del-mayor) 1)
(probar "B: jugando segunda, gana desde iguales" (ganadora (crea-estado 4 4) una-del-primero diferencia-del-mayor) 2)
(probar "B: contra sí misma, desde iguales gana la segunda" (ganadora (crea-estado 3 3) diferencia-del-mayor diferencia-del-mayor) 2)

(probar "C: con <, menor total" ((comparador-de-estados <) (crea-estado 3 7) (crea-estado 1 12)) #t)
(probar "C: con >, no es mayor" ((comparador-de-estados >) (crea-estado 3 7) (crea-estado 1 12)) #f)
(probar "C: con >, sí es mayor" ((comparador-de-estados >) (crea-estado 13 7) (crea-estado 1 12)) #t)
(probar "C: con =, mismo total distinto reparto" ((comparador-de-estados =) (crea-estado 2 6) (crea-estado 5 3)) #t)
(probar "C: con <=, mismo total" ((comparador-de-estados <=) (crea-estado 0 4) (crea-estado 4 0)) #t)
(probar "C: con una lambda" ((comparador-de-estados (lambda (a b) (= (+ a 1) b))) (crea-estado 1 1) (crea-estado 0 3)) #t)
(probar "C: el resultado es un procedimiento" (procedure? (comparador-de-estados <)) #t)
(probar "C: cada jugada achica el juego"
        ((comparador-de-estados <) (estado-siguiente (crea-estado 3 5) (todas-del-mayor (crea-estado 3 5))) (crea-estado 3 5))
        #t)
