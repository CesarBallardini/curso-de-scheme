; fuentes: CA-ej-nim-tres-pilas, CA-6.11, CA-6.12
;;; propuesto
; El juego del texto, ahora con tres montones. Un par guarda solo dos
; cosas, pero una de ellas puede ser otro par: el estado de montones a, b
; y c es (c . (a . b)), con el tercer montón en el car y los otros dos en
; un par del cdr. crea-estado y fichas-en ya están escritos.
; Escribir, usando solo crea-estado y fichas-en:
; - estado-sin-fichas: el estado que queda al sacar cantidad fichas del
;   montón (1, 2 o 3);
; - total-de-fichas: las fichas que quedan entre los tres montones;
; - texto-de-estado: la cadena que describe el estado, como
;   "montón 1: 3, montón 2: 5, montón 3: 7".
; Después, corregir estado-tras-la-computadora: la jugada fija de la
; computadora, que saca una ficha del primer montón que tenga alguna.
; Está copiada de la versión de dos montones, y con tres falla.
; (estado-sin-fichas (crea-estado 3 5 7) 2 3) ; ⇒ (5 3 . 5)
; (total-de-fichas (crea-estado 3 5 7)) ; ⇒ 15

; firma: natural natural natural -> estado
(define (crea-estado a b c)
  (cons c (cons a b)))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (cond ((= monton 3) (car estado))
        ((= monton 1) (cadr estado))
        (else (cddr estado))))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  ...)

; firma: estado -> natural
(define (total-de-fichas estado)
  ...)

; firma: estado -> cadena
(define (texto-de-estado estado)
  ...)

; La versión de dos montones: si el montón 1 tiene fichas, saca una de
; ahí; si no, del montón 2. Se llama solo cuando quedan fichas.
; firma: estado -> estado
(define (estado-tras-la-computadora estado)
  (if (> (fichas-en estado 1) 0)
      (estado-sin-fichas estado 1 1)
      (estado-sin-fichas estado 1 2)))
;;; solucion
; firma: natural natural natural -> estado
(define (crea-estado a b c)
  (cons c (cons a b)))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (cond ((= monton 3) (car estado))
        ((= monton 1) (cadr estado))
        (else (cddr estado))))

; Una cláusula por montón: el elegido pierde fichas, los otros dos se
; copian con fichas-en.
; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (cond ((= monton 1)
         (crea-estado (- (fichas-en estado 1) cantidad)
                      (fichas-en estado 2)
                      (fichas-en estado 3)))
        ((= monton 2)
         (crea-estado (fichas-en estado 1)
                      (- (fichas-en estado 2) cantidad)
                      (fichas-en estado 3)))
        (else
         (crea-estado (fichas-en estado 1)
                      (fichas-en estado 2)
                      (- (fichas-en estado 3) cantidad)))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2) (fichas-en estado 3)))

; firma: estado -> cadena
(define (texto-de-estado estado)
  (string-append "montón 1: " (number->string (fichas-en estado 1))
                 ", montón 2: " (number->string (fichas-en estado 2))
                 ", montón 3: " (number->string (fichas-en estado 3))))

; Con tres montones, el 1 y el 2 pueden estar vacíos y el 3 no: la
; versión vieja sacaba entonces una ficha del 2, que no tiene.
; firma: estado -> estado
(define (estado-tras-la-computadora estado)
  (cond ((> (fichas-en estado 1) 0) (estado-sin-fichas estado 1 1))
        ((> (fichas-en estado 2) 0) (estado-sin-fichas estado 1 2))
        (else (estado-sin-fichas estado 1 3))))
;;; alternativa sin-casos
; firma: natural natural natural -> estado
(define (crea-estado a b c)
  (cons c (cons a b)))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (cond ((= monton 3) (car estado))
        ((= monton 1) (cadr estado))
        (else (cddr estado))))

; fichas-tras: las fichas que quedan en el montón k después de sacar
; cantidad del montón elegido.
; firma: estado natural natural natural -> natural
(define (fichas-tras estado cantidad monton k)
  (if (= k monton)
      (- (fichas-en estado k) cantidad)
      (fichas-en estado k)))

; Los tres montones se calculan de la misma manera: no hay un caso por
; montón.
; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (crea-estado (fichas-tras estado cantidad monton 1)
               (fichas-tras estado cantidad monton 2)
               (fichas-tras estado cantidad monton 3)))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2) (fichas-en estado 3)))

; firma: estado natural -> cadena
(define (texto-de-monton estado k)
  (string-append "montón " (number->string k) ": "
                 (number->string (fichas-en estado k))))

; firma: estado -> cadena
(define (texto-de-estado estado)
  (string-append (texto-de-monton estado 1) ", "
                 (texto-de-monton estado 2) ", "
                 (texto-de-monton estado 3)))

; primer-monton-con-fichas: el número del primer montón, desde k, que
; tiene alguna ficha. Hay alguno, porque el juego no terminó.
; firma: estado natural -> natural
(define (primer-monton-con-fichas estado k)
  (if (> (fichas-en estado k) 0)
      k
      (primer-monton-con-fichas estado (+ k 1))))

; firma: estado -> estado
(define (estado-tras-la-computadora estado)
  (estado-sin-fichas estado 1 (primer-monton-con-fichas estado 1)))
;;; pruebas
(define inicio (crea-estado 3 5 7))

(probar "la representación: el tercero en el car" inicio '(7 3 . 5))
(probar "sacar del montón 1" (estado-sin-fichas inicio 2 1) (crea-estado 1 5 7))
(probar "sacar del montón 2" (estado-sin-fichas inicio 5 2) (crea-estado 3 0 7))
(probar "sacar del montón 3" (estado-sin-fichas inicio 4 3) (crea-estado 3 5 3))
(probar "el estado original no cambia"
        (let ((despues (estado-sin-fichas inicio 2 1)))
          (list (fichas-en despues 1) (fichas-en inicio 1)))
        '(1 3))
(probar "el total" (total-de-fichas inicio) 15)
(probar "el total de un juego terminado" (total-de-fichas (crea-estado 0 0 0)) 0)
(probar "el total después de una jugada" (total-de-fichas (estado-sin-fichas inicio 4 3)) 11)
(probar "el texto" (texto-de-estado inicio) "montón 1: 3, montón 2: 5, montón 3: 7")
(probar "el texto con montones vacíos" (texto-de-estado (crea-estado 0 12 0))
        "montón 1: 0, montón 2: 12, montón 3: 0")
(probar "la computadora saca del montón 1" (estado-tras-la-computadora inicio) (crea-estado 2 5 7))
(probar "la computadora saca del montón 2" (estado-tras-la-computadora (crea-estado 0 3 1))
        (crea-estado 0 2 1))
(probar "la computadora saca del montón 3" (estado-tras-la-computadora (crea-estado 0 0 4))
        (crea-estado 0 0 3))
(probar "nunca deja un montón negativo"
        (fichas-en (estado-tras-la-computadora (crea-estado 0 0 1)) 2)
        0)

; Las mismas funciones, sin cambiar una letra, con otra representación:
; un número de tres cifras, una por montón (hasta 9 fichas cada uno).
(define (crea-estado a b c)
  (+ (* 100 a) (* 10 b) c))
(define (fichas-en estado monton)
  (cond ((= monton 1) (quotient estado 100))
        ((= monton 2) (remainder (quotient estado 10) 10))
        (else (remainder estado 10))))

(define inicio (crea-estado 3 5 7))

(probar "con cifras: la representación cambió" inicio 357)
(probar "con cifras: sacar del montón 1" (estado-sin-fichas inicio 2 1) 157)
(probar "con cifras: sacar del montón 2" (estado-sin-fichas inicio 5 2) 307)
(probar "con cifras: sacar del montón 3" (estado-sin-fichas inicio 4 3) 353)
(probar "con cifras: el total" (total-de-fichas inicio) 15)
(probar "con cifras: el texto" (texto-de-estado (crea-estado 0 9 0))
        "montón 1: 0, montón 2: 9, montón 3: 0")
(probar "con cifras: la computadora saca del montón 2"
        (estado-tras-la-computadora (crea-estado 0 3 1))
        21)
(probar "con cifras: la computadora saca del montón 3"
        (estado-tras-la-computadora (crea-estado 0 0 4))
        3)
;;; contexto
; La representación del ejercicio, y la jugada de la computadora sin
; corregir, la de dos montones.
(define (crea-estado a b c)
  (cons c (cons a b)))

(define (fichas-en estado monton)
  (cond ((= monton 3) (car estado))
        ((= monton 1) (cadr estado))
        (else (cddr estado))))

(define (estado-sin-fichas estado cantidad monton)
  (cond ((= monton 1)
         (crea-estado (- (fichas-en estado 1) cantidad)
                      (fichas-en estado 2)
                      (fichas-en estado 3)))
        ((= monton 2)
         (crea-estado (fichas-en estado 1)
                      (- (fichas-en estado 2) cantidad)
                      (fichas-en estado 3)))
        (else
         (crea-estado (fichas-en estado 1)
                      (fichas-en estado 2)
                      (- (fichas-en estado 3) cantidad)))))

(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2) (fichas-en estado 3)))

(define (estado-tras-la-computadora estado)
  (if (> (fichas-en estado 1) 0)
      (estado-sin-fichas estado 1 1)
      (estado-sin-fichas estado 1 2)))
;;; predecir
(crea-estado 3 5 7)                            ; ⇒ (7 3 . 5)
; El tercer montón en el car; el cdr es el par (3 . 5), y una lista que termina en un par con punto se escribe con un solo punto.
(cdr (crea-estado 3 5 7))                      ; ⇒ (3 . 5)
; El par de los montones 1 y 2: fichas-en llega al 1 con su car (cadr del estado) y al 2 con su cdr (cddr del estado).
(estado-tras-la-computadora (crea-estado 0 0 4)) ; ⇒ (4 0 . -1)
; El montón 1 está vacío, y la versión vieja saca entonces del 2, que también lo está: queda con -1 fichas.
(total-de-fichas (estado-tras-la-computadora (crea-estado 0 0 4))) ; ⇒ 3
; El total bajó en uno, como si la jugada hubiera sido buena: el error no se ve en el total.
(estado-tras-la-computadora (crea-estado 0 2 4)) ; ⇒ (4 0 . 1)
; Con fichas en el montón 2, la versión vieja funciona bien: el error aparece solo cuando los montones 1 y 2 están vacíos a la vez.
