; fuentes: —
; Dos nombres ligados.
(define rio 'parana)
(define largo-km 4880)

; Sin unquote, la cuasicita es igual a la cita.
`(rio largo-km)                          ; ⇒ (rio largo-km)
`(+ 1 2)                                 ; ⇒ (+ 1 2)

; unquote (la coma) evalúa lo que sigue y pone su valor.
`(el ,rio mide ,largo-km km)             ; ⇒ (el parana mide 4880 km)
(list 'el rio 'mide largo-km 'km)        ; ⇒ (el parana mide 4880 km)
`(el doble es ,(* 2 largo-km))           ; ⇒ (el doble es 9760)
`(datos (,rio ,largo-km))                ; ⇒ (datos (parana 4880))

; unquote-splicing (coma y arroba) pone los elementos de una lista.
(define afluentes '(salado carcarana iguazu))
`(afluentes ,afluentes)                  ; ⇒ (afluentes (salado carcarana iguazu))
`(afluentes ,@afluentes)                 ; ⇒ (afluentes salado carcarana iguazu)
(cons 'afluentes afluentes)              ; ⇒ (afluentes salado carcarana iguazu)
`(,@afluentes y mas)                     ; ⇒ (salado carcarana iguazu y mas)
(append afluentes '(y mas))              ; ⇒ (salado carcarana iguazu y mas)

; Un programa armado como dato.
(define n 12)
`(* ,n ,n)                               ; ⇒ (* 12 12)
`(+ ,@(list 1 2 3))                      ; ⇒ (+ 1 2 3)

; Las formas largas.
(quasiquote (a (unquote (+ 1 2))))       ; ⇒ (a 3)
'`(a ,b ,@c)                             ; ⇒ (quasiquote (a (unquote b) (unquote-splicing c)))
