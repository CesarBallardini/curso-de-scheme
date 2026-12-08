; fuentes: ML-6.75, ML-6.76, ML-6.77, ML-6.78, ML-6.80
;;; propuesto
; El empleado de la sección 4.1, (empleado nombre apellido tarifa
; horas), con su barrera; horas-pagas y sueldo-con-extras, del ejemplo
; 5-5-a-nivel-de-funciones; componer, construccion, las secciones y
; producto-de, de la sección 5.5; filtrar, de la 5.4; mayor-que, de la
; 5.3; suma-de-funciones, del ejercicio 5-5-16; y una plantilla.
; A. con-tarifa: un empleado igual a e pero con la tarifa dada.
;    aumentado: e con la tarifa aumentada un 10 %. aumentados: la lista
;    de empleados, cada uno aumentado. Solo con la barrera: ni car ni
;    cdr sobre un empleado.
; B. conjuncion-de: recibe dos predicados y devuelve el que pregunta si
;    se cumplen los dos. tarifa-alta-con-extras: de una lista de
;    empleados, los que cobran más de 2000 por hora y trabajaron más de
;    160 horas, con un solo filtrar y conjuncion-de, sin lambda.
; C. sueldo-por-construccion: el sueldo con extras, sin nombrar al
;    empleado: apply * después de una construcción de la tarifa y de las
;    horas pagas.
; D. sueldo-multinivel: el mismo sueldo, con producto-de y
;    suma-de-funciones, sin horas-pagas y sin lambda: la tarifa por la
;    suma de las horas hasta 160 y de 3/2 de las que pasan de 160.
; (aumentado ana)                    ; ⇒ (empleado "Ana" "Paz" 2750 160)
; ((conjuncion-de even? (mayor-que 10)) 12)          ; ⇒ #t
; (map empleado-nombre (tarifa-alta-con-extras plantilla))
;                                    ; ⇒ ("Emilia" "Fabio")
; (sueldo-por-construccion bruno)    ; ⇒ 380000

; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> cadena
(define (empleado-nombre e)
  (cadr e))

; firma: empleado -> cadena
(define (empleado-apellido e)
  (caddr e))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; firma: numero -> numero
(define (horas-pagas h)
  (+ (min h 160) (* 3/2 (max (- h 160) 0))))

; firma: empleado -> numero
(define (sueldo-con-extras e)
  (* (empleado-tarifa e) (horas-pagas (empleado-horas e))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (producto-de f g)
  (lambda (x) (* (f x) (g x))))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (lambda (x) (apply + (map (lambda (f) (f x)) fs))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define bruno (crea-empleado "Bruno" "Sosa" 2000 180))
(define plantilla
  (list ana
        bruno
        (crea-empleado "Carla" "Vera" 3000 120)
        (crea-empleado "Darío" "Luna" 1800 200)
        (crea-empleado "Emilia" "Ruiz" 2200 170)
        (crea-empleado "Fabio" "Paz" 2600 190)))

; firma: empleado numero -> empleado
(define (con-tarifa e tarifa)
  ...)

; firma: empleado -> empleado
(define (aumentado e)
  ...)

; firma: (lista-de empleado) -> (lista-de empleado)
(define (aumentados empleados)
  ...)

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (conjuncion-de p q)
  ...)

; firma: (lista-de empleado) -> (lista-de empleado)
(define tarifa-alta-con-extras
  ...)

; firma: empleado -> numero
(define sueldo-por-construccion
  ...)

; firma: empleado -> numero
(define sueldo-multinivel
  ...)
;;; solucion
; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> cadena
(define (empleado-nombre e)
  (cadr e))

; firma: empleado -> cadena
(define (empleado-apellido e)
  (caddr e))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; firma: numero -> numero
(define (horas-pagas h)
  (+ (min h 160) (* 3/2 (max (- h 160) 0))))

; firma: empleado -> numero
(define (sueldo-con-extras e)
  (* (empleado-tarifa e) (horas-pagas (empleado-horas e))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (producto-de f g)
  (lambda (x) (* (f x) (g x))))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (lambda (x) (apply + (map (lambda (f) (f x)) fs))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define bruno (crea-empleado "Bruno" "Sosa" 2000 180))
(define plantilla
  (list ana
        bruno
        (crea-empleado "Carla" "Vera" 3000 120)
        (crea-empleado "Darío" "Luna" 1800 200)
        (crea-empleado "Emilia" "Ruiz" 2200 170)
        (crea-empleado "Fabio" "Paz" 2600 190)))

; Un empleado nuevo, armado con el constructor: los campos de e, salvo
; la tarifa.
; firma: empleado numero -> empleado
(define (con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e)
                 (empleado-apellido e)
                 tarifa
                 (empleado-horas e)))

; firma: empleado -> empleado
(define (aumentado e)
  (con-tarifa e (* 11/10 (empleado-tarifa e))))

; firma: (lista-de empleado) -> (lista-de empleado)
(define aumentados
  (seccion-izquierda map aumentado))

; El and llevado a los predicados.
; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (conjuncion-de p q)
  (lambda (x) (and (p x) (q x))))

; «Tarifa mayor que 2000 y horas más que 160»: cada pregunta es una
; comparación después de un selector.
; firma: (lista-de empleado) -> (lista-de empleado)
(define tarifa-alta-con-extras
  (seccion-izquierda filtrar
                     (conjuncion-de (componer (mayor-que 2000) empleado-tarifa)
                                    (componer (mayor-que 160) empleado-horas))))

; El producto de la tarifa y de las horas pagas, como en MacLennan: una
; construcción de los dos factores, y apply * después.
; firma: empleado -> numero
(define sueldo-por-construccion
  (componer (seccion-izquierda apply *)
            (construccion empleado-tarifa (componer horas-pagas empleado-horas))))

; La tarifa por la suma de dos funciones del empleado: las horas hasta
; 160, y 3/2 de las que pasan de 160.
; firma: empleado -> numero
(define sueldo-multinivel
  (producto-de empleado-tarifa
               (suma-de-funciones
                (list (componer (seccion-derecha min 160) empleado-horas)
                      (componer (seccion-izquierda * 3/2)
                                (componer (seccion-derecha max 0)
                                          (componer (seccion-derecha - 160)
                                                    empleado-horas)))))))
;;; alternativa nombrando-los-datos
; Las mismas funciones a nivel de los datos: cada una nombra al empleado
; o la lista que recibe.
; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> cadena
(define (empleado-nombre e)
  (cadr e))

; firma: empleado -> cadena
(define (empleado-apellido e)
  (caddr e))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; firma: numero -> numero
(define (horas-pagas h)
  (+ (min h 160) (* 3/2 (max (- h 160) 0))))

; firma: empleado -> numero
(define (sueldo-con-extras e)
  (* (empleado-tarifa e) (horas-pagas (empleado-horas e))))

; construccion y mayor-que vienen en el bloque, y las pruebas las usan.
; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define bruno (crea-empleado "Bruno" "Sosa" 2000 180))
(define plantilla
  (list ana
        bruno
        (crea-empleado "Carla" "Vera" 3000 120)
        (crea-empleado "Darío" "Luna" 1800 200)
        (crea-empleado "Emilia" "Ruiz" 2200 170)
        (crea-empleado "Fabio" "Paz" 2600 190)))

; firma: empleado numero -> empleado
(define (con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e)
                 (empleado-apellido e)
                 tarifa
                 (empleado-horas e)))

; firma: empleado -> empleado
(define (aumentado e)
  (con-tarifa e (* 11/10 (empleado-tarifa e))))

; firma: (lista-de empleado) -> (lista-de empleado)
(define (aumentados empleados)
  (map aumentado empleados))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (conjuncion-de p q)
  (lambda (x) (and (p x) (q x))))

; firma: (lista-de empleado) -> (lista-de empleado)
(define (tarifa-alta-con-extras empleados)
  (filtrar (lambda (e) (and (> (empleado-tarifa e) 2000)
                            (> (empleado-horas e) 160)))
           empleados))

; firma: empleado -> numero
(define (sueldo-por-construccion e)
  (* (empleado-tarifa e) (horas-pagas (empleado-horas e))))

; firma: empleado -> numero
(define (sueldo-multinivel e)
  (let ((h (empleado-horas e)))
    (* (empleado-tarifa e)
       (+ (min h 160) (* 3/2 (max (- h 160) 0))))))
;;; alternativa filtros-encadenados
; La consulta tal como la escribe MacLennan antes de mejorarla: dos
; filtros, uno después del otro. Las demás, como en la solución.
; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> cadena
(define (empleado-nombre e)
  (cadr e))

; firma: empleado -> cadena
(define (empleado-apellido e)
  (caddr e))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; firma: numero -> numero
(define (horas-pagas h)
  (+ (min h 160) (* 3/2 (max (- h 160) 0))))

; firma: empleado -> numero
(define (sueldo-con-extras e)
  (* (empleado-tarifa e) (horas-pagas (empleado-horas e))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (producto-de f g)
  (lambda (x) (* (f x) (g x))))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (lambda (x) (apply + (map (lambda (f) (f x)) fs))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define bruno (crea-empleado "Bruno" "Sosa" 2000 180))
(define plantilla
  (list ana
        bruno
        (crea-empleado "Carla" "Vera" 3000 120)
        (crea-empleado "Darío" "Luna" 1800 200)
        (crea-empleado "Emilia" "Ruiz" 2200 170)
        (crea-empleado "Fabio" "Paz" 2600 190)))

; firma: empleado numero -> empleado
(define (con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e)
                 (empleado-apellido e)
                 tarifa
                 (empleado-horas e)))

; firma: empleado -> empleado
(define (aumentado e)
  (con-tarifa e (* 11/10 (empleado-tarifa e))))

; firma: (lista-de empleado) -> (lista-de empleado)
(define aumentados
  (seccion-izquierda map aumentado))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (conjuncion-de p q)
  (lambda (x) (and (p x) (q x))))

; Primero se quedan los que trabajaron más de 160 horas, y de ellos, los
; de tarifa mayor que 2000.
; firma: (lista-de empleado) -> (lista-de empleado)
(define tarifa-alta-con-extras
  (componer (seccion-izquierda filtrar (componer (mayor-que 2000) empleado-tarifa))
            (seccion-izquierda filtrar (componer (mayor-que 160) empleado-horas))))

; firma: empleado -> numero
(define sueldo-por-construccion
  (componer (seccion-izquierda apply *)
            (construccion empleado-tarifa (componer horas-pagas empleado-horas))))

; firma: empleado -> numero
(define sueldo-multinivel
  (producto-de empleado-tarifa
               (suma-de-funciones
                (list (componer (seccion-derecha min 160) empleado-horas)
                      (componer (seccion-izquierda * 3/2)
                                (componer (seccion-derecha max 0)
                                          (componer (seccion-derecha - 160)
                                                    empleado-horas)))))))
;;; pruebas
(probar "A: con otra tarifa" (con-tarifa bruno 100) '(empleado "Bruno" "Sosa" 100 180))
(probar "A: aumentada un 10 %" (aumentado ana) '(empleado "Ana" "Paz" 2750 160))
(probar "A: un aumento que no es entero" (empleado-tarifa (aumentado (crea-empleado "Gil" "Rey" 1005 10))) 2211/2)
(probar "A: las tarifas de la plantilla"
        (map empleado-tarifa (aumentados plantilla))
        '(2750 2200 3300 1980 2420 2860))
(probar "A: los demás campos no cambian"
        (map (construccion empleado-nombre empleado-apellido empleado-horas) (aumentados plantilla))
        (map (construccion empleado-nombre empleado-apellido empleado-horas) plantilla))
(probar "A: la lista vacía" (aumentados '()) '())

(probar "B: los dos se cumplen" ((conjuncion-de even? (mayor-que 10)) 12) #t)
(probar "B: falla el primero" ((conjuncion-de even? (mayor-que 10)) 13) #f)
(probar "B: falla el segundo" ((conjuncion-de even? (mayor-que 10)) 8) #f)
(probar "B: el segundo no se pregunta si falla el primero"
        ((conjuncion-de number? (mayor-que 0)) 'a)
        #f)
(probar "B: dos conjunciones a la vez"
        (let ((p (conjuncion-de odd? (mayor-que 0))) (q (conjuncion-de string? (lambda (s) (> (string-length s) 2)))))
          (list (p 3) (p -3) (q "sol") (q "no")))
        '(#t #f #t #f))
(probar "B: la plantilla"
        (map empleado-nombre (tarifa-alta-con-extras plantilla))
        '("Emilia" "Fabio"))
(probar "B: igual a dos filtros encadenados"
        (tarifa-alta-con-extras plantilla)
        (filtrar (lambda (e) (> (empleado-tarifa e) 2000))
                 (filtrar (lambda (e) (> (empleado-horas e) 160)) plantilla)))
(probar "B: después del aumento"
        (map empleado-nombre (tarifa-alta-con-extras (aumentados plantilla)))
        '("Bruno" "Emilia" "Fabio"))
(probar "B: la lista vacía" (tarifa-alta-con-extras '()) '())

(probar "C: el sueldo de Bruno" (sueldo-por-construccion bruno) 380000)
(probar "C: igual a sueldo-con-extras"
        (map sueldo-por-construccion plantilla)
        (map sueldo-con-extras plantilla))
(probar "C: los valores" (map sueldo-por-construccion plantilla)
        '(400000 380000 360000 396000 385000 533000))
(probar "C: con el aumento" (sueldo-por-construccion (aumentado ana)) 440000)

(probar "D: el sueldo de Bruno" (sueldo-multinivel bruno) 380000)
(probar "D: igual a sueldo-con-extras"
        (map sueldo-multinivel plantilla)
        (map sueldo-con-extras plantilla))
(probar "D: sin horas" (sueldo-multinivel (crea-empleado "Hugo" "Gil" 3000 0)) 0)
(probar "D: medio mes" (sueldo-multinivel (crea-empleado "Inés" "Mar" 2000 80)) 160000)
