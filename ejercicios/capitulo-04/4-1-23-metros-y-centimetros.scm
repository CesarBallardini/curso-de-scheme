; fuentes: CS3-fa91-mt1-P3b, CS3-fa91-mt1-P3c
;;; propuesto
; Una altura se guarda con la etiqueta altura y uno o dos componentes,
; cada uno una lista de dos elementos: la unidad (m o cm) y la cantidad.
; Un componente en cero no se escribe:
;   1 m 75 cm es (altura (m 1) (cm 75));
;   2 m es (altura (m 2));
;   40 cm es (altura (cm 40)).
; Los centímetros van de 0 a 99.
; Parte A. Escribir los selectores altura-metros y altura-centimetros:
; la cantidad de esa unidad, o 0 si el componente no está. Pista: assq
; busca un componente por su unidad entre los componentes de la altura.
; Parte B. Escribir el constructor crea-altura, que recibe los metros y
; los centímetros y omite los que valen 0.
; Parte C. diferencia-de-alturas da lo que le falta a la altura b para
; llegar a la a (a no es menor que b). La primera cláusula, cuando los
; centímetros de a alcanzan para restar los de b, ya está escrita.
; Completar la segunda, la del «préstamo», con el constructor y los
; selectores.
; (altura-centimetros (crea-altura 2 0)) ; ⇒ 0
; (crea-altura 0 40) ; ⇒ (altura (cm 40))
; (diferencia-de-alturas (crea-altura 2 10) (crea-altura 1 75))
; ; ⇒ (altura (cm 35))

; firma: a -> booleano
(define (altura? x)
  (and (pair? x) (eq? (car x) 'altura)))

; firma: altura -> natural
(define (altura-metros a)
  ...)

; firma: altura -> natural
(define (altura-centimetros a)
  ...)

; firma: natural natural -> altura
(define (crea-altura metros centimetros)
  ...)

; firma: altura altura -> altura
(define (diferencia-de-alturas a b)
  (cond ((>= (altura-centimetros a) (altura-centimetros b))
         (crea-altura (- (altura-metros a) (altura-metros b))
                      (- (altura-centimetros a) (altura-centimetros b))))
        (else ...)))
;;; solucion
; firma: a -> booleano
(define (altura? x)
  (and (pair? x) (eq? (car x) 'altura)))

; cantidad-de: la cantidad del componente de esa unidad, o 0. Los
; componentes son el cdr de la altura, y assq encuentra el de la unidad,
; o da #f. Solo los selectores la usan.
; firma: simbolo altura -> natural
(define (cantidad-de unidad a)
  (let ((componente (assq unidad (cdr a))))
    (if componente
        (cadr componente)
        0)))

; firma: altura -> natural
(define (altura-metros a)
  (cantidad-de 'm a))

; firma: altura -> natural
(define (altura-centimetros a)
  (cantidad-de 'cm a))

; Cuatro casos, según cuál de los dos vale 0.
; firma: natural natural -> altura
(define (crea-altura metros centimetros)
  (cond ((= centimetros 0)
         (if (= metros 0)
             (list 'altura)
             (list 'altura (list 'm metros))))
        ((= metros 0) (list 'altura (list 'cm centimetros)))
        (else (list 'altura (list 'm metros) (list 'cm centimetros)))))

; El préstamo: un metro de a pasa a ser 100 centímetros.
; firma: altura altura -> altura
(define (diferencia-de-alturas a b)
  (cond ((>= (altura-centimetros a) (altura-centimetros b))
         (crea-altura (- (altura-metros a) (altura-metros b))
                      (- (altura-centimetros a) (altura-centimetros b))))
        (else
         (crea-altura (- (altura-metros a) (altura-metros b) 1)
                      (- (+ 100 (altura-centimetros a)) (altura-centimetros b))))))
;;; alternativa por-centimetros
; firma: a -> booleano
(define (altura? x)
  (and (pair? x) (eq? (car x) 'altura)))

; Sin assq: se recorren los componentes buscando la unidad.
; firma: simbolo (lista-de componente) -> natural
(define (cantidad-entre unidad componentes)
  (cond ((null? componentes) 0)
        ((eq? (car (car componentes)) unidad) (cadr (car componentes)))
        (else (cantidad-entre unidad (cdr componentes)))))

; firma: altura -> natural
(define (altura-metros a)
  (cantidad-entre 'm (cdr a)))

; firma: altura -> natural
(define (altura-centimetros a)
  (cantidad-entre 'cm (cdr a)))

; Cada componente se agrega solo si no es 0.
; firma: natural natural -> altura
(define (crea-altura metros centimetros)
  (cons 'altura
        (if (= metros 0)
            (if (= centimetros 0) '() (list (list 'cm centimetros)))
            (cons (list 'm metros)
                  (if (= centimetros 0) '() (list (list 'cm centimetros)))))))

; Todo en centímetros: se resta, y quotient y remainder vuelven a
; separar metros y centímetros. El préstamo lo hace la aritmética.
; firma: altura -> natural
(define (en-centimetros a)
  (+ (* 100 (altura-metros a)) (altura-centimetros a)))

; firma: altura altura -> altura
(define (diferencia-de-alturas a b)
  (let ((d (- (en-centimetros a) (en-centimetros b))))
    (crea-altura (quotient d 100) (remainder d 100))))
;;; pruebas
(probar "metros de una altura completa" (altura-metros '(altura (m 1) (cm 75))) 1)
(probar "centímetros de una altura completa" (altura-centimetros '(altura (m 1) (cm 75))) 75)
(probar "centímetros que no están" (altura-centimetros '(altura (m 2))) 0)
(probar "metros que no están" (altura-metros '(altura (cm 40))) 0)
(probar "centímetros solos" (altura-centimetros '(altura (cm 40))) 40)
(probar "los componentes en otro orden" (altura-metros '(altura (cm 5) (m 3))) 3)
(probar "construir una altura completa" (crea-altura 1 75) '(altura (m 1) (cm 75)))
(probar "construir sin centímetros" (crea-altura 2 0) '(altura (m 2)))
(probar "construir sin metros" (crea-altura 0 40) '(altura (cm 40)))
(probar "construir y seleccionar"
        (let ((a (crea-altura 3 8)))
          (list (altura? a) (altura-metros a) (altura-centimetros a)))
        '(#t 3 8))
(probar "diferencia sin préstamo"
        (diferencia-de-alturas (crea-altura 4 80) (crea-altura 3 50))
        '(altura (m 1) (cm 30)))
(probar "diferencia con préstamo, sin metros"
        (diferencia-de-alturas (crea-altura 2 10) (crea-altura 1 75))
        '(altura (cm 35)))
(probar "diferencia con préstamo y metros"
        (diferencia-de-alturas (crea-altura 5 20) (crea-altura 2 45))
        '(altura (m 2) (cm 75)))
(probar "préstamo de una altura sin centímetros"
        (diferencia-de-alturas (crea-altura 2 0) (crea-altura 0 1))
        '(altura (m 1) (cm 99)))
(probar "diferencia de metros justos"
        (diferencia-de-alturas (crea-altura 3 60) (crea-altura 1 60))
        '(altura (m 2)))
(probar "diferencia de una altura sin metros"
        (diferencia-de-alturas (crea-altura 1 30) (crea-altura 0 90))
        '(altura (cm 40)))
