; fuentes: COMP210-S03-Ex1-4, COMP210-S03-HW5-2
;;; propuesto
; Parte A. Un equipo es una lista de nombres (símbolos), y una lista de
; equipos es una lista de equipos. Un nombre puede repetirse: dos
; personas con el mismo nombre, en el mismo equipo o en otro.
; apariciones-en-equipos: cuántas veces aparece nombre, en todos.
; equipos-con: los equipos en los que está nombre, en el mismo orden.
; cantidad-de-integrantes: cuántos nombres hay en total, repetidos incluidos.
; (apariciones-en-equipos 'ana '((ana beto) () (ciro ana))) ; ⇒ 2
; (equipos-con 'ana '((ana beto) () (ciro ana))) ; ⇒ ((ana beto) (ciro ana))
; (cantidad-de-integrantes '((ana beto) () (ciro ana))) ; ⇒ 4
;
; Parte B. Un curso es una lista de nombres, ahora cadenas, y una
; escuela es una lista de cursos.
; curso? y escuela?: si un dato cualquiera cumple esas definiciones.
; en-la-escuela?: si alumno está en algún curso.
; veces-en-la-escuela: cuántas veces aparece alumno en la escuela.
; (en-la-escuela? "Sofía" '(("Ana" "Sofía") ("Beto"))) ; ⇒ #t
; (veces-en-la-escuela "Ana" '(("Ana" "Sofía") ("Ana"))) ; ⇒ 2

; apariciones, de la sección 3.4, y pertenece?, de la 3.2.
; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: simbolo (lista-de (lista-de simbolo)) -> natural
(define (apariciones-en-equipos nombre equipos)
  ...)

; firma: simbolo (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (equipos-con nombre equipos)
  ...)

; firma: (lista-de (lista-de simbolo)) -> natural
(define (cantidad-de-integrantes equipos)
  ...)

; firma: cualquiera -> booleano
(define (curso? x)
  ...)

; firma: cualquiera -> booleano
(define (escuela? x)
  ...)

; firma: cadena (lista-de (lista-de cadena)) -> booleano
(define (en-la-escuela? alumno escuela)
  ...)

; firma: cadena (lista-de (lista-de cadena)) -> natural
(define (veces-en-la-escuela alumno escuela)
  ...)
;;; solucion
; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Dos capas: la lista de equipos se recorre aquí, y cada equipo, con
; apariciones.
; firma: simbolo (lista-de (lista-de simbolo)) -> natural
(define (apariciones-en-equipos nombre equipos)
  (if (null? equipos)
      0
      (+ (apariciones nombre (car equipos))
         (apariciones-en-equipos nombre (cdr equipos)))))

; firma: simbolo (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (equipos-con nombre equipos)
  (cond ((null? equipos) '())
        ((pertenece? nombre (car equipos))
         (cons (car equipos) (equipos-con nombre (cdr equipos))))
        (else (equipos-con nombre (cdr equipos)))))

; firma: (lista-de (lista-de simbolo)) -> natural
(define (cantidad-de-integrantes equipos)
  (if (null? equipos)
      0
      (+ (length (car equipos))
         (cantidad-de-integrantes (cdr equipos)))))

; Un curso es la lista vacía o un par con una cadena y un curso.
; firma: cualquiera -> booleano
(define (curso? x)
  (cond ((null? x) #t)
        ((pair? x) (and (string? (car x)) (curso? (cdr x))))
        (else #f)))

; Una escuela es la lista vacía o un par con un curso y una escuela.
; firma: cualquiera -> booleano
(define (escuela? x)
  (cond ((null? x) #t)
        ((pair? x) (and (curso? (car x)) (escuela? (cdr x))))
        (else #f)))

; firma: cadena (lista-de (lista-de cadena)) -> booleano
(define (en-la-escuela? alumno escuela)
  (cond ((null? escuela) #f)
        ((pertenece? alumno (car escuela)) #t)
        (else (en-la-escuela? alumno (cdr escuela)))))

; firma: cadena (lista-de (lista-de cadena)) -> natural
(define (veces-en-la-escuela alumno escuela)
  (if (null? escuela)
      0
      (+ (apariciones alumno (car escuela))
         (veces-en-la-escuela alumno (cdr escuela)))))
;;; alternativa con-apariciones-profundas
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; apariciones-profundas, del ejemplo 4-5-s-expresiones: una lista de
; listas de nombres es una S-expresión, y la cuenta llega a todos los
; niveles.
; firma: s-expresion (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (cond ((null? l) 0)
        ((atomo? (car l))
         (cond ((equal? x (car l)) (+ 1 (apariciones-profundas x (cdr l))))
               (else (apariciones-profundas x (cdr l)))))
        (else (+ (apariciones-profundas x (car l))
                 (apariciones-profundas x (cdr l))))))

; firma: simbolo (lista-de (lista-de simbolo)) -> natural
(define (apariciones-en-equipos nombre equipos)
  (apariciones-profundas nombre equipos))

; Un equipo está en el resultado si nombre aparece en él al menos una vez.
; firma: simbolo (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (equipos-con nombre equipos)
  (cond ((null? equipos) '())
        ((> (apariciones-profundas nombre (car equipos)) 0)
         (cons (car equipos) (equipos-con nombre (cdr equipos))))
        (else (equipos-con nombre (cdr equipos)))))

; Cuántos nombres: cantidad-atomos, del mismo ejemplo, contaría también
; cada () como un átomo; aquí se suma el largo de cada equipo.
; firma: (lista-de (lista-de simbolo)) -> natural
(define (cantidad-de-integrantes equipos)
  (if (null? equipos)
      0
      (+ (length (car equipos))
         (cantidad-de-integrantes (cdr equipos)))))

; firma: cualquiera -> booleano
(define (curso? x)
  (cond ((null? x) #t)
        ((pair? x) (and (string? (car x)) (curso? (cdr x))))
        (else #f)))

; firma: cualquiera -> booleano
(define (escuela? x)
  (cond ((null? x) #t)
        ((pair? x) (and (curso? (car x)) (escuela? (cdr x))))
        (else #f)))

; firma: cadena (lista-de (lista-de cadena)) -> booleano
(define (en-la-escuela? alumno escuela)
  (> (apariciones-profundas alumno escuela) 0))

; firma: cadena (lista-de (lista-de cadena)) -> natural
(define (veces-en-la-escuela alumno escuela)
  (apariciones-profundas alumno escuela))
;;; pruebas
(define equipos '((ana beto ciro) (dora ana) () (ciro ana ema) (beto)))
(define escuela '(("Sofía" "Martín" "Ana") ("Ana" "José") () ("Lucía" "Ana" "Sofía")))
(probar "ana en tres equipos" (apariciones-en-equipos 'ana equipos) 3)
(probar "ciro en dos" (apariciones-en-equipos 'ciro equipos) 2)
(probar "un nombre que no está" (apariciones-en-equipos 'flor equipos) 0)
(probar "dos con el mismo nombre en un equipo"
        (apariciones-en-equipos 'luz '((luz luz) (rio luz)))
        3)
(probar "sin equipos" (apariciones-en-equipos 'ana '()) 0)
(probar "los equipos de ana"
        (equipos-con 'ana equipos)
        '((ana beto ciro) (dora ana) (ciro ana ema)))
(probar "los equipos de beto" (equipos-con 'beto equipos) '((ana beto ciro) (beto)))
(probar "ningún equipo" (equipos-con 'flor equipos) '())
(probar "integrantes" (cantidad-de-integrantes equipos) 9)
(probar "integrantes de equipos vacíos" (cantidad-de-integrantes '(() ())) 0)
(probar "integrantes de ningún equipo" (cantidad-de-integrantes '()) 0)
(probar "un curso" (curso? '("Ana" "José")) #t)
(probar "un curso vacío" (curso? '()) #t)
(probar "un curso con un símbolo" (curso? '("Ana" jose)) #f)
(probar "una cadena no es un curso" (curso? "Ana") #f)
(probar "una escuela" (escuela? escuela) #t)
(probar "una escuela sin cursos" (escuela? '()) #t)
(probar "un curso no es una escuela" (escuela? '("Ana" "José")) #f)
(probar "una escuela con un curso mal escrito" (escuela? '(("Ana") ("José" 7))) #f)
(probar "Ana está" (en-la-escuela? "Ana" escuela) #t)
(probar "Lucía está, en el último curso" (en-la-escuela? "Lucía" escuela) #t)
(probar "Pedro no está" (en-la-escuela? "Pedro" escuela) #f)
(probar "nadie en una escuela vacía" (en-la-escuela? "Ana" '()) #f)
(probar "Ana, tres veces" (veces-en-la-escuela "Ana" escuela) 3)
(probar "Sofía, dos veces" (veces-en-la-escuela "Sofía" escuela) 2)
(probar "José, una vez" (veces-en-la-escuela "José" escuela) 1)
(probar "Pedro, ninguna" (veces-en-la-escuela "Pedro" escuela) 0)
;;; contexto
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define equipos '((ana beto) (dora ana) (ciro)))
;;; predecir
; Las funciones planas del capítulo 3 sobre la lista de equipos.
(apariciones 'ana equipos)             ; ⇒ 0
; Los elementos de equipos son listas, y ninguno es igual al símbolo ana: apariciones mira una sola capa.
(apariciones 'ana (car equipos))       ; ⇒ 1
; Con un equipo, sí: es una lista de nombres.
(pertenece? '(dora ana) equipos)       ; ⇒ #t
; equal? compara listas: el segundo equipo es igual a (dora ana).
(pertenece? 'ciro equipos)             ; ⇒ #f
; El símbolo ciro no es un elemento de equipos; la lista (ciro), sí.
(length equipos)                       ; ⇒ 3
; length cuenta equipos, no personas.
