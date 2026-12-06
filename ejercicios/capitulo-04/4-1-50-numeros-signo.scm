; fuentes: MIC-5.2.i, MIC-5.2.ii, MIC-5.2.iii
;;; propuesto
; Un entero con signo es un registro de dos campos: el signo, que es el
; símbolo + o el símbolo -, y el valor absoluto, un natural. El 4 es
; (entero + 4) y el -4, (entero - 4). El cero tiene dos escrituras,
; (entero + 0) y (entero - 0), y las dos valen cero.
; Ya están escritos el constructor, los selectores y el predicado, y dos
; funciones para pasar de los números de Scheme a enteros con signo y de
; vuelta. Escribir, usando solo el constructor y los selectores (y los
; números de Scheme para el valor absoluto, que es un natural):
; - cero?: si el entero es cero, escrito de cualquiera de las dos maneras;
; - sucesor y predecesor: el entero siguiente y el anterior;
; - suma: la suma de dos enteros, por casos según los signos;
; - iguales?: si dos enteros valen lo mismo.
; Cuando el resultado de sucesor, predecesor o suma es cero, se devuelve
; (entero + 0).
; (sucesor (crea-entero '- 1)) ; ⇒ (entero + 0)
; (suma (crea-entero '+ 5) (crea-entero '- 8)) ; ⇒ (entero - 3)
; (iguales? (crea-entero '+ 0) (crea-entero '- 0)) ; ⇒ #t

; firma: simbolo natural -> entero
(define (crea-entero signo valor)
  (list 'entero signo valor))

; firma: entero -> simbolo
(define (entero-signo e)
  (cadr e))

; firma: entero -> natural
(define (entero-valor e)
  (caddr e))

; firma: a -> booleano
(define (entero? x)
  (and (pair? x) (eq? (car x) 'entero)))

; firma: numero -> entero
(define (entero-de-numero n)
  (if (< n 0)
      (crea-entero '- (- n))
      (crea-entero '+ n)))

; firma: entero -> numero
(define (numero-de-entero e)
  (if (eq? (entero-signo e) '-)
      (- (entero-valor e))
      (entero-valor e)))

; firma: entero -> booleano
(define (cero? e)
  ...)

; firma: entero -> entero
(define (sucesor e)
  ...)

; firma: entero -> entero
(define (predecesor e)
  ...)

; firma: entero entero -> entero
(define (suma e f)
  ...)

; firma: entero entero -> booleano
(define (iguales? e f)
  ...)
;;; solucion
; firma: simbolo natural -> entero
(define (crea-entero signo valor)
  (list 'entero signo valor))

; firma: entero -> simbolo
(define (entero-signo e)
  (cadr e))

; firma: entero -> natural
(define (entero-valor e)
  (caddr e))

; firma: a -> booleano
(define (entero? x)
  (and (pair? x) (eq? (car x) 'entero)))

; firma: numero -> entero
(define (entero-de-numero n)
  (if (< n 0)
      (crea-entero '- (- n))
      (crea-entero '+ n)))

; firma: entero -> numero
(define (numero-de-entero e)
  (if (eq? (entero-signo e) '-)
      (- (entero-valor e))
      (entero-valor e)))

; El signo no importa: el cero es el que tiene valor absoluto 0.
; firma: entero -> booleano
(define (cero? e)
  (= (entero-valor e) 0))

; positivo?: si el signo es + (el cero escrito (entero + 0) incluido).
; firma: entero -> booleano
(define (positivo? e)
  (eq? (entero-signo e) '+))

; con-signo: el entero de signo y valor dados, con el cero escrito
; siempre (entero + 0).
; firma: simbolo natural -> entero
(define (con-signo signo valor)
  (if (= valor 0)
      (crea-entero '+ 0)
      (crea-entero signo valor)))

; Tres casos: el cero (de las dos escrituras) pasa a 1; un positivo
; aleja su valor del cero; un negativo lo acerca.
; firma: entero -> entero
(define (sucesor e)
  (cond ((cero? e) (crea-entero '+ 1))
        ((positivo? e) (crea-entero '+ (+ (entero-valor e) 1)))
        (else (con-signo '- (- (entero-valor e) 1)))))

; firma: entero -> entero
(define (predecesor e)
  (cond ((cero? e) (crea-entero '- 1))
        ((positivo? e) (con-signo '+ (- (entero-valor e) 1)))
        (else (crea-entero '- (+ (entero-valor e) 1)))))

; Con el mismo signo, se suman los valores; con signos distintos, se
; restan, y gana el signo del de mayor valor.
; firma: entero entero -> entero
(define (suma e f)
  (let ((a (entero-valor e))
        (b (entero-valor f)))
    (cond ((eq? (entero-signo e) (entero-signo f))
           (con-signo (entero-signo e) (+ a b)))
          ((>= a b) (con-signo (entero-signo e) (- a b)))
          (else (con-signo (entero-signo f) (- b a))))))

; Los dos ceros son iguales; si no, el mismo signo y el mismo valor.
; firma: entero entero -> booleano
(define (iguales? e f)
  (or (and (cero? e) (cero? f))
      (and (eq? (entero-signo e) (entero-signo f))
           (= (entero-valor e) (entero-valor f)))))
;;; alternativa por-sucesion
; firma: simbolo natural -> entero
(define (crea-entero signo valor)
  (list 'entero signo valor))

; firma: entero -> simbolo
(define (entero-signo e)
  (cadr e))

; firma: entero -> natural
(define (entero-valor e)
  (caddr e))

; firma: a -> booleano
(define (entero? x)
  (and (pair? x) (eq? (car x) 'entero)))

; firma: numero -> entero
(define (entero-de-numero n)
  (if (< n 0)
      (crea-entero '- (- n))
      (crea-entero '+ n)))

; firma: entero -> numero
(define (numero-de-entero e)
  (if (eq? (entero-signo e) '-)
      (- (entero-valor e))
      (entero-valor e)))

; firma: entero -> booleano
(define (cero? e)
  (= (entero-valor e) 0))

; firma: entero -> booleano
(define (positivo? e)
  (eq? (entero-signo e) '+))

; firma: simbolo natural -> entero
(define (con-signo signo valor)
  (if (= valor 0)
      (crea-entero '+ 0)
      (crea-entero signo valor)))

; firma: entero -> entero
(define (sucesor e)
  (cond ((cero? e) (crea-entero '+ 1))
        ((positivo? e) (crea-entero '+ (+ (entero-valor e) 1)))
        (else (con-signo '- (- (entero-valor e) 1)))))

; firma: entero -> entero
(define (predecesor e)
  (cond ((cero? e) (crea-entero '- 1))
        ((positivo? e) (con-signo '+ (- (entero-valor e) 1)))
        (else (crea-entero '- (+ (entero-valor e) 1)))))

; suma: f se acerca al cero de a una unidad, y e se mueve en el mismo
; sentido, como la suma de los naturales.
; firma: entero entero -> entero
(define (suma e f)
  (cond ((cero? f) (con-signo (entero-signo e) (entero-valor e)))
        ((positivo? f) (suma (sucesor e) (predecesor f)))
        (else (suma (predecesor e) (sucesor f)))))

; iguales?: valen lo mismo si su diferencia es cero.
; firma: entero entero -> booleano
(define (iguales? e f)
  (cero? (suma e (con-signo (if (positivo? f) '- '+) (entero-valor f)))))
;;; pruebas
(define (e n) (entero-de-numero n))

(probar "cero? de (entero + 0)" (cero? (crea-entero '+ 0)) #t)
(probar "cero? de (entero - 0)" (cero? (crea-entero '- 0)) #t)
(probar "cero? de un positivo" (cero? (e 3)) #f)
(probar "cero? de un negativo" (cero? (e -3)) #f)
(probar "el sucesor de un positivo" (sucesor (e 4)) (crea-entero '+ 5))
(probar "el sucesor de un negativo" (sucesor (e -4)) (crea-entero '- 3))
(probar "el sucesor de -1" (sucesor (e -1)) (crea-entero '+ 0))
(probar "el sucesor de (entero + 0)" (sucesor (crea-entero '+ 0)) (crea-entero '+ 1))
(probar "el sucesor de (entero - 0)" (sucesor (crea-entero '- 0)) (crea-entero '+ 1))
(probar "el predecesor de un positivo" (predecesor (e 4)) (crea-entero '+ 3))
(probar "el predecesor de 1" (predecesor (e 1)) (crea-entero '+ 0))
(probar "el predecesor de un negativo" (predecesor (e -2)) (crea-entero '- 3))
(probar "el predecesor de (entero + 0)" (predecesor (crea-entero '+ 0)) (crea-entero '- 1))
(probar "el predecesor de (entero - 0)" (predecesor (crea-entero '- 0)) (crea-entero '- 1))
(probar "dos positivos" (numero-de-entero (suma (e 3) (e 4))) 7)
(probar "dos negativos" (numero-de-entero (suma (e -3) (e -4))) -7)
(probar "gana el positivo" (numero-de-entero (suma (e 5) (e -3))) 2)
(probar "gana el negativo" (suma (e 5) (e -8)) (crea-entero '- 3))
(probar "gana el negativo, al revés" (numero-de-entero (suma (e -5) (e 3))) -2)
(probar "opuestos" (suma (e 3) (e -3)) (crea-entero '+ 0))
(probar "dos ceros negativos" (suma (crea-entero '- 0) (crea-entero '- 0)) (crea-entero '+ 0))
(probar "cero más un negativo" (suma (crea-entero '- 0) (e -4)) (crea-entero '- 4))
(probar "un positivo más el cero" (suma (e 6) (crea-entero '- 0)) (crea-entero '+ 6))
(probar "los dos ceros son iguales" (iguales? (crea-entero '+ 0) (crea-entero '- 0)) #t)
(probar "iguales" (iguales? (e -3) (crea-entero '- 3)) #t)
(probar "opuestos no son iguales" (iguales? (e 3) (e -3)) #f)
(probar "distinto valor" (iguales? (e 3) (e 4)) #f)
(probar "el original no cambia"
        (let ((menos-uno (e -1)))
          (list (sucesor menos-uno) menos-uno))
        (list (crea-entero '+ 0) (crea-entero '- 1)))
;;; contexto
; firma: simbolo natural -> entero
(define (crea-entero signo valor)
  (list 'entero signo valor))

; firma: entero -> simbolo
(define (entero-signo e)
  (cadr e))

; firma: entero -> natural
(define (entero-valor e)
  (caddr e))
;;; predecir
(crea-entero '- 0)                             ; ⇒ (entero - 0)
; El constructor arma lo que recibe: el cero negativo existe como dato.
(equal? (crea-entero '+ 0) (crea-entero '- 0)) ; ⇒ #f
; Para equal?, son dos listas distintas: difieren en el signo.
(= (entero-valor (crea-entero '+ 0)) (entero-valor (crea-entero '- 0))) ; ⇒ #t
; Sus valores absolutos sí son iguales: los dos son cero.
(entero-signo (crea-entero '+ 4))              ; ⇒ +
; El signo es un símbolo, y se escribe sin comilla.
(eq? (entero-signo (crea-entero '- 3)) '-)     ; ⇒ #t
; Para preguntar por el signo, se lo compara con el símbolo citado.
