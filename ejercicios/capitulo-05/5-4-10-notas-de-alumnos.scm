; fuentes: FRBA-G4-OSL2..6
;;; propuesto
; Las notas de un curso van de 1 a 10, y una nota menor que 4 es un
; aplazo. Un alumno es un par (nombre . notas), que se escribe como
; (ana 8 6 9): su car es el nombre y su cdr, la lista de sus notas.
; Escribir, sin recursión, con map, filtrar, todos? o apply:
; A. promedios: de una lista de listas de notas, el promedio de cada
;    una, exacto (con racionales).
; B. promedios-sin-aplazos: lo mismo, pero sin contar los aplazos; si
;    todas las notas de una lista son aplazos, no hay promedio, y en su
;    lugar va #f.
; C. mejores-notas: la nota más alta de cada lista (ninguna está vacía).
; D. aprobo?: si todas las notas de una lista son mayores o iguales que
;    un umbral.
; E. aprobados: los alumnos que aprobaron con un umbral, en su orden.
; (promedios '((8 6) (7 9 4)))                ; ⇒ (7 20/3)
; (promedios-sin-aplazos '((6 2 4) (3 2)))    ; ⇒ (5 #f)
; (aprobados 6 '((ana 8 6 9) (beto 7 3 10)))  ; ⇒ ((ana 8 6 9))

; promedio, de la sección 3.4: la lista no puede estar vacía.
; firma: (lista-de numero) -> numero
(define (promedio l)
  (/ (apply + l) (length l)))

; filtrar y todos?, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (lista-de (lista-de natural)) -> (lista-de numero)
(define (promedios listas)
  ...)

; firma: (lista-de (lista-de natural)) -> (lista-de (o-falso numero))
(define (promedios-sin-aplazos listas)
  ...)

; firma: (lista-de (lista-de natural)) -> (lista-de natural)
(define (mejores-notas listas)
  ...)

; firma: natural (lista-de natural) -> booleano
(define (aprobo? umbral notas)
  ...)

; firma: natural (lista-de alumno) -> (lista-de alumno)
(define (aprobados umbral alumnos)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (promedio l)
  (/ (apply + l) (length l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; El promedio de cada lista.
; firma: (lista-de (lista-de natural)) -> (lista-de numero)
(define (promedios listas)
  (map promedio listas))

; Primero se filtran los aprobados de cada lista; después, el promedio
; de lo que quedó, si quedó algo.
; firma: (lista-de (lista-de natural)) -> (lista-de (o-falso numero))
(define (promedios-sin-aplazos listas)
  (map (lambda (notas)
         (let ((sin-aplazos (filtrar (lambda (n) (>= n 4)) notas)))
           (if (null? sin-aplazos)
               #f
               (promedio sin-aplazos))))
       listas))

; apply pasa las notas de cada lista como argumentos de max.
; firma: (lista-de (lista-de natural)) -> (lista-de natural)
(define (mejores-notas listas)
  (map (lambda (notas) (apply max notas)) listas))

; firma: natural (lista-de natural) -> booleano
(define (aprobo? umbral notas)
  (todos? (lambda (n) (>= n umbral)) notas))

; La pregunta mira las notas del alumno, su cdr.
; firma: natural (lista-de alumno) -> (lista-de alumno)
(define (aprobados umbral alumnos)
  (filtrar (lambda (a) (aprobo? umbral (cdr a))) alumnos))
;;; alternativa con-el-minimo
; Todas las notas pasan el umbral si la menor lo pasa. Con la lista
; vacía, min no tiene argumentos y da un error.
; firma: (lista-de numero) -> numero
(define (promedio l)
  (/ (apply + l) (length l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de (lista-de natural)) -> (lista-de numero)
(define (promedios listas)
  (map promedio listas))

; promedio-o-falso: el promedio, o #f si la lista está vacía.
; firma: (lista-de numero) -> (o-falso numero)
(define (promedio-o-falso l)
  (if (null? l) #f (promedio l)))

; firma: natural -> booleano
(define (no-es-aplazo? n)
  (>= n 4))

; Dos map seguidos: el primero filtra cada lista, el segundo promedia.
; firma: (lista-de (lista-de natural)) -> (lista-de (o-falso numero))
(define (promedios-sin-aplazos listas)
  (map promedio-o-falso
       (map (lambda (notas) (filtrar no-es-aplazo? notas)) listas)))

; firma: (lista-de (lista-de natural)) -> (lista-de natural)
(define (mejores-notas listas)
  (map (lambda (notas) (apply max notas)) listas))

; firma: natural (lista-de natural) -> booleano
(define (aprobo? umbral notas)
  (>= (apply min notas) umbral))

; firma: natural (lista-de alumno) -> (lista-de alumno)
(define (aprobados umbral alumnos)
  (filtrar (lambda (a) (aprobo? umbral (cdr a))) alumnos))
;;; pruebas
(define curso '((ana 8 6 9) (beto 7 3 10) (carla 6 6 6) (dario 10 9 5)))

(probar "A: el ejemplo" (promedios '((8 6) (7 9 4))) '(7 20/3))
(probar "A: una nota sola" (promedios '((9) (4))) '(9 4))
(probar "A: exactos" (promedios '((7 8) (3 4 4))) '(15/2 11/3))
(probar "A: ninguna lista" (promedios '()) '())
(probar "A: las notas de un curso" (promedios (map cdr curso)) '(23/3 20/3 6 8))

(probar "B: el ejemplo" (promedios-sin-aplazos '((6 2 4) (3 2))) '(5 #f))
(probar "B: sin aplazos, el mismo promedio" (promedios-sin-aplazos '((8 6) (7 9 4))) '(7 20/3))
(probar "B: el 4 no es aplazo" (promedios-sin-aplazos '((4 1 1))) '(4))
(probar "B: un aplazo entre buenas notas" (promedios-sin-aplazos '((10 3 9 2 8))) '(9))
(probar "B: ninguna lista" (promedios-sin-aplazos '()) '())

(probar "C: la mejor de cada una" (mejores-notas '((8 6 2 4) (9 4 5) (1 1 8))) '(8 9 8))
(probar "C: una nota sola" (mejores-notas '((3))) '(3))
(probar "C: las del curso" (mejores-notas (map cdr curso)) '(9 10 6 10))
(probar "C: ninguna lista" (mejores-notas '()) '())

(probar "D: aprobó con 6" (aprobo? 6 '(8 6 9)) #t)
(probar "D: un 3 alcanza para no aprobar" (aprobo? 6 '(7 3 10)) #f)
(probar "D: otro umbral" (aprobo? 3 '(7 3 10)) #t)
(probar "D: justo en el umbral" (aprobo? 6 '(6 6 6)) #t)
(probar "D: la última nota no alcanza" (aprobo? 7 '(9 8 6)) #f)

(probar "E: con 6" (map car (aprobados 6 curso)) '(ana carla))
(probar "E: con 5" (map car (aprobados 5 curso)) '(ana carla dario))
(probar "E: con 3, todos" (aprobados 3 curso) curso)
(probar "E: con 10, ninguno" (aprobados 10 curso) '())
(probar "E: ningún alumno" (aprobados 6 '()) '())
(probar-error "C: una lista vacía no tiene mejor nota" (mejores-notas '((7) ())))
