; fuentes: UCO13-P5-E6..E7
;;; propuesto
; Un polinomio en x, como 3x² + 1, es un tipo abstracto con cuatro
; operaciones, su interfaz:
; - polinomio-cero: el polinomio que vale 0 (una constante);
; - (coeficiente p k): el coeficiente de x^k, 0 si el término no está;
; - (grado p): el mayor k con coeficiente distinto de 0 (0 para el cero);
; - (polinomio-con-coeficiente p k c): otro polinomio, igual a p salvo
;   que el coeficiente de x^k es c.
; Representación A, densa: la lista de los coeficientes desde el grado 0,
; sin ceros al final. 3x² + 1 es (1 0 3), y el polinomio cero es ().
; Las tres primeras operaciones ya están escritas.
; Parte A. Escribir polinomio-con-coeficiente para la representación A,
; sin dejar ceros al final.
; Parte B. Escribir, usando solo la interfaz:
; - crea-polinomio: el polinomio de una lista de coeficientes desde el
;   grado 0, que puede terminar en ceros: (crea-polinomio '(1 0 3 0));
; - valor-en: el valor del polinomio p en el número x.
; Parte C. Representación B, dispersa: una lista de pares
; (grado . coeficiente), del grado mayor al menor, sin coeficientes 0.
; 3x² + 1 es ((2 . 3) (0 . 1)). Escribir su interfaz: polinomio-cero-b,
; coeficiente-b, grado-b y polinomio-con-coeficiente-b.
; Verificar prueba las funciones de B con las dos representaciones.
; (polinomio-con-coeficiente '(1 0 3) 1 5) ; ⇒ (1 5 3)
; (valor-en (crea-polinomio '(1 0 3)) 2) ; ⇒ 13
; (polinomio-con-coeficiente-b '((2 . 3) (0 . 1)) 1 5)
; ; ⇒ ((2 . 3) (1 . 5) (0 . 1))

; firma: polinomio
(define polinomio-cero '())

; firma: polinomio natural -> numero
(define (coeficiente p k)
  (cond ((null? p) 0)
        ((= k 0) (car p))
        (else (coeficiente (cdr p) (- k 1)))))

; firma: polinomio -> natural
(define (grado p)
  (if (or (null? p) (null? (cdr p)))
      0
      (+ 1 (grado (cdr p)))))

; firma: polinomio natural numero -> polinomio
(define (polinomio-con-coeficiente p k c)
  ...)

; firma: (lista-de numero) -> polinomio
(define (crea-polinomio coeficientes)
  ...)

; firma: polinomio numero -> numero
(define (valor-en p x)
  ...)

; firma: polinomio
(define polinomio-cero-b
  ...)

; firma: polinomio natural -> numero
(define (coeficiente-b p k)
  ...)

; firma: polinomio -> natural
(define (grado-b p)
  ...)

; firma: polinomio natural numero -> polinomio
(define (polinomio-con-coeficiente-b p k c)
  ...)
;;; solucion
; firma: polinomio
(define polinomio-cero '())

; firma: polinomio natural -> numero
(define (coeficiente p k)
  (cond ((null? p) 0)
        ((= k 0) (car p))
        (else (coeficiente (cdr p) (- k 1)))))

; firma: polinomio -> natural
(define (grado p)
  (if (or (null? p) (null? (cdr p)))
      0
      (+ 1 (grado (cdr p)))))

; antepuesto: el coeficiente c delante de los de grado mayor, salvo que
; c sea 0 y no haya nada después: un cero final no se guarda.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (antepuesto c resto)
  (if (and (= c 0) (null? resto))
      '()
      (cons c resto)))

; Tres casos: el término buscado es el primero; la lista se terminó
; antes de llegar (se completa con ceros); o el término está más
; adelante. Cada coeficiente se pone con antepuesto, que quita los
; ceros que quedan al final.
; firma: polinomio natural numero -> polinomio
(define (polinomio-con-coeficiente p k c)
  (cond ((= k 0) (antepuesto c (if (null? p) '() (cdr p))))
        ((null? p) (antepuesto 0 (polinomio-con-coeficiente '() (- k 1) c)))
        (else (antepuesto (car p) (polinomio-con-coeficiente (cdr p) (- k 1) c)))))

; polinomio-desde: el polinomio cuyos coeficientes desde el grado k son
; los de la lista. Solo usa la interfaz.
; firma: (lista-de numero) natural -> polinomio
(define (polinomio-desde coeficientes k)
  (if (null? coeficientes)
      polinomio-cero
      (polinomio-con-coeficiente (polinomio-desde (cdr coeficientes) (+ k 1))
                                 k
                                 (car coeficientes))))

; firma: (lista-de numero) -> polinomio
(define (crea-polinomio coeficientes)
  (polinomio-desde coeficientes 0))

; valor-en: la regla de Horner, del grado mayor al menor. 3x² + 0x + 1
; es ((3 · x) + 0) · x + 1.
; firma: polinomio numero -> numero
(define (valor-en p x)
  (let horner ((k (grado p)) (acumulado 0))
    (if (< k 0)
        acumulado
        (horner (- k 1) (+ (* acumulado x) (coeficiente p k))))))

; Representación B.
; firma: polinomio
(define polinomio-cero-b '())

; firma: polinomio natural -> numero
(define (coeficiente-b p k)
  (let ((termino (assv k p)))
    (if termino (cdr termino) 0)))

; El primer par tiene el grado mayor.
; firma: polinomio -> natural
(define (grado-b p)
  (if (null? p)
      0
      (car (car p))))

; Tres casos, como insertado-en-orden de la sección 3.6: el lugar del
; término está antes del primer par (o la lista se terminó); el primer
; par es el del término; o el lugar está más adelante. Un coeficiente 0
; no se guarda.
; firma: polinomio natural numero -> polinomio
(define (polinomio-con-coeficiente-b p k c)
  (cond ((or (null? p) (< (car (car p)) k))
         (if (= c 0) p (cons (cons k c) p)))
        ((= (car (car p)) k)
         (if (= c 0) (cdr p) (cons (cons k c) (cdr p))))
        (else (cons (car p) (polinomio-con-coeficiente-b (cdr p) k c)))))
;;; alternativa por-potencias
; firma: polinomio
(define polinomio-cero '())

; firma: polinomio natural -> numero
(define (coeficiente p k)
  (cond ((null? p) 0)
        ((= k 0) (car p))
        (else (coeficiente (cdr p) (- k 1)))))

; firma: polinomio -> natural
(define (grado p)
  (if (or (null? p) (null? (cdr p)))
      0
      (+ 1 (grado (cdr p)))))

; con-coeficiente-en: la lista con c en la posición k, completada con
; ceros si es corta. Puede dejar ceros al final.
; firma: (lista-de numero) natural numero -> (lista-de numero)
(define (con-coeficiente-en l k c)
  (cond ((= k 0) (cons c (if (null? l) '() (cdr l))))
        ((null? l) (cons 0 (con-coeficiente-en '() (- k 1) c)))
        (else (cons (car l) (con-coeficiente-en (cdr l) (- k 1) c)))))

; sin-ceros-finales: la lista sin los ceros del final.
; firma: (lista-de numero) -> (lista-de numero)
(define (sin-ceros-finales l)
  (if (null? l)
      '()
      (let ((resto (sin-ceros-finales (cdr l))))
        (if (and (null? resto) (= (car l) 0))
            '()
            (cons (car l) resto)))))

; Primero se cambia el coeficiente, después se limpia el final.
; firma: polinomio natural numero -> polinomio
(define (polinomio-con-coeficiente p k c)
  (sin-ceros-finales (con-coeficiente-en p k c)))

; crea-polinomio: cada coeficiente de la lista, puesto en su grado sobre
; el polinomio cero, con un let con nombre.
; firma: (lista-de numero) -> polinomio
(define (crea-polinomio coeficientes)
  (let poner ((resto coeficientes) (k 0) (p polinomio-cero))
    (if (null? resto)
        p
        (poner (cdr resto) (+ k 1) (polinomio-con-coeficiente p k (car resto))))))

; valor-en: la suma de cada coeficiente por la potencia de x de su grado.
; firma: polinomio numero -> numero
(define (valor-en p x)
  (let sumar ((k 0) (total 0))
    (if (> k (grado p))
        total
        (sumar (+ k 1) (+ total (* (coeficiente p k) (expt x k)))))))

; firma: polinomio
(define polinomio-cero-b '())

; firma: polinomio natural -> numero
(define (coeficiente-b p k)
  (cond ((null? p) 0)
        ((= (car (car p)) k) (cdr (car p)))
        (else (coeficiente-b (cdr p) k))))

; firma: polinomio -> natural
(define (grado-b p)
  (if (null? p)
      0
      (car (car p))))

; firma: polinomio natural numero -> polinomio
(define (polinomio-con-coeficiente-b p k c)
  (cond ((or (null? p) (< (car (car p)) k))
         (if (= c 0) p (cons (cons k c) p)))
        ((= (car (car p)) k)
         (if (= c 0) (cdr p) (cons (cons k c) (cdr p))))
        (else (cons (car p) (polinomio-con-coeficiente-b (cdr p) k c)))))
;;; pruebas
; La representación A, por sus propias leyes.
(probar "A: otro coeficiente en el medio" (polinomio-con-coeficiente '(1 0 3) 1 5) '(1 5 3))
(probar "A: un término más alto" (polinomio-con-coeficiente '(1) 3 2) '(1 0 0 2))
(probar "A: sin ceros al final" (polinomio-con-coeficiente '(1 0 3) 2 0) '(1))
(probar "A: el cero" (polinomio-con-coeficiente '(4) 0 0) '())
(probar "A: un cero que no cambia nada" (polinomio-con-coeficiente '(1) 4 0) '(1))
(probar "A: la representación" (crea-polinomio '(1 0 3 0 0)) '(1 0 3))

; La batería que se repite con la otra representación.
(define p (crea-polinomio '(1 0 3)))
(define q (polinomio-con-coeficiente p 5 2))

(probar "el grado" (grado p) 2)
(probar "el coeficiente principal" (coeficiente p 2) 3)
(probar "un coeficiente 0" (coeficiente p 1) 0)
(probar "un término que no está" (coeficiente p 9) 0)
(probar "el valor en 2" (valor-en p 2) 13)
(probar "el valor en -1" (valor-en p -1) 4)
(probar "el valor en 1/2" (valor-en p 1/2) 7/4)
(probar "un constante con ceros" (grado (crea-polinomio '(5 0 0))) 0)
(probar "el valor de un constante" (valor-en (crea-polinomio '(5 0 0)) 10) 5)
(probar "el polinomio cero" (list (grado polinomio-cero) (valor-en polinomio-cero 4)) '(0 0))
(probar "crear sin coeficientes" (valor-en (crea-polinomio '()) 3) 0)
(probar "solo el término mayor" (valor-en (crea-polinomio '(0 0 0 4)) 2) 32)
(probar "con un término de grado 5" (list (grado q) (coeficiente q 5) (coeficiente q 3)) '(5 2 0))
(probar "el valor con el término nuevo" (valor-en q 1) 6)
(probar "el original no cambia" (list (grado p) (coeficiente p 5)) '(2 0))
(probar "quitar el término mayor"
        (let ((r (polinomio-con-coeficiente p 2 0)))
          (list (grado r) (valor-en r 10)))
        '(0 1))
(probar "quitar todos los términos"
        (valor-en (polinomio-con-coeficiente (crea-polinomio '(7)) 0 0) 9)
        0)

; La representación B, por sus propias leyes.
(probar "B: un término en el cero" (polinomio-con-coeficiente-b polinomio-cero-b 2 3) '((2 . 3)))
(probar "B: un término menor va atrás"
        (polinomio-con-coeficiente-b '((2 . 3)) 0 1)
        '((2 . 3) (0 . 1)))
(probar "B: un término mayor va adelante"
        (polinomio-con-coeficiente-b '((2 . 3) (0 . 1)) 7 4)
        '((7 . 4) (2 . 3) (0 . 1)))
(probar "B: otro coeficiente" (polinomio-con-coeficiente-b '((2 . 3) (0 . 1)) 0 5) '((2 . 3) (0 . 5)))
(probar "B: un coeficiente 0 se quita" (polinomio-con-coeficiente-b '((2 . 3) (0 . 1)) 2 0) '((0 . 1)))
(probar "B: el grado" (grado-b '((7 . 1) (0 . 1))) 7)
(probar "B: el grado del cero" (grado-b polinomio-cero-b) 0)
(probar "B: un coeficiente" (coeficiente-b '((7 . 1) (2 . -4)) 2) -4)
(probar "B: un término que no está" (coeficiente-b '((7 . 1) (0 . 1)) 3) 0)

; Las funciones de la parte B, sin cambiar una letra, sobre la
; representación dispersa.
(define polinomio-cero polinomio-cero-b)
(define coeficiente coeficiente-b)
(define grado grado-b)
(define polinomio-con-coeficiente polinomio-con-coeficiente-b)

(define p (crea-polinomio '(1 0 3)))
(define q (polinomio-con-coeficiente p 5 2))

(probar "con pares: la representación cambió" p '((2 . 3) (0 . 1)))
(probar "con pares: el grado" (grado p) 2)
(probar "con pares: el coeficiente principal" (coeficiente p 2) 3)
(probar "con pares: un coeficiente 0" (coeficiente p 1) 0)
(probar "con pares: un término que no está" (coeficiente p 9) 0)
(probar "con pares: el valor en 2" (valor-en p 2) 13)
(probar "con pares: el valor en -1" (valor-en p -1) 4)
(probar "con pares: el valor en 1/2" (valor-en p 1/2) 7/4)
(probar "con pares: un constante con ceros" (grado (crea-polinomio '(5 0 0))) 0)
(probar "con pares: el valor de un constante" (valor-en (crea-polinomio '(5 0 0)) 10) 5)
(probar "con pares: el polinomio cero" (list (grado polinomio-cero) (valor-en polinomio-cero 4)) '(0 0))
(probar "con pares: crear sin coeficientes" (valor-en (crea-polinomio '()) 3) 0)
(probar "con pares: solo el término mayor" (valor-en (crea-polinomio '(0 0 0 4)) 2) 32)
(probar "con pares: con un término de grado 5"
        (list (grado q) (coeficiente q 5) (coeficiente q 3))
        '(5 2 0))
(probar "con pares: el valor con el término nuevo" (valor-en q 1) 6)
(probar "con pares: el original no cambia" (list (grado p) (coeficiente p 5)) '(2 0))
(probar "con pares: quitar el término mayor"
        (let ((r (polinomio-con-coeficiente p 2 0)))
          (list (grado r) (valor-en r 10)))
        '(0 1))
(probar "con pares: quitar todos los términos"
        (valor-en (polinomio-con-coeficiente (crea-polinomio '(7)) 0 0) 9)
        0)
(probar "con pares: un grado alto ocupa dos pares"
        (polinomio-con-coeficiente (crea-polinomio '(1)) 100 1)
        '((100 . 1) (0 . 1)))
