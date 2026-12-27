; fuentes: PY-sp22-lab12.teacher-student, COMP210-S03-Ex1-2
;;; propuesto
; Un alumno tiene un nombre y la lista de los temas que aprendió:
; (alumno nombre temas). Un docente tiene un nombre y la cantidad de
; clases que dictó: (docente nombre clases). Un curso tiene un docente
; y una lista de alumnos: (curso docente alumnos). Los tres registros ya
; están escritos. Nada se modifica: asistir a clase da un alumno nuevo.
; Escribir:
; - alumno-con-tema: el alumno después de aprender un tema; si ya lo
;   sabía, el mismo alumno;
; - docente-con-clase: el docente después de dictar una clase más;
; - curso-tras-clase: el curso después de que su docente dicta una clase
;   de un tema, a la que asisten todos sus alumnos.
; Fuera de los selectores, nada de car ni cdr sobre un registro (sobre
; una lista de temas o de alumnos, sí).
; (alumno-con-tema (crea-alumno "Rosa" '(recursion)) 'listas)
; ; ⇒ (alumno "Rosa" (listas recursion))

; firma: cadena (lista-de simbolo) -> alumno
(define (crea-alumno nombre temas)
  (list 'alumno nombre temas))

; firma: alumno -> cadena
(define (alumno-nombre a)
  (cadr a))

; firma: alumno -> (lista-de simbolo)
(define (alumno-temas a)
  (caddr a))

; firma: cadena natural -> docente
(define (crea-docente nombre clases)
  (list 'docente nombre clases))

; firma: docente -> cadena
(define (docente-nombre d)
  (cadr d))

; firma: docente -> natural
(define (docente-clases d)
  (caddr d))

; firma: docente (lista-de alumno) -> curso
(define (crea-curso docente alumnos)
  (list 'curso docente alumnos))

; firma: curso -> docente
(define (curso-docente c)
  (cadr c))

; firma: curso -> (lista-de alumno)
(define (curso-alumnos c)
  (caddr c))

; firma: alumno simbolo -> alumno
(define (alumno-con-tema a tema)
  ...)

; firma: docente -> docente
(define (docente-con-clase d)
  ...)

; firma: curso simbolo -> curso
(define (curso-tras-clase c tema)
  ...)
;;; solucion
; firma: cadena (lista-de simbolo) -> alumno
(define (crea-alumno nombre temas)
  (list 'alumno nombre temas))

; firma: alumno -> cadena
(define (alumno-nombre a)
  (cadr a))

; firma: alumno -> (lista-de simbolo)
(define (alumno-temas a)
  (caddr a))

; firma: cadena natural -> docente
(define (crea-docente nombre clases)
  (list 'docente nombre clases))

; firma: docente -> cadena
(define (docente-nombre d)
  (cadr d))

; firma: docente -> natural
(define (docente-clases d)
  (caddr d))

; firma: docente (lista-de alumno) -> curso
(define (crea-curso docente alumnos)
  (list 'curso docente alumnos))

; firma: curso -> docente
(define (curso-docente c)
  (cadr c))

; firma: curso -> (lista-de alumno)
(define (curso-alumnos c)
  (caddr c))

; firma: alumno simbolo -> alumno
(define (alumno-con-tema a tema)
  (if (memq tema (alumno-temas a))
      a
      (crea-alumno (alumno-nombre a) (cons tema (alumno-temas a)))))

; firma: docente -> docente
(define (docente-con-clase d)
  (crea-docente (docente-nombre d) (+ 1 (docente-clases d))))

; alumnos-con-tema: cada alumno de la lista, después de aprender el
; tema. La recursión es sobre la lista, y cada alumno lo atiende
; alumno-con-tema.
; firma: (lista-de alumno) simbolo -> (lista-de alumno)
(define (alumnos-con-tema alumnos tema)
  (if (null? alumnos)
      '()
      (cons (alumno-con-tema (car alumnos) tema)
            (alumnos-con-tema (cdr alumnos) tema))))

; Un campo por auxiliar: el docente lo atiende docente-con-clase, y la
; lista de alumnos, alumnos-con-tema.
; firma: curso simbolo -> curso
(define (curso-tras-clase c tema)
  (crea-curso (docente-con-clase (curso-docente c))
              (alumnos-con-tema (curso-alumnos c) tema)))
;;; alternativa con-sabe
; firma: cadena (lista-de simbolo) -> alumno
(define (crea-alumno nombre temas)
  (list 'alumno nombre temas))

; firma: alumno -> cadena
(define (alumno-nombre a)
  (cadr a))

; firma: alumno -> (lista-de simbolo)
(define (alumno-temas a)
  (caddr a))

; firma: cadena natural -> docente
(define (crea-docente nombre clases)
  (list 'docente nombre clases))

; firma: docente -> cadena
(define (docente-nombre d)
  (cadr d))

; firma: docente -> natural
(define (docente-clases d)
  (caddr d))

; firma: docente (lista-de alumno) -> curso
(define (crea-curso docente alumnos)
  (list 'curso docente alumnos))

; firma: curso -> docente
(define (curso-docente c)
  (cadr c))

; firma: curso -> (lista-de alumno)
(define (curso-alumnos c)
  (caddr c))

; sabe?: si el alumno ya aprendió el tema. Es la pregunta que el curso
; le hace a cada alumno, escrita una sola vez.
; firma: alumno simbolo -> booleano
(define (sabe? a tema)
  (let buscar ((temas (alumno-temas a)))
    (cond ((null? temas) #f)
          ((eq? (car temas) tema) #t)
          (else (buscar (cdr temas))))))

; firma: alumno simbolo -> alumno
(define (alumno-con-tema a tema)
  (if (sabe? a tema)
      a
      (crea-alumno (alumno-nombre a) (cons tema (alumno-temas a)))))

; firma: docente -> docente
(define (docente-con-clase d)
  (crea-docente (docente-nombre d) (+ 1 (docente-clases d))))

; firma: (lista-de alumno) simbolo -> (lista-de alumno)
(define (alumnos-con-tema alumnos tema)
  (if (null? alumnos)
      '()
      (cons (alumno-con-tema (car alumnos) tema)
            (alumnos-con-tema (cdr alumnos) tema))))

; firma: curso simbolo -> curso
(define (curso-tras-clase c tema)
  (crea-curso (docente-con-clase (curso-docente c))
              (alumnos-con-tema (curso-alumnos c) tema)))
;;; pruebas
(define rosa (crea-alumno "Rosa" '(recursion)))
(define ivan (crea-alumno "Iván" '()))
(define eva (crea-alumno "Eva" '(listas recursion)))
(define profe (crea-docente "Marta Quiroga" 4))
(define paradigmas (crea-curso profe (list rosa ivan eva)))

(probar "aprender un tema nuevo" (alumno-con-tema rosa 'listas) '(alumno "Rosa" (listas recursion)))
(probar "el primer tema" (alumno-temas (alumno-con-tema ivan 'registros)) '(registros))
(probar "un tema que ya sabía" (alumno-con-tema eva 'listas) eva)
(probar "el alumno original no cambia"
        (list (alumno-temas (alumno-con-tema rosa 'listas)) (alumno-temas rosa))
        '((listas recursion) (recursion)))
(probar "una clase más" (docente-con-clase profe) (crea-docente "Marta Quiroga" 5))
(probar "la primera clase" (docente-clases (docente-con-clase (crea-docente "Luis Ortega" 0))) 1)
(probar "el docente original no cambia"
        (list (docente-clases (docente-con-clase (docente-con-clase profe))) (docente-clases profe))
        '(6 4))
(probar "el curso tras una clase"
        (curso-tras-clase paradigmas 'listas)
        (crea-curso (crea-docente "Marta Quiroga" 5)
                    (list (crea-alumno "Rosa" '(listas recursion))
                          (crea-alumno "Iván" '(listas))
                          eva)))
(probar "dos clases seguidas"
        (let ((c (curso-tras-clase (curso-tras-clase paradigmas 'registros) 'variantes)))
          (list (docente-clases (curso-docente c))
                (alumno-temas (car (curso-alumnos c)))))
        '(6 (variantes registros recursion)))
(probar "un curso sin alumnos"
        (curso-tras-clase (crea-curso profe '()) 'arboles)
        (crea-curso (crea-docente "Marta Quiroga" 5) '()))
(probar "el curso original no cambia"
        (let ((despues (curso-tras-clase paradigmas 'listas)))
          (list (docente-clases (curso-docente despues))
                (docente-clases (curso-docente paradigmas))
                (alumno-temas (cadr (curso-alumnos paradigmas)))))
        '(5 4 ()))
;;; clasificar
; opciones: bien, delegar-en-auxiliares, rompe-la-regla-de-oro, incorrecta
(define (curso-tras-clase c tema)
  (crea-curso (docente-con-clase (curso-docente c))
              (alumnos-con-tema (curso-alumnos c) tema))) ; ⇒ bien
; Un campo, una auxiliar: cada función atiende un solo tipo de dato.
(define (cuantos-saben c tema)
  (cond ((null? (curso-alumnos c)) 0)
        ((memq tema (alumno-temas (car (curso-alumnos c))))
         (+ 1 (cuantos-saben (crea-curso (curso-docente c) (cdr (curso-alumnos c))) tema)))
        (else (cuantos-saben (crea-curso (curso-docente c) (cdr (curso-alumnos c))) tema)))) ; ⇒ delegar-en-auxiliares
; Da bien, pero recorre la lista de alumnos rearmando un curso en cada paso, y mira adentro de cada alumno: una auxiliar sobre la lista de alumnos, y otra que diga si un alumno sabe el tema.
(define (nombre-del-docente c)
  (cadr (cadr c))) ; ⇒ rompe-la-regla-de-oro
; Da bien con esta representación, pero no dice qué toma y deja de funcionar si el curso o el docente cambian de representación: (docente-nombre (curso-docente c)).
(define (alumno-con-tema a tema)
  (cons tema (alumno-temas a))) ; ⇒ incorrecta
; Devuelve una lista de temas, no un alumno: le falta el constructor (y repite temas).
