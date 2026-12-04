; fuentes: 61A-F3.P3
;;; propuesto
; Tres maneras de calcular 2^n, ya escritas: potencia-de-dos multiplica
; por 2 el resultado de n - 1; potencia-de-dos-en-arbol suma consigo
; mismo el resultado de n - 1, escribiendo la llamada dos veces; y
; potencia-de-dos-rapida eleva al cuadrado con un exponente par, como
; potencia-rapida de la sección.
; llamadas-de-potencia-de-dos-en-arbol: cuántas veces se llama a
; potencia-de-dos-en-arbol para calcular (potencia-de-dos-en-arbol n),
; contando la primera.
; potencia-de-dos-con-let: 2^n, sumando consigo mismo el resultado de
; n - 1 como potencia-de-dos-en-arbol, pero con una sola llamada.
; (llamadas-de-potencia-de-dos-en-arbol 2) ; ⇒ 7
; (potencia-de-dos-con-let 10) ; ⇒ 1024

; firma: natural -> natural
(define (potencia-de-dos n)
  (if (= n 0)
      1
      (* 2 (potencia-de-dos (- n 1)))))

; firma: natural -> natural
(define (potencia-de-dos-en-arbol n)
  (if (= n 0)
      1
      (+ (potencia-de-dos-en-arbol (- n 1))
         (potencia-de-dos-en-arbol (- n 1)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: natural -> natural
(define (potencia-de-dos-rapida n)
  (cond ((= n 0) 1)
        ((even? n) (cuadrado (potencia-de-dos-rapida (quotient n 2))))
        (else (* 2 (potencia-de-dos-rapida (- n 1))))))

; firma: natural -> natural
(define (llamadas-de-potencia-de-dos-en-arbol n)
  ...)

; firma: natural -> natural
(define (potencia-de-dos-con-let n)
  ...)
;;; solucion
; firma: natural -> natural
(define (potencia-de-dos n)
  (if (= n 0)
      1
      (* 2 (potencia-de-dos (- n 1)))))

; firma: natural -> natural
(define (potencia-de-dos-en-arbol n)
  (if (= n 0)
      1
      (+ (potencia-de-dos-en-arbol (- n 1))
         (potencia-de-dos-en-arbol (- n 1)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: natural -> natural
(define (potencia-de-dos-rapida n)
  (cond ((= n 0) 1)
        ((even? n) (cuadrado (potencia-de-dos-rapida (quotient n 2))))
        (else (* 2 (potencia-de-dos-rapida (- n 1))))))

; El caso base es una llamada; las demás son una más las de sus dos
; llamadas sobre n - 1, que cuestan lo mismo: se cuenta una y se duplica.
; firma: natural -> natural
(define (llamadas-de-potencia-de-dos-en-arbol n)
  (if (= n 0)
      1
      (+ 1 (* 2 (llamadas-de-potencia-de-dos-en-arbol (- n 1))))))

; El resultado de n - 1 se calcula una vez y se nombra.
; firma: natural -> natural
(define (potencia-de-dos-con-let n)
  (if (= n 0)
      1
      (let ((anterior (potencia-de-dos-con-let (- n 1))))
        (+ anterior anterior))))
;;; alternativa gemela-con-dos-llamadas
; firma: natural -> natural
(define (potencia-de-dos n)
  (if (= n 0)
      1
      (* 2 (potencia-de-dos (- n 1)))))

; firma: natural -> natural
(define (potencia-de-dos-en-arbol n)
  (if (= n 0)
      1
      (+ (potencia-de-dos-en-arbol (- n 1))
         (potencia-de-dos-en-arbol (- n 1)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: natural -> natural
(define (potencia-de-dos-rapida n)
  (cond ((= n 0) 1)
        ((even? n) (cuadrado (potencia-de-dos-rapida (quotient n 2))))
        (else (* 2 (potencia-de-dos-rapida (- n 1))))))

; La cuenta con la forma exacta de la función: tarda lo mismo que ella.
; firma: natural -> natural
(define (llamadas-de-potencia-de-dos-en-arbol n)
  (if (= n 0)
      1
      (+ 1
         (llamadas-de-potencia-de-dos-en-arbol (- n 1))
         (llamadas-de-potencia-de-dos-en-arbol (- n 1)))))

; Los argumentos de una aplicación se calculan una vez cada uno: el
; resultado de n - 1 queda ligado al parámetro de doble.
; firma: natural -> natural
(define (doble x)
  (+ x x))

; firma: natural -> natural
(define (potencia-de-dos-con-let n)
  (if (= n 0)
      1
      (doble (potencia-de-dos-con-let (- n 1)))))
;;; pruebas
(probar "llamadas con 0" (llamadas-de-potencia-de-dos-en-arbol 0) 1)
(probar "llamadas con 2" (llamadas-de-potencia-de-dos-en-arbol 2) 7)
(probar "llamadas: 2^(n + 1) - 1"
        (map llamadas-de-potencia-de-dos-en-arbol '(1 3 4 5 8 10 12))
        (map (lambda (n) (- (expt 2 (+ n 1)) 1)) '(1 3 4 5 8 10 12)))
(probar "con let, 0" (potencia-de-dos-con-let 0) 1)
(probar "con let, 10" (potencia-de-dos-con-let 10) 1024)
(probar "con let, como las otras"
        (map potencia-de-dos-con-let '(1 2 3 7 12 16))
        (map potencia-de-dos '(1 2 3 7 12 16)))
(probar "con let, 2^64" (potencia-de-dos-con-let 64) (potencia-de-dos-rapida 64))
;;; clasificar
; ¿Cómo crece, con n, lo que dice cada fila?
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"las llamadas de potencia-de-dos"              ; ⇒ lineal
; Una por cada n, n − 1, ..., 0: n + 1.
"las llamadas de potencia-de-dos-en-arbol"     ; ⇒ exponencial
; Cada llamada que no es el caso base abre dos: 2ⁿ⁺¹ − 1.
"las llamadas de potencia-de-dos-rapida"       ; ⇒ logarítmico
; Con n par, el exponente se parte por la mitad; con n impar, el siguiente es par: a lo sumo dos llamadas por cada cifra binaria de n.
"las llamadas de potencia-de-dos-con-let"      ; ⇒ lineal
; Las mismas n + 1 que potencia-de-dos: el let calcula una vez lo que el árbol calculaba dos.
"el valor de (potencia-de-dos n)"              ; ⇒ exponencial
; El valor es 2ⁿ: crece exponencialmente aunque se calcule con n multiplicaciones. No hay que confundir el tamaño del resultado con el trabajo de calcularlo.
