; fuentes: CS3-sp92-mt2-P6a, CS3-sp92-mt2-P6b, CS3-sp92-mt2-P6c
;;; propuesto
; La tabla lluvias da los milímetros de lluvia de cada mes de un año.
; lluvia-de-meses: la lluvia total de los meses de la lista meses. La
; recursión va sobre la tabla: cada par cuenta si su mes está en meses.
; Completar los seis huecos: el caso base, el primer argumento de
; member, y los argumentos de las dos llamadas recursivas.
; (lluvia-de-meses '(enero febrero) lluvias) ; ⇒ 245

(define lluvias
  '((enero . 130) (febrero . 115) (marzo . 140) (abril . 90)
    (mayo . 45) (junio . 25) (julio . 20) (agosto . 30)
    (septiembre . 55) (octubre . 110) (noviembre . 105) (diciembre . 125)))

; firma: (lista-de simbolo) (tabla-de simbolo natural) -> natural
(define (lluvia-de-meses meses tabla)
  (cond ((null? tabla) ...)
        ((member ... meses)
         (+ (cdr (car tabla)) (lluvia-de-meses ... ...)))
        (else (lluvia-de-meses ... ...))))
;;; solucion
(define lluvias
  '((enero . 130) (febrero . 115) (marzo . 140) (abril . 90)
    (mayo . 45) (junio . 25) (julio . 20) (agosto . 30)
    (septiembre . 55) (octubre . 110) (noviembre . 105) (diciembre . 125)))

; firma: (lista-de simbolo) (tabla-de simbolo natural) -> natural
(define (lluvia-de-meses meses tabla)
  (cond ((null? tabla) 0)
        ((member (car (car tabla)) meses)
         (+ (cdr (car tabla)) (lluvia-de-meses meses (cdr tabla))))
        (else (lluvia-de-meses meses (cdr tabla)))))
;;; alternativa sobre-los-meses
(define lluvias
  '((enero . 130) (febrero . 115) (marzo . 140) (abril . 90)
    (mayo . 45) (junio . 25) (julio . 20) (agosto . 30)
    (septiembre . 55) (octubre . 110) (noviembre . 105) (diciembre . 125)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; La recursión va sobre meses: la lluvia de cada uno se busca en la
; tabla, con 0 si el mes no está.
; firma: (lista-de simbolo) (tabla-de simbolo natural) -> natural
(define (lluvia-de-meses meses tabla)
  (if (null? meses)
      0
      (+ (valor-de (car meses) tabla 0)
         (lluvia-de-meses (cdr meses) tabla))))
;;; pruebas
(probar "el verano" (lluvia-de-meses '(diciembre enero febrero) lluvias) 370)
(probar "dos meses" (lluvia-de-meses '(enero febrero) lluvias) 245)
(probar "en otro orden" (lluvia-de-meses '(febrero enero) lluvias) 245)
(probar "un mes" (lluvia-de-meses '(julio) lluvias) 20)
(probar "ningún mes" (lluvia-de-meses '() lluvias) 0)
(probar "un mes que no existe" (lluvia-de-meses '(enero brumario) lluvias) 130)
(probar "el año entero"
        (lluvia-de-meses '(enero febrero marzo abril mayo junio julio agosto
                           septiembre octubre noviembre diciembre)
                         lluvias)
        990)
(probar "otra tabla" (lluvia-de-meses '(a c) '((a . 3) (b . 4) (c . 5))) 8)
(probar "la tabla vacía" (lluvia-de-meses '(enero) '()) 0)
