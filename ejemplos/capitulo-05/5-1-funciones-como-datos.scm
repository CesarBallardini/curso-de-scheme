; fuentes: FRSF-fos2026-definicion, FRSF-fos-listaf, UA-T2-5.1/5.3, 61A-L2.1, V-2A, MK-AP-1..13, DP-Q2.1-6, DP-Q6.1-5
; Un procedimiento es un valor, como un número: tiene un nombre, se pasa
; como argumento, se devuelve como resultado y se guarda en una lista.

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (cubo x)
  (* x x x))

; El nombre cuadrado vale un procedimiento, y otro nombre puede valer lo
; mismo.
cuadrado                                       ; ⇒ #<procedure>
(define al-cuadrado cuadrado)
(al-cuadrado 7)                                ; ⇒ 49
(procedure? cuadrado)                          ; ⇒ #t
(procedure? (cuadrado 3))                      ; ⇒ #f
(procedure? 'cuadrado)                         ; ⇒ #f
(procedure? car)                               ; ⇒ #t

; Una lambda es un procedimiento sin nombre, que se puede aplicar en el
; acto.
((lambda (x) (+ x 1)) 41)                      ; ⇒ 42

; En una lista. Con list, la lista guarda los dos procedimientos; con la
; cita, guarda dos símbolos, que no se pueden aplicar.
(define potencias (list cuadrado cubo))
((car potencias) 4)                            ; ⇒ 16
((cadr potencias) 4)                           ; ⇒ 64
(define nombres '(cuadrado cubo))
(symbol? (car nombres))                        ; ⇒ #t
((car nombres) 4)                              ; ⇒ error

; Como argumento. saludo recibe la función que arma el título.
; firma: (cadena -> cadena) cadena -> cadena
(define (saludo titulado nombre)
  (string-append "Buenos días, " (titulado nombre) "."))

; firma: cadena -> cadena
(define (con-doctora nombre)
  (string-append "Dra. " nombre))

; firma: cadena -> cadena
(define (con-licenciado nombre)
  (string-append "Lic. " nombre))

; firma: cadena -> cadena
(define (sin-titulo nombre)
  nombre)

(saludo con-doctora "Paz")                     ; ⇒ "Buenos días, Dra. Paz."
(saludo con-licenciado "Rocha")                ; ⇒ "Buenos días, Lic. Rocha."
(saludo sin-titulo "Rocha")                    ; ⇒ "Buenos días, Rocha."
(saludo (lambda (n) (string-append n " (invitada)")) "Ema")
                                               ; ⇒ "Buenos días, Ema (invitada)."

; El menor de dos valores según una medida: la medida es un argumento.
; firma: (a -> numero) a a -> a
(define (menor-segun medida a b)
  (if (<= (medida a) (medida b))
      a
      b))

(menor-segun abs -7 3)                         ; ⇒ 3
(menor-segun string-length "mate" "te")        ; ⇒ "te"
(menor-segun cuadrado -2 1)                    ; ⇒ 1
(menor-segun - 4 9)                            ; ⇒ 9

; apply y map, de las secciones 1.5 y 1.8, también reciben un
; procedimiento: son de orden superior.
(map cubo '(1 2 3))                            ; ⇒ (1 8 27)
(map (lambda (f) (f 3)) potencias)             ; ⇒ (9 27)
(apply max '(4 9 2))                           ; ⇒ 9

; apply en una recursión: suma-de recibe cualquier cantidad de números,
; y se llama a sí misma con el resto, que es una lista.
; firma: numero ... -> numero
(define (suma-de . numeros)
  (if (null? numeros)
      0
      (+ (car numeros) (apply suma-de (cdr numeros)))))

(suma-de 1 2 3 4)                              ; ⇒ 10
(suma-de)                                      ; ⇒ 0
