; fuentes: CA-ej-juntar-copias, MIC-ej-mapcar
; Dos funciones de n copias, con n de 1 en adelante.

; La potencia, como en el ejercicio 1-8-09, pero desde una copia: b
; multiplicada por sí misma, n veces.
; firma: numero natural-positivo -> numero
(define (potencia b n)
  (if (= n 1)
      b
      (* (potencia b (- n 1)) b)))

; Una figura es una lista de renglones (cadenas), de arriba abajo.
; columna: n copias de la figura, una debajo de la otra.
; firma: (lista-de cadena) natural-positivo -> (lista-de cadena)
(define (columna figura n)
  (if (= n 1)
      figura
      (append (columna figura (- n 1)) figura)))

(potencia 2 10)                                ; ⇒ 1024
(potencia 5 1)                                 ; ⇒ 5
(columna '("/\\" "\\/") 3)                     ; ⇒ ("/\\" "\\/" "/\\" "\\/" "/\\" "\\/")

; Las dos tienen la misma estructura: una copia sola si n es 1, y si no,
; n − 1 copias juntadas con una más. Solo cambia la operación que junta,
; * o append. La operación pasa a ser un parámetro.
; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas op x n)
  (if (= n 1)
      x
      (op (copias-juntadas op x (- n 1)) x)))

; firma: numero natural-positivo -> numero
(define (potencia b n)
  (copias-juntadas * b n))

; firma: (lista-de cadena) natural-positivo -> (lista-de cadena)
(define (columna figura n)
  (copias-juntadas append figura n))

(potencia 2 10)                                ; ⇒ 1024
(columna '("/\\" "\\/") 3)                     ; ⇒ ("/\\" "\\/" "/\\" "\\/" "/\\" "\\/")

; Otras operaciones, sin otra recursión: la suma da el producto, y
; string-append, una cadena repetida.
(copias-juntadas + 7 4)                        ; ⇒ 28
(copias-juntadas string-append "ja" 3)         ; ⇒ "jajaja"
(copias-juntadas max 9 5)                      ; ⇒ 9

; La potencia modular: el resto de b elevado a n en la división por m.
; La operación multiplica y se queda con el resto, y se escribe en el
; lugar, con una lambda sin nombre que usa la m del parámetro. Así, si b
; es menor que m, los números nunca pasan de m · m.
; firma: entero natural-positivo natural-positivo -> natural
(define (potencia-modular b n m)
  (copias-juntadas (lambda (x y) (remainder (* x y) m)) b n))

(potencia-modular 3 5 7)                       ; ⇒ 5
(remainder (potencia 3 5) 7)                   ; ⇒ 5
(potencia-modular 2 100 13)                    ; ⇒ 3
(potencia-modular 10 50 7)                     ; ⇒ 2
