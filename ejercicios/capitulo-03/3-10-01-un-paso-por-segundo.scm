; fuentes: L4-ej6, L13-ej9
; Una computadora muy lenta da un paso por segundo. Predecir cuántos
; segundos tarda un proceso de cada orden, y después cuántos pasos da
; cada manera de buscar un comercio en una guía.
;;; contexto
; Los pasos de un proceso de cada orden con un dato de tamaño n: a un
; paso por segundo, son también los segundos que tarda.
; firma: natural -> natural
(define (pasos-lineales n)
  n)

; firma: natural -> natural
(define (pasos-cuadraticos n)
  (* n n))

; firma: natural -> natural
(define (pasos-exponenciales n)
  (expt 2 n))

; pasos-logaritmicos: las preguntas que hacen falta, en el peor caso,
; para adivinar un número entre 1 y n preguntando por el medio (3-7-42):
; cuántas veces se parte n por la mitad hasta llegar a 1, más 1.
; firma: natural -> natural
(define (pasos-logaritmicos n)
  (if (< n 2)
      1
      (+ 1 (pasos-logaritmicos (quotient n 2)))))

(define segundos-por-dia 86400)

; Unos 13 800 millones de años, en segundos.
(define edad-del-universo (* 13800000000 365 segundos-por-dia))

; Una guía de 2600 comercios ordenados por nombre: 100 por cada una de
; las 26 letras.
(define comercios 2600)
(define letras 26)
;;; predecir
; Primero, los segundos que tarda cada orden con n = 10, 100 y 1000.
(map pasos-lineales '(10 100 1000))            ; ⇒ (10 100 1000)
; Lineal: el doble de datos, el doble de tiempo; diez veces más datos, diez veces más tiempo.
(map pasos-cuadraticos '(10 100 1000))         ; ⇒ (100 10000 1000000)
; Cuadrático: diez veces más datos, cien veces más tiempo.
(quotient (pasos-cuadraticos 1000) segundos-por-dia) ; ⇒ 11
; Un millón de segundos son once días y medio: quotient descarta el medio día.
(map pasos-logaritmicos '(10 100 1000))        ; ⇒ (4 7 10)
; Logarítmico: diez veces más datos, unos tres pasos más (2³ = 8 se acerca a 10).
(pasos-logaritmicos 1000000)                   ; ⇒ 20
; Son las 20 preguntas del ejercicio 3-7-42: entre 1 y un millón, 2²⁰ = 1 048 576 alcanza.
(map pasos-exponenciales '(10 20))             ; ⇒ (1024 1048576)
; Exponencial: con 10 datos, unos 17 minutos; con 20, más de 12 días.
(> (pasos-exponenciales 50) edad-del-universo) ; ⇒ #f
; 2⁵⁰ segundos son unos 35 millones de años: todavía menos que la edad del universo.
(> (pasos-exponenciales 60) edad-del-universo) ; ⇒ #t
; Diez datos más multiplican el tiempo por 2¹⁰ = 1024: unos 36 000 millones de años. Con n = 100, muchísimo más.
; Ahora la guía. De punta a punta, en el peor caso, se mira cada comercio.
(pasos-lineales comercios)                     ; ⇒ 2600
; El comercio buscado puede ser el último.
(+ letras (quotient comercios letras))         ; ⇒ 126
; Con un índice por letra: a lo sumo 26 letras para encontrar la pestaña, y después los 100 comercios de esa letra.
(define guia-grande (* 100 comercios))
(pasos-lineales guia-grande)                   ; ⇒ 260000
; Cien veces más comercios, cien veces más pasos.
(+ letras (quotient guia-grande letras))       ; ⇒ 10026
; El índice por letra divide el trabajo por 26, pero con cien veces más comercios sigue dando unas ochenta veces más pasos (10 026 contra 126).
(+ letras letras (quotient guia-grande (* letras letras))) ; ⇒ 436
; Un índice dentro de cada letra, por la segunda letra: cada nivel de índice divide lo que queda por 26.
(pasos-logaritmicos guia-grande)               ; ⇒ 18
; Abriendo siempre por el medio, como en 3-7-42: 2¹⁸ = 262 144 alcanza para 260 000 comercios.
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Buscar un comercio en la guía de punta a punta."     ; ⇒ lineal
; En el peor caso se mira cada comercio: n pasos.
"Buscar con un índice por letra, y después de punta a punta entre los comercios de esa letra." ; ⇒ lineal
; 26 + n/26 pasos: dividir por una constante no cambia el orden. Con el doble de comercios, casi el doble de pasos.
"Buscar con índices dentro de índices: por la primera letra, dentro de ella por la segunda, y así, hasta que quede un solo comercio." ; ⇒ logarítmico
; Cada nivel divide lo que queda por 26, y hay unos log₂₆ n niveles: 26 pasos por nivel, a lo sumo 26 · log₂₆ n.
"Adivinar un número entre 1 y n preguntando siempre por el medio (ejercicio 3-7-42)." ; ⇒ logarítmico
; Cada pregunta divide por 2 lo que queda: con el doble de números, una pregunta más.
"Abrir la guía en la primera página." ; ⇒ constante
; No depende de cuántos comercios tenga la guía.
"Revisar uno por uno todos los grupos de comercios que se pueden formar, eligiendo para cada comercio si entra o no." ; ⇒ exponencial
; Cada comercio entra o no: 2ⁿ grupos. Un comercio más duplica el trabajo.
