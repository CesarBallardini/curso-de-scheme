; fuentes: Q1-9, Q1-10, Q1-11, Q1-12, FA02-Q1-12
;;; propuesto
; Una agenda es una lista de entradas de personal, las del ejercicio
; 4-1-07: el apellido, la lista de nombres de pila, el salario y el
; puesto. Cada función de este ejercicio es una fábrica: recibe un dato
; y devuelve un predicado sobre entradas, que responde #t o #f y que se
; usa con filtrar.
; A. de-primer-nombre: el predicado «el primero de los nombres de pila
;    es este».
; B. con-salario-desde: «el salario es al menos este»; con-puesto: «el
;    puesto es este»; con-salario-y-puesto: las dos cosas a la vez.
; C. con-nombre: «este nombre está entre los nombres de pila, en
;    cualquier lugar». Completar la lambda.
; D. con-salario-entre: «el salario está entre estos dos, incluidos».
; (map entrada-apellido (filtrar (de-primer-nombre "Ana") agenda))
; ; ⇒ ("Ferro")
; (map entrada-apellido (filtrar (con-nombre "Ana") agenda))
; ; ⇒ ("Ferro" "Gil")

; firma: cadena (lista-de cadena) natural simbolo -> entrada
(define (crea-entrada apellido nombres salario puesto)
  (list (cons apellido nombres) salario puesto))

; firma: entrada -> cadena
(define (entrada-apellido e)
  (car (car e)))

; firma: entrada -> (lista-de cadena)
(define (entrada-nombres e)
  (cdr (car e)))

; firma: entrada -> natural
(define (entrada-salario e)
  (car (cdr e)))

; firma: entrada -> simbolo
(define (entrada-puesto e)
  (car (cdr (cdr e))))

; firma: entrada -> cadena
(define (primer-nombre e)
  (car (entrada-nombres e)))

(define agenda
  (list (crea-entrada "Ferro" '("Ana" "Lucía") 520000 'analista)
        (crea-entrada "Ríos" '("Bruno") 380000 'cadete)
        (crea-entrada "Sosa" '("Juan" "Pablo" "María") 410000 'chofer)
        (crea-entrada "Paz" '("Lucía" "Inés") 610000 'analista)
        (crea-entrada "Gil" '("Marcos" "Ana") 590000 'gerente)))

; filtrar y alguno?, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: cadena -> (entrada -> booleano)
(define (de-primer-nombre nombre)
  ...)

; firma: natural -> (entrada -> booleano)
(define (con-salario-desde minimo)
  ...)

; firma: simbolo -> (entrada -> booleano)
(define (con-puesto puesto)
  ...)

; firma: natural simbolo -> (entrada -> booleano)
(define (con-salario-y-puesto minimo puesto)
  ...)

; firma: cadena -> (entrada -> booleano)
(define (con-nombre nombre)
  (lambda (e)
    ...))

; firma: natural natural -> (entrada -> booleano)
(define (con-salario-entre minimo maximo)
  ...)
;;; solucion
; firma: cadena (lista-de cadena) natural simbolo -> entrada
(define (crea-entrada apellido nombres salario puesto)
  (list (cons apellido nombres) salario puesto))

; firma: entrada -> cadena
(define (entrada-apellido e)
  (car (car e)))

; firma: entrada -> (lista-de cadena)
(define (entrada-nombres e)
  (cdr (car e)))

; firma: entrada -> natural
(define (entrada-salario e)
  (car (cdr e)))

; firma: entrada -> simbolo
(define (entrada-puesto e)
  (car (cdr (cdr e))))

; firma: entrada -> cadena
(define (primer-nombre e)
  (car (entrada-nombres e)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Cada fábrica devuelve una lambda que recibe la entrada y ve el dato.
; firma: cadena -> (entrada -> booleano)
(define (de-primer-nombre nombre)
  (lambda (e) (string=? (primer-nombre e) nombre)))

; firma: natural -> (entrada -> booleano)
(define (con-salario-desde minimo)
  (lambda (e) (>= (entrada-salario e) minimo)))

; firma: simbolo -> (entrada -> booleano)
(define (con-puesto puesto)
  (lambda (e) (eq? (entrada-puesto e) puesto)))

; Las dos preguntas fabricadas, aplicadas a la misma entrada.
; firma: natural simbolo -> (entrada -> booleano)
(define (con-salario-y-puesto minimo puesto)
  (lambda (e)
    (and ((con-salario-desde minimo) e)
         ((con-puesto puesto) e))))

; ¿Alguno de los nombres de pila es este?
; firma: cadena -> (entrada -> booleano)
(define (con-nombre nombre)
  (lambda (e)
    (alguno? (lambda (n) (string=? n nombre)) (entrada-nombres e))))

; firma: natural natural -> (entrada -> booleano)
(define (con-salario-entre minimo maximo)
  (lambda (e) (<= minimo (entrada-salario e) maximo)))
;;; alternativa con-member
; member busca con equal?, que compara cadenas por su contenido; el if
; convierte su respuesta en #t o #f. La pregunta compuesta, escrita
; directamente.
; firma: cadena (lista-de cadena) natural simbolo -> entrada
(define (crea-entrada apellido nombres salario puesto)
  (list (cons apellido nombres) salario puesto))

; firma: entrada -> cadena
(define (entrada-apellido e)
  (car (car e)))

; firma: entrada -> (lista-de cadena)
(define (entrada-nombres e)
  (cdr (car e)))

; firma: entrada -> natural
(define (entrada-salario e)
  (car (cdr e)))

; firma: entrada -> simbolo
(define (entrada-puesto e)
  (car (cdr (cdr e))))

; firma: entrada -> cadena
(define (primer-nombre e)
  (car (entrada-nombres e)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: cadena -> (entrada -> booleano)
(define (de-primer-nombre nombre)
  (lambda (e) (equal? (primer-nombre e) nombre)))

; firma: natural -> (entrada -> booleano)
(define (con-salario-desde minimo)
  (lambda (e) (>= (entrada-salario e) minimo)))

; firma: simbolo -> (entrada -> booleano)
(define (con-puesto puesto)
  (lambda (e) (eq? (entrada-puesto e) puesto)))

; firma: natural simbolo -> (entrada -> booleano)
(define (con-salario-y-puesto minimo puesto)
  (lambda (e)
    (and (>= (entrada-salario e) minimo)
         (eq? (entrada-puesto e) puesto))))

; firma: cadena -> (entrada -> booleano)
(define (con-nombre nombre)
  (lambda (e)
    (if (member nombre (entrada-nombres e)) #t #f)))

; firma: natural natural -> (entrada -> booleano)
(define (con-salario-entre minimo maximo)
  (lambda (e)
    (and (>= (entrada-salario e) minimo)
         (<= (entrada-salario e) maximo))))
;;; pruebas
(define equipo
  (list (crea-entrada "Luna" '("Eva" "Rosa") 450000 'analista)
        (crea-entrada "Mora" '("Rosa") 700000 'gerente)
        (crea-entrada "Vera" '("Tomás" "Eva" "Ángel") 300000 'cadete)
        (crea-entrada "Cruz" '("Eva") 450000 'cadete)))

(probar "A: Eva primero" (map entrada-apellido (filtrar (de-primer-nombre "Eva") equipo))
        '("Luna" "Cruz"))
(probar "A: Rosa primero, no en segundo lugar"
        (map entrada-apellido (filtrar (de-primer-nombre "Rosa") equipo)) '("Mora"))
(probar "A: nadie se llama así" (filtrar (de-primer-nombre "Ángel") equipo) '())
(probar "A: aplicado a una entrada" ((de-primer-nombre "Tomás") (caddr equipo)) #t)
(probar "A: dos predicados a la vez"
        (let ((f (de-primer-nombre "Eva")) (g (de-primer-nombre "Rosa")))
          (list (f (car equipo)) (g (car equipo)) (f (cadr equipo)) (g (cadr equipo))))
        '(#t #f #f #t))

(probar "B: salario desde 450000" (map entrada-apellido (filtrar (con-salario-desde 450000) equipo))
        '("Luna" "Mora" "Cruz"))
(probar "B: salario desde otro mínimo" (map entrada-apellido (filtrar (con-salario-desde 500000) equipo))
        '("Mora"))
(probar "B: cadetes" (map entrada-apellido (filtrar (con-puesto 'cadete) equipo)) '("Vera" "Cruz"))
(probar "B: ningún chofer" (filtrar (con-puesto 'chofer) equipo) '())
(probar "B: cadetes desde 400000"
        (map entrada-apellido (filtrar (con-salario-y-puesto 400000 'cadete) equipo)) '("Cruz"))
(probar "B: gerentes desde 800000" (filtrar (con-salario-y-puesto 800000 'gerente) equipo) '())
(probar "B: dos predicados a la vez"
        (let ((f (con-salario-y-puesto 400000 'cadete)) (g (con-salario-y-puesto 0 'cadete)))
          (list (f (caddr equipo)) (g (caddr equipo))))
        '(#f #t))

(probar "C: Eva en cualquier lugar" (map entrada-apellido (filtrar (con-nombre "Eva") equipo))
        '("Luna" "Vera" "Cruz"))
(probar "C: el último nombre" (map entrada-apellido (filtrar (con-nombre "Ángel") equipo)) '("Vera"))
(probar "C: nadie" (filtrar (con-nombre "Pía") equipo) '())
(probar "C: responde #t" ((con-nombre "Rosa") (car equipo)) #t)
(probar "C: responde #f" ((con-nombre "Rosa") (caddr equipo)) #f)
(probar "C: el apellido no es un nombre de pila" ((con-nombre "Luna") (car equipo)) #f)

(probar "D: entre 400000 y 700000, incluidos"
        (map entrada-apellido (filtrar (con-salario-entre 400000 700000) equipo))
        '("Luna" "Mora" "Cruz"))
(probar "D: un rango de un solo valor"
        (map entrada-apellido (filtrar (con-salario-entre 300000 300000) equipo)) '("Vera"))
(probar "D: un rango vacío" (filtrar (con-salario-entre 500000 600000) equipo) '())
(probar "D: dos rangos a la vez"
        (let ((f (con-salario-entre 0 400000)) (g (con-salario-entre 400000 800000)))
          (list (f (cadr equipo)) (g (cadr equipo))))
        '(#f #t))
(probar-error "A: la fábrica recibe un solo dato" (de-primer-nombre "Eva" (car equipo)))
;;; contexto
; La agenda del bloque, con su barrera y filtrar.
(define (crea-entrada apellido nombres salario puesto)
  (list (cons apellido nombres) salario puesto))
(define (entrada-apellido e) (car (car e)))
(define (entrada-nombres e) (cdr (car e)))
(define (entrada-salario e) (car (cdr e)))
(define (entrada-puesto e) (car (cdr (cdr e))))

(define agenda
  (list (crea-entrada "Ferro" '("Ana" "Lucía") 520000 'analista)
        (crea-entrada "Ríos" '("Bruno") 380000 'cadete)
        (crea-entrada "Sosa" '("Juan" "Pablo" "María") 410000 'chofer)
        (crea-entrada "Paz" '("Lucía" "Inés") 610000 'analista)
        (crea-entrada "Gil" '("Marcos" "Ana") 590000 'gerente)))

(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))
;;; escribir
; Cada expresión, sin las fábricas del ejercicio: con filtrar, map, una
; lambda y los selectores.
; ? La cantidad de nombres de cada entrada de agenda, contando el
;   apellido y los nombres de pila, con map y una lambda.
(map (lambda (e) (+ 1 (length (entrada-nombres e)))) agenda)
; (3 2 4 3 3). La lambda recibe una entrada y cuenta sus nombres de pila; el apellido suma uno. También sirve (length (car e)), pero mira adentro de la entrada sin los selectores.
; ? Los apellidos de quienes tienen "Ana" entre sus nombres de pila, en
;   cualquier lugar.
(map entrada-apellido (filtrar (lambda (e) (member "Ana" (entrada-nombres e))) agenda))
; ("Ferro" "Gil"). member devuelve una cola de la lista o #f, y filtrar toma como sí todo lo que no es #f. Es la pregunta de con-nombre, escrita en el lugar.
; ? Los apellidos de los analistas que ganan al menos 600000, filtrando
;   dos veces: primero por el puesto, después por el salario.
(map entrada-apellido
     (filtrar (lambda (e) (>= (entrada-salario e) 600000))
              (filtrar (lambda (e) (eq? (entrada-puesto e) 'analista)) agenda)))
; ("Paz"). El filtro de adentro deja a Ferro y a Paz; el de afuera, solo a Paz. En el otro orden da lo mismo.
; ? Los salarios que están entre 400000 y 600000, incluidos, en el orden
;   de la agenda.
(map entrada-salario (filtrar (lambda (e) (<= 400000 (entrada-salario e) 600000)) agenda))
; (520000 410000 590000). <= con tres argumentos pregunta si están en orden: el salario queda entre los dos.
