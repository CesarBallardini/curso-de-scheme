; fuentes: FRSF-parcial-2C2022-ej4
;;; propuesto
; Un ejercicio del examen: (codigo tema maximo), con el puntaje máximo
; que da.
; firma: simbolo simbolo natural -> ejercicio
(define (crea-ejercicio codigo tema maximo)
  (list codigo tema maximo))

; firma: ejercicio -> simbolo
(define (ejercicio-codigo e) (car e))
; firma: ejercicio -> simbolo
(define (ejercicio-tema e) (cadr e))
; firma: ejercicio -> natural
(define (ejercicio-maximo e) (caddr e))

; Una nota: (ejercicio puntos), el código del ejercicio y los puntos que
; sacó el alumno en él.
; firma: simbolo natural -> nota
(define (crea-nota ejercicio puntos)
  (list ejercicio puntos))

; firma: nota -> simbolo
(define (nota-ejercicio n) (car n))
; firma: nota -> natural
(define (nota-puntos n) (cadr n))

; El resultado de un alumno: (alumno nota ...). Un ejercicio en el que
; sacó 0 no aparece entre sus notas.
; firma: simbolo (lista-de nota) -> resultado
(define (crea-resultado alumno notas)
  (cons alumno notas))

; firma: resultado -> simbolo
(define (resultado-alumno r) (car r))
; firma: resultado -> (lista-de nota)
(define (resultado-notas r) (cdr r))

; El primer parcial de un curso y las notas de cinco alumnos. Los
; alumnos son inventados.
(define parcial-de-junio
  (list (crea-ejercicio 'e1 'listas 20)
        (crea-ejercicio 'e2 'recursion 30)
        (crea-ejercicio 'e3 'orden-superior 30)
        (crea-ejercicio 'e4 'registros 20)))

(define notas-de-junio
  (list (crea-resultado 'acosta
                        (list (crea-nota 'e1 18) (crea-nota 'e2 25)
                              (crea-nota 'e3 12) (crea-nota 'e4 10)))
        (crea-resultado 'benitez
                        (list (crea-nota 'e1 10) (crea-nota 'e2 8)
                              (crea-nota 'e4 15)))
        (crea-resultado 'castro
                        (list (crea-nota 'e1 20) (crea-nota 'e2 30)
                              (crea-nota 'e3 20) (crea-nota 'e4 18)))
        (crea-resultado 'dominguez
                        (list (crea-nota 'e2 20) (crea-nota 'e3 10)
                              (crea-nota 'e4 20)))
        (crea-resultado 'escobar
                        (list (crea-nota 'e1 12) (crea-nota 'e2 18)
                              (crea-nota 'e3 15) (crea-nota 'e4 15)))))

; filtrar, de la sección 5.4, y los dos plegados, de la 5.6 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; nota-maxima: lo más que se puede sacar en el examen (el ejercicio
; 3-4-11, con un plegado; dada).
; firma: (lista-de ejercicio) -> natural
(define (nota-maxima examen)
  (plegar-derecha + 0 (map ejercicio-maximo examen)))

; Escribir, con filtrar, map y los plegados:

; A. nota-total: los puntos que sacó un alumno, sumados.
;    (nota-total (car notas-de-junio)) ; ⇒ 65
; firma: resultado -> natural
(define (nota-total r)
  ...)

; B. planilla: una fila (alumno total condicion) por cada resultado, en el
;    orden de la lista. La condición es aprobado si el total es al menos el
;    60 % de la nota máxima del examen, y no-aprobado si no.
;    (car (planilla parcial-de-junio notas-de-junio)) ; ⇒ (acosta 65 aprobado)
; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de fila)
(define (planilla examen resultados)
  ...)

; C. aprobados: los alumnos aprobados, en el orden de la lista.
;    (aprobados parcial-de-junio notas-de-junio) ; ⇒ (acosta castro escobar)
; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de simbolo)
(define (aprobados examen resultados)
  ...)

; D. promedio-del-ejercicio: el promedio exacto de los puntos de todos los
;    alumnos en un ejercicio, contando 0 a quien no lo tiene entre sus
;    notas; #f si no hay resultados.
;    (promedio-del-ejercicio 'e1 notas-de-junio) ; ⇒ 12
; firma: simbolo (lista-de resultado) -> (o-falso numero)
(define (promedio-del-ejercicio codigo resultados)
  ...)

; E. ejercicio-mas-dificil: el código del ejercicio cuyo promedio es la
;    menor parte de su máximo; si hay varios, el primero del examen. Se
;    supone que el examen y los resultados no están vacíos.
;    (ejercicio-mas-dificil parcial-de-junio notas-de-junio) ; ⇒ e3
; firma: (lista-de ejercicio) (lista-de resultado) -> simbolo
(define (ejercicio-mas-dificil examen resultados)
  ...)
;;; solucion
; Un ejercicio del examen: (codigo tema maximo), con el puntaje máximo
; que da.
; firma: simbolo simbolo natural -> ejercicio
(define (crea-ejercicio codigo tema maximo)
  (list codigo tema maximo))

; firma: ejercicio -> simbolo
(define (ejercicio-codigo e) (car e))
; firma: ejercicio -> simbolo
(define (ejercicio-tema e) (cadr e))
; firma: ejercicio -> natural
(define (ejercicio-maximo e) (caddr e))

; Una nota: (ejercicio puntos), el código del ejercicio y los puntos que
; sacó el alumno en él.
; firma: simbolo natural -> nota
(define (crea-nota ejercicio puntos)
  (list ejercicio puntos))

; firma: nota -> simbolo
(define (nota-ejercicio n) (car n))
; firma: nota -> natural
(define (nota-puntos n) (cadr n))

; El resultado de un alumno: (alumno nota ...). Un ejercicio en el que
; sacó 0 no aparece entre sus notas.
; firma: simbolo (lista-de nota) -> resultado
(define (crea-resultado alumno notas)
  (cons alumno notas))

; firma: resultado -> simbolo
(define (resultado-alumno r) (car r))
; firma: resultado -> (lista-de nota)
(define (resultado-notas r) (cdr r))

; filtrar, de la sección 5.4, y los dos plegados, de la 5.6 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; nota-maxima: lo más que se puede sacar en el examen (el ejercicio
; 3-4-11, con un plegado; dada).
; firma: (lista-de ejercicio) -> natural
(define (nota-maxima examen)
  (plegar-derecha + 0 (map ejercicio-maximo examen)))

; firma: resultado -> natural
(define (nota-total r)
  (plegar-derecha + 0 (map nota-puntos (resultado-notas r))))

; aprobado?: si un total llega al 60 % del máximo. Se compara 10 veces el
; total con 6 veces el máximo, para no dividir.
; firma: natural natural -> booleano
(define (aprobado? total maximo)
  (>= (* 10 total) (* 6 maximo)))

; La nota máxima se calcula una vez, antes de recorrer los resultados.
; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de fila)
(define (planilla examen resultados)
  (let ((maximo (nota-maxima examen)))
    (map (lambda (r)
           (let ((total (nota-total r)))
             (list (resultado-alumno r)
                   total
                   (if (aprobado? total maximo) 'aprobado 'no-aprobado))))
         resultados)))

; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de simbolo)
(define (aprobados examen resultados)
  (let ((maximo (nota-maxima examen)))
    (map resultado-alumno
         (filtrar (lambda (r) (aprobado? (nota-total r) maximo))
                  resultados))))

; puntos-en: los puntos de un alumno en un ejercicio, o 0 si no lo tiene
; entre sus notas. Las notas de ese ejercicio (una o ninguna), sumadas.
; firma: simbolo resultado -> natural
(define (puntos-en codigo r)
  (plegar-derecha + 0
                  (map nota-puntos
                       (filtrar (lambda (n) (eq? (nota-ejercicio n) codigo))
                                (resultado-notas r)))))

; firma: simbolo (lista-de resultado) -> (o-falso numero)
(define (promedio-del-ejercicio codigo resultados)
  (if (null? resultados)
      #f
      (/ (plegar-derecha + 0 (map (lambda (r) (puntos-en codigo r)) resultados))
         (length resultados))))

; La parte del máximo que se sacó en promedio, y el menor según ella: el
; primero es el candidato, y lo reemplaza solo uno estrictamente menor.
; firma: (lista-de ejercicio) (lista-de resultado) -> simbolo
(define (ejercicio-mas-dificil examen resultados)
  (let ((parte (lambda (e)
                 (/ (promedio-del-ejercicio (ejercicio-codigo e) resultados)
                    (ejercicio-maximo e)))))
    (ejercicio-codigo
     (plegar-izquierda (lambda (peor e) (if (< (parte e) (parte peor)) e peor))
                       (car examen)
                       (cdr examen)))))
;;; alternativa desde-la-planilla
; Un ejercicio del examen: (codigo tema maximo), con el puntaje máximo
; que da.
; firma: simbolo simbolo natural -> ejercicio
(define (crea-ejercicio codigo tema maximo)
  (list codigo tema maximo))

; firma: ejercicio -> simbolo
(define (ejercicio-codigo e) (car e))
; firma: ejercicio -> simbolo
(define (ejercicio-tema e) (cadr e))
; firma: ejercicio -> natural
(define (ejercicio-maximo e) (caddr e))

; Una nota: (ejercicio puntos), el código del ejercicio y los puntos que
; sacó el alumno en él.
; firma: simbolo natural -> nota
(define (crea-nota ejercicio puntos)
  (list ejercicio puntos))

; firma: nota -> simbolo
(define (nota-ejercicio n) (car n))
; firma: nota -> natural
(define (nota-puntos n) (cadr n))

; El resultado de un alumno: (alumno nota ...). Un ejercicio en el que
; sacó 0 no aparece entre sus notas.
; firma: simbolo (lista-de nota) -> resultado
(define (crea-resultado alumno notas)
  (cons alumno notas))

; firma: resultado -> simbolo
(define (resultado-alumno r) (car r))
; firma: resultado -> (lista-de nota)
(define (resultado-notas r) (cdr r))

; filtrar, de la sección 5.4, y los dos plegados, de la 5.6 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; nota-maxima: lo más que se puede sacar en el examen (el ejercicio
; 3-4-11, con un plegado; dada).
; firma: (lista-de ejercicio) -> natural
(define (nota-maxima examen)
  (plegar-derecha + 0 (map ejercicio-maximo examen)))

; firma: resultado -> natural
(define (nota-total r)
  (plegar-derecha + 0 (map nota-puntos (resultado-notas r))))

; aprobado?: si un total llega al 60 % del máximo. Se compara 10 veces el
; total con 6 veces el máximo, para no dividir.
; firma: natural natural -> booleano
(define (aprobado? total maximo)
  (>= (* 10 total) (* 6 maximo)))

; La nota máxima se calcula una vez, antes de recorrer los resultados.
; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de fila)
(define (planilla examen resultados)
  (let ((maximo (nota-maxima examen)))
    (map (lambda (r)
           (let ((total (nota-total r)))
             (list (resultado-alumno r)
                   total
                   (if (aprobado? total maximo) 'aprobado 'no-aprobado))))
         resultados)))

; La fila de la planilla, con su barrera, para leerla sin car ni caddr.
; firma: fila -> simbolo
(define (fila-alumno f) (car f))
; firma: fila -> simbolo
(define (fila-condicion f) (caddr f))

; Los aprobados son una consulta sobre la planilla: elegir las filas y
; la columna del alumno.
; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de simbolo)
(define (aprobados examen resultados)
  (map fila-alumno
       (filtrar (lambda (f) (eq? (fila-condicion f) 'aprobado))
                (planilla examen resultados))))

; puntos-en: los puntos de un alumno en un ejercicio, o 0 si no lo tiene
; entre sus notas. Las notas de ese ejercicio (una o ninguna), sumadas.
; firma: simbolo resultado -> natural
(define (puntos-en codigo r)
  (plegar-derecha + 0
                  (map nota-puntos
                       (filtrar (lambda (n) (eq? (nota-ejercicio n) codigo))
                                (resultado-notas r)))))

; firma: simbolo (lista-de resultado) -> (o-falso numero)
(define (promedio-del-ejercicio codigo resultados)
  (if (null? resultados)
      #f
      (/ (plegar-derecha + 0 (map (lambda (r) (puntos-en codigo r)) resultados))
         (length resultados))))

; La parte del máximo que se sacó en promedio, y el menor según ella: el
; primero es el candidato, y lo reemplaza solo uno estrictamente menor.
; firma: (lista-de ejercicio) (lista-de resultado) -> simbolo
(define (ejercicio-mas-dificil examen resultados)
  (let ((parte (lambda (e)
                 (/ (promedio-del-ejercicio (ejercicio-codigo e) resultados)
                    (ejercicio-maximo e)))))
    (ejercicio-codigo
     (plegar-izquierda (lambda (peor e) (if (< (parte e) (parte peor)) e peor))
                       (car examen)
                       (cdr examen)))))
;;; alternativa con-assq
; Un ejercicio del examen: (codigo tema maximo), con el puntaje máximo
; que da.
; firma: simbolo simbolo natural -> ejercicio
(define (crea-ejercicio codigo tema maximo)
  (list codigo tema maximo))

; firma: ejercicio -> simbolo
(define (ejercicio-codigo e) (car e))
; firma: ejercicio -> simbolo
(define (ejercicio-tema e) (cadr e))
; firma: ejercicio -> natural
(define (ejercicio-maximo e) (caddr e))

; Una nota: (ejercicio puntos), el código del ejercicio y los puntos que
; sacó el alumno en él.
; firma: simbolo natural -> nota
(define (crea-nota ejercicio puntos)
  (list ejercicio puntos))

; firma: nota -> simbolo
(define (nota-ejercicio n) (car n))
; firma: nota -> natural
(define (nota-puntos n) (cadr n))

; El resultado de un alumno: (alumno nota ...). Un ejercicio en el que
; sacó 0 no aparece entre sus notas.
; firma: simbolo (lista-de nota) -> resultado
(define (crea-resultado alumno notas)
  (cons alumno notas))

; firma: resultado -> simbolo
(define (resultado-alumno r) (car r))
; firma: resultado -> (lista-de nota)
(define (resultado-notas r) (cdr r))

; filtrar, de la sección 5.4, y los dos plegados, de la 5.6 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; nota-maxima: lo más que se puede sacar en el examen (el ejercicio
; 3-4-11, con un plegado; dada).
; firma: (lista-de ejercicio) -> natural
(define (nota-maxima examen)
  (plegar-derecha + 0 (map ejercicio-maximo examen)))

; firma: resultado -> natural
(define (nota-total r)
  (plegar-derecha + 0 (map nota-puntos (resultado-notas r))))

; aprobado?: si un total llega al 60 % del máximo. Se compara 10 veces el
; total con 6 veces el máximo, para no dividir.
; firma: natural natural -> booleano
(define (aprobado? total maximo)
  (>= (* 10 total) (* 6 maximo)))

; La nota máxima se calcula una vez, antes de recorrer los resultados.
; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de fila)
(define (planilla examen resultados)
  (let ((maximo (nota-maxima examen)))
    (map (lambda (r)
           (let ((total (nota-total r)))
             (list (resultado-alumno r)
                   total
                   (if (aprobado? total maximo) 'aprobado 'no-aprobado))))
         resultados)))

; firma: (lista-de ejercicio) (lista-de resultado) -> (lista-de simbolo)
(define (aprobados examen resultados)
  (let ((maximo (nota-maxima examen)))
    (map resultado-alumno
         (filtrar (lambda (r) (aprobado? (nota-total r) maximo))
                  resultados))))

; assq, de la sección 1.6, busca la nota cuyo primer elemento es el
; código: depende de que el código vaya primero en la nota.
; firma: simbolo resultado -> natural
(define (puntos-en codigo r)
  (let ((n (assq codigo (resultado-notas r))))
    (if n (nota-puntos n) 0)))

; firma: simbolo (lista-de resultado) -> (o-falso numero)
(define (promedio-del-ejercicio codigo resultados)
  (if (null? resultados)
      #f
      (/ (plegar-derecha + 0 (map (lambda (r) (puntos-en codigo r)) resultados))
         (length resultados))))

; La parte del máximo que se sacó en promedio, y el menor según ella: el
; primero es el candidato, y lo reemplaza solo uno estrictamente menor.
; firma: (lista-de ejercicio) (lista-de resultado) -> simbolo
(define (ejercicio-mas-dificil examen resultados)
  (let ((parte (lambda (e)
                 (/ (promedio-del-ejercicio (ejercicio-codigo e) resultados)
                    (ejercicio-maximo e)))))
    (ejercicio-codigo
     (plegar-izquierda (lambda (peor e) (if (< (parte e) (parte peor)) e peor))
                       (car examen)
                       (cdr examen)))))
;;; pruebas
(define parcial-de-junio
  (list (crea-ejercicio 'e1 'listas 20)
        (crea-ejercicio 'e2 'recursion 30)
        (crea-ejercicio 'e3 'orden-superior 30)
        (crea-ejercicio 'e4 'registros 20)))
(define notas-de-junio
  (list (crea-resultado 'acosta
                        (list (crea-nota 'e1 18) (crea-nota 'e2 25)
                              (crea-nota 'e3 12) (crea-nota 'e4 10)))
        (crea-resultado 'benitez
                        (list (crea-nota 'e1 10) (crea-nota 'e2 8)
                              (crea-nota 'e4 15)))
        (crea-resultado 'castro
                        (list (crea-nota 'e1 20) (crea-nota 'e2 30)
                              (crea-nota 'e3 20) (crea-nota 'e4 18)))
        (crea-resultado 'dominguez
                        (list (crea-nota 'e2 20) (crea-nota 'e3 10)
                              (crea-nota 'e4 20)))
        (crea-resultado 'escobar
                        (list (crea-nota 'e1 12) (crea-nota 'e2 18)
                              (crea-nota 'e3 15) (crea-nota 'e4 15)))))
(define recuperatorio
  (list (crea-ejercicio 'r1 'listas 10)
        (crea-ejercicio 'r2 'arboles 25)
        (crea-ejercicio 'r3 'lambda 15)))
(define notas-del-recuperatorio
  (list (crea-resultado 'figueroa
                        (list (crea-nota 'r1 6) (crea-nota 'r2 20)
                              (crea-nota 'r3 9)))
        (crea-resultado 'godoy
                        (list (crea-nota 'r2 10)))
        (crea-resultado 'herrera
                        (list (crea-nota 'r1 4) (crea-nota 'r2 18)
                              (crea-nota 'r3 8)))
        (crea-resultado 'ibanez
                        (list (crea-nota 'r1 4) (crea-nota 'r2 12)
                              (crea-nota 'r3 4)))
        (crea-resultado 'juarez '())))
(probar "nota-total de acosta" (nota-total (list-ref notas-de-junio 0)) 65)
(probar "nota-total de benitez" (nota-total (list-ref notas-de-junio 1)) 33)
(probar "nota-total de castro" (nota-total (list-ref notas-de-junio 2)) 88)
(probar "nota-total de dominguez" (nota-total (list-ref notas-de-junio 3)) 50)
(probar "nota-total de escobar" (nota-total (list-ref notas-de-junio 4)) 60)
(probar "nota-total de figueroa" (nota-total (list-ref notas-del-recuperatorio 0)) 35)
(probar "nota-total de godoy" (nota-total (list-ref notas-del-recuperatorio 1)) 10)
(probar "nota-total de herrera" (nota-total (list-ref notas-del-recuperatorio 2)) 30)
(probar "nota-total de ibanez" (nota-total (list-ref notas-del-recuperatorio 3)) 20)
(probar "nota-total de juarez" (nota-total (list-ref notas-del-recuperatorio 4)) 0)
(probar "nota-total sin notas" (nota-total (crea-resultado 'kuster '())) 0)
(probar "planilla de junio" (planilla parcial-de-junio notas-de-junio) '((acosta 65 aprobado) (benitez 33 no-aprobado) (castro 88 aprobado) (dominguez 50 no-aprobado) (escobar 60 aprobado)))
(probar "planilla de el recuperatorio" (planilla recuperatorio notas-del-recuperatorio) '((figueroa 35 aprobado) (godoy 10 no-aprobado) (herrera 30 aprobado) (ibanez 20 no-aprobado) (juarez 0 no-aprobado)))
(probar "planilla sin resultados" (planilla parcial-de-junio '()) '())
(probar "planilla: el 60 % justo aprueba" (planilla parcial-de-junio (list (crea-resultado 'lopez (list (crea-nota 'e2 30) (crea-nota 'e3 30))))) '((lopez 60 aprobado)))
(probar "planilla: un punto menos no aprueba" (planilla recuperatorio (list (crea-resultado 'lopez (list (crea-nota 'r2 25) (crea-nota 'r3 4))))) '((lopez 29 no-aprobado)))
(probar "aprobados de junio" (aprobados parcial-de-junio notas-de-junio) '(acosta castro escobar))
(probar "aprobados de el recuperatorio" (aprobados recuperatorio notas-del-recuperatorio) '(figueroa herrera))
(probar "aprobados sin resultados" (aprobados recuperatorio '()) '())
(probar "aprobados cuando nadie aprueba" (aprobados parcial-de-junio (list (list-ref notas-de-junio 1) (list-ref notas-de-junio 3))) '())
(probar "promedio del ejercicio e1 en junio" (promedio-del-ejercicio 'e1 notas-de-junio) 12)
(probar "promedio del ejercicio e2 en junio" (promedio-del-ejercicio 'e2 notas-de-junio) 101/5)
(probar "promedio del ejercicio e3 en junio" (promedio-del-ejercicio 'e3 notas-de-junio) 57/5)
(probar "promedio del ejercicio e4 en junio" (promedio-del-ejercicio 'e4 notas-de-junio) 78/5)
(probar "promedio del ejercicio r1 en el recuperatorio" (promedio-del-ejercicio 'r1 notas-del-recuperatorio) 14/5)
(probar "promedio del ejercicio r2 en el recuperatorio" (promedio-del-ejercicio 'r2 notas-del-recuperatorio) 12)
(probar "promedio del ejercicio r3 en el recuperatorio" (promedio-del-ejercicio 'r3 notas-del-recuperatorio) 21/5)
(probar "promedio sin resultados" (promedio-del-ejercicio 'e1 '()) #f)
(probar "promedio de un ejercicio que nadie tiene" (promedio-del-ejercicio 'e9 notas-de-junio) 0)
(probar "el más difícil de junio" (ejercicio-mas-dificil parcial-de-junio notas-de-junio) 'e3)
(probar "el más difícil de el recuperatorio" (ejercicio-mas-dificil recuperatorio notas-del-recuperatorio) 'r1)
(probar "el más difícil es relativo al máximo, no el de menor promedio" (ejercicio-mas-dificil (list (crea-ejercicio 'a 'listas 40) (crea-ejercicio 'b 'arboles 10)) (list (crea-resultado 'm (list (crea-nota 'a 10) (crea-nota 'b 5))))) 'a)
(probar "el más difícil con un solo ejercicio" (ejercicio-mas-dificil (list (crea-ejercicio 'u 'listas 10)) (list (crea-resultado 'm '()))) 'u)
