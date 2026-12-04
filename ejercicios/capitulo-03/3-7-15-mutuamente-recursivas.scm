; fuentes: CA-3.15, CA-3.16
; Dos pares de funciones que se llaman entre sí, como par? e impar? de la
; sección 1.8. Seguir la evaluación por sustitución, predecir valores,
; describir qué argumentos dan cada valor y clasificar el proceso.
;;; contexto
; ida y vuelta: devuelven 0 o 1.
(define (ida n)
  (if (< n 3)
      0
      (vuelta (- n 3))))

(define (vuelta n)
  (if (< n 2)
      1
      (ida (- n 2))))

; cuenta-a y cuenta-b: suman 1 en cada llamada.
(define (cuenta-a n)
  (if (<= n 0)
      0
      (+ 1 (cuenta-b (- n 1)))))

(define (cuenta-b n)
  (if (<= n 0)
      0
      (+ 1 (cuenta-a (- n 2)))))
;;; predecir
(ida 12)                                       ; ⇒ 0
; El valor de toda la sustitución.
(vuelta 9)                                     ; ⇒ 0
; 12 no es menor que 3: ida pasa a vuelta con 12 - 3.
(ida 7)                                        ; ⇒ 0
; 9 no es menor que 2: vuelta pasa a ida con 9 - 2.
(vuelta 4)                                     ; ⇒ 0
; Otra vez ida, con 7 - 3.
(ida 2)                                        ; ⇒ 0
; vuelta, con 4 - 2. Como 2 es menor que 3, ida responde 0: es la respuesta de todas las llamadas.
(ida 13)                                       ; ⇒ 1
; 13, 10, 8, 5, 3, 0: termina en vuelta con 0, que da 1.
(ida 14)                                       ; ⇒ 1
; 14, 11, 9, 6, 4, 1: termina en vuelta con 1.
(ida 15)                                       ; ⇒ 0
; 15, 12, 10, 7, 5, 2, 0: termina en ida con 0, que da 0.
(vuelta 5)                                     ; ⇒ 1
; vuelta con 5 pasa a ida con 3; 3 no es menor que 3, así que ida pasa a vuelta con 0, que da 1.
(cuenta-a 4)                                   ; ⇒ 3
; Toda la sustitución vale 3.
(+ 1 (cuenta-b 3))                             ; ⇒ 3
; 4 no es 0 ni negativo: queda un 1 + pendiente.
(+ 1 (+ 1 (cuenta-a 1)))                       ; ⇒ 3
; cuenta-b resta 2: otro 1 + pendiente.
(+ 1 (+ 1 (+ 1 (cuenta-b 0))))                 ; ⇒ 3
; cuenta-a resta 1.
(+ 1 (+ 1 (+ 1 0)))                            ; ⇒ 3
; Con 0, cuenta-b da 0, y se hacen las sumas pendientes.
(cuenta-a 6)                                   ; ⇒ 4
; 6, 5, 3, 2 y 0: las cuatro primeras suman 1, y la de 0 da 0.
(cuenta-a 7)                                   ; ⇒ 5
; 7, 6, 4, 3, 1 y 0: las cinco primeras suman 1, y la de 0 da 0.
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera ida?"                     ; ⇒ iterativo
; Cada llamada a la otra función es la alternativa de un if: su valor es la respuesta. Las dos funciones juntas no dejan nada pendiente.
"¿Qué proceso genera cuenta-a?"                ; ⇒ recursivo
; Cada llamada deja un 1 + pendiente.
;;; clasificar
; ¿Qué números n dan (ida n) igual a 1?
; opciones: los múltiplos de 5, los de resto 3 o 4 al dividir por 5, los impares, los mayores que 2
"(ida n) da 1 cuando n es..."                  ; ⇒ los de resto 3 o 4 al dividir por 5
; Cada vuelta completa, de ida a vuelta y otra vez a ida, resta 5. Por eso (ida n) vale lo mismo que (ida (- n 5)), y alcanza con mirar de 0 a 4: 0, 1 y 2 dan 0 enseguida; 3 y 4 pasan a vuelta con 0 y con 1, que dan 1.
