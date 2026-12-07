; fuentes: HtDP2e-ej-451
;;; propuesto
; Una tabla es el registro (tabla largo funcion): largo es un natural, y
; funcion recibe un índice i, con 0 <= i < largo, y devuelve el número
; que la tabla tiene en ese lugar. Fuera de ese rango no se la consulta:
; puede dar cualquier cosa, o un error. valor-en consulta la tabla.
; Una tabla es creciente si sus valores lo son: el del lugar 0 es menor
; que el del 1, que es menor que el del 2, y así hasta el último.
; A. indice-de-lineal: el índice donde la tabla tiene el valor dado, o
;    #f si no lo tiene, probando los lugares 0, 1, 2, … en orden. Sirve
;    para cualquier tabla. Si el valor se repite, el primer índice.
; B. indice-de: lo mismo, para una tabla creciente, por bisección: se
;    mira el valor del medio del tramo donde puede estar el buscado, y se
;    descarta la mitad donde no puede estar.
; (indice-de 49 (crea-tabla 10 (lambda (i) (* i i)))) ; ⇒ 7
; (indice-de 50 (crea-tabla 10 (lambda (i) (* i i)))) ; ⇒ #f

; firma: natural (natural -> numero) -> tabla
(define (crea-tabla largo funcion)
  (list 'tabla largo funcion))

; firma: tabla -> natural
(define (tabla-largo t)
  (cadr t))

; firma: tabla -> (natural -> numero)
(define (tabla-funcion t)
  (caddr t))

; firma: tabla natural -> numero
(define (valor-en t i)
  ((tabla-funcion t) i))

; firma: numero tabla -> natural o #f
(define (indice-de-lineal valor t)
  ...)

; firma: numero tabla -> natural o #f
(define (indice-de valor t)
  ...)
;;; solucion
; firma: natural (natural -> numero) -> tabla
(define (crea-tabla largo funcion)
  (list 'tabla largo funcion))

; firma: tabla -> natural
(define (tabla-largo t)
  (cadr t))

; firma: tabla -> (natural -> numero)
(define (tabla-funcion t)
  (caddr t))

; firma: tabla natural -> numero
(define (valor-en t i)
  ((tabla-funcion t) i))

; firma: numero tabla -> natural o #f
(define (indice-de-lineal valor t)
  (let buscar-desde ((i 0))
    (cond ((= i (tabla-largo t)) #f)
          ((= (valor-en t i) valor) i)
          (else (buscar-desde (+ i 1))))))

; El valor, si está, está en el tramo de índices [desde, hasta): desde
; incluido, hasta excluido. Cada paso mira el medio y se queda con una
; de las dos mitades, sin el medio.
; firma: numero tabla -> natural o #f
(define (indice-de valor t)
  (let buscar ((desde 0) (hasta (tabla-largo t)))
    (if (>= desde hasta)
        #f
        (let* ((medio (quotient (+ desde hasta) 2))
               (en-el-medio (valor-en t medio)))
          (cond ((= en-el-medio valor) medio)
                ((< en-el-medio valor) (buscar (+ medio 1) hasta))
                (else (buscar desde medio)))))))
;;; alternativa tramo-cerrado
; firma: natural (natural -> numero) -> tabla
(define (crea-tabla largo funcion)
  (list 'tabla largo funcion))

; firma: tabla -> natural
(define (tabla-largo t)
  (cadr t))

; firma: tabla -> (natural -> numero)
(define (tabla-funcion t)
  (caddr t))

; firma: tabla natural -> numero
(define (valor-en t i)
  ((tabla-funcion t) i))

; La lineal, con if, sin let con nombre: una auxiliar que recibe el
; índice.
; firma: numero tabla natural -> natural o #f
(define (indice-desde valor t i)
  (if (= i (tabla-largo t))
      #f
      (if (= (valor-en t i) valor)
          i
          (indice-desde valor t (+ i 1)))))

; firma: numero tabla -> natural o #f
(define (indice-de-lineal valor t)
  (indice-desde valor t 0))

; Con el tramo [izquierdo, derecho], los dos incluidos. Vacío cuando
; izquierdo pasa a derecho.
; firma: numero tabla -> natural o #f
(define (indice-de valor t)
  (let buscar ((izquierdo 0) (derecho (- (tabla-largo t) 1)))
    (if (> izquierdo derecho)
        #f
        (let ((medio (quotient (+ izquierdo derecho) 2)))
          (cond ((= (valor-en t medio) valor) medio)
                ((< (valor-en t medio) valor) (buscar (+ medio 1) derecho))
                (else (buscar izquierdo (- medio 1))))))))
;;; pruebas
(define cuadrados (crea-tabla 10 (lambda (i) (* i i))))
(define septimos (crea-tabla 1000 (lambda (i) (* 7 i))))
(define triples (crea-tabla 1000000 (lambda (i) (* 3 i))))
(define enorme (crea-tabla (expt 10 30) (lambda (i) (* 2 i))))
; Solo el lugar 0 existe: consultar otro es un error.
(define unica (crea-tabla 1 (lambda (i) (if (= i 0) 5 (error "fuera de la tabla:" i)))))
(define vacia (crea-tabla 0 (lambda (i) (error "la tabla está vacía:" i))))
; No es creciente: 0 3 1 4 2.
(define salteada (crea-tabla 5 (lambda (i) (modulo (* 3 i) 5))))
(probar "A: un cuadrado" (indice-de-lineal 49 cuadrados) 7)
(probar "A: no es un cuadrado" (indice-de-lineal 50 cuadrados) #f)
(probar "A: el primer lugar" (indice-de-lineal 0 cuadrados) 0)
(probar "A: 100 está después del último lugar" (indice-de-lineal 100 cuadrados) #f)
(probar "A: una tabla de un lugar" (indice-de-lineal 5 unica) 0)
(probar "A: no se consulta fuera de la tabla" (indice-de-lineal 7 unica) #f)
(probar "A: la tabla vacía" (indice-de-lineal 1 vacia) #f)
(probar "A: una tabla que no es creciente" (indice-de-lineal 4 salteada) 3)
(probar "A: un valor repetido, el primero"
        (indice-de-lineal 1 (crea-tabla 6 (lambda (i) (quotient i 2)))) 2)
(probar "B: un cuadrado" (indice-de 49 cuadrados) 7)
(probar "B: no es un cuadrado" (indice-de 50 cuadrados) #f)
(probar "B: el primer lugar" (indice-de 0 cuadrados) 0)
(probar "B: el último lugar" (indice-de 81 cuadrados) 9)
(probar "B: 100 está después del último lugar" (indice-de 100 cuadrados) #f)
(probar "B: menor que todos" (indice-de -4 cuadrados) #f)
(probar "B: una tabla de un lugar" (indice-de 5 unica) 0)
(probar "B: no se consulta fuera de la tabla" (indice-de 7 unica) #f)
(probar "B: menor que el único" (indice-de 2 unica) #f)
(probar "B: la tabla vacía" (indice-de 1 vacia) #f)
(probar "B: múltiplos de 7" (map (lambda (v) (indice-de v septimos)) '(0 693 694 6993 7000))
        '(0 99 #f 999 #f))
(probar "B: todos los lugares de cuadrados"
        (map (lambda (v) (indice-de v cuadrados)) '(0 1 4 9 16 25 36 49 64 81))
        '(0 1 2 3 4 5 6 7 8 9))
(probar "B: un millón de lugares, el último" (indice-de 2999997 triples) 999999)
(probar "B: un millón de lugares, el medio" (indice-de 1500000 triples) 500000)
(probar "B: un millón de lugares, ausente" (indice-de 2999998 triples) #f)
(probar "B: 10³⁰ lugares" (indice-de (* 2 (expt 10 29)) enorme) (expt 10 29))
(probar "B: 10³⁰ lugares, un impar" (indice-de 12345 enorme) #f)
;;; clasificar
; ¿Cómo crece la cantidad de consultas a la tabla con su largo n, en el
; peor caso?
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"indice-de-lineal" ; ⇒ lineal
; Si el valor no está, consulta los n lugares.
"indice-de, con una tabla creciente" ; ⇒ logarítmico
; Cada consulta descarta la mitad del tramo: con n = 2^k lugares, alcanzan
; unas k + 1 consultas.
;;; clasificar
; Una tabla creciente de 1024 lugares tiene en el lugar 1023 el valor
; buscado. ¿Cuántas consultas hace cada búsqueda hasta encontrarlo?
; opciones: 1, unas 10, 512, 1024
"indice-de-lineal" ; ⇒ 1024
; Prueba los lugares 0, 1, …, 1023: uno por uno.
"indice-de" ; ⇒ unas 10
; Los tramos tienen 1024, 511, 255, 127, … lugares: con la solución, la
; décima consulta da con el lugar 1023. Otra forma de elegir el medio
; puede hacer una más, pero nunca muchas más.
