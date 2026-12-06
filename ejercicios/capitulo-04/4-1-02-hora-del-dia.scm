; fuentes: 61A-MT1-1.P7a, 61A-MT1-1.P7b, 61A-MT1-1.P7c, HtDP2e-ej-77, HtDP2e-ej-81, CS2500-S23-HW3-1, MIC-7.1.i, MIC-7.1.ii, MIC-7.1.iii, MIC-10.4
;;; propuesto
; Una hora del día se lee en un reloj de doce horas: las horas, de 1 a
; 12; los minutos, de 0 a 59; y si es de la tarde (pm) o no (am). Las
; 12:00am son la medianoche, y las 12:00pm, el mediodía.
; Parte A. Con la representación (hora horas minutos tarde?), que ya está
; escrita, escribir usando solo su constructor y sus selectores:
; - texto-de-hora: la cadena que la escribe, como "3:07pm";
; - minutos-desde-medianoche: los minutos que pasaron desde las 12:00am;
; - hora-siguiente: la hora un minuto después.
; Parte B. Otra representación guarda solo los minutos desde la
; medianoche, un número. Escribir para ella el constructor y los
; selectores: crea-hora-b, hora-b-horas, hora-b-minutos y hora-b-tarde?.
; Verificar prueba las funciones de A con las dos representaciones.
; (texto-de-hora (crea-hora 3 7 #t)) ; ⇒ "3:07pm"
; (minutos-desde-medianoche (crea-hora 3 7 #t)) ; ⇒ 907
; (hora-siguiente (crea-hora 11 59 #t)) ; ⇒ (hora 12 0 #f)
; (crea-hora-b 3 7 #t) ; ⇒ 907

; Representación A.
; firma: natural natural booleano -> hora
(define (crea-hora horas minutos tarde?)
  (list 'hora horas minutos tarde?))

; firma: hora -> natural
(define (hora-horas h)
  (cadr h))

; firma: hora -> natural
(define (hora-minutos h)
  (caddr h))

; firma: hora -> booleano
(define (hora-tarde? h)
  (cadddr h))

; firma: hora -> cadena
(define (texto-de-hora h)
  ...)

; firma: hora -> natural
(define (minutos-desde-medianoche h)
  ...)

; firma: hora -> hora
(define (hora-siguiente h)
  ...)

; Representación B: una hora es un natural, de 0 a 1439.
; firma: natural natural booleano -> natural
(define (crea-hora-b horas minutos tarde?)
  ...)

; firma: natural -> natural
(define (hora-b-horas n)
  ...)

; firma: natural -> natural
(define (hora-b-minutos n)
  ...)

; firma: natural -> booleano
(define (hora-b-tarde? n)
  ...)
;;; solucion
; firma: natural natural booleano -> hora
(define (crea-hora horas minutos tarde?)
  (list 'hora horas minutos tarde?))

; firma: hora -> natural
(define (hora-horas h)
  (cadr h))

; firma: hora -> natural
(define (hora-minutos h)
  (caddr h))

; firma: hora -> booleano
(define (hora-tarde? h)
  (cadddr h))

; dos-cifras: los minutos con un cero adelante si hace falta.
; firma: natural -> cadena
(define (dos-cifras n)
  (if (< n 10)
      (string-append "0" (number->string n))
      (number->string n)))

; firma: hora -> cadena
(define (texto-de-hora h)
  (string-append (number->string (hora-horas h))
                 ":"
                 (dos-cifras (hora-minutos h))
                 (if (hora-tarde? h) "pm" "am")))

; Las 12 cuentan como 0: (remainder 12 12) es 0. La tarde suma 12 horas.
; firma: hora -> natural
(define (minutos-desde-medianoche h)
  (+ (* 60 (+ (remainder (hora-horas h) 12)
              (if (hora-tarde? h) 12 0)))
     (hora-minutos h)))

; Cuatro casos: los minutos no llegan a 59; a las 11:59 cambia la mitad
; del día; a las 12:59 se pasa a la 1; en las demás, a la hora siguiente.
; firma: hora -> hora
(define (hora-siguiente h)
  (cond ((< (hora-minutos h) 59)
         (crea-hora (hora-horas h) (+ (hora-minutos h) 1) (hora-tarde? h)))
        ((= (hora-horas h) 11) (crea-hora 12 0 (not (hora-tarde? h))))
        ((= (hora-horas h) 12) (crea-hora 1 0 (hora-tarde? h)))
        (else (crea-hora (+ (hora-horas h) 1) 0 (hora-tarde? h)))))

; firma: natural natural booleano -> natural
(define (crea-hora-b horas minutos tarde?)
  (+ (* 60 (+ (remainder horas 12) (if tarde? 12 0))) minutos))

; Las horas de 0 a 23 se pasan al reloj de doce: 0 y 12 son las 12.
; firma: natural -> natural
(define (hora-b-horas n)
  (let ((h (remainder (quotient n 60) 12)))
    (if (= h 0) 12 h)))

; firma: natural -> natural
(define (hora-b-minutos n)
  (remainder n 60))

; firma: natural -> booleano
(define (hora-b-tarde? n)
  (>= n 720))
;;; alternativa por-minutos
; firma: natural natural booleano -> hora
(define (crea-hora horas minutos tarde?)
  (list 'hora horas minutos tarde?))

; firma: hora -> natural
(define (hora-horas h)
  (cadr h))

; firma: hora -> natural
(define (hora-minutos h)
  (caddr h))

; firma: hora -> booleano
(define (hora-tarde? h)
  (cadddr h))

; firma: natural -> cadena
(define (dos-cifras n)
  (if (< n 10)
      (string-append "0" (number->string n))
      (number->string n)))

; firma: hora -> cadena
(define (texto-de-hora h)
  (string-append (number->string (hora-horas h))
                 ":"
                 (dos-cifras (hora-minutos h))
                 (if (hora-tarde? h) "pm" "am")))

; firma: hora -> natural
(define (minutos-desde-medianoche h)
  (+ (* 60 (+ (remainder (hora-horas h) 12)
              (if (hora-tarde? h) 12 0)))
     (hora-minutos h)))

; hora-de-minutos: la hora que corresponde a n minutos desde la
; medianoche, armada con el constructor.
; firma: natural -> hora
(define (hora-de-minutos n)
  (let ((h (remainder (quotient n 60) 12)))
    (crea-hora (if (= h 0) 12 h) (remainder n 60) (>= n 720))))

; Un minuto más, y después de 1439 vuelve a 0: un día tiene 1440 minutos.
; firma: hora -> hora
(define (hora-siguiente h)
  (hora-de-minutos (remainder (+ (minutos-desde-medianoche h) 1) 1440)))

; firma: natural natural booleano -> natural
(define (crea-hora-b horas minutos tarde?)
  (+ (* 60 (+ (remainder horas 12) (if tarde? 12 0))) minutos))

; firma: natural -> natural
(define (hora-b-horas n)
  (let ((h (remainder (quotient n 60) 12)))
    (if (= h 0) 12 h)))

; firma: natural -> natural
(define (hora-b-minutos n)
  (remainder n 60))

; firma: natural -> booleano
(define (hora-b-tarde? n)
  (>= n 720))
;;; pruebas
(probar "texto de una hora de la tarde" (texto-de-hora (crea-hora 3 7 #t)) "3:07pm")
(probar "texto de la medianoche" (texto-de-hora (crea-hora 12 0 #f)) "12:00am")
(probar "texto con dos cifras de minutos" (texto-de-hora (crea-hora 10 45 #f)) "10:45am")
(probar "minutos de una hora de la tarde" (minutos-desde-medianoche (crea-hora 3 7 #t)) 907)
(probar "minutos de la medianoche" (minutos-desde-medianoche (crea-hora 12 0 #f)) 0)
(probar "minutos del mediodía" (minutos-desde-medianoche (crea-hora 12 0 #t)) 720)
(probar "minutos de las 12:30am" (minutos-desde-medianoche (crea-hora 12 30 #f)) 30)
(probar "minutos de las 11:59pm" (minutos-desde-medianoche (crea-hora 11 59 #t)) 1439)
(probar "un minuto más" (hora-siguiente (crea-hora 3 7 #t)) (crea-hora 3 8 #t))
(probar "a la hora siguiente" (hora-siguiente (crea-hora 9 59 #f)) (crea-hora 10 0 #f))
(probar "llega el mediodía" (hora-siguiente (crea-hora 11 59 #f)) (crea-hora 12 0 #t))
(probar "llega la medianoche" (hora-siguiente (crea-hora 11 59 #t)) (crea-hora 12 0 #f))
(probar "de las 12:59 a la 1" (hora-siguiente (crea-hora 12 59 #t)) (crea-hora 1 0 #t))
(probar "la original no cambia"
        (let ((h (crea-hora 3 7 #t)))
          (list (texto-de-hora (hora-siguiente h)) (texto-de-hora h)))
        '("3:08pm" "3:07pm"))

; La representación B, por sus propias leyes.
(probar "B: el número de las 3:07pm" (crea-hora-b 3 7 #t) 907)
(probar "B: la medianoche es 0" (crea-hora-b 12 0 #f) 0)
(probar "B: las horas" (hora-b-horas 907) 3)
(probar "B: las 12 de la medianoche" (hora-b-horas 15) 12)
(probar "B: las 12 del mediodía" (hora-b-horas 750) 12)
(probar "B: los minutos" (hora-b-minutos 907) 7)
(probar "B: de la tarde" (hora-b-tarde? 907) #t)
(probar "B: de la mañana" (hora-b-tarde? 719) #f)
(probar "B: construir y seleccionar"
        (let ((n (crea-hora-b 8 25 #f)))
          (list (hora-b-horas n) (hora-b-minutos n) (hora-b-tarde? n)))
        '(8 25 #f))

; Las funciones de la parte A, sin cambiar una letra, sobre la
; representación B.
(define crea-hora crea-hora-b)
(define hora-horas hora-b-horas)
(define hora-minutos hora-b-minutos)
(define hora-tarde? hora-b-tarde?)

(probar "con minutos: la representación cambió" (crea-hora 3 7 #t) 907)
(probar "con minutos: texto" (texto-de-hora (crea-hora 3 7 #t)) "3:07pm")
(probar "con minutos: texto de la medianoche" (texto-de-hora (crea-hora 12 0 #f)) "12:00am")
(probar "con minutos: minutos del mediodía" (minutos-desde-medianoche (crea-hora 12 0 #t)) 720)
(probar "con minutos: minutos de las 11:59pm" (minutos-desde-medianoche (crea-hora 11 59 #t)) 1439)
(probar "con minutos: un minuto más" (hora-siguiente (crea-hora 3 7 #t)) (crea-hora 3 8 #t))
(probar "con minutos: llega el mediodía" (hora-siguiente (crea-hora 11 59 #f)) (crea-hora 12 0 #t))
(probar "con minutos: llega la medianoche" (hora-siguiente (crea-hora 11 59 #t)) (crea-hora 12 0 #f))
(probar "con minutos: de las 12:59 a la 1" (hora-siguiente (crea-hora 12 59 #t)) (crea-hora 1 0 #t))
