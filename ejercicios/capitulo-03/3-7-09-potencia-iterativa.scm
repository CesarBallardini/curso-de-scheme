; fuentes: UA06-C3-E6, L4-ej9, CA-3.18
;;; propuesto
; producto-por-potencia-entera: a por b elevado a la e, para cualquier
; entero e, con un proceso iterativo. Con e positivo se multiplica a por b;
; con e negativo, b^e es 1 / b^(-e), y se divide a por b.
; Invariante: (producto-por-potencia-entera a b e) = a · b^e
; potencia-entera: b elevado a la e, con e entero; b distinto de 0 si e es
; negativo.
; (potencia-entera 2 10) ; ⇒ 1024
; (potencia-entera 2 -3) ; ⇒ 1/8

; firma: numero numero entero -> numero
(define (producto-por-potencia-entera a b e)
  ...)

; firma: numero entero -> numero
(define (potencia-entera b e)
  ...)
;;; solucion
; Invariante: (producto-por-potencia-entera a b e) = a · b^e
; firma: numero numero entero -> numero
(define (producto-por-potencia-entera a b e)
  (cond ((= e 0) a)
        ((> e 0) (producto-por-potencia-entera (* a b) b (- e 1)))
        (else (producto-por-potencia-entera (/ a b) b (+ e 1)))))

; firma: numero entero -> numero
(define (potencia-entera b e)
  (producto-por-potencia-entera 1 b e))
;;; alternativa por-el-opuesto
; Con e negativo, se calcula la potencia de -e y se toma el recíproco.
; firma: numero numero natural -> numero
(define (producto-por-potencia a b e)
  (if (= e 0)
      a
      (producto-por-potencia (* a b) b (- e 1))))

; firma: numero numero entero -> numero
(define (producto-por-potencia-entera a b e)
  (if (< e 0)
      (/ a (producto-por-potencia 1 b (- e)))
      (producto-por-potencia a b e)))

; firma: numero entero -> numero
(define (potencia-entera b e)
  (producto-por-potencia-entera 1 b e))
;;; pruebas
(probar "dos a la diez" (potencia-entera 2 10) 1024)
(probar "exponente cero" (potencia-entera 5 0) 1)
(probar "exponente negativo" (potencia-entera 2 -3) 1/8)
(probar "base negativa" (potencia-entera -3 3) -27)
(probar "base racional, exponente negativo" (potencia-entera 2/3 -2) 9/4)
(probar "con a" (producto-por-potencia-entera 5 2 3) 40)
(probar "con a y e negativo" (producto-por-potencia-entera 5 2 -1) 5/2)
(probar "como expt" (potencia-entera 7 -4) (expt 7 -4))
;;; contexto
; La potencia recursiva, que divide para los exponentes negativos.
(define (potencia-recursiva b e)
  (cond ((= e 0) 1)
        ((> e 0) (* b (potencia-recursiva b (- e 1))))
        (else (/ (potencia-recursiva b (+ e 1)) b))))
;;; predecir
(potencia-recursiva 2 -3)                      ; ⇒ 1/8
; El valor de toda la traza.
(/ (potencia-recursiva 2 -2) 2)                ; ⇒ 1/8
; e es negativo: se pide la potencia de -2 y se deja la división pendiente.
(/ (/ (potencia-recursiva 2 -1) 2) 2)          ; ⇒ 1/8
; Otra división pendiente.
(/ (/ (/ (potencia-recursiva 2 0) 2) 2) 2)     ; ⇒ 1/8
; Y otra: la traza crece hacia la izquierda.
(/ (/ (/ 1 2) 2) 2)                            ; ⇒ 1/8
; Con e = 0, 1; después se hacen las tres divisiones, de adentro hacia afuera.
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera potencia-recursiva?"      ; ⇒ recursivo
; La llamada es un argumento de * o de /: queda una operación pendiente por capa.
"¿Qué proceso genera producto-por-potencia-entera?" ; ⇒ iterativo
; Las dos llamadas son la respuesta de su cláusula del cond: están en cola.
