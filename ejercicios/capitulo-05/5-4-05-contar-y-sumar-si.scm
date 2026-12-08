; fuentes: FRSF-tp3-2C2025-C-9, FRSF-tp3-2C2025-A-5, MK-PL
;;; propuesto
; Sin recursión: cada función usa filtrar, alguno? o map, que el bloque
; trae escritos con rechazados.
; A. cuantos-cumplen: cuántos elementos de l cumplen p.
; B. suma-de-los-que-cumplen: la suma de los números de l que cumplen p.
; C. contiene?: si x es uno de los elementos de l, comparando con
;    equal?. Con alguno?.
; D. Las ventas del ejercicio 3-9-38. total-segun: lo que suman las
;    máquinas de las ventas que cumplen pregunta. Con ella, en una línea
;    cada una, total-del-mes y total-del-vendedor.
; (cuantos-cumplen odd? '(3 8 5 1))                    ; ⇒ 3
; (suma-de-los-que-cumplen even? '(3 10 4 7 6))        ; ⇒ 20
; (contiene? 'tala '(sauce tala ceibo))                ; ⇒ #t
; (total-del-mes 4 ventas precios)                     ; ⇒ 150000

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Del ejercicio 5-4-01: los elementos de l que no cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; Del ejercicio 3-9-38: la tabla de precios, las ventas
; (vendedor mes componentes), sus selectores y el importe de una venta.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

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

; firma: venta (tabla-de simbolo numero) -> numero
(define (importe venta precios)
  (precio-de-maquina (venta-componentes venta) precios))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  ...)

; firma: (numero -> booleano) (lista-de numero) -> numero
(define (suma-de-los-que-cumplen p l)
  ...)

; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  ...)

; firma: (venta -> booleano) (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-segun pregunta ventas precios)
  ...)

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-mes mes ventas precios)
  ...)

; firma: simbolo (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-vendedor vendedor ventas precios)
  ...)
;;; solucion
; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Del ejercicio 5-4-01: los elementos de l que no cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; Del ejercicio 3-9-38: la tabla de precios, las ventas
; (vendedor mes componentes), sus selectores y el importe de una venta.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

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

; firma: venta (tabla-de simbolo numero) -> numero
(define (importe venta precios)
  (precio-de-maquina (venta-componentes venta) precios))

; Contar los que cumplen es medir lo que deja el filtro.
; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (length (filtrar p l)))

; Sumar los que cumplen es sumar lo que deja el filtro.
; firma: (numero -> booleano) (lista-de numero) -> numero
(define (suma-de-los-que-cumplen p l)
  (apply + (filtrar p l)))

; La pregunta «¿es x?», con una lambda que ve x.
; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  (alguno? (lambda (y) (equal? y x)) l))

; Las ventas que cumplen la pregunta, sus importes, y la suma.
; firma: (venta -> booleano) (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-segun pregunta ventas precios)
  (apply + (map (lambda (v) (importe v precios))
                (filtrar pregunta ventas))))

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-mes mes ventas precios)
  (total-segun (lambda (v) (= (venta-mes v) mes)) ventas precios))

; firma: simbolo (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-vendedor vendedor ventas precios)
  (total-segun (lambda (v) (equal? (venta-vendedor v) vendedor)) ventas precios))
;;; alternativa con-suma-segun
; Con suma-segun del ejercicio 5-2-13: contar es sumar 1 por cada uno
; que cumple y 0 por los otros; sumar los que cumplen es sumar cada uno
; que cumple y 0 por los otros.
; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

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

; firma: venta (tabla-de simbolo numero) -> numero
(define (importe venta precios)
  (precio-de-maquina (venta-componentes venta) precios))

; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  (apply + (map f l)))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (suma-segun (lambda (x) (if (p x) 1 0)) l))

; firma: (numero -> booleano) (lista-de numero) -> numero
(define (suma-de-los-que-cumplen p l)
  (suma-segun (lambda (x) (if (p x) x 0)) l))

; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  (alguno? (lambda (y) (equal? y x)) l))

; firma: (venta -> booleano) (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-segun pregunta ventas precios)
  (suma-segun (lambda (v) (if (pregunta v) (importe v precios) 0)) ventas))

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-mes mes ventas precios)
  (total-segun (lambda (v) (= (venta-mes v) mes)) ventas precios))

; firma: simbolo (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-vendedor vendedor ventas precios)
  (total-segun (lambda (v) (equal? (venta-vendedor v) vendedor)) ventas precios))
;;; alternativa de-primer-orden
; La recursión del molde «filtrar» con la pregunta como argumento, sin
; filtrar: cada una hace un solo recorrido y no arma la lista filtrada.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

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

; firma: venta (tabla-de simbolo numero) -> numero
(define (importe venta precios)
  (precio-de-maquina (venta-componentes venta) precios))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cuantos-cumplen p l)
  (cond ((null? l) 0)
        ((p (car l)) (+ 1 (cuantos-cumplen p (cdr l))))
        (else (cuantos-cumplen p (cdr l)))))

; firma: (numero -> booleano) (lista-de numero) -> numero
(define (suma-de-los-que-cumplen p l)
  (cond ((null? l) 0)
        ((p (car l)) (+ (car l) (suma-de-los-que-cumplen p (cdr l))))
        (else (suma-de-los-que-cumplen p (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (contiene? x l)
  (cond ((null? l) #f)
        (else (or (equal? x (car l))
                  (contiene? x (cdr l))))))

; firma: (venta -> booleano) (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-segun pregunta ventas precios)
  (cond ((null? ventas) 0)
        ((pregunta (car ventas))
         (+ (importe (car ventas) precios)
            (total-segun pregunta (cdr ventas) precios)))
        (else (total-segun pregunta (cdr ventas) precios))))

; firma: natural (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-mes mes ventas precios)
  (total-segun (lambda (v) (= (venta-mes v) mes)) ventas precios))

; firma: simbolo (lista-de venta) (tabla-de simbolo numero) -> numero
(define (total-del-vendedor vendedor ventas precios)
  (total-segun (lambda (v) (equal? (venta-vendedor v) vendedor)) ventas precios))
;;; pruebas
(probar "A: impares" (cuantos-cumplen odd? '(3 8 5 1)) 3)
(probar "A: un solo par" (cuantos-cumplen even? '(7 9 25 42)) 1)
(probar "A: palabras de más de cinco letras"
        (cuantos-cumplen (lambda (s) (> (string-length s) 5)) '("mate" "bombilla" "termo" "yerbatero"))
        2)
(probar "A: la vacía" (cuantos-cumplen negative? '()) 0)
(probar "A: todos cumplen" (cuantos-cumplen symbol? '(a b c)) 3)
(probar "A: los que cumplen y los que no son todos"
        (+ (cuantos-cumplen odd? '(4 1 1 6 9))
           (cuantos-cumplen (lambda (x) (not (odd? x))) '(4 1 1 6 9)))
        5)

(probar "B: pares" (suma-de-los-que-cumplen even? '(3 10 4 7 6)) 20)
(probar "B: ninguno cumple" (suma-de-los-que-cumplen odd? '(2 4 6 8)) 0)
(probar "B: la vacía" (suma-de-los-que-cumplen positive? '()) 0)
(probar "B: negativos y racionales" (suma-de-los-que-cumplen negative? '(-2 5 -1/2 0)) -5/2)
(probar "B: con una lambda" (suma-de-los-que-cumplen (lambda (x) (> x 10)) '(5 12 30 10)) 42)

(probar "C: está" (contiene? 'tala '(sauce tala ceibo)) #t)
(probar "C: no está" (contiene? 'ombu '(sauce tala ceibo)) #f)
(probar "C: la vacía" (contiene? 8 '()) #f)
(probar "C: cadenas" (contiene? "dos" '("uno" "dos")) #t)
(probar "C: una lista como elemento" (contiene? '(1 2) '(0 (1 2) 3)) #t)
(probar "C: el último" (contiene? 9 '(7 8 9)) #t)

(probar "D: marzo" (total-del-mes 3 ventas precios) 1755000)
(probar "D: abril" (total-del-mes 4 ventas precios) 150000)
(probar "D: un mes sin ventas" (total-del-mes 5 ventas precios) 0)
(probar "D: Ramiro" (total-del-vendedor 'ramiro ventas precios) 720000)
(probar "D: Paula" (total-del-vendedor 'paula ventas precios) 510000)
(probar "D: alguien que no vendió" (total-del-vendedor 'ana ventas precios) 0)
(probar "D: las máquinas con monitor"
        (total-segun (lambda (v) (contiene? 'monitor (venta-componentes v))) ventas precios)
        1335000)
(probar "D: las ventas de más de 500000"
        (total-segun (lambda (v) (> (importe v precios) 500000)) ventas precios)
        1185000)
(probar "D: todas las ventas" (total-segun (lambda (v) #t) ventas precios) 1905000)
(probar "D: otros precios"
        (total-del-vendedor 'juan ventas '((disco . 1) (monitor . 10)))
        12)
;;; contexto
; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Del ejercicio 5-4-01.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

(define palabras '("sol" "cancionero" "nube" "tormenta" "rio" "arcoiris"))

(define numeros '(12 -3 7 0 -8 5 10))
;;; escribir
; ? Las palabras de palabras que no tienen más de cuatro letras, con rechazados.
(rechazados (lambda (s) (> (string-length s) 4)) palabras)
; Se rechazan las largas: quedan las de cuatro letras o menos, en su orden. Con filtrar, la pregunta sería la contraria, (<= (string-length s) 4).
; ? Cuántos números de numeros no son pares, con rechazados y length.
(length (rechazados even? numeros))
; Los que no son pares son -3, 7 y 5. El 0 es par.
; ? La suma de los números de numeros que no son negativos, con rechazados y apply +.
(apply + (rechazados negative? numeros))
; Quedan 12, 7, 0, 5 y 10. «No negativo» no es lo mismo que «positivo»: el 0 queda, aunque aquí no cambie la suma.
; ? Los números de numeros que no son ni negativos ni cero, con un solo rechazados.
(rechazados (lambda (x) (<= x 0)) numeros)
; Una sola pregunta, «¿es menor o igual que 0?», rechaza los dos casos juntos.
; ? Si hay alguna palabra de palabras con más de nueve letras, con alguno?.
(alguno? (lambda (s) (> (string-length s) 9)) palabras)
; "cancionero" tiene diez letras.
