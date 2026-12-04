; fuentes: FRSF-parcial-2C2022-ej4a, FRM-examen
;;; propuesto
; Un examen es una lista de ejercicios (nombre puntaje): el puntaje es lo
; máximo que da ese ejercicio.
; nota-maxima: la nota total más alta que se puede sacar en el examen.
; Un alumno es una lista (nombre nota1 nota2).
; promedio-general: el promedio de todas las notas de una lista no vacía de
; alumnos (dos notas por alumno).
; Un triángulo es una lista (base altura).
; area-total: la suma de las áreas de una lista de triángulos.
; (nota-maxima examen-de-paradigmas) ; ⇒ 100
; (promedio-general '((ana 8 6) (beto 7 9))) ; ⇒ 15/2
; (area-total '((4 3) (5 2))) ; ⇒ 11

(define examen-de-paradigmas
  '((ej1 15) (ej2 25) (ej3 10) (ej4 30) (ej5 20)))

; firma: (lista-de ejercicio) -> numero
(define (nota-maxima examen)
  ...)

; firma: (lista-no-vacia-de alumno) -> numero
(define (promedio-general alumnos)
  ...)

; firma: (lista-de triangulo) -> numero
(define (area-total triangulos)
  ...)
;;; solucion
(define examen-de-paradigmas
  '((ej1 15) (ej2 25) (ej3 10) (ej4 30) (ej5 20)))

; firma: (lista-de ejercicio) -> numero
(define (nota-maxima examen)
  (if (null? examen)
      0
      (+ (car (cdr (car examen))) (nota-maxima (cdr examen)))))

; suma-de-notas: la suma de las dos notas de cada alumno.
; firma: (lista-de alumno) -> numero
(define (suma-de-notas alumnos)
  (if (null? alumnos)
      0
      (let ((alumno (car alumnos)))
        (+ (car (cdr alumno))
           (car (cdr (cdr alumno)))
           (suma-de-notas (cdr alumnos))))))

; firma: (lista-no-vacia-de alumno) -> numero
(define (promedio-general alumnos)
  (/ (suma-de-notas alumnos) (* 2 (length alumnos))))

; firma: triangulo -> numero
(define (area t)
  (/ (* (car t) (car (cdr t))) 2))

; firma: (lista-de triangulo) -> numero
(define (area-total triangulos)
  (if (null? triangulos)
      0
      (+ (area (car triangulos)) (area-total (cdr triangulos)))))
;;; pruebas
(probar "nota máxima" (nota-maxima examen-de-paradigmas) 100)
(probar "nota máxima de un ejercicio" (nota-maxima '((unico 40))) 40)
(probar "examen sin ejercicios" (nota-maxima '()) 0)
(probar "promedio general" (promedio-general '((ana 8 6) (beto 7 9))) 15/2)
(probar "un solo alumno" (promedio-general '((carla 10 7))) 17/2)
(probar "promedio entero" (promedio-general '((ana 8 6) (beto 6 8) (carla 7 7))) 7)
(probar "área total" (area-total '((4 3) (5 2))) 11)
(probar "área con media unidad" (area-total '((3 3))) 9/2)
(probar "sin triángulos" (area-total '()) 0)
