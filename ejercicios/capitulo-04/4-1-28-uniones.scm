; fuentes: HtDP2e-mp-4.5, HtDP2e-mp-4.5-b, HtDP2e-ej-108, HtDP2e-ej-54, HtDP2e-ej-115, HtDP2e-ej-111
;;; propuesto
; Uniones sin etiqueta: el dato es de una clase o de otra, y se pregunta
; cuál con string? y number?.
; Un cohete es la cadena "en reposo", un entero de -3 a -1 (la cuenta
; regresiva antes del despegue), o un número de 0 en adelante (la altura
; en metros, ya volando).
; - cohete-siguiente: el cohete un segundo después. En reposo sigue en
;   reposo; la cuenta regresiva avanza uno (después de -1 viene 0, el
;   despegue); volando, sube 20 metros.
; Un semáforo peatonal es la cadena "pare", o un entero de 0 a 10: los
; segundos que quedan para cruzar.
; - semaforo-siguiente: el semáforo un segundo después: "pare" sigue
;   igual, el cruce descuenta un segundo, y después de 0 viene "pare".
; - semaforo?: si un dato cualquiera es un semáforo.
; - mismo-semaforo?: si dos semáforos son iguales. Si el primer dato no
;   es un semáforo, devuelve el símbolo primero-invalido; si el primero
;   lo es pero el segundo no, segundo-invalido.
; Una velocidad es (velocidad x y), con las dos componentes positivas;
; crea-velocidad no lo comprueba.
; - crea-velocidad-verificada: la velocidad, o #f si alguna componente no
;   es un número positivo.
; (cohete-siguiente -1) ; ⇒ 0
; (semaforo-siguiente 0) ; ⇒ "pare"
; (mismo-semaforo? 3 "verde") ; ⇒ segundo-invalido

; firma: numero numero -> velocidad
(define (crea-velocidad x y)
  (list 'velocidad x y))

; firma: cohete -> cohete
(define (cohete-siguiente c)
  ...)

; firma: semaforo -> semaforo
(define (semaforo-siguiente s)
  ...)

; firma: a -> booleano
(define (semaforo? x)
  ...)

; firma: a b -> booleano o simbolo
(define (mismo-semaforo? a b)
  ...)

; firma: a b -> velocidad o #f
(define (crea-velocidad-verificada x y)
  ...)
;;; solucion
; firma: numero numero -> velocidad
(define (crea-velocidad x y)
  (list 'velocidad x y))

; Tres variantes, pero dos son números: la cuenta regresiva (negativa)
; suma 1, y el vuelo suma 20. -1 más 1 es 0: el despegue sale solo.
; firma: cohete -> cohete
(define (cohete-siguiente c)
  (cond ((string? c) c)
        ((< c 0) (+ c 1))
        (else (+ c 20))))

; firma: semaforo -> semaforo
(define (semaforo-siguiente s)
  (cond ((string? s) s)
        ((= s 0) "pare")
        (else (- s 1))))

; Cada pregunta se hace solo si la anterior la protege: string=? recibe
; una cadena, y <= un número.
; firma: a -> booleano
(define (semaforo? x)
  (or (and (string? x) (string=? x "pare"))
      (and (integer? x) (exact? x) (<= 0 x 10))))

; firma: a b -> booleano o simbolo
(define (mismo-semaforo? a b)
  (cond ((not (semaforo? a)) 'primero-invalido)
        ((not (semaforo? b)) 'segundo-invalido)
        ((and (string? a) (string? b)) #t)
        ((and (number? a) (number? b)) (= a b))
        (else #f)))

; firma: a b -> velocidad o #f
(define (crea-velocidad-verificada x y)
  (if (and (number? x) (number? y) (> x 0) (> y 0))
      (crea-velocidad x y)
      #f))
;;; alternativa con-predicados
; firma: numero numero -> velocidad
(define (crea-velocidad x y)
  (list 'velocidad x y))

; Un predicado por variante, con la condición precisa: cada uno se puede
; aplicar a cualquier cohete sin dar un error.
; firma: cohete -> booleano
(define (en-reposo? c)
  (and (string? c) (string=? c "en reposo")))

; firma: cohete -> booleano
(define (en-cuenta-regresiva? c)
  (and (number? c) (< c 0)))

; firma: cohete -> booleano
(define (volando? c)
  (and (number? c) (>= c 0)))

; firma: cohete -> cohete
(define (cohete-siguiente c)
  (cond ((en-reposo? c) c)
        ((en-cuenta-regresiva? c) (+ c 1))
        ((volando? c) (+ c 20))))

; firma: semaforo -> booleano
(define (pare? s)
  (and (string? s) (string=? s "pare")))

; firma: semaforo -> semaforo
(define (semaforo-siguiente s)
  (cond ((pare? s) s)
        ((= s 0) "pare")
        (else (- s 1))))

; firma: a -> booleano
(define (semaforo? x)
  (cond ((string? x) (string=? x "pare"))
        ((integer? x) (and (exact? x) (<= 0 x 10)))
        (else #f)))

; Con los dos datos ya verificados, equal? compara cadenas con cadenas,
; números con números, y da #f si son de distinta clase.
; firma: a b -> booleano o simbolo
(define (mismo-semaforo? a b)
  (cond ((not (semaforo? a)) 'primero-invalido)
        ((not (semaforo? b)) 'segundo-invalido)
        (else (equal? a b))))

; firma: a -> booleano
(define (positivo? x)
  (and (number? x) (> x 0)))

; firma: a b -> velocidad o #f
(define (crea-velocidad-verificada x y)
  (and (positivo? x) (positivo? y) (crea-velocidad x y)))
;;; pruebas
(probar "en reposo sigue en reposo" (cohete-siguiente "en reposo") "en reposo")
(probar "la cuenta regresiva avanza" (cohete-siguiente -3) -2)
(probar "el despegue" (cohete-siguiente -1) 0)
(probar "el primer segundo de vuelo" (cohete-siguiente 0) 20)
(probar "sigue subiendo" (cohete-siguiente 140) 160)
(probar "cuatro segundos desde -3"
        (cohete-siguiente (cohete-siguiente (cohete-siguiente (cohete-siguiente -3))))
        20)
(probar "pare sigue en pare" (semaforo-siguiente "pare") "pare")
(probar "el cruce descuenta" (semaforo-siguiente 10) 9)
(probar "el último segundo" (semaforo-siguiente 1) 0)
(probar "después de 0, pare" (semaforo-siguiente 0) "pare")
(probar "pare es un semáforo" (semaforo? "pare") #t)
(probar "un cruce es un semáforo" (semaforo? 7) #t)
(probar "los extremos" (list (semaforo? 0) (semaforo? 10)) '(#t #t))
(probar "demasiados segundos" (semaforo? 11) #f)
(probar "otra cadena" (semaforo? "verde") #f)
(probar "un símbolo" (semaforo? 'pare) #f)
(probar "un número no entero" (semaforo? 2.5) #f)
(probar "un negativo" (semaforo? -1) #f)
(probar "dos pare" (mismo-semaforo? "pare" "pare") #t)
(probar "el mismo cruce" (mismo-semaforo? 3 3) #t)
(probar "otro cruce" (mismo-semaforo? 3 4) #f)
(probar "pare y un cruce" (mismo-semaforo? "pare" 3) #f)
(probar "un cruce y pare" (mismo-semaforo? 0 "pare") #f)
(probar "el primero no es un semáforo" (mismo-semaforo? "rojo" 3) 'primero-invalido)
(probar "el segundo no es un semáforo" (mismo-semaforo? 3 12) 'segundo-invalido)
(probar "ninguno es un semáforo" (mismo-semaforo? 'luz "luz") 'primero-invalido)
(probar "una velocidad válida" (crea-velocidad-verificada 3 4) '(velocidad 3 4))
(probar "una componente en cero" (crea-velocidad-verificada 0 4) #f)
(probar "una componente negativa" (crea-velocidad-verificada 3 -1) #f)
(probar "una componente que no es un número" (crea-velocidad-verificada "3" 4) #f)
