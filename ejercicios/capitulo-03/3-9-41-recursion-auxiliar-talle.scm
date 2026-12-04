; fuentes: DP-7.1-3
;;; propuesto
; El talle de un saco depende del contorno de pecho, en centímetros:
; desde 86 y hasta antes de 94 es s; desde 94 hasta antes de 102, m; y
; así. talle-en-cascada, ya escrita, lo decide con una cláusula por
; talle. Los rangos son contiguos: cada uno empieza donde termina el
; anterior. Por eso alcanza con una tabla de pares (hasta . talle), en
; orden, y el comienzo del primero.
; talle-desde: el talle de la medida según los rangos, el primero de los
; cuales empieza en desde; sin-talle si la medida queda afuera. Es
; recursiva: el final de un rango es el comienzo del siguiente.
; talle-de-saco: el talle de un contorno de pecho, con talle-desde.
; (talle-desde 97 86 rangos-de-saco) ; ⇒ m
; (talle-de-saco 130) ; ⇒ sin-talle

; firma: numero -> simbolo
(define (talle-en-cascada medida)
  (cond ((< medida 86) 'sin-talle)
        ((< medida 94) 's)
        ((< medida 102) 'm)
        ((< medida 110) 'l)
        ((< medida 118) 'xl)
        ((< medida 126) 'xxl)
        (else 'sin-talle)))

(define rangos-de-saco '((94 . s) (102 . m) (110 . l) (118 . xl) (126 . xxl)))

; firma: numero numero (tabla-de numero simbolo) -> simbolo
(define (talle-desde medida desde rangos)
  ...)

; firma: numero -> simbolo
(define (talle-de-saco medida)
  ...)
;;; solucion
; firma: numero -> simbolo
(define (talle-en-cascada medida)
  (cond ((< medida 86) 'sin-talle)
        ((< medida 94) 's)
        ((< medida 102) 'm)
        ((< medida 110) 'l)
        ((< medida 118) 'xl)
        ((< medida 126) 'xxl)
        (else 'sin-talle)))

(define rangos-de-saco '((94 . s) (102 . m) (110 . l) (118 . xl) (126 . xxl)))

; Un rango por llamada: si la medida está entre desde y el final del
; primer rango, es su talle; si no, se sigue con el resto, que empieza
; donde termina el primero.
; firma: numero numero (tabla-de numero simbolo) -> simbolo
(define (talle-desde medida desde rangos)
  (cond ((null? rangos) 'sin-talle)
        ((< medida desde) 'sin-talle)
        ((< medida (car (car rangos))) (cdr (car rangos)))
        (else (talle-desde medida (car (car rangos)) (cdr rangos)))))

; firma: numero -> simbolo
(define (talle-de-saco medida)
  (talle-desde medida 86 rangos-de-saco))
;;; alternativa un-solo-comienzo
; firma: numero -> simbolo
(define (talle-en-cascada medida)
  (cond ((< medida 86) 'sin-talle)
        ((< medida 94) 's)
        ((< medida 102) 'm)
        ((< medida 110) 'l)
        ((< medida 118) 'xl)
        ((< medida 126) 'xxl)
        (else 'sin-talle)))

(define rangos-de-saco '((94 . s) (102 . m) (110 . l) (118 . xl) (126 . xxl)))

; talle-hasta: el talle del primer rango cuyo final supera la medida.
; Solo mira los finales: sirve cuando ya se sabe que la medida no queda
; antes del primer rango.
; firma: numero (tabla-de numero simbolo) -> simbolo
(define (talle-hasta medida rangos)
  (cond ((null? rangos) 'sin-talle)
        ((< medida (car (car rangos))) (cdr (car rangos)))
        (else (talle-hasta medida (cdr rangos)))))

; El comienzo se mira una sola vez, antes de recorrer.
; firma: numero numero (tabla-de numero simbolo) -> simbolo
(define (talle-desde medida desde rangos)
  (if (< medida desde)
      'sin-talle
      (talle-hasta medida rangos)))

; firma: numero -> simbolo
(define (talle-de-saco medida)
  (talle-desde medida 86 rangos-de-saco))
;;; pruebas
(probar "dentro del primer rango" (talle-desde 90 86 rangos-de-saco) 's)
(probar "dentro de un rango del medio" (talle-desde 97 86 rangos-de-saco) 'm)
(probar "justo en el comienzo de un rango" (talle-desde 102 86 rangos-de-saco) 'l)
(probar "el último rango" (talle-desde 125 86 rangos-de-saco) 'xxl)
(probar "antes del primero" (talle-desde 80 86 rangos-de-saco) 'sin-talle)
(probar "después del último" (talle-desde 126 86 rangos-de-saco) 'sin-talle)
(probar "sin rangos" (talle-desde 90 86 '()) 'sin-talle)
(probar "talle-de-saco" (talle-de-saco 111) 'xl)
(probar "talle-de-saco, afuera" (talle-de-saco 130) 'sin-talle)
(probar "con medidas fraccionarias" (talle-de-saco 93.5) 's)
(probar "otra tabla, sin cambiar el código"
        (talle-desde 115 92 '((104 . 4) (116 . 6) (128 . 8) (140 . 10)))
        6)
(probar "igual que la cascada"
        (map talle-de-saco '(70 86 93 94 101 109 110 117 118 125 126 200))
        (map talle-en-cascada '(70 86 93 94 101 109 110 117 118 125 126 200)))
;;; contexto
(define (talle-en-cascada medida)
  (cond ((< medida 86) 'sin-talle)
        ((< medida 94) 's)
        ((< medida 102) 'm)
        ((< medida 110) 'l)
        ((< medida 118) 'xl)
        ((< medida 126) 'xxl)
        (else 'sin-talle)))
;;; predecir
(talle-en-cascada 94)                          ; ⇒ m
; 94 no es menor que 94: la cláusula de la s no se cumple, y sí la de la m. Un rango incluye su comienzo y no su final.
(talle-en-cascada 85)                          ; ⇒ sin-talle
; La primera cláusula atrapa las medidas que quedan antes del primer rango.
(talle-en-cascada 126)                         ; ⇒ sin-talle
; 126 no es menor que ningún final: responde el else.
(talle-en-cascada 117.9)                       ; ⇒ xl
; Los rangos no dejan huecos entre sí: cualquier número de 86 a 126 tiene talle.
