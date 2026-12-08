; fuentes: CS3-sp92-mt2-P1, CS3-sp92-mt2-P2, CS3-sp92-mt2-P4, CS3-sp92-mt2-P5
;;; propuesto
; lluvias es una tabla de la sección 3.9: a cada mes, los milímetros
; que llovieron. plegar-derecha, filtrar, pertenece? y valor-de ya están
; escritas. Ninguna función se llama a sí misma.
; A. lluvia-total: la lluvia de los meses de una lista, buscando cada
;    mes en la tabla con valor-de (un mes que no está suma 0), con map
;    y un plegado. Un mes repetido en la lista se suma cada vez.
; B. lluvia-de-la-tabla: completar los tres huecos. Recorre la tabla,
;    no la lista: se queda con los pares de los meses pedidos, saca los
;    milímetros y los suma.
; C. talle-desde, del ejercicio 3-9-41: el talle de la medida según los
;    rangos (pares (hasta . talle), contiguos y en orden), el primero de
;    los cuales empieza en desde; sin-talle si la medida queda afuera.
;    Con un plegado, sin recursión propia.
; (lluvia-total '(marzo enero) lluvias)       ; ⇒ 275
; (talle-desde 97 86 rangos-de-saco)          ; ⇒ m

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define lluvias
  '((enero . 128) (febrero . 104) (marzo . 147) (abril . 96) (mayo . 41) (junio . 22)))

(define rangos-de-saco '((94 . s) (102 . m) (110 . l) (118 . xl) (126 . xxl)))

; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (lluvia-total meses tabla)
  ...)

; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (lluvia-de-la-tabla meses tabla)
  (plegar-derecha ... 0 (map ... (filtrar ... tabla))))

; firma: numero numero (tabla-de numero simbolo) -> simbolo
(define (talle-desde medida desde rangos)
  ...)

; firma: numero -> simbolo
(define (talle-de-saco medida)
  (talle-desde medida 86 rangos-de-saco))
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define lluvias
  '((enero . 128) (febrero . 104) (marzo . 147) (abril . 96) (mayo . 41) (junio . 22)))

(define rangos-de-saco '((94 . s) (102 . m) (110 . l) (118 . xl) (126 . xxl)))

; A. Cada mes pedido, cambiado por su lluvia; después, la suma.
; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (lluvia-total meses tabla)
  (plegar-derecha + 0 (map (lambda (m) (valor-de m tabla 0)) meses)))

; B. Los pares de la tabla cuyo mes se pidió, sus milímetros, la suma.
; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (lluvia-de-la-tabla meses tabla)
  (plegar-derecha + 0 (map cdr (filtrar (lambda (par) (pertenece? (car par) meses))
                                        tabla))))

; C. Si la medida no llega al comienzo, no hay talle. Si llega, el talle
; es el del primer rango cuyo final la supera: la lambda responde con
; ese rango, o con lo que encontró el resto.
; firma: numero numero (tabla-de numero simbolo) -> simbolo
(define (talle-desde medida desde rangos)
  (if (< medida desde)
      'sin-talle
      (plegar-derecha (lambda (rango resto)
                        (if (< medida (car rango)) (cdr rango) resto))
                      'sin-talle
                      rangos)))

; firma: numero -> simbolo
(define (talle-de-saco medida)
  (talle-desde medida 86 rangos-de-saco))
;;; alternativa con-comienzo
; lluvia-total sin map: la lambda busca el mes. talle-desde como en el
; ejercicio 3-9-41: lo acumulado lleva el comienzo del rango siguiente y
; el talle encontrado hasta ahí, en un par.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define lluvias
  '((enero . 128) (febrero . 104) (marzo . 147) (abril . 96) (mayo . 41) (junio . 22)))

(define rangos-de-saco '((94 . s) (102 . m) (110 . l) (118 . xl) (126 . xxl)))

; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (lluvia-total meses tabla)
  (plegar-derecha (lambda (m total) (+ (valor-de m tabla 0) total)) 0 meses))

; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (lluvia-de-la-tabla meses tabla)
  (plegar-derecha (lambda (par total)
                    (if (pertenece? (car par) meses) (+ (cdr par) total) total))
                  0
                  tabla))

; firma: numero numero (tabla-de numero simbolo) -> simbolo
(define (talle-desde medida desde rangos)
  (cdr (plegar-izquierda
        (lambda (estado rango)
          (if (and (eq? (cdr estado) 'sin-talle)
                   (<= (car estado) medida)
                   (< medida (car rango)))
              (cons (car rango) (cdr rango))
              (cons (car rango) (cdr estado))))
        (cons desde 'sin-talle)
        rangos)))

; firma: numero -> simbolo
(define (talle-de-saco medida)
  (talle-desde medida 86 rangos-de-saco))
;;; pruebas
(probar "A: dos meses" (lluvia-total '(marzo enero) lluvias) 275)
(probar "A: un mes repetido se suma dos veces" (lluvia-total '(abril mayo abril) lluvias) 233)
(probar "A: un mes que no está suma 0" (lluvia-total '(junio octubre) lluvias) 22)
(probar "A: ningún mes" (lluvia-total '() lluvias) 0)
(probar "A: otra tabla" (lluvia-total '(b a) '((a . 1/2) (b . 3))) 7/2)
(probar "B: dos meses" (lluvia-de-la-tabla '(marzo enero) lluvias) 275)
(probar "B: un mes repetido se suma una vez" (lluvia-de-la-tabla '(abril mayo abril) lluvias) 137)
(probar "B: un mes que no está" (lluvia-de-la-tabla '(junio octubre) lluvias) 22)
(probar "B: ningún mes" (lluvia-de-la-tabla '() lluvias) 0)
(probar "B: otra tabla" (lluvia-de-la-tabla '(b a) '((a . 1/2) (b . 3))) 7/2)
(probar "C: dentro del primer rango" (talle-desde 90 86 rangos-de-saco) 's)
(probar "C: dentro de un rango del medio" (talle-desde 97 86 rangos-de-saco) 'm)
(probar "C: justo en el comienzo de un rango" (talle-desde 102 86 rangos-de-saco) 'l)
(probar "C: el último rango" (talle-desde 125 86 rangos-de-saco) 'xxl)
(probar "C: antes del primero" (talle-desde 80 86 rangos-de-saco) 'sin-talle)
(probar "C: después del último" (talle-desde 126 86 rangos-de-saco) 'sin-talle)
(probar "C: sin rangos" (talle-desde 90 86 '()) 'sin-talle)
(probar "C: con medidas fraccionarias" (talle-de-saco 93.5) 's)
(probar "C: otra tabla"
        (talle-desde 115 92 '((104 . 4) (116 . 6) (128 . 8) (140 . 10)))
        6)
;;; contexto
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define lluvias
  '((enero . 128) (febrero . 104) (marzo . 147) (abril . 96) (mayo . 41) (junio . 22)))
;;; predecir
(map (lambda (m) (valor-de m lluvias 0)) '(abril mayo abril))
                                               ; ⇒ (96 41 96)
; map recorre la lista pedida: abril aparece dos veces, y se busca dos veces.
(plegar-derecha + 0 (map (lambda (m) (valor-de m lluvias 0)) '(abril mayo abril)))
                                               ; ⇒ 233
; 96 + 41 + 96: la versión de la parte A suma el mes repetido cada vez.
(filtrar (lambda (par) (pertenece? (car par) '(abril mayo abril))) lluvias)
                                               ; ⇒ ((abril . 96) (mayo . 41))
; filtrar recorre la tabla, donde cada mes está una sola vez: la pregunta es si el mes se pidió, no cuántas veces.
(plegar-derecha + 0 (map cdr (filtrar (lambda (par) (pertenece? (car par) '(abril mayo abril))) lluvias)))
                                               ; ⇒ 137
; 96 + 41: la versión de la parte B no ve la repetición.
(map cdr (filtrar (lambda (par) (pertenece? (car par) '(mayo enero))) lluvias))
                                               ; ⇒ (128 41)
; El orden es el de la tabla, no el de la lista pedida. Para la suma no importa.
(map (lambda (m) (valor-de m lluvias 0)) '(octubre))
                                               ; ⇒ (0)
; octubre no está en la tabla, y valor-de da el valor por omisión.
(plegar-derecha + 0 (map (lambda (m) (valor-de m lluvias #f)) '(enero octubre)))
                                               ; ⇒ error
; Con #f como valor por omisión, la lista es (128 #f), y + no suma un booleano.
(plegar-derecha + 0 (map cdr (filtrar (lambda (par) (pertenece? (car par) '(octubre))) lluvias)))
                                               ; ⇒ 0
; Ningún par de la tabla es de octubre: filtrar deja la vacía, y la suma de nada es 0.
