; fuentes: CA-6.4, CA-6.5, CA-6.13
;;; propuesto
; El estado del juego de dos montones de 4-1-estado-de-un-juego, con la
; representación de dos cifras (hasta 9 fichas por montón), ya está
; escrito, con total-de-fichas.
; A. Escribir crea-estado-b y fichas-en-b, otra representación: un número
;    de cuatro cifras, las dos primeras para el montón 1 y las dos últimas
;    para el montón 2, para montones de hasta 99 fichas. Verificar prueba
;    las funciones de B y C con las dos representaciones.
; B. La tabla de abajo muestra qué hace estado-sin-fichas del ejemplo si
;    se sacan más fichas de las que hay. Escribirla de nuevo, para que en
;    ese caso deje el montón vacío. Solo con la interfaz: crea-estado y
;    fichas-en.
; C. Una jugada dice cuántas fichas se sacan y de qué montón. Elegir una
;    representación y escribir su constructor, crea-jugada (con las
;    fichas primero), y sus dos selectores, jugada-fichas y jugada-monton.
;    Después, estado-siguiente: el estado que deja una jugada.
; (crea-estado-b 3 25) ; ⇒ 325
; (estado-sin-fichas (crea-estado 3 2) 5 1) ; ⇒ 2
; (estado-siguiente (crea-estado 3 5) (crea-jugada 2 1)) ; ⇒ 15

; Representación de dos cifras.
; firma: natural natural -> estado
(define (crea-estado a b)
  (+ (* 10 a) b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (quotient estado 10)
      (remainder estado 10)))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; A. Representación de cuatro cifras.
; firma: natural natural -> estado
(define (crea-estado-b a b)
  ...)

; firma: estado natural -> natural
(define (fichas-en-b estado monton)
  ...)

; B.
; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  ...)

; C.
; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  ...)

; firma: jugada -> natural
(define (jugada-fichas j)
  ...)

; firma: jugada -> natural
(define (jugada-monton j)
  ...)

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  ...)
;;; solucion
; firma: natural natural -> estado
(define (crea-estado a b)
  (+ (* 10 a) b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (quotient estado 10)
      (remainder estado 10)))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; A. Lo mismo, con 100 en lugar de 10: cada montón ocupa dos cifras.
; firma: natural natural -> estado
(define (crea-estado-b a b)
  (+ (* 100 a) b))

; firma: estado natural -> natural
(define (fichas-en-b estado monton)
  (if (= monton 1)
      (quotient estado 100)
      (remainder estado 100)))

; B. No se sacan más fichas de las que hay: min elige la menor de las dos
; cantidades.
; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (let ((sacadas (min cantidad (fichas-en estado monton))))
    (if (= monton 1)
        (crea-estado (- (fichas-en estado 1) sacadas) (fichas-en estado 2))
        (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) sacadas)))))

; C. Una jugada es un registro etiquetado: (jugada fichas monton).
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
;;; alternativa jugada-como-par
; firma: natural natural -> estado
(define (crea-estado a b)
  (+ (* 10 a) b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (quotient estado 10)
      (remainder estado 10)))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: natural natural -> estado
(define (crea-estado-b a b)
  (+ (* 100 a) b))

; firma: estado natural -> natural
(define (fichas-en-b estado monton)
  (if (= monton 1)
      (quotient estado 100)
      (remainder estado 100)))

; B. Por casos: si alcanzan las fichas, se sacan; si no, el montón queda
; en cero.
; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (let ((quedan (if (> cantidad (fichas-en estado monton))
                    0
                    (- (fichas-en estado monton) cantidad))))
    (if (= monton 1)
        (crea-estado quedan (fichas-en estado 2))
        (crea-estado (fichas-en estado 1) quedan))))

; C. Otra representación de la jugada: un par con punto, sin etiqueta.
; Las ecuaciones se cumplen igual.
; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (cons fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (car j))

; firma: jugada -> natural
(define (jugada-monton j)
  (cdr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))
;;; pruebas
(probar "A: el número de cuatro cifras" (crea-estado-b 3 25) 325)
(probar "A: el montón 1" (fichas-en-b (crea-estado-b 45 67) 1) 45)
(probar "A: el montón 2" (fichas-en-b (crea-estado-b 45 67) 2) 67)
(probar "A: montones llenos" (crea-estado-b 99 99) 9999)
(probar "A: un montón vacío" (fichas-en-b (crea-estado-b 0 7) 1) 0)

(probar "B: sacar algunas" (estado-sin-fichas (crea-estado 3 5) 2 1) (crea-estado 1 5))
(probar "B: sacar todas" (estado-sin-fichas (crea-estado 3 5) 5 2) (crea-estado 3 0))
(probar "B: sacar de más vacía el montón 1" (estado-sin-fichas (crea-estado 3 2) 5 1) (crea-estado 0 2))
(probar "B: sacar de más vacía el montón 2" (estado-sin-fichas (crea-estado 4 1) 9 2) (crea-estado 4 0))
(probar "B: el otro montón no cambia"
        (fichas-en (estado-sin-fichas (crea-estado 3 2) 5 1) 2)
        2)

(probar "C: ecuación de las fichas" (jugada-fichas (crea-jugada 3 2)) 3)
(probar "C: ecuación del montón" (jugada-monton (crea-jugada 3 2)) 2)
(probar "C: ecuaciones con otra jugada"
        (let ((j (crea-jugada 1 1)))
          (list (jugada-fichas j) (jugada-monton j)))
        '(1 1))
(probar "C: una jugada en el montón 1" (estado-siguiente (crea-estado 3 5) (crea-jugada 2 1)) (crea-estado 1 5))
(probar "C: una jugada en el montón 2" (estado-siguiente (crea-estado 3 5) (crea-jugada 4 2)) (crea-estado 3 1))
(probar "C: una jugada de más" (estado-siguiente (crea-estado 3 5) (crea-jugada 9 2)) (crea-estado 3 0))
(probar "C: dos jugadas terminan el juego"
        (total-de-fichas (estado-siguiente (estado-siguiente (crea-estado 3 5) (crea-jugada 3 1))
                                           (crea-jugada 5 2)))
        0)

; Las funciones de B y C, sin cambiar una letra, con la representación de
; cuatro cifras.
(define crea-estado crea-estado-b)
(define fichas-en fichas-en-b)

(probar "con 99: la representación cambió" (crea-estado 3 5) 305)
(probar "con 99: el total" (total-de-fichas (crea-estado 45 67)) 112)
(probar "con 99: sacar algunas" (estado-sin-fichas (crea-estado 12 99) 50 2) (crea-estado 12 49))
(probar "con 99: sacar de más" (estado-sin-fichas (crea-estado 12 99) 50 1) (crea-estado 0 99))
(probar "con 99: el otro montón no cambia"
        (fichas-en (estado-sin-fichas (crea-estado 30 20) 31 1) 2)
        20)
(probar "con 99: una jugada" (estado-siguiente (crea-estado 45 67) (crea-jugada 20 2)) (crea-estado 45 47))
(probar "con 99: una jugada de más" (estado-siguiente (crea-estado 45 67) (crea-jugada 60 1)) (crea-estado 0 67))
(probar "con 99: dos jugadas terminan el juego"
        (total-de-fichas (estado-siguiente (estado-siguiente (crea-estado 25 40) (crea-jugada 25 1))
                                           (crea-jugada 99 2)))
        0)
;;; contexto
; La representación de dos cifras y la estado-sin-fichas de
; 4-1-estado-de-un-juego, sin cambios.
(define (crea-estado a b)
  (+ (* 10 a) b))

(define (fichas-en estado monton)
  (if (= monton 1)
      (quotient estado 10)
      (remainder estado 10)))

(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))
;;; predecir
(define antes (crea-estado 3 2))
antes                                          ; ⇒ 32
; Un montón de 3 fichas y otro de 2.
(estado-sin-fichas antes 5 1)                  ; ⇒ -18
; 10 · (3 − 5) + 2 = −20 + 2 = −18. El número ya no tiene la forma de un estado.
(fichas-en (estado-sin-fichas antes 5 1) 1)    ; ⇒ -1
; quotient trunca hacia el cero: −18 dividido 10 da −1. El montón 1 tiene −1 fichas.
(fichas-en (estado-sin-fichas antes 5 1) 2)    ; ⇒ -8
; El resto de −18 y 10 es −8: el montón 2, que nadie tocó, pasó de 2 fichas a −8.
(total-de-fichas (estado-sin-fichas antes 5 1)) ; ⇒ -9
; Las 5 fichas de antes son ahora −9: el error no se queda en el montón 1.
