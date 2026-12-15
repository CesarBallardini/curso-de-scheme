; fuentes: CS2500-S23-Lab8-14, CS2500-S23-Lab8-15, CS2500-S23-Lab8-16, CS2500-S23-Lab8-17, ROJ-2-sucesor, BB-3.14, TAPL-5.2.2, TAPL-5.2-enriquecer, TAPL-5.2.10, PLLC-4.6, PLLC-4.10
;;; propuesto
; Un numeral de Church repite una función: dos recibe f y devuelve la
; función que aplica f dos veces. Escribir:
; - cero y uno, que aplican f cero veces y una vez;
; - como-natural, que da el número de Scheme que representa un
;   numeral: cuántas veces aplica su función;
; - sucesor, que recibe un numeral y devuelve el que aplica f una vez
;   más;
; - como-numeral, que recibe un natural de Scheme y devuelve su
;   numeral, por recursión sobre el natural.
;    (como-natural dos)                         ; ⇒ 2
;    (como-natural (sucesor dos))               ; ⇒ 3
;    (como-natural (como-numeral 4))            ; ⇒ 4

; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define cero
  ...)

; firma: numeral
(define uno
  ...)

; firma: numeral -> natural
(define (como-natural n)
  ...)

; firma: numeral -> numeral
(define sucesor
  ...)

; firma: natural -> numeral
(define (como-numeral k)
  ...)
;;; solucion
; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; El cero no aplica f: devuelve x tal como llegó.
; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; Se cuenta con la función que suma uno, a partir de 0.
; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; El sucesor deja que n aplique f sus veces, y aplica f una más.
; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f ((n f) x))))))

; firma: natural -> numeral
(define (como-numeral k)
  (if (= k 0)
      cero
      (sucesor (como-numeral (- k 1)))))
;;; alternativa aplica-primero
; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; La vez de más va al principio: f se aplica a x, y n sigue desde ahí.
; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) ((n f) (f x))))))

; firma: natural -> numeral
(define (como-numeral k)
  (if (= k 0)
      cero
      (sucesor (como-numeral (- k 1)))))
;;; alternativa con-acumulador
; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f ((n f) x))))))

; El numeral se arma de abajo hacia arriba: el acumulador empieza en
; cero y gana un sucesor por cada vuelta.
; firma: natural -> numeral
(define (como-numeral k)
  (let vuelta ((faltan k) (hecho cero))
    (if (= faltan 0)
        hecho
        (vuelta (- faltan 1) (sucesor hecho)))))
;;; alternativa sin-sucesor
; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f ((n f) x))))))

; El numeral de k recibe f y x, y la recursión va adentro: aplica f al
; resultado del numeral de k - 1.
; firma: natural -> numeral
(define (como-numeral k)
  (lambda (f)
    (lambda (x)
      (if (= k 0)
          x
          (f (((como-numeral (- k 1)) f) x))))))
;;; pruebas
(probar "cero no aplica la función"
        ((cero (lambda (k) (+ k 1))) 0)
        0)
(probar "cero devuelve el valor tal como llegó"
        ((cero car) 'intacto)
        'intacto)
(probar "uno aplica la función una vez"
        ((uno (lambda (l) (cons 'eco l))) '())
        '(eco))
(probar "como-natural de dos"
        (como-natural dos)
        2)
(probar "como-natural de cero"
        (como-natural cero)
        0)
(probar "como-natural de un numeral de siete"
        (como-natural (lambda (f) (lambda (x) (f (f (f (f (f (f (f x))))))))))
        7)
(probar "el sucesor de dos aplica la función tres veces"
        (((sucesor dos) (lambda (l) (cons 'eco l))) '())
        '(eco eco eco))
(probar "el sucesor de cero es uno"
        (como-natural (sucesor cero))
        1)
(probar "el sucesor del sucesor de uno"
        (como-natural (sucesor (sucesor uno)))
        3)
(probar "como-numeral de 0 no aplica la función"
        (((como-numeral 0) (lambda (l) (cons 'eco l))) '())
        '())
(probar "como-numeral de 5 aplica la función cinco veces"
        (((como-numeral 5) (lambda (l) (cons 'eco l))) '())
        '(eco eco eco eco eco))
(probar "como-natural deshace como-numeral"
        (map (lambda (k) (como-natural (como-numeral k))) '(0 1 2 3 12))
        '(0 1 2 3 12))
