; fuentes: FRC-U4-e
;;; propuesto
; Una persona es (persona nombre apellido edad), con la edad en años. El
; constructor, los selectores y el predicado ya están escritos. Escribir:
; - tocayos?: si dos personas tienen el mismo nombre;
; - joven?: si la persona tiene menos de edad-de-joven años;
; - descripcion-de-persona: la cadena que la describe, como
;   "Ana Paz, 25 años" (con "1 año" en singular).
; (tocayos? (crea-persona "Ana" "Paz" 25) (crea-persona "Ana" "Gil" 61)) ; ⇒ #t
; (descripcion-de-persona (crea-persona "Ana" "Paz" 25)) ; ⇒ "Ana Paz, 25 años"

(define edad-de-joven 30)

; firma: cadena cadena natural -> persona
(define (crea-persona nombre apellido edad)
  (list 'persona nombre apellido edad))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> cadena
(define (persona-apellido p)
  (caddr p))

; firma: persona -> natural
(define (persona-edad p)
  (cadddr p))

; firma: a -> booleano
(define (persona? x)
  (and (pair? x) (eq? (car x) 'persona)))

; firma: persona persona -> booleano
(define (tocayos? p q)
  ...)

; firma: persona -> booleano
(define (joven? p)
  ...)

; firma: persona -> cadena
(define (descripcion-de-persona p)
  ...)
;;; solucion
(define edad-de-joven 30)

; firma: cadena cadena natural -> persona
(define (crea-persona nombre apellido edad)
  (list 'persona nombre apellido edad))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> cadena
(define (persona-apellido p)
  (caddr p))

; firma: persona -> natural
(define (persona-edad p)
  (cadddr p))

; firma: a -> booleano
(define (persona? x)
  (and (pair? x) (eq? (car x) 'persona)))

; Las cadenas se comparan con string=?, no con eq?.
; firma: persona persona -> booleano
(define (tocayos? p q)
  (string=? (persona-nombre p) (persona-nombre q)))

; firma: persona -> booleano
(define (joven? p)
  (< (persona-edad p) edad-de-joven))

; texto-de-edad: "1 año", o el número seguido de "años".
; firma: natural -> cadena
(define (texto-de-edad n)
  (if (= n 1)
      "1 año"
      (string-append (number->string n) " años")))

; firma: persona -> cadena
(define (descripcion-de-persona p)
  (string-append (persona-nombre p) " " (persona-apellido p)
                 ", " (texto-de-edad (persona-edad p))))
;;; alternativa singular-adentro
(define edad-de-joven 30)

; firma: cadena cadena natural -> persona
(define (crea-persona nombre apellido edad)
  (list 'persona nombre apellido edad))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> cadena
(define (persona-apellido p)
  (caddr p))

; firma: persona -> natural
(define (persona-edad p)
  (cadddr p))

; firma: a -> booleano
(define (persona? x)
  (and (pair? x) (eq? (car x) 'persona)))

; equal? también compara cadenas letra por letra.
; firma: persona persona -> booleano
(define (tocayos? p q)
  (equal? (persona-nombre p) (persona-nombre q)))

; firma: persona -> booleano
(define (joven? p)
  (not (>= (persona-edad p) edad-de-joven)))

; El número siempre se escribe; solo la palabra depende de él.
; firma: persona -> cadena
(define (descripcion-de-persona p)
  (string-append (persona-nombre p) " " (persona-apellido p) ", "
                 (number->string (persona-edad p))
                 (if (= (persona-edad p) 1) " año" " años")))
;;; pruebas
(define ana (crea-persona "Ana" "Paz" 25))
(define ana-gil (crea-persona "Ana" "Gil" 61))
(define bruno (crea-persona "Bruno" "Paz" 30))

(probar "tocayos" (tocayos? ana ana-gil) #t)
(probar "el mismo apellido no alcanza" (tocayos? ana bruno) #f)
(probar "tocayos en cualquier orden" (tocayos? ana-gil ana) #t)
(probar "una persona es tocaya de sí misma" (tocayos? bruno bruno) #t)
(probar "Ana, mayúscula y minúscula" (tocayos? ana (crea-persona "ana" "Rey" 9)) #f)
(probar "joven con 25" (joven? ana) #t)
(probar "con 30 ya no" (joven? bruno) #f)
(probar "joven con 29" (joven? (crea-persona "Lía" "Mora" 29)) #t)
(probar "no joven con 61" (joven? ana-gil) #f)
(probar "descripción" (descripcion-de-persona ana) "Ana Paz, 25 años")
(probar "otra descripción" (descripcion-de-persona ana-gil) "Ana Gil, 61 años")
(probar "un año, en singular" (descripcion-de-persona (crea-persona "Teo" "Luna" 1)) "Teo Luna, 1 año")
(probar "cero años, en plural" (descripcion-de-persona (crea-persona "Sol" "Luna" 0)) "Sol Luna, 0 años")
