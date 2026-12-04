; fuentes: 6090-HW1-2, 6090-HW1-3
;;; propuesto
; Parte B. Definir los nombres que faltan para que cada expresión
; tenga el valor indicado.
; (+ x (* y 3))                               vale 13
(define x ...)
(define y ...)
; (= m (* -1 (+ m 2)))                        vale #t
(define m ...)
; (string-append "¡" saludo ", " nombre "!")  vale "¡Buen día, Ana!"
(define saludo ...)
(define nombre ...)

; Parte C. Completar cada hueco para que la expresión tenga el valor
; indicado.
; (+ 3 (abs hueco-1))                                    vale 5
(define hueco-1 ...)
; (> (expt 2 hueco-2) 1000)                              vale #t
(define hueco-2 ...)
; (string-append "sol" hueco-3 "dad")                    vale "soledad"
(define hueco-3 ...)
; (string-append (number->string (gcd 36 hueco-4)) " lados") vale "12 lados"
(define hueco-4 ...)
;;; solucion
(define x 4)
(define y 3)
(define m -1)
(define saludo "Buen día")
(define nombre "Ana")

(define hueco-1 2)
(define hueco-2 10)
(define hueco-3 "e")
(define hueco-4 12)
;;; alternativa otros-valores
(define x 7)
(define y 2)
(define m -1)
(define saludo "Buen día")
(define nombre "Ana")

(define hueco-1 -2)
(define hueco-2 (* 2 10))
(define hueco-3 (string #\e))
(define hueco-4 (* 5 12))
;;; pruebas
(probar "B1: (+ x (* y 3)) vale 13" (+ x (* y 3)) 13)
(probar "B2: (= m (* -1 (+ m 2))) vale #t" (= m (* -1 (+ m 2))) #t)
(probar "B3: el saludo a Ana" (string-append "¡" saludo ", " nombre "!") "¡Buen día, Ana!")
(probar "C1: (+ 3 (abs hueco-1)) vale 5" (+ 3 (abs hueco-1)) 5)
(probar "C2: (> (expt 2 hueco-2) 1000) vale #t" (> (expt 2 hueco-2) 1000) #t)
(probar "C3: soledad" (string-append "sol" hueco-3 "dad") "soledad")
(probar "C4: 12 lados" (string-append (number->string (gcd 36 hueco-4)) " lados") "12 lados")
;;; clasificar
; Parte A, la clase. Las formas son las de una sesión del intérprete, en
; ese orden. Elegir la clase de cada una. Las dos cadenas se muestran
; como texto, con sus comillas.
; opciones: autoevaluada, nombre, combinación, forma especial
57                              ; ⇒ autoevaluada
000                             ; ⇒ autoevaluada
"\"¡uf!\""                      ; ⇒ autoevaluada
(* 7 8)                         ; ⇒ combinación
"\"(* 7 8)\""                   ; ⇒ autoevaluada
; Entre comillas, el texto es una cadena, y no se evalúa.
(/ 5 0)                         ; ⇒ combinación
(define norte 30)               ; ⇒ forma especial
(define sur 12)                 ; ⇒ forma especial
(- norte sur)                   ; ⇒ combinación
(define este sur)               ; ⇒ forma especial
(define oeste (+ este sur))     ; ⇒ forma especial
oeste                           ; ⇒ nombre
(sur + 4)                       ; ⇒ combinación
(define op -)                   ; ⇒ forma especial
op                              ; ⇒ nombre
(op norte sur)                  ; ⇒ combinación
(if (< oeste norte) norte sur)  ; ⇒ forma especial
(if "falso" 1 2)                ; ⇒ forma especial
;;; predecir
; Parte A, el valor. La misma sesión: cada define se evalúa sin
; pregunta, y las filas siguientes ven lo que define.
57                              ; ⇒ 57
000                             ; ⇒ 0
"¡uf!"                          ; ⇒ "¡uf!"
(* 7 8)                         ; ⇒ 56
"(* 7 8)"                       ; ⇒ "(* 7 8)"
(/ 5 0)                         ; ⇒ error
(define norte 30)
(define sur 12)
(- norte sur)                   ; ⇒ 18
(define este sur)
(define oeste (+ este sur))
oeste                           ; ⇒ 24
(sur + 4)                       ; ⇒ error
(define op -)
op                              ; ⇒ procedimiento
(op norte sur)                  ; ⇒ 18
(if (< oeste norte) norte sur)  ; ⇒ 30
(if "falso" 1 2)                ; ⇒ 1
