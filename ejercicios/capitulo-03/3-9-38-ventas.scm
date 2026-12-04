; fuentes: FRBA08-G5-1
;;; propuesto
; Un comercio arma computadoras con componentes. La tabla precios da el
; precio de cada componente, y cada venta es una lista
; (vendedor mes componentes): quién la hizo, en qué mes (de 1 a 12) y la
; lista de componentes de la máquina, que puede repetir alguno.
; precio-de-maquina: la suma de los precios de los componentes.
; veces-vendido: cuántas unidades de un componente se vendieron, en todas
; las máquinas.
; total-del-mes y total-del-vendedor: lo que suman las máquinas vendidas
; en un mes, o por un vendedor.
; importes-del-mes: la tabla vendedor -> lo que vendió en el mes, con un
; par por cada vendedor que vendió algo ese mes, en cualquier orden.
; vendedor-del-mes: el que más vendió en el mes, en pesos; si dos
; empatan, el primero en orden alfabético; #f si nadie vendió.
; Ya están escritas: valor-de y sobrescrita (sección 3.9), apariciones
; (sección 3.4), palabra-anterior? y antes-por-cuenta? (ejemplo
; 3-9-frecuencias), y los selectores de una venta.
; (precio-de-maquina '(procesador placa memoria disco gabinete) precios) ; ⇒ 420000
; (vendedor-del-mes 3 ventas precios) ; ⇒ ramiro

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

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (par-de simbolo numero) (par-de simbolo numero) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (par-de simbolo numero) (par-de simbolo numero) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

; firma: venta -> simbolo
(define (venta-vendedor venta)
  (car venta))

; firma: venta -> natural
(define (venta-mes venta)
  (car (cdr venta)))

; firma: venta -> (lista-de simbolo)
(define (venta-componentes venta)
  (car (cdr (cdr venta))))

(define precios
  '((procesador . 180000) (placa . 95000) (memoria . 45000)
    (disco . 60000) (monitor . 150000) (gabinete . 40000)))

(define ventas
  '((paula 3 (procesador placa memoria disco gabinete))
    (ramiro 3 (monitor))
    (paula 4 (memoria memoria))
    (juan 3 (procesador placa memoria memoria disco gabinete monitor))
    (ramiro 3 (procesador placa memoria disco gabinete monitor))
    (juan 4 (disco))))

; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (precio-de-maquina componentes precios)
  ...)

; firma: simbolo (lista-de venta) -> natural
(define (veces-vendido componente ventas)
  ...)

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-mes mes ventas precios)
  ...)

; firma: simbolo (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-vendedor vendedor ventas precios)
  ...)

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (importes-del-mes mes ventas precios)
  ...)

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> simbolo
(define (vendedor-del-mes mes ventas precios)
  ...)
;;; solucion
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

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (par-de simbolo numero) (par-de simbolo numero) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (par-de simbolo numero) (par-de simbolo numero) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

; firma: venta -> simbolo
(define (venta-vendedor venta)
  (car venta))

; firma: venta -> natural
(define (venta-mes venta)
  (car (cdr venta)))

; firma: venta -> (lista-de simbolo)
(define (venta-componentes venta)
  (car (cdr (cdr venta))))

(define precios
  '((procesador . 180000) (placa . 95000) (memoria . 45000)
    (disco . 60000) (monitor . 150000) (gabinete . 40000)))

(define ventas
  '((paula 3 (procesador placa memoria disco gabinete))
    (ramiro 3 (monitor))
    (paula 4 (memoria memoria))
    (juan 3 (procesador placa memoria memoria disco gabinete monitor))
    (ramiro 3 (procesador placa memoria disco gabinete monitor))
    (juan 4 (disco))))

; Cada componente se busca en la tabla; uno que no está vale 0.
; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (precio-de-maquina componentes precios)
  (if (null? componentes)
      0
      (+ (valor-de (car componentes) precios 0)
         (precio-de-maquina (cdr componentes) precios))))

; Las unidades de cada máquina se cuentan con apariciones.
; firma: simbolo (lista-de venta) -> natural
(define (veces-vendido componente ventas)
  (if (null? ventas)
      0
      (+ (apariciones componente (venta-componentes (car ventas)))
         (veces-vendido componente (cdr ventas)))))

; importe: lo que vale la máquina de una venta.
; firma: venta (tabla-de simbolo numero) -> numero
(define (importe venta precios)
  (precio-de-maquina (venta-componentes venta) precios))

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-mes mes ventas precios)
  (cond ((null? ventas) 0)
        ((= (venta-mes (car ventas)) mes)
         (+ (importe (car ventas) precios)
            (total-del-mes mes (cdr ventas) precios)))
        (else (total-del-mes mes (cdr ventas) precios))))

; La misma recursión que total-del-mes, con otra pregunta.
; firma: simbolo (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-vendedor vendedor ventas precios)
  (cond ((null? ventas) 0)
        ((equal? (venta-vendedor (car ventas)) vendedor)
         (+ (importe (car ventas) precios)
            (total-del-vendedor vendedor (cdr ventas) precios)))
        (else (total-del-vendedor vendedor (cdr ventas) precios))))

; sumada: la tabla con monto sumado al valor de la clave, que empieza en 0.
; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; Como frecuencias, pero solo con las ventas del mes, y sumando importes.
; firma: natural (lista-de venta) (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (importes-del-mes mes ventas precios)
  (cond ((null? ventas) '())
        ((= (venta-mes (car ventas)) mes)
         (sumada (venta-vendedor (car ventas))
                 (importe (car ventas) precios)
                 (importes-del-mes mes (cdr ventas) precios)))
        (else (importes-del-mes mes (cdr ventas) precios))))

; La tabla ordenada con antes-por-cuenta? empieza por el que más vendió,
; y antes-por-cuenta? ya desempata en orden alfabético.
; firma: natural (lista-de venta) (tabla-de simbolo numero) -> simbolo
(define (vendedor-del-mes mes ventas precios)
  (let ((importes (importes-del-mes mes ventas precios)))
    (if (null? importes)
        #f
        (car (car (sort importes antes-por-cuenta?))))))
;;; alternativa sin-ordenar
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

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (par-de simbolo numero) (par-de simbolo numero) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (par-de simbolo numero) (par-de simbolo numero) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

; firma: venta -> simbolo
(define (venta-vendedor venta)
  (car venta))

; firma: venta -> natural
(define (venta-mes venta)
  (car (cdr venta)))

; firma: venta -> (lista-de simbolo)
(define (venta-componentes venta)
  (car (cdr (cdr venta))))

(define precios
  '((procesador . 180000) (placa . 95000) (memoria . 45000)
    (disco . 60000) (monitor . 150000) (gabinete . 40000)))

(define ventas
  '((paula 3 (procesador placa memoria disco gabinete))
    (ramiro 3 (monitor))
    (paula 4 (memoria memoria))
    (juan 3 (procesador placa memoria memoria disco gabinete monitor))
    (ramiro 3 (procesador placa memoria disco gabinete monitor))
    (juan 4 (disco))))

; firma: (lista-de simbolo) (tabla-de simbolo numero) -> numero
(define (precio-de-maquina componentes precios)
  (if (null? componentes)
      0
      (+ (valor-de (car componentes) precios 0)
         (precio-de-maquina (cdr componentes) precios))))

; firma: simbolo (lista-de venta) -> natural
(define (veces-vendido componente ventas)
  (if (null? ventas)
      0
      (+ (apariciones componente (venta-componentes (car ventas)))
         (veces-vendido componente (cdr ventas)))))

; firma: venta (tabla-de simbolo numero) -> numero
(define (importe venta precios)
  (precio-de-maquina (venta-componentes venta) precios))

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-mes mes ventas precios)
  (cond ((null? ventas) 0)
        ((= (venta-mes (car ventas)) mes)
         (+ (importe (car ventas) precios)
            (total-del-mes mes (cdr ventas) precios)))
        (else (total-del-mes mes (cdr ventas) precios))))

; firma: simbolo (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-vendedor vendedor ventas precios)
  (cond ((null? ventas) 0)
        ((equal? (venta-vendedor (car ventas)) vendedor)
         (+ (importe (car ventas) precios)
            (total-del-vendedor vendedor (cdr ventas) precios)))
        (else (total-del-vendedor vendedor (cdr ventas) precios))))

; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (importes-del-mes mes ventas precios)
  (cond ((null? ventas) '())
        ((= (venta-mes (car ventas)) mes)
         (sumada (venta-vendedor (car ventas))
                 (importe (car ventas) precios)
                 (importes-del-mes mes (cdr ventas) precios)))
        (else (importes-del-mes mes (cdr ventas) precios))))

; el-mejor: el par de la tabla que va antes que todos según
; antes-por-cuenta?. Invariante: mejor va antes que todos los pares ya
; recorridos.
; firma: (par-de simbolo numero) (tabla-de simbolo numero) -> (par-de simbolo numero)
(define (el-mejor mejor tabla)
  (cond ((null? tabla) mejor)
        ((antes-por-cuenta? (car tabla) mejor) (el-mejor (car tabla) (cdr tabla)))
        (else (el-mejor mejor (cdr tabla)))))

; Sin ordenar toda la tabla: una sola recorrida que se queda con el mejor.
; firma: natural (lista-de venta) (tabla-de simbolo numero) -> simbolo
(define (vendedor-del-mes mes ventas precios)
  (let ((importes (importes-del-mes mes ventas precios)))
    (if (null? importes)
        #f
        (car (el-mejor (car importes) (cdr importes))))))
;;; pruebas
(probar "el precio de una máquina"
        (precio-de-maquina '(procesador placa memoria disco gabinete) precios)
        420000)
(probar "una máquina con un componente repetido"
        (precio-de-maquina '(memoria memoria) precios)
        90000)
(probar "sin componentes" (precio-de-maquina '() precios) 0)
(probar "las memorias vendidas" (veces-vendido 'memoria ventas) 6)
(probar "los monitores vendidos" (veces-vendido 'monitor ventas) 3)
(probar "un componente que nadie vendió" (veces-vendido 'teclado ventas) 0)
(probar "el total de marzo" (total-del-mes 3 ventas precios) 1755000)
(probar "el total de abril" (total-del-mes 4 ventas precios) 150000)
(probar "un mes sin ventas" (total-del-mes 5 ventas precios) 0)
(probar "el total de un vendedor" (total-del-vendedor 'paula ventas precios) 510000)
(probar "el total de otro vendedor" (total-del-vendedor 'ramiro ventas precios) 720000)
(probar "los importes de marzo"
        (sort (importes-del-mes 3 ventas precios) palabra-anterior?)
        '((juan . 615000) (paula . 420000) (ramiro . 720000)))
(probar "los importes de un mes sin ventas" (importes-del-mes 5 ventas precios) '())
(probar "el vendedor de marzo" (vendedor-del-mes 3 ventas precios) 'ramiro)
(probar "el vendedor de abril" (vendedor-del-mes 4 ventas precios) 'paula)
(probar "un mes sin ventas no tiene vendedor" (vendedor-del-mes 5 ventas precios) #f)
(probar "un empate, en orden alfabético"
        (vendedor-del-mes 6 '((zoe 6 (disco)) (ana 6 (disco)) (eva 6 (gabinete))) precios)
        'ana)
