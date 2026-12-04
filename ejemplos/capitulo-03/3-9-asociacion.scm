; fuentes: ML-3.20, ML-4-ej10, HtDP2e-ej-206, HtDP2e-ej-369, L11-ej3, L11-ej4, CS3-fa91-mt1-P3a, COMP210-S03-HW3-2, TFP-ej-primero-total, RFSE-ej-assoc, DP-Q2.3-3, DP-Q4.1-11, DP-Q4.1-13
; Una tabla de dos columnas, escrita como lista de pares (clave . valor):
; una lista de asociación. Cada clave aparece una vez, y la tabla le
; asigna su valor: es una función finita.

(define alturas '((ana . 162) (bruno . 175) (carla . 158)))

; valor-de: el valor de la clave en la tabla, o por-omision si la clave
; no está. Es el molde «buscar» de la sección 3.2: el primer par con esa
; clave da la respuesta.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(valor-de 'bruno alturas 0)                    ; ⇒ 175
(valor-de 'dario alturas 0)                    ; ⇒ 0
(valor-de 'carla '() 0)                        ; ⇒ 0

; La traza de (valor-de 'carla alturas 0): cada renglón vale lo mismo.
(valor-de 'carla '((bruno . 175) (carla . 158)) 0) ; ⇒ 158
(valor-de 'carla '((carla . 158)) 0)           ; ⇒ 158
(cdr '(carla . 158))                           ; ⇒ 158

; Las claves y los valores pueden ser de cualquier tipo. Con números
; como claves, una tabla hace de arreglo: los días de cada mes.
(define dias-del-mes '((1 . 31) (2 . 28) (3 . 31) (4 . 30)))

(valor-de 4 dias-del-mes 'sin-dato)            ; ⇒ 30
(valor-de 13 dias-del-mes 'sin-dato)           ; ⇒ sin-dato

; Un valor que es una lista: el par (clave . lista) se escribe como una
; lista cuyo primer elemento es la clave.
(define horarios '(("Rosario" . (8 14 19)) ("Parana" . (9 15))))

horarios                                       ; ⇒ (("Rosario" 8 14 19) ("Parana" 9 15))
(valor-de "Parana" horarios '())               ; ⇒ (9 15)

; assq, assv y assoc, de la sección 1.6, buscan igual, pero devuelven el
; par entero, o #f si la clave no está. Comparan con eq?, eqv? y equal?.
(assq 'bruno alturas)                          ; ⇒ (bruno . 175)
(assq 'dario alturas)                          ; ⇒ #f
(assv 4 dias-del-mes)                          ; ⇒ (4 . 30)
(assoc "Rosario" horarios)                     ; ⇒ ("Rosario" 8 14 19)

; Por qué el par: si un valor de la tabla puede ser #f, el valor solo no
; distingue «la clave no está» de «está, con valor #f».
(define asistio '((ana . #t) (bruno . #f)))

(valor-de 'bruno asistio #f)                   ; ⇒ #f
(valor-de 'dario asistio #f)                   ; ⇒ #f
(assq 'bruno asistio)                          ; ⇒ (bruno . #f)
(assq 'dario asistio)                          ; ⇒ #f

; valor-de con assoc y cond con =>: el par encontrado pasa a cdr.
; firma: c (tabla-de c v) v -> v
(define (valor-de-con-assoc clave tabla por-omision)
  (cond ((assoc clave tabla) => cdr)
        (else por-omision)))

(valor-de-con-assoc 'bruno alturas 0)          ; ⇒ 175
(valor-de-con-assoc 'dario alturas 0)          ; ⇒ 0

; Una altura como tabla de unidades: cada parte se busca por su nombre.
; firma: (tabla-de simbolo numero) -> numero
(define (en-centimetros altura)
  (+ (* 100 (cdr (assq 'metros altura)))
     (cdr (assq 'centimetros altura))))

(en-centimetros '((metros . 1) (centimetros . 62))) ; ⇒ 162
(en-centimetros '((centimetros . 5) (metros . 1)))  ; ⇒ 105
