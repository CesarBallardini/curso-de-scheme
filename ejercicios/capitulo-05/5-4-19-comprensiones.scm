; fuentes: PY-fa22-lab12.list-comp-func
;;; propuesto
; Una lista por comprensión de Haskell, [expr | var <- lista, condicion],
; da expr para cada var de lista que cumple la condición. En Scheme es
; un filtro seguido de un map. Aquí se arma ese código como un dato,
; con cuasicita (sección 1.4), sin evaluarlo.
; A. comprension-como-codigo: recibe expr, var, lista y condicion (tres
;    expresiones citadas y un símbolo) y devuelve la lista
;    (map (lambda (var) expr) (filtrar (lambda (var) condicion) lista))
;    con cada parámetro en su lugar.
; B. comprension-simplificada: lo mismo, pero sin las partes que no
;    hacen nada. Si la condición es #t, sin filtrar: (map (lambda (var)
;    expr) lista). Si expr es la misma var, sin map: (filtrar (lambda
;    (var) condicion) lista). Si pasan las dos cosas, solo la lista.
; (comprension-como-codigo '(* x x) 'x 'numeros '(odd? x))
; ; ⇒ (map (lambda (x) (* x x)) (filtrar (lambda (x) (odd? x)) numeros))
; (comprension-simplificada '(* x x) 'x 'numeros #t)
; ; ⇒ (map (lambda (x) (* x x)) numeros)

; firma: s-expresion simbolo s-expresion s-expresion -> s-expresion
(define (comprension-como-codigo expr var lista condicion)
  ...)

; firma: s-expresion simbolo s-expresion s-expresion -> s-expresion
(define (comprension-simplificada expr var lista condicion)
  ...)
;;; solucion
; La plantilla del código, con una coma delante de cada lugar que se
; llena con un parámetro.
; firma: s-expresion simbolo s-expresion s-expresion -> s-expresion
(define (comprension-como-codigo expr var lista condicion)
  `(map (lambda (,var) ,expr)
        (filtrar (lambda (,var) ,condicion) ,lista)))

; Primero se arma lo de adentro: la lista, filtrada o no; después se
; le aplica el map, o no.
; firma: s-expresion simbolo s-expresion s-expresion -> s-expresion
(define (comprension-simplificada expr var lista condicion)
  (let ((filtrada (if (eq? condicion #t)
                      lista
                      `(filtrar (lambda (,var) ,condicion) ,lista))))
    (if (equal? expr var)
        filtrada
        `(map (lambda (,var) ,expr) ,filtrada))))
;;; alternativa con-list
; Sin cuasicita: cada lista armada con list, y cada símbolo fijo,
; citado.
; firma: s-expresion simbolo s-expresion s-expresion -> s-expresion
(define (comprension-como-codigo expr var lista condicion)
  (list 'map
        (list 'lambda (list var) expr)
        (list 'filtrar (list 'lambda (list var) condicion) lista)))

; Los cuatro casos, uno por cláusula.
; firma: s-expresion simbolo s-expresion s-expresion -> s-expresion
(define (comprension-simplificada expr var lista condicion)
  (cond ((and (eq? condicion #t) (equal? expr var)) lista)
        ((eq? condicion #t) (list 'map (list 'lambda (list var) expr) lista))
        ((equal? expr var) (list 'filtrar (list 'lambda (list var) condicion) lista))
        (else (comprension-como-codigo expr var lista condicion))))
;;; pruebas
(probar "A: el ejemplo"
        (comprension-como-codigo '(* x x) 'x 'numeros '(odd? x))
        '(map (lambda (x) (* x x)) (filtrar (lambda (x) (odd? x)) numeros)))
(probar "A: otra variable y otra lista"
        (comprension-como-codigo '(string-length s) 's 'palabras '(> (string-length s) 3))
        '(map (lambda (s) (string-length s)) (filtrar (lambda (s) (> (string-length s) 3)) palabras)))
(probar "A: una lista citada como lista"
        (comprension-como-codigo '(+ n 1) 'n ''(4 7 10) '(even? n))
        '(map (lambda (n) (+ n 1)) (filtrar (lambda (n) (even? n)) '(4 7 10))))
(probar "A: con la condición #t, igual lleva filtrar"
        (comprension-como-codigo 'x 'x 'l #t)
        '(map (lambda (x) x) (filtrar (lambda (x) #t) l)))
(probar "A: el primer símbolo es map" (car (comprension-como-codigo 'y 'y 'l '(pair? y))) 'map)
(probar "A: tres elementos" (length (comprension-como-codigo 'y 'y 'l '(pair? y))) 3)
(probar "B: las dos partes"
        (comprension-simplificada '(* x x) 'x 'numeros '(odd? x))
        '(map (lambda (x) (* x x)) (filtrar (lambda (x) (odd? x)) numeros)))
(probar "B: sin filtrar"
        (comprension-simplificada '(* x x) 'x 'numeros #t)
        '(map (lambda (x) (* x x)) numeros))
(probar "B: sin map"
        (comprension-simplificada 'p 'p 'puntos '(> (car p) 0))
        '(filtrar (lambda (p) (> (car p) 0)) puntos))
(probar "B: ni una cosa ni la otra" (comprension-simplificada 'x 'x 'numeros #t) 'numeros)
(probar "B: otra variable en expr no es la misma"
        (comprension-simplificada 'y 'x 'l #t)
        '(map (lambda (x) y) l))
(probar "B: la lista puede ser una expresión"
        (comprension-simplificada 'k 'k '(cdr l) '(< k 5))
        '(filtrar (lambda (k) (< k 5)) (cdr l)))
;;; contexto
; filtrar, de la sección 5.4, y pertenece?, de la sección 3.2.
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

(define numeros '(9 4 15 6 7 12 3))
(define a '(ana bruno carla dario))
(define b '(carla eva ana))
;;; escribir
; Cada comprensión de Haskell, escrita con map y filtrar.
; ? [x | x <- numeros, x `mod` 3 == 0], los múltiplos de 3.
(filtrar (lambda (x) (= (remainder x 3) 0)) numeros)
; La expresión es x misma: no hace falta map. Da (9 15 6 12 3).
; ? [2 * x | x <- numeros, even x], el doble de cada par.
(map (lambda (x) (* 2 x)) (filtrar even? numeros))
; Primero se filtran los pares, (4 6 12), y después se duplican: (8 12 24).
; ? [x | x <- numeros, x < 7], los menores que 7.
(filtrar (lambda (x) (< x 7)) numeros)
; (4 6 3), en el orden de numeros.
; ? [x | x <- a, x `elem` b], la intersección.
(filtrar (lambda (x) (pertenece? x b)) a)
; elem es pertenece?: (ana carla).
; ? [x | x <- a, not (x `elem` b)], la diferencia.
(filtrar (lambda (x) (not (pertenece? x b))) a)
; (bruno dario).
; ? [x * x | x <- numeros, odd x], los cuadrados de los impares.
(map (lambda (x) (* x x)) (filtrar odd? numeros))
; Es el código que arma comprension-como-codigo en el ejemplo, con odd? en lugar de (lambda (x) (odd? x)): (81 225 49 9).
; ? El código que arma comprension-como-codigo con '(* x x), 'x, 'numeros y '(odd? x), como una lista citada.
'(map (lambda (x) (* x x)) (filtrar (lambda (x) (odd? x)) numeros))
; El valor es la lista, no los cuadrados: un programa como dato, que se puede copiar en un bloque para ejecutarlo.
