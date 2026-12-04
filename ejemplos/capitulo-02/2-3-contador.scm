; fuentes: TYS-5-ej4, TSPL-2.9-ej4, TYS-5-ej2, TSPL-2.9-ej1, L12-ej1, TYS-2.1.4-ej8, DP-Q1.1-6, DP-Q1.1-7, DP-ej-red-de-dependencias, DP-ej-funciones-como-datos, DP-Q7.1-2
; El contador, sin nada escondido: recibe la cuenta y devuelve un par con
; el número que da (car) y la cuenta que sigue (cdr).
(define (siguiente n)
  (cons (+ n 1) (+ n 1)))

(siguiente 0)                                  ; ⇒ (1 . 1)
(siguiente 0)                                  ; ⇒ (1 . 1)
(siguiente 1)                                  ; ⇒ (2 . 2)

; Tres llamadas seguidas: cada una recibe la cuenta que dejó la anterior.
(let* ((primera (siguiente 0))
       (segunda (siguiente (cdr primera)))
       (tercera (siguiente (cdr segunda))))
  (list (car primera) (car segunda) (car tercera))) ; ⇒ (1 2 3)

; Dos llamadas seguidas, sumadas: lo que hacía (+ (contador) (contador)).
(let* ((primera (siguiente 0))
       (segunda (siguiente (cdr primera))))
  (+ (car primera) (car segunda)))             ; ⇒ 3

; Una sola llamada, duplicada: lo que hacía (* 2 (contador)).
(let ((primera (siguiente 0)))
  (* 2 (car primera)))                         ; ⇒ 2

; La misma llamada dos veces vale lo mismo que una vez duplicada.
(+ (car (siguiente 0)) (car (siguiente 0)))    ; ⇒ 2
(* 2 (car (siguiente 0)))                      ; ⇒ 2

; Una función sin argumentos es una constante: da siempre lo mismo.
(define (tasa)
  21)

(tasa)                                         ; ⇒ 21
(+ (tasa) (tasa))                              ; ⇒ 42
(* 2 (tasa))                                   ; ⇒ 42
