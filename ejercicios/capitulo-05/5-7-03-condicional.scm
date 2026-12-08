; fuentes: ML-6.108, ML-6.109, ML-6.128
;;; propuesto
; A. condicional: recibe un predicado p y dos funciones f y g, y devuelve
;    la función que, para cada x, da (f x) si x cumple p, y (g x) si no.
; B. nombre: el nombre de un empleado de cualquiera de las dos variantes.
; C. nombres-de-vivos: los nombres de los empleados actuales y de los
;    anteriores que siguen vivos, en el orden del archivo.
; D. tarifas-por-nombre: un par (nombre . tarifa) por empleado, con la
;    tarifa 0 para los anteriores.
; Sin if, cond ni case en B, C y D: la elección la hace condicional.
; ((condicional odd? - (lambda (x) (* x 10))) 3) ; ⇒ -3
; (nombres-de-vivos personal)
;   ; ⇒ ("Rosa Quiroga" "Hugo Ferrer" "Lía Benítez" "Tomás Ibarra")

; Un empleado actual: (actual nombre legajo tarifa), con la tarifa por
; hora. Un empleado anterior: (anterior nombre vive baja), con #t si
; sigue vivo y el año en que dejó la empresa.
; firma: cadena natural numero -> empleado
(define (crea-actual nombre legajo tarifa)
  (list 'actual nombre legajo tarifa))

; firma: cadena booleano natural -> empleado
(define (crea-anterior nombre vive baja)
  (list 'anterior nombre vive baja))

; firma: empleado -> booleano
(define (actual? e)
  (eq? (car e) 'actual))

; firma: empleado -> booleano
(define (anterior? e)
  (eq? (car e) 'anterior))

; firma: empleado -> cadena
(define (actual-nombre e) (cadr e))
; firma: empleado -> natural
(define (actual-legajo e) (caddr e))
; firma: empleado -> numero
(define (actual-tarifa e) (cadddr e))

; firma: empleado -> cadena
(define (anterior-nombre e) (cadr e))
; firma: empleado -> booleano
(define (anterior-vive? e) (caddr e))
; firma: empleado -> natural
(define (anterior-baja e) (cadddr e))

(define personal
  (list (crea-actual "Rosa Quiroga" 1021 950)
        (crea-anterior "Hugo Ferrer" #t 2019)
        (crea-actual "Lía Benítez" 1034 1100)
        (crea-anterior "Elsa Duarte" #f 2008)
        (crea-anterior "Tomás Ibarra" #t 2023)))

; Por si sirven: constante, de la sección 5.7, y filtrar, de la 5.4.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  ...)

; firma: empleado -> cadena
(define nombre
  ...)

; firma: (lista-de empleado) -> (lista-de cadena)
(define (nombres-de-vivos archivo)
  ...)

; firma: (lista-de empleado) -> (lista-de (par-de cadena numero))
(define (tarifas-por-nombre archivo)
  ...)
;;; solucion
; firma: cadena natural numero -> empleado
(define (crea-actual nombre legajo tarifa)
  (list 'actual nombre legajo tarifa))

; firma: cadena booleano natural -> empleado
(define (crea-anterior nombre vive baja)
  (list 'anterior nombre vive baja))

; firma: empleado -> booleano
(define (actual? e)
  (eq? (car e) 'actual))

; firma: empleado -> booleano
(define (anterior? e)
  (eq? (car e) 'anterior))

; firma: empleado -> cadena
(define (actual-nombre e) (cadr e))
; firma: empleado -> natural
(define (actual-legajo e) (caddr e))
; firma: empleado -> numero
(define (actual-tarifa e) (cadddr e))

; firma: empleado -> cadena
(define (anterior-nombre e) (cadr e))
; firma: empleado -> booleano
(define (anterior-vive? e) (caddr e))
; firma: empleado -> natural
(define (anterior-baja e) (cadddr e))

(define personal
  (list (crea-actual "Rosa Quiroga" 1021 950)
        (crea-anterior "Hugo Ferrer" #t 2019)
        (crea-actual "Lía Benítez" 1034 1100)
        (crea-anterior "Elsa Duarte" #f 2008)
        (crea-anterior "Tomás Ibarra" #t 2023)))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; El if pasa al nivel de las funciones: se pregunta con p y se aplica
; una sola de las dos.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; Si es actual, su selector de nombre; si no, el de los anteriores.
; firma: empleado -> cadena
(define nombre
  (condicional actual? actual-nombre anterior-nombre))

; Un actual vive siempre: la función constante #t. De un anterior, lo
; dice su campo.
; firma: empleado -> booleano
(define vive?
  (condicional actual? (constante #t) anterior-vive?))

; firma: (lista-de empleado) -> (lista-de cadena)
(define (nombres-de-vivos archivo)
  (map nombre (filtrar vive? archivo)))

; La tarifa de un actual es la suya; la de un anterior, la constante 0.
; firma: empleado -> numero
(define tarifa
  (condicional actual? actual-tarifa (constante 0)))

; firma: (lista-de empleado) -> (lista-de (par-de cadena numero))
(define (tarifas-por-nombre archivo)
  (map (lambda (e) (cons (nombre e) (tarifa e))) archivo))
;;; alternativa ramas-completas
; Cada rama de la condicional arma el par entero, y vive? se escribe en
; el mismo filtrado. Sin funciones auxiliares con nombre.
; firma: cadena natural numero -> empleado
(define (crea-actual nombre legajo tarifa)
  (list 'actual nombre legajo tarifa))

; firma: cadena booleano natural -> empleado
(define (crea-anterior nombre vive baja)
  (list 'anterior nombre vive baja))

; firma: empleado -> booleano
(define (actual? e)
  (eq? (car e) 'actual))

; firma: empleado -> booleano
(define (anterior? e)
  (eq? (car e) 'anterior))

; firma: empleado -> cadena
(define (actual-nombre e) (cadr e))
; firma: empleado -> natural
(define (actual-legajo e) (caddr e))
; firma: empleado -> numero
(define (actual-tarifa e) (cadddr e))

; firma: empleado -> cadena
(define (anterior-nombre e) (cadr e))
; firma: empleado -> booleano
(define (anterior-vive? e) (caddr e))
; firma: empleado -> natural
(define (anterior-baja e) (cadddr e))

(define personal
  (list (crea-actual "Rosa Quiroga" 1021 950)
        (crea-anterior "Hugo Ferrer" #t 2019)
        (crea-actual "Lía Benítez" 1034 1100)
        (crea-anterior "Elsa Duarte" #f 2008)
        (crea-anterior "Tomás Ibarra" #t 2023)))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: empleado -> cadena
(define nombre
  (condicional actual? actual-nombre anterior-nombre))

; firma: (lista-de empleado) -> (lista-de cadena)
(define (nombres-de-vivos archivo)
  (map nombre
       (filtrar (condicional actual? (constante #t) anterior-vive?) archivo)))

; firma: (lista-de empleado) -> (lista-de (par-de cadena numero))
(define (tarifas-por-nombre archivo)
  (map (condicional actual?
                    (lambda (e) (cons (actual-nombre e) (actual-tarifa e)))
                    (lambda (e) (cons (anterior-nombre e) 0)))
       archivo))
;;; alternativa con-elevada
; El par es cons del nombre y de la tarifa: (elevada cons), del ejercicio
; 5-5-16, junta las dos funciones sin lambda.
; firma: cadena natural numero -> empleado
(define (crea-actual nombre legajo tarifa)
  (list 'actual nombre legajo tarifa))

; firma: cadena booleano natural -> empleado
(define (crea-anterior nombre vive baja)
  (list 'anterior nombre vive baja))

; firma: empleado -> booleano
(define (actual? e)
  (eq? (car e) 'actual))

; firma: empleado -> booleano
(define (anterior? e)
  (eq? (car e) 'anterior))

; firma: empleado -> cadena
(define (actual-nombre e) (cadr e))
; firma: empleado -> natural
(define (actual-legajo e) (caddr e))
; firma: empleado -> numero
(define (actual-tarifa e) (cadddr e))

; firma: empleado -> cadena
(define (anterior-nombre e) (cadr e))
; firma: empleado -> booleano
(define (anterior-vive? e) (caddr e))
; firma: empleado -> natural
(define (anterior-baja e) (cadddr e))

(define personal
  (list (crea-actual "Rosa Quiroga" 1021 950)
        (crea-anterior "Hugo Ferrer" #t 2019)
        (crea-actual "Lía Benítez" 1034 1100)
        (crea-anterior "Elsa Duarte" #f 2008)
        (crea-anterior "Tomás Ibarra" #t 2023)))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: empleado -> cadena
(define nombre
  (condicional actual? actual-nombre anterior-nombre))

; firma: (lista-de empleado) -> (lista-de cadena)
(define (nombres-de-vivos archivo)
  (map nombre
       (filtrar (condicional actual? (constante #t) anterior-vive?) archivo)))

; firma: (lista-de empleado) -> (lista-de (par-de cadena numero))
(define (tarifas-por-nombre archivo)
  (map ((elevada cons) nombre (condicional actual? actual-tarifa (constante 0)))
       archivo))
;;; pruebas
(probar "condicional devuelve un procedimiento"
        (procedure? (condicional odd? - abs))
        #t)
(probar "condicional: rama de p" ((condicional odd? - (lambda (x) (* x 10))) 3) -3)
(probar "condicional: la otra rama" ((condicional odd? - (lambda (x) (* x 10))) 4) 40)
(probar "condicional con símbolos"
        (map (condicional symbol? symbol->string number->string) '(sol 7 mar))
        '("sol" "7" "mar"))
(probar "condicional aplica una sola rama"
        ((condicional null? (lambda (l) 'vacia) car) '())
        'vacia)
(probar "condicional: dos a la vez"
        (let ((recortada (condicional (lambda (x) (> x 9)) (lambda (x) 9) abs))
              (signo (condicional negative? (lambda (x) -1) (lambda (x) 1))))
          (list (recortada 15) (recortada -4) (signo -4) (signo 15)))
        '(9 4 -1 1))
(probar "el nombre de un actual" (nombre (crea-actual "Ada Soto" 7 500)) "Ada Soto")
(probar "el nombre de un anterior" (nombre (crea-anterior "Juan Paz" #f 1999)) "Juan Paz")
(probar "los nombres de los vivos del archivo"
        (nombres-de-vivos personal)
        '("Rosa Quiroga" "Hugo Ferrer" "Lía Benítez" "Tomás Ibarra"))
(probar "un archivo sin anteriores vivos"
        (nombres-de-vivos (list (crea-anterior "Juan Paz" #f 1999)
                                (crea-actual "Ada Soto" 7 500)))
        '("Ada Soto"))
(probar "un archivo vacío" (nombres-de-vivos '()) '())
(probar "solo anteriores"
        (nombres-de-vivos (list (crea-anterior "Juan Paz" #t 1999)
                                (crea-anterior "Ana Gil" #f 2001)
                                (crea-anterior "Eva Rey" #t 2015)))
        '("Juan Paz" "Eva Rey"))
(probar "las tarifas del archivo"
        (tarifas-por-nombre personal)
        '(("Rosa Quiroga" . 950) ("Hugo Ferrer" . 0) ("Lía Benítez" . 1100)
          ("Elsa Duarte" . 0) ("Tomás Ibarra" . 0)))
(probar "las tarifas de un archivo vacío" (tarifas-por-nombre '()) '())
(probar "una tarifa con fracción"
        (tarifas-por-nombre (list (crea-actual "Ada Soto" 7 1001/2)))
        '(("Ada Soto" . 1001/2)))
