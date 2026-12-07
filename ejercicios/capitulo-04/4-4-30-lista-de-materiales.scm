; fuentes: FRSF-varios-ej4
;;; propuesto
; La lista de materiales dice qué componentes, y cuántos de cada uno,
; lleva una unidad de cada producto; los componentes llevan a su vez
; otros, hasta llegar a las materias primas, que se compran. Escribir:
; A. materias-primas, los productos de la tabla que son materias primas,
;    en el orden de la tabla;
; B. explosion, que recibe un producto, una cantidad y la tabla, y
;    devuelve la lista de pares (materia-prima . cantidad) que se
;    consumen al fabricar esa cantidad del producto, uno por cada vez que
;    se llega a una materia prima, con explosion-lineas para una lista de
;    líneas;
; C. sumada, la tabla con una cantidad sumada a la de una clave (que
;    vale 0 si no está), y agrupada, la tabla que suma las cantidades de
;    una lista de pares con la misma clave;
; D. requerimientos, la tabla de las materias primas, cada una con su
;    cantidad total, para una unidad de un producto; el orden no importa.
; (materias-primas fabrica)   ; ⇒ (tabla liston tornillo barniz)
; (valor-de 'tornillo (requerimientos 'mesa fabrica) 0)   ; ⇒ 22

; Una línea de la lista de materiales: cuántas unidades de un
; componente lleva una unidad del producto.
; firma: simbolo numero -> linea
(define (crea-linea componente cantidad)
  (list 'linea componente cantidad))

; firma: linea -> simbolo
(define (linea-componente l)
  (cadr l))

; firma: linea -> numero
(define (linea-cantidad l)
  (caddr l))

; La lista de materiales de la fábrica: una tabla de la sección 3.9 que
; asigna a cada producto la lista de sus líneas. Una materia prima se
; compra hecha: su lista está vacía.
(define fabrica
  (list (cons 'mesa (list (crea-linea 'tapa 1)
                          (crea-linea 'pata 4)
                          (crea-linea 'tornillo 8)))
        (cons 'tapa (list (crea-linea 'tabla 3)
                          (crea-linea 'tornillo 6)
                          (crea-linea 'barniz 1/4)))
        (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'tabla '())
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))

; Las operaciones de tablas de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: (tabla-de simbolo (lista-de linea)) -> (lista-de simbolo)
(define (materias-primas t)
  ...)

; firma: simbolo numero (tabla-de simbolo (lista-de linea))
;        -> (lista-de (par-de simbolo numero))
(define (explosion producto cantidad t)
  ...)

; firma: (lista-de linea) numero (tabla-de simbolo (lista-de linea))
;        -> (lista-de (par-de simbolo numero))
(define (explosion-lineas lineas cantidad t)
  ...)

; firma: simbolo numero (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (sumada clave cantidad tabla)
  ...)

; firma: (lista-de (par-de simbolo numero)) -> (tabla-de simbolo numero)
(define (agrupada pares)
  ...)

; firma: simbolo (tabla-de simbolo (lista-de linea)) -> (tabla-de simbolo numero)
(define (requerimientos producto t)
  ...)
;;; solucion
; Una línea de la lista de materiales: cuántas unidades de un
; componente lleva una unidad del producto.
; firma: simbolo numero -> linea
(define (crea-linea componente cantidad)
  (list 'linea componente cantidad))

; firma: linea -> simbolo
(define (linea-componente l)
  (cadr l))

; firma: linea -> numero
(define (linea-cantidad l)
  (caddr l))

; La lista de materiales de la fábrica: una tabla de la sección 3.9 que
; asigna a cada producto la lista de sus líneas. Una materia prima se
; compra hecha: su lista está vacía.
(define fabrica
  (list (cons 'mesa (list (crea-linea 'tapa 1)
                          (crea-linea 'pata 4)
                          (crea-linea 'tornillo 8)))
        (cons 'tapa (list (crea-linea 'tabla 3)
                          (crea-linea 'tornillo 6)
                          (crea-linea 'barniz 1/4)))
        (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'tabla '())
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))

; Las operaciones de tablas de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Las claves cuyo valor es la lista vacía.
; firma: (tabla-de simbolo (lista-de linea)) -> (lista-de simbolo)
(define (materias-primas t)
  (cond ((null? t) '())
        ((null? (cdr (car t)))
         (cons (car (car t)) (materias-primas (cdr t))))
        (else (materias-primas (cdr t)))))

; Una materia prima se consume tal cual. Un producto fabricado consume
; lo que consumen sus líneas, para esa cantidad.
; firma: simbolo numero (tabla-de simbolo (lista-de linea))
;        -> (lista-de (par-de simbolo numero))
(define (explosion producto cantidad t)
  (let ((lineas (valor-de producto t '())))
    (if (null? lineas)
        (list (cons producto cantidad))
        (explosion-lineas lineas cantidad t))))

; Cada línea pide su componente multiplicado por la cantidad del
; producto: la cantidad crece al bajar.
; firma: (lista-de linea) numero (tabla-de simbolo (lista-de linea))
;        -> (lista-de (par-de simbolo numero))
(define (explosion-lineas lineas cantidad t)
  (if (null? lineas)
      '()
      (append (explosion (linea-componente (car lineas))
                         (* cantidad (linea-cantidad (car lineas)))
                         t)
              (explosion-lineas (cdr lineas) cantidad t))))

; firma: simbolo numero (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (sumada clave cantidad tabla)
  (sobrescrita clave (+ cantidad (valor-de clave tabla 0)) tabla))

; Como frecuencias de la sección 3.9, sumando cantidades en lugar de
; contar apariciones.
; firma: (lista-de (par-de simbolo numero)) -> (tabla-de simbolo numero)
(define (agrupada pares)
  (if (null? pares)
      '()
      (sumada (car (car pares)) (cdr (car pares))
              (agrupada (cdr pares)))))

; firma: simbolo (tabla-de simbolo (lista-de linea)) -> (tabla-de simbolo numero)
(define (requerimientos producto t)
  (agrupada (explosion producto 1 t)))
;;; alternativa tabla-acumulada
; Una línea de la lista de materiales: cuántas unidades de un
; componente lleva una unidad del producto.
; firma: simbolo numero -> linea
(define (crea-linea componente cantidad)
  (list 'linea componente cantidad))

; firma: linea -> simbolo
(define (linea-componente l)
  (cadr l))

; firma: linea -> numero
(define (linea-cantidad l)
  (caddr l))

; La lista de materiales de la fábrica: una tabla de la sección 3.9 que
; asigna a cada producto la lista de sus líneas. Una materia prima se
; compra hecha: su lista está vacía.
(define fabrica
  (list (cons 'mesa (list (crea-linea 'tapa 1)
                          (crea-linea 'pata 4)
                          (crea-linea 'tornillo 8)))
        (cons 'tapa (list (crea-linea 'tabla 3)
                          (crea-linea 'tornillo 6)
                          (crea-linea 'barniz 1/4)))
        (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'tabla '())
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))

; Las operaciones de tablas de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Las claves cuyo valor es la lista vacía.
; firma: (tabla-de simbolo (lista-de linea)) -> (lista-de simbolo)
(define (materias-primas t)
  (cond ((null? t) '())
        ((null? (cdr (car t)))
         (cons (car (car t)) (materias-primas (cdr t))))
        (else (materias-primas (cdr t)))))

; La tabla de lo consumido viaja por el recorrido y crece en cada
; materia prima: no hace falta la lista con repetidos.
; firma: simbolo numero (tabla-de simbolo (lista-de linea))
;        (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (consumo-sobre producto cantidad t acumulado)
  (let ((lineas (valor-de producto t '())))
    (if (null? lineas)
        (sumada producto cantidad acumulado)
        (consumo-de-lineas-sobre lineas cantidad t acumulado))))

; Lo del resto de las líneas se suma sobre lo de la primera.
; firma: (lista-de linea) numero (tabla-de simbolo (lista-de linea))
;        (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (consumo-de-lineas-sobre lineas cantidad t acumulado)
  (if (null? lineas)
      acumulado
      (consumo-de-lineas-sobre
       (cdr lineas) cantidad t
       (consumo-sobre (linea-componente (car lineas))
                      (* cantidad (linea-cantidad (car lineas)))
                      t
                      acumulado))))

; firma: simbolo numero (tabla-de simbolo (lista-de linea))
;        -> (lista-de (par-de simbolo numero))
(define (explosion producto cantidad t)
  (let ((lineas (valor-de producto t '())))
    (if (null? lineas)
        (list (cons producto cantidad))
        (explosion-lineas lineas cantidad t))))

; firma: (lista-de linea) numero (tabla-de simbolo (lista-de linea))
;        -> (lista-de (par-de simbolo numero))
(define (explosion-lineas lineas cantidad t)
  (if (null? lineas)
      '()
      (append (explosion (linea-componente (car lineas))
                         (* cantidad (linea-cantidad (car lineas)))
                         t)
              (explosion-lineas (cdr lineas) cantidad t))))

; firma: simbolo numero (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (sumada clave cantidad tabla)
  (sobrescrita clave (+ cantidad (valor-de clave tabla 0)) tabla))

; firma: (lista-de (par-de simbolo numero)) -> (tabla-de simbolo numero)
(define (agrupada pares)
  (if (null? pares)
      '()
      (sumada (car (car pares)) (cdr (car pares))
              (agrupada (cdr pares)))))

; firma: simbolo (tabla-de simbolo (lista-de linea)) -> (tabla-de simbolo numero)
(define (requerimientos producto t)
  (consumo-sobre producto 1 t '()))
;;; pruebas
(define fabrica
  (list (cons 'mesa (list (crea-linea 'tapa 1)
                          (crea-linea 'pata 4)
                          (crea-linea 'tornillo 8)))
        (cons 'tapa (list (crea-linea 'tabla 3)
                          (crea-linea 'tornillo 6)
                          (crea-linea 'barniz 1/4)))
        (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'tabla '())
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))
(define muebles
  (append fabrica
          (list (cons 'silla (list (crea-linea 'asiento 1)
                                   (crea-linea 'pata 4)
                                   (crea-linea 'tornillo 4)))
                (cons 'asiento (list (crea-linea 'tabla 1)
                                     (crea-linea 'tornillo 4)
                                     (crea-linea 'barniz 1/10)))
                (cons 'comedor (list (crea-linea 'mesa 1)
                                     (crea-linea 'silla 4))))))
(define (antes-por-nombre? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))
(probar "materias-primas: las de la fábrica, en orden"
        (materias-primas fabrica)
        '(tabla liston tornillo barniz))
(probar "materias-primas: la tabla vacía"
        (materias-primas '())
        '())
(probar "materias-primas: sin materias primas"
        (materias-primas (list (cons 'mesa (list (crea-linea 'tapa 1)))))
        '())
(probar "explosion: una mesa, un par por cada materia prima alcanzada"
        (explosion 'mesa 1 fabrica)
        '((tabla . 3) (tornillo . 6) (barniz . 1/4)
          (liston . 4) (tornillo . 8) (barniz . 1/5)
          (tornillo . 8)))
(probar "explosion: dos patas"
        (explosion 'pata 2 fabrica)
        '((liston . 2) (tornillo . 4) (barniz . 1/10)))
(probar "explosion: una materia prima se consume tal cual"
        (explosion 'tornillo 5 fabrica)
        '((tornillo . 5)))
(probar "explosion-lineas: sin líneas"
        (explosion-lineas '() 3 fabrica)
        '())
(probar "sumada: una clave nueva"
        (sumada 'tabla 2 '())
        '((tabla . 2)))
(probar "sumada: una clave que ya está"
        (sumada 'tornillo 3 '((tabla . 1) (tornillo . 1)))
        '((tabla . 1) (tornillo . 4)))
(probar "agrupada: suma las cantidades de la misma clave"
        (sort (agrupada '((tabla . 1) (barniz . 2) (tabla . 3))) antes-por-nombre?)
        '((barniz . 2) (tabla . 4)))
(probar "agrupada: la lista vacía"
        (agrupada '())
        '())
(probar "requerimientos: una mesa"
        (sort (requerimientos 'mesa fabrica) antes-por-nombre?)
        '((barniz . 9/20) (liston . 4) (tabla . 3) (tornillo . 22)))
(probar "requerimientos: cada materia prima una vez"
        (length (requerimientos 'mesa fabrica))
        4)
(probar "requerimientos: una silla, que comparte las patas"
        (sort (requerimientos 'silla muebles) antes-por-nombre?)
        '((barniz . 3/10) (liston . 4) (tabla . 1) (tornillo . 16)))
(probar "requerimientos: un comedor, tres niveles más abajo"
        (sort (requerimientos 'comedor muebles) antes-por-nombre?)
        '((barniz . 33/20) (liston . 20) (tabla . 7) (tornillo . 86)))
(probar "requerimientos: una materia prima se requiere a sí misma"
        (requerimientos 'tornillo fabrica)
        '((tornillo . 1)))
(define (crea-linea componente cantidad)
  (cons componente cantidad))
(define (linea-componente l)
  (car l))
(define (linea-cantidad l)
  (cdr l))
(define patas
  (list (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'banco (list (crea-linea 'pata 3)
                           (crea-linea 'tornillo 3)))
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))
(probar "con la línea escrita como par: la línea se escribe distinto"
        (crea-linea 'pata 3)
        '(pata . 3))
(probar "con la línea escrita como par: explosion"
        (explosion 'banco 1 patas)
        '((liston . 3) (tornillo . 6) (barniz . 3/20) (tornillo . 3)))
(probar "con la línea escrita como par: requerimientos"
        (sort (requerimientos 'banco patas) antes-por-nombre?)
        '((barniz . 3/20) (liston . 3) (tornillo . 9)))
