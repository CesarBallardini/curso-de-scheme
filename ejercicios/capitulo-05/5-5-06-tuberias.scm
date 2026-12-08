; fuentes: ML-6.46, ML-6.47, ML-6.48, ML-6.49, ML-6.53, ML-6.55
;;; propuesto
; Ninguna función se llama a sí misma. A, B, C y D, además, sin nombrar
; sus datos: tuberías con componer, filtrar, map y secciones, sin lambda.
; A. entre-0-y-99: la lista sin los números menores que 0 ni los
;    mayores que 99.
; B. raices-de-no-negativos: la raíz cuadrada de cada número no negativo
;    de la lista; los negativos se dejan afuera.
; C. primer-no-blanco: el primer carácter de la cadena que no es un
;    blanco (char-whitespace?). Si la cadena es toda blancos, da un error.
; D. actual?: si el apellido del empleado no está en bajas.
;    actuales-con-tarifa-alta: los empleados actuales con tarifa mayor
;    que 100, en su orden.
; E. producto-elemento-a-elemento: la lista de los productos de los
;    elementos de dos vectores del mismo largo, uno a uno, con map.
; F. producto-interno: la suma de esos productos, con suma y E.
; (entre-0-y-99 '(5 -3 120 99 0 100))           ; ⇒ (5 99 0)
; (primer-no-blanco "  hola")                    ; ⇒ #\h
; (map empleado-nombre (actuales-con-tarifa-alta plantel)) ; ⇒ ("Ana" "Diego")
; (producto-elemento-a-elemento '(1 2 3) '(4 5 6)) ; ⇒ (4 10 18)
; (producto-interno '(1 2 3) '(4 5 6))           ; ⇒ 32

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; Del ejemplo 5-5-a-nivel-de-funciones.
; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; El empleado de la sección 4.1: (empleado nombre apellido tarifa horas).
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

; Los apellidos de los empleados que dejaron la empresa.
(define bajas '("Ruiz" "Luna"))

(define plantel
  (list (crea-empleado "Ana" "Paz" 120 160)
        (crea-empleado "Bruno" "Sosa" 90 170)
        (crea-empleado "Carla" "Ruiz" 150 80)
        (crea-empleado "Diego" "Vera" 110 0)))

; firma: (lista-de numero) -> (lista-de numero)
(define entre-0-y-99
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define raices-de-no-negativos
  ...)

; firma: cadena -> caracter
(define primer-no-blanco
  ...)

; firma: empleado -> booleano
(define actual?
  ...)

; firma: (lista-de empleado) -> (lista-de empleado)
(define actuales-con-tarifa-alta
  ...)

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (producto-elemento-a-elemento v w)
  ...)

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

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

(define bajas '("Ruiz" "Luna"))

(define plantel
  (list (crea-empleado "Ana" "Paz" 120 160)
        (crea-empleado "Bruno" "Sosa" 90 170)
        (crea-empleado "Carla" "Ruiz" 150 80)
        (crea-empleado "Diego" "Vera" 110 0)))

; Dos filtros en fila: el de la derecha quita los negativos, y el de la
; izquierda, de lo que queda, los mayores que 99.
; firma: (lista-de numero) -> (lista-de numero)
(define entre-0-y-99
  (componer (seccion-izquierda filtrar (seccion-derecha <= 99))
            (seccion-izquierda filtrar (seccion-derecha >= 0))))

; Primero el filtro, después la raíz de cada uno que quedó.
; firma: (lista-de numero) -> (lista-de numero)
(define raices-de-no-negativos
  (componer (seccion-izquierda map sqrt)
            (seccion-izquierda filtrar (seccion-derecha >= 0))))

; De la cadena a sus caracteres, el filtro de los que no son blancos, y
; el primero de ellos. «No es blanco» es not después de char-whitespace?.
; firma: cadena -> caracter
(define primer-no-blanco
  (componer car
            (componer (seccion-izquierda filtrar (componer not char-whitespace?))
                      string->list)))

; El apellido, buscado en bajas, y la respuesta negada.
; firma: empleado -> booleano
(define actual?
  (componer not (componer (seccion-derecha member bajas) empleado-apellido)))

; firma: (lista-de empleado) -> (lista-de empleado)
(define actuales-con-tarifa-alta
  (componer (seccion-izquierda filtrar
                               (componer (seccion-derecha > 100) empleado-tarifa))
            (seccion-izquierda filtrar actual?)))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (producto-elemento-a-elemento v w)
  (map * v w))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  (suma (producto-elemento-a-elemento v w)))
;;; alternativa con-parametro
; Las mismas funciones nombrando sus datos, con una lambda en cada
; pregunta: se leen de adentro hacia afuera.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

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

(define bajas '("Ruiz" "Luna"))

(define plantel
  (list (crea-empleado "Ana" "Paz" 120 160)
        (crea-empleado "Bruno" "Sosa" 90 170)
        (crea-empleado "Carla" "Ruiz" 150 80)
        (crea-empleado "Diego" "Vera" 110 0)))

; firma: (lista-de numero) -> (lista-de numero)
(define (entre-0-y-99 l)
  (filtrar (lambda (x) (<= 0 x 99)) l))

; firma: (lista-de numero) -> (lista-de numero)
(define (raices-de-no-negativos l)
  (map sqrt (filtrar (lambda (x) (>= x 0)) l)))

; firma: cadena -> caracter
(define (primer-no-blanco cadena)
  (car (filtrar (lambda (c) (not (char-whitespace? c)))
                (string->list cadena))))

; firma: empleado -> booleano
(define (actual? e)
  (not (member (empleado-apellido e) bajas)))

; Una sola pregunta, con las dos condiciones juntas en un and.
; firma: (lista-de empleado) -> (lista-de empleado)
(define (actuales-con-tarifa-alta empleados)
  (filtrar (lambda (e) (and (actual? e) (> (empleado-tarifa e) 100)))
           empleados))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (producto-elemento-a-elemento v w)
  (map * v w))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  (apply + (map * v w)))
;;; pruebas
(probar "A: el ejemplo" (entre-0-y-99 '(5 -3 120 99 0 100)) '(5 99 0))
(probar "A: la vacía" (entre-0-y-99 '()) '())
(probar "A: ninguno queda" (entre-0-y-99 '(-1 100 250 -40)) '())
(probar "A: racionales en los bordes" (entre-0-y-99 '(-1/2 1/2 99 199/2)) '(1/2 99))
(probar "B: los negativos se van" (raices-de-no-negativos '(-4 2 -9 3)) (list (sqrt 2) (sqrt 3)))
(probar "B: la vacía" (raices-de-no-negativos '()) '())
(probar "B: todos negativos" (raices-de-no-negativos '(-2 -5)) '())
(probar-aprox "B: la raíz de 2" (car (raices-de-no-negativos '(-1 2))) 1.4142135623730951 1e-9)
(probar "B: cuántos quedan" (length (raices-de-no-negativos '(7 -1 5 -3 11))) 3)
(probar "C: con blancos adelante" (primer-no-blanco "  hola") #\h)
(probar "C: sin blancos" (primer-no-blanco "sol") #\s)
(probar "C: un salto de línea y un número"
        (primer-no-blanco (string #\newline #\space #\7 #\space #\d)) #\7)
(probar-error "C: solo blancos" (primer-no-blanco "   "))
(probar-error "C: la cadena vacía" (primer-no-blanco ""))
(probar "D: Ana es actual" (actual? (car plantel)) #t)
(probar "D: Carla es una baja" (actual? (caddr plantel)) #f)
(probar "D: otra baja" (actual? (crea-empleado "Lia" "Luna" 300 10)) #f)
(probar "D: el plantel" (map empleado-nombre (actuales-con-tarifa-alta plantel)) '("Ana" "Diego"))
(probar "D: la tarifa 100 no alcanza"
        (map empleado-nombre
             (actuales-con-tarifa-alta
              (list (crea-empleado "Eva" "Gil" 100 20) (crea-empleado "Fede" "Rey" 101 20))))
        '("Fede"))
(probar "D: una baja con tarifa alta queda afuera"
        (map empleado-nombre
             (actuales-con-tarifa-alta
              (list (crea-empleado "Lia" "Luna" 300 10) (crea-empleado "Ivo" "Sol" 200 10))))
        '("Ivo"))
(probar "D: sin empleados" (actuales-con-tarifa-alta '()) '())
(probar "E: el ejemplo" (producto-elemento-a-elemento '(1 2 3) '(4 5 6)) '(4 10 18))
(probar "E: vectores vacíos" (producto-elemento-a-elemento '() '()) '())
(probar "E: negativos y racionales" (producto-elemento-a-elemento '(-2 1/2) '(3 4)) '(-6 2))
(probar "F: el ejemplo" (producto-interno '(1 2 3) '(4 5 6)) 32)
(probar "F: vectores perpendiculares" (producto-interno '(1 2) '(-2 1)) 0)
(probar "F: vectores vacíos" (producto-interno '() '()) 0)
(probar "F: un vector consigo mismo" (producto-interno '(3 4 12) '(3 4 12)) 169)
