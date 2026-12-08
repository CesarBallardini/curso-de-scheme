; fuentes: CA-6.24
;;; propuesto
; Una clase del horario: el aula, la materia (dos símbolos) y la hora de
; comienzo, un número como 1415 para las 14:15. En la sección 4.1 sería
; la lista etiquetada (clase aula materia hora). Aquí, una clase es un
; procedimiento: crea-clase lo construye y cada selector se lo aplica a
; un mensaje (o a un número de campo).

; firma: simbolo simbolo natural -> clase
(define (crea-clase aula materia hora)
  ...)

; firma: clase -> simbolo
(define (clase-aula c)
  ...)

; firma: clase -> simbolo
(define (clase-materia c)
  ...)

; firma: clase -> natural
(define (clase-hora c)
  ...)

; Del ejemplo 5-4-alguno-y-todos: los elementos de l que cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Sobre la barrera: las materias que se dictan en un aula, en el orden
; del horario. Solo usa clase-aula y clase-materia.
; firma: simbolo (lista-de clase) -> (lista-de simbolo)
(define (materias-en aula clases)
  (map clase-materia
       (filtrar (lambda (c) (eq? (clase-aula c) aula)) clases)))
;;; solucion
; La clase responde mensajes, como las secuencias de la sección: un
; símbolo por campo, y mensaje-desconocido para cualquier otro.
; firma: simbolo simbolo natural -> clase
(define (crea-clase aula materia hora)
  (lambda (mensaje)
    (case mensaje
      ((aula) aula)
      ((materia) materia)
      ((hora) hora)
      (else 'mensaje-desconocido))))

; firma: clase -> simbolo
(define (clase-aula c)
  (c 'aula))

; firma: clase -> simbolo
(define (clase-materia c)
  (c 'materia))

; firma: clase -> natural
(define (clase-hora c)
  (c 'hora))

; Del ejemplo 5-4-alguno-y-todos: los elementos de l que cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Sobre la barrera: las materias que se dictan en un aula, en el orden
; del horario. Solo usa clase-aula y clase-materia.
; firma: simbolo (lista-de clase) -> (lista-de simbolo)
(define (materias-en aula clases)
  (map clase-materia
       (filtrar (lambda (c) (eq? (clase-aula c) aula)) clases)))
;;; alternativa por-numero-de-campo
; Como el estado del juego del ejemplo: la clase recibe el número del
; campo, 1, 2 o 3.
; firma: simbolo simbolo natural -> clase
(define (crea-clase aula materia hora)
  (lambda (campo)
    (cond ((= campo 1) aula)
          ((= campo 2) materia)
          (else hora))))

; firma: clase -> simbolo
(define (clase-aula c)
  (c 1))

; firma: clase -> simbolo
(define (clase-materia c)
  (c 2))

; firma: clase -> natural
(define (clase-hora c)
  (c 3))

; Del ejemplo 5-4-alguno-y-todos: los elementos de l que cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Sobre la barrera: las materias que se dictan en un aula, en el orden
; del horario. Solo usa clase-aula y clase-materia.
; firma: simbolo (lista-de clase) -> (lista-de simbolo)
(define (materias-en aula clases)
  (map clase-materia
       (filtrar (lambda (c) (eq? (clase-aula c) aula)) clases)))
;;; alternativa lista-etiquetada
; La representación de la sección 4.1, la del enunciado: no es la que se
; pide, pero pasa las mismas pruebas.
; firma: simbolo simbolo natural -> clase
(define (crea-clase aula materia hora)
  (list 'clase aula materia hora))

; firma: clase -> simbolo
(define (clase-aula c)
  (cadr c))

; firma: clase -> simbolo
(define (clase-materia c)
  (caddr c))

; firma: clase -> natural
(define (clase-hora c)
  (cadddr c))

; Del ejemplo 5-4-alguno-y-todos: los elementos de l que cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Sobre la barrera: las materias que se dictan en un aula, en el orden
; del horario. Solo usa clase-aula y clase-materia.
; firma: simbolo (lista-de clase) -> (lista-de simbolo)
(define (materias-en aula clases)
  (map clase-materia
       (filtrar (lambda (c) (eq? (clase-aula c) aula)) clases)))
;;; pruebas
(define horario
  (list (crea-clase 'lab-2 'paradigmas 1400)
        (crea-clase 'aula-105 'algebra 830)
        (crea-clase 'lab-2 'sintaxis 1930)
        (crea-clase 'aula-210 'fisica-2 1015)))
(probar "el aula" (clase-aula (crea-clase 'aula-105 'algebra 830)) 'aula-105)
(probar "la materia" (clase-materia (crea-clase 'aula-105 'algebra 830)) 'algebra)
(probar "la hora" (clase-hora (crea-clase 'aula-105 'algebra 830)) 830)
(probar "otra clase" (clase-hora (crea-clase 'lab-2 'sintaxis 1930)) 1930)
(probar "dos clases a la vez"
        (let ((a (crea-clase 'lab-2 'paradigmas 1400))
              (b (crea-clase 'aula-210 'fisica-2 1015)))
          (list (clase-aula a) (clase-aula b) (clase-materia a) (clase-hora b)))
        '(lab-2 aula-210 paradigmas 1015))
(probar "las horas del horario" (map clase-hora horario) '(1400 830 1930 1015))
(probar "las materias del laboratorio" (materias-en 'lab-2 horario) '(paradigmas sintaxis))
(probar "un aula sin clases" (materias-en 'aula-305 horario) '())
(probar "el horario ordenado por hora"
        (map clase-materia (sort horario (lambda (a b) (< (clase-hora a) (clase-hora b)))))
        '(algebra fisica-2 paradigmas sintaxis))
