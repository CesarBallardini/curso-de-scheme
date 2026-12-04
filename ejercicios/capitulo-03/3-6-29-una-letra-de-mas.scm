; fuentes: CS3-fa91-f-P5, CS3-sp92-f-P6a, CS3-sp92-f-P6b, CS3-sp92-f-P6c
;;; propuesto
; con-una-letra-insertada?: si la palabra larga es la corta con una letra
; insertada en algún lugar. Las palabras son listas de letras (símbolos).
; (con-una-letra-insertada? '(g a t o) '(g a t o s)) ; ⇒ #t
; (con-una-letra-insertada? '(g t o) '(g a t o)) ; ⇒ #t
; (con-una-letra-insertada? '(g a t o) '(p a t o s)) ; ⇒ #f

; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (con-una-letra-insertada? corta larga)
  ...)
;;; solucion
; Si sacar la primera letra de larga deja la corta, la insertada es esa.
; Si no, las primeras tienen que coincidir, y la letra insertada está más
; adelante.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (con-una-letra-insertada? corta larga)
  (cond ((null? larga) #f)
        ((equal? corta (cdr larga)) #t)
        ((null? corta) #f)
        ((eq? (car corta) (car larga))
         (con-una-letra-insertada? (cdr corta) (cdr larga)))
        (else #f)))
;;; pruebas
(probar "al final" (con-una-letra-insertada? '(g a t o) '(g a t o s)) #t)
(probar "en el medio" (con-una-letra-insertada? '(g t o) '(g a t o)) #t)
(probar "al principio" (con-una-letra-insertada? '(s o l) '(a s o l)) #t)
(probar "una letra repetida" (con-una-letra-insertada? '(s o l) '(s o o l)) #t)
(probar "otra letra cambiada" (con-una-letra-insertada? '(g a t o) '(p a t o s)) #f)
(probar "dos letras de diferencia" (con-una-letra-insertada? '(s o l) '(s o l e s)) #f)
(probar "iguales" (con-una-letra-insertada? '(s o l) '(s o l)) #f)
(probar "una cambiada" (con-una-letra-insertada? '(s o l) '(s a l)) #f)
(probar "desde la vacía" (con-una-letra-insertada? '() '(a)) #t)
;;; contexto
; Una versión con un error: cuando las primeras letras difieren, compara
; los restos de las dos palabras, como si la letra se hubiera cambiado en
; lugar de insertado; y si la corta se termina, responde #t.
(define (intento corta larga)
  (cond ((null? corta) #t)
        ((null? larga) #f)
        ((eq? (car corta) (car larga)) (intento (cdr corta) (cdr larga)))
        (else (equal? (cdr corta) (cdr larga)))))
;;; predecir
(intento '(s o l) '(s o l a))                  ; ⇒ #t
; Acierta: la a está al final, y la corta se termina con una letra de sobra en la larga.
(intento '(s o l) '(s a l))                    ; ⇒ #t
; Falso positivo: o y a difieren, y los restos (l) y (l) son iguales; pero sal no es sol con una letra insertada.
(intento '(s o l) '(s o l e s))                ; ⇒ #t
; Falso positivo: la corta se termina, y la versión no mira cuántas letras sobran.
(intento '(s o l) '(a s o l))                  ; ⇒ #f
; Falso negativo: s y a difieren, y los restos (o l) y (s o l) no son iguales.
(intento '(s o l) '(s o o l))                  ; ⇒ #f
; Falso negativo: s y o coinciden; después l y o difieren, y () no es (l).
;;; clasificar
; opciones: acierta, falso positivo, falso negativo
"(intento '(s o l) '(s o l))" ; ⇒ falso positivo
; Responde #t: recorre las dos hasta que la corta se termina, aunque no sobre ninguna letra.
"(intento '(s o l) '(s o l a))" ; ⇒ acierta
; Responde #t, y sola es sol con la a insertada al final.
"(intento '(s o l) '(s a l))" ; ⇒ falso positivo
; Responde #t, y sal tiene una letra cambiada, no insertada.
"(intento '(s o l) '(a s o l))" ; ⇒ falso negativo
; Responde #f, y asol es sol con la a insertada al principio.
