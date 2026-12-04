; fuentes: ML-1-ej2, FRBA-S1, MIC-ej-estructuras-y-funciones
; La versión pura de la función que alterna una bandera: la bandera
; entra como argumento, y la nueva sale junto con el resultado, en un par.
(define (alternada x par)
  (let ((par-nuevo (not par)))
    (cons (if par-nuevo x (* 2 x))
          par-nuevo)))

(alternada 1 #t)                               ; ⇒ (2 . #f)
(alternada 1 #f)                               ; ⇒ (1 . #t)
; La misma llamada da siempre el mismo resultado.
(alternada 1 #t)                               ; ⇒ (2 . #f)

; La segunda llamada recibe la bandera que devolvió la primera: la
; dependencia está escrita, y el orden de los operandos de + no importa.
(let* ((primera (alternada 1 #t))
       (segunda (alternada 2 (cdr primera))))
  (list (+ (car primera) (car segunda))
        (+ (car segunda) (car primera))))      ; ⇒ (4 4)

; Llamar primero con 2 es otro cálculo, y se escribe de otra manera.
(let* ((primera (alternada 2 #t))
       (segunda (alternada 1 (cdr primera))))
  (+ (car primera) (car segunda)))             ; ⇒ 5
