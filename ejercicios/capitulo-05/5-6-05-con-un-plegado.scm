; fuentes: ML-6.88, ML-6.95, ML-6.96, ML-6.98, CS2500-S23-HW9-5, CS2500-F14-Ex2-5a, CS2500-S23-Lab9-6, FRBA08-G4-2.1..2.4
;;; propuesto
; plegar-derecha y plegar-izquierda, de la sección 5.6, union y
; agregado, de la sección 3.8, y la barrera de empleado, de la 4.1, ya
; están escritas. Ninguna función se llama a sí misma: cada una es un
; plegado, a lo sumo con un map antes.
; A. union-de-todos: la unión de una lista de conjuntos (la de ninguno
;    es el vacío).
; B. ampliado: el conjunto s con los elementos de la lista l agregados.
; C. invertida-sobre: los elementos de l, en orden inverso, delante de
;    hechos (la de la sección 3.7), con plegar-izquierda.
; D. total-de-horas y tarifa-promedio de una lista de empleados (la
;    tarifa, para una lista no vacía: el promedio simple).
; E. mayor-o-cero: el mayor de una lista de números no negativos; 0 si
;    es vacía.
; F. total-de-la-compra: cada renglón es (producto cantidad precio).
; G. con-palabra-duplicada: l con cada aparición de p escrita dos veces.
; H. multiplo-de-alguno? (completar la lambda), y el total de kilos de
;    una lista de pares (producto . kilos): total-de-kilos con un solo
;    plegado, y total-de-kilos-con-map con map y un plegado.
; (union-de-todos '((1 3) (3 5) ()))          ; ⇒ (1 3 5)
; (invertida-sobre '(a b c) '(x y))           ; ⇒ (c b a x y)
; (con-palabra-duplicada 'ja '(ja que ja))    ; ⇒ (ja ja que ja ja)

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; firma: (lista-de (conjunto-de a)) -> (conjunto-de a)
(define (union-de-todos conjuntos)
  ...)

; firma: (conjunto-de a) (lista-de a) -> (conjunto-de a)
(define (ampliado s l)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l hechos)
  ...)

; firma: (lista-de empleado) -> numero
(define (total-de-horas empleados)
  ...)

; firma: (lista-de empleado) -> numero
(define (tarifa-promedio empleados)
  ...)

; firma: (lista-de numero) -> numero
(define (mayor-o-cero l)
  ...)

; firma: (lista-de (lista simbolo natural numero)) -> numero
(define (total-de-la-compra renglones)
  ...)

; firma: a (lista-de a) -> (lista-de a)
(define (con-palabra-duplicada p l)
  ...)

; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n ds)
  (plegar-derecha (lambda (d resto) ...) #f ds))

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (total-de-kilos pedido)
  ...)

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (total-de-kilos-con-map pedido)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; A. union ya recibe un conjunto y lo que dio el resto: se pasa tal cual.
; firma: (lista-de (conjunto-de a)) -> (conjunto-de a)
(define (union-de-todos conjuntos)
  (plegar-derecha union '() conjuntos))

; B. agregado recibe el elemento primero y el conjunto después, el orden
; de plegar-derecha; el valor de partida es s.
; firma: (conjunto-de a) (lista-de a) -> (conjunto-de a)
(define (ampliado s l)
  (plegar-derecha agregado s l))

; C. Lo acumulado empieza en hechos, y cada elemento va adelante.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l hechos)
  (plegar-izquierda (lambda (acumulado x) (cons x acumulado)) hechos l))

; D. Las horas de cada uno, sumadas.
; firma: (lista-de empleado) -> numero
(define (total-de-horas empleados)
  (plegar-derecha + 0 (map empleado-horas empleados)))

; firma: (lista-de empleado) -> numero
(define (tarifa-promedio empleados)
  (/ (plegar-derecha + 0 (map empleado-tarifa empleados))
     (length empleados)))

; E. Con números no negativos, 0 no le gana a ninguno: sirve de valor de
; la vacía.
; firma: (lista-de numero) -> numero
(define (mayor-o-cero l)
  (plegar-derecha max 0 l))

; F. Cada renglón aporta su cantidad por su precio.
; firma: (lista-de (lista simbolo natural numero)) -> numero
(define (total-de-la-compra renglones)
  (plegar-derecha (lambda (r total) (+ (* (cadr r) (caddr r)) total))
                  0
                  renglones))

; G. Cada elemento va adelante de lo que dio el resto, dos veces si es p.
; firma: a (lista-de a) -> (lista-de a)
(define (con-palabra-duplicada p l)
  (plegar-derecha (lambda (x resto)
                    (if (equal? x p)
                        (cons x (cons x resto))
                        (cons x resto)))
                  '()
                  l))

; H. La pregunta por un divisor, o la respuesta del resto.
; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n ds)
  (plegar-derecha (lambda (d resto) (or (= (remainder n d) 0) resto)) #f ds))

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (total-de-kilos pedido)
  (plegar-derecha (lambda (par total) (+ (cdr par) total)) 0 pedido))

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (total-de-kilos-con-map pedido)
  (plegar-derecha + 0 (map cdr pedido)))
;;; alternativa otra-direccion
; Cada una con el otro plegado: la lambda recibe lo acumulado primero.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; La unión de lo juntado hasta ahí con el conjunto siguiente.
; firma: (lista-de (conjunto-de a)) -> (conjunto-de a)
(define (union-de-todos conjuntos)
  (plegar-izquierda union '() conjuntos))

; agregado espera el elemento primero: la lambda da vuelta los argumentos.
; firma: (conjunto-de a) (lista-de a) -> (conjunto-de a)
(define (ampliado s l)
  (plegar-izquierda (lambda (c x) (agregado x c)) s l))

; Por la derecha, los de l quedan en su orden: hay que darlos vuelta antes.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l hechos)
  (plegar-derecha cons hechos (reverse l)))

; firma: (lista-de empleado) -> numero
(define (total-de-horas empleados)
  (plegar-izquierda (lambda (total e) (+ total (empleado-horas e))) 0 empleados))

; La suma y la cantidad en un solo recorrido, en un par.
; firma: (lista-de empleado) -> numero
(define (tarifa-promedio empleados)
  (let ((par (plegar-izquierda (lambda (par e)
                                 (cons (+ (car par) (empleado-tarifa e))
                                       (+ (cdr par) 1)))
                               (cons 0 0)
                               empleados)))
    (/ (car par) (cdr par))))

; firma: (lista-de numero) -> numero
(define (mayor-o-cero l)
  (plegar-izquierda max 0 l))

; firma: (lista-de (lista simbolo natural numero)) -> numero
(define (total-de-la-compra renglones)
  (plegar-izquierda + 0 (map (lambda (r) (* (cadr r) (caddr r))) renglones)))

; Por la izquierda, la lista sale al revés: se endereza al final.
; firma: a (lista-de a) -> (lista-de a)
(define (con-palabra-duplicada p l)
  (reverse (plegar-izquierda (lambda (hechos x)
                               (if (equal? x p)
                                   (cons x (cons x hechos))
                                   (cons x hechos)))
                             '()
                             l)))

; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n ds)
  (plegar-izquierda (lambda (hasta-aqui d) (or hasta-aqui (= (remainder n d) 0))) #f ds))

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (total-de-kilos pedido)
  (plegar-izquierda (lambda (total par) (+ total (cdr par))) 0 pedido))

; firma: (lista-de (par-de simbolo numero)) -> numero
(define (total-de-kilos-con-map pedido)
  (plegar-izquierda + 0 (map cdr pedido)))
;;; pruebas
; Los conjuntos no tienen un orden fijo: se ordenan antes de comparar.
(define plantel
  (list (crea-empleado "Inés" "Rey" 1800 120)
        (crea-empleado "Tomás" "Gil" 2100 96)
        (crea-empleado "Olga" "Paz" 1500 140)))
(define compra '((yerba 2 3500) (azucar 1 1200) (galletitas 3 900)))
(define pedido '((papa . 5) (cebolla . 2) (zapallo . 7/2)))
(probar "A: tres conjuntos" (sort (union-de-todos '((1 3) (3 5 7) () (7 2))) <) '(1 2 3 5 7))
(probar "A: sin repetidos" (length (union-de-todos '((1 3) (3 5 7) () (7 2)))) 5)
(probar "A: ningún conjunto" (union-de-todos '()) '())
(probar "A: uno solo" (union-de-todos '((4 6))) '(4 6))
(probar "B: con repetidos en l" (sort (ampliado '(1 2) '(2 3 3 4)) <) '(1 2 3 4))
(probar "B: sin repetidos" (length (ampliado '(1 2) '(2 3 3 4))) 4)
(probar "B: l vacía" (ampliado '(5 8) '()) '(5 8))
(probar "B: s vacío" (sort (ampliado '() '(9 1 9)) <) '(1 9))
(probar "C: delante de otra lista" (invertida-sobre '(a b c) '(x y)) '(c b a x y))
(probar "C: sobre la vacía, la reversa" (invertida-sobre '(1 2 3) '()) '(3 2 1))
(probar "C: nada que anteponer" (invertida-sobre '() '(x y)) '(x y))
(probar "D: el total de horas" (total-de-horas plantel) 356)
(probar "D: sin empleados" (total-de-horas '()) 0)
(probar "D: la tarifa promedio" (tarifa-promedio plantel) 1800)
(probar "D: un promedio racional"
        (tarifa-promedio (list (crea-empleado "Ana" "Sosa" 1000 10)
                               (crea-empleado "Luis" "Rey" 1001 20)))
        2001/2)
(probar-error "D: sin empleados no hay promedio" (tarifa-promedio '()))
(probar "E: el mayor" (mayor-o-cero '(3 9 4)) 9)
(probar "E: la vacía" (mayor-o-cero '()) 0)
(probar "E: todos ceros" (mayor-o-cero '(0 0)) 0)
(probar "E: racionales" (mayor-o-cero '(1/2 2/3)) 2/3)
(probar "F: una compra" (total-de-la-compra compra) 10900)
(probar "F: un renglón" (total-de-la-compra '((pan 4 250))) 1000)
(probar "F: nada comprado" (total-de-la-compra '()) 0)
(probar "G: dos apariciones" (con-palabra-duplicada 'ja '(ja que ja)) '(ja ja que ja ja))
(probar "G: no aparece" (con-palabra-duplicada 'no '(si si)) '(si si))
(probar "G: la vacía" (con-palabra-duplicada 'ja '()) '())
(probar "G: con cadenas" (con-palabra-duplicada "eco" '("eco" "voz")) '("eco" "eco" "voz"))
(probar "H: múltiplo del último" (multiplo-de-alguno? 21 '(2 5 7)) #t)
(probar "H: de ninguno" (multiplo-de-alguno? 11 '(2 3)) #f)
(probar "H: sin divisores" (multiplo-de-alguno? 10 '()) #f)
(probar "H: el total de kilos" (total-de-kilos pedido) 21/2)
(probar "H: sin pedido" (total-de-kilos '()) 0)
(probar "H: con map" (total-de-kilos-con-map pedido) 21/2)
(probar "H: con map, sin pedido" (total-de-kilos-con-map '()) 0)
