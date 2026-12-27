; fuentes: CA-12.29
;;; propuesto
; maneras-de-repartir: cuántas maneras hay de repartir n estudiantes en
; k equipos, ninguno vacío. No importa el orden de los equipos ni el de
; los estudiantes dentro de cada uno. El primer estudiante forma un
; equipo solo (los demás se reparten en k - 1 equipos), o se suma a uno
; de los k equipos en que se repartieron los demás.
; llamadas-de-maneras-de-repartir: cuántas llamadas hace, contando la
; primera.
; (maneras-de-repartir 4 2) ; ⇒ 7
; (maneras-de-repartir 3 3) ; ⇒ 1

; firma: natural natural -> natural
(define (maneras-de-repartir n k)
  ...)

; firma: natural natural -> natural
(define (llamadas-de-maneras-de-repartir n k)
  ...)
;;; solucion
; Repartir n en n equipos es una sola manera (cada uno solo; también 0 en
; 0). Sin equipos para alguien, o con más equipos que estudiantes, no
; hay ninguna.
; firma: natural natural -> natural
(define (maneras-de-repartir n k)
  (cond ((= k n) 1)
        ((or (= k 0) (> k n)) 0)
        (else (+ (maneras-de-repartir (- n 1) (- k 1))
                 (* k (maneras-de-repartir (- n 1) k))))))

; La gemela: un caso base es una llamada; las demás, una más las de sus
; dos subproblemas. Multiplicar por k no agrega llamadas.
; firma: natural natural -> natural
(define (llamadas-de-maneras-de-repartir n k)
  (cond ((= k n) 1)
        ((or (= k 0) (> k n)) 1)
        (else (+ 1
                 (llamadas-de-maneras-de-repartir (- n 1) (- k 1))
                 (llamadas-de-maneras-de-repartir (- n 1) k)))))
;;; pruebas
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))
(probar "4 en 2 equipos" (maneras-de-repartir 4 2) 7)
(probar "3 en 3 equipos" (maneras-de-repartir 3 3) 1)
(probar "5 en un equipo" (maneras-de-repartir 5 1) 1)
(probar "nadie en ningún equipo" (maneras-de-repartir 0 0) 1)
(probar "3 en ningún equipo" (maneras-de-repartir 3 0) 0)
(probar "más equipos que estudiantes" (maneras-de-repartir 2 3) 0)
(probar "6 en 3 equipos" (maneras-de-repartir 6 3) 90)
(probar "10 en 3 equipos" (maneras-de-repartir 10 3) 9330)
(probar "en 2 equipos: 2^(n-1) - 1" (maneras-de-repartir 9 2) 255)
(probar "en n - 1 equipos: un par junto" (maneras-de-repartir 7 6) 21)
(probar "llamadas: un caso base" (llamadas-de-maneras-de-repartir 3 3) 1)
(probar "llamadas: más equipos que estudiantes" (llamadas-de-maneras-de-repartir 2 3) 1)
(probar "llamadas de (4 2)" (llamadas-de-maneras-de-repartir 4 2) 11)
(probar "llamadas de (10 3)" (llamadas-de-maneras-de-repartir 10 3) 239)
(probar "llamadas: el árbol de Pascal"
        (llamadas-de-maneras-de-repartir 16 8)
        (- (* 2 (elemento-de-pascal 16 8)) 1))
;;; contexto
; Una versión con un caso base de menos.
(define (intento n k)
  (cond ((= k n) 1)
        ((= k 0) 0)
        (else (+ (intento (- n 1) (- k 1))
                 (* k (intento (- n 1) k))))))
;;; predecir
(intento 4 2)                                  ; ⇒ 7
; Con k ≤ n funciona: nunca llega a un par con más equipos que estudiantes, porque el par (k, k) es un caso base antes.
(intento 3 3)                                  ; ⇒ 1
; Tantos equipos como estudiantes: el primer caso.
(intento 4 0)                                  ; ⇒ 0
; Hay estudiantes y no hay equipos.
(intento 2 3)                                  ; ⇒ no-termina
; Con k > n no hay caso base que lo detenga: n baja a 1, 0, -1, … y k nunca es igual a n. La llamada (intento (- n 1) k) conserva k = 3 para siempre.
;;; clasificar
; ¿Cómo crece cada cantidad?
; opciones: constante, lineal, cuadrático, exponencial
"Las maneras de repartir n estudiantes en 2 equipos, según n." ; ⇒ exponencial
; 2^(n-1) - 1: con un estudiante más, el doble y uno más.
"Las llamadas de (maneras-de-repartir n 1), según n." ; ⇒ lineal
; 2n - 1: el árbol es casi una cadena.
"Las llamadas de (maneras-de-repartir n 2), según n." ; ⇒ cuadrático
; 2 C(n, 2) - 1 = n(n - 1) - 1: las maneras crecen como 2^n, pero las llamadas no, porque multiplicar por k no abre llamadas.
"Las llamadas de (maneras-de-repartir (* 2 k) k), según k." ; ⇒ exponencial
; 2 C(2k, k) - 1, que casi se cuadruplica de k a k + 1.
"Los pares (n k) distintos que recibe (maneras-de-repartir (* 2 k) k), según k." ; ⇒ cuadrático
; Los mismos del árbol de Pascal: unos (k + 1)^2. Mucho cómputo, poca variedad.
