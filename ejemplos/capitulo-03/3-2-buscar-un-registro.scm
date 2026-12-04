; fuentes: FRSF-tp3-2C2025-C-3
; Una base de alumnos: una lista de registros (legajo nombre nota). Cada
; campo se lee con su selector, nunca con cadr.
; firma: numero cadena numero -> alumno
(define (alumno legajo nombre nota)
  (list legajo nombre nota))

(define (alumno-legajo a) (car a))
(define (alumno-nombre a) (car (cdr a)))
(define (alumno-nota a) (car (cdr (cdr a))))

(define base
  (list (alumno 1203 "Sofia" 8)
        (alumno 1187 "Tomas" 6)
        (alumno 1250 "Lucia" 10)))

; alumno-con-legajo: el registro cuyo legajo es n, o #f si no hay ninguno.
; Es el molde «buscar»: lo que se devuelve es el elemento encontrado.
; firma: numero (lista-de alumno) -> alumno o #f
(define (alumno-con-legajo n b)
  (cond ((null? b) #f)
        ((= (alumno-legajo (car b)) n) (car b))
        (else (alumno-con-legajo n (cdr b)))))

(alumno-con-legajo 1187 base)                  ; ⇒ (1187 "Tomas" 6)
(alumno-con-legajo 1300 base)                  ; ⇒ #f
(alumno-nombre (alumno-con-legajo 1250 base))  ; ⇒ "Lucia"

; nota-de-legajo: la nota del alumno, o #f si el legajo no está. El
; resultado de la búsqueda se nombra con let, para preguntar si se encontró
; y, si se encontró, leer su nota.
; firma: numero (lista-de alumno) -> numero o #f
(define (nota-de-legajo n b)
  (let ((encontrado (alumno-con-legajo n b)))
    (if encontrado
        (alumno-nota encontrado)
        #f)))

(nota-de-legajo 1203 base)                     ; ⇒ 8
(nota-de-legajo 1300 base)                     ; ⇒ #f
