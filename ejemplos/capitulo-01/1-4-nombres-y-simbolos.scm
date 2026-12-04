; fuentes: L9-ej3, L9-ej2, L9-ej4, L9-ej5, L9-ej6, TSPL-2.2-ej4, TLS-1.61-1.69
; Dos nombres ligados: uno a un símbolo y otro a un número.
(define rio 'parana)
(define largo-km 4880)

; Sin comilla, el valor ligado; con comilla, el nombre mismo.
rio                          ; ⇒ parana
'rio                         ; ⇒ rio
largo-km                     ; ⇒ 4880
'largo-km                    ; ⇒ largo-km

; symbol? pregunta por el valor, que puede ser un símbolo o no.
(symbol? rio)                ; ⇒ #t
(symbol? largo-km)           ; ⇒ #f
(symbol? 'largo-km)          ; ⇒ #t

; Una lista de valores frente a una lista de nombres.
(list rio largo-km)          ; ⇒ (parana 4880)
(list 'rio 'largo-km)        ; ⇒ (rio largo-km)
'(rio largo-km)              ; ⇒ (rio largo-km)
(list 'rio rio)              ; ⇒ (rio parana)

; Un símbolo es único: eq? compara símbolos, y = compara números.
(eq? rio 'parana)            ; ⇒ #t
(eq? 'rio 'parana)           ; ⇒ #f
(= largo-km 4880)            ; ⇒ #t
(= largo-km 4880.0)          ; ⇒ #t

; eq? con listas: dos listas armadas por separado son objetos distintos.
(eq? (list 'rio 'arroyo) (list 'rio 'arroyo))       ; ⇒ #f
(equal? (list 'rio 'arroyo) (list 'rio 'arroyo))    ; ⇒ #t
(eq? (car (list 'parana 'uruguay)) rio)             ; ⇒ #t

; Citar un dato que se evalúa a sí mismo no cambia su valor.
'4880                        ; ⇒ 4880
(= '4880 4880)               ; ⇒ #t
'"Paraná"                    ; ⇒ "Paraná"
'#t                          ; ⇒ #t
(number? '4880)              ; ⇒ #t
