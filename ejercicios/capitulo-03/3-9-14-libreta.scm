; fuentes: CHI-CDP
;;; propuesto
; Una libreta es una tabla persona-teléfono, ordenada por nombre como en
; el diccionario, con un par por persona. Los teléfonos son cadenas.
; figura?: si la persona está en la libreta.
; telefono-de: el teléfono de la persona, o #f si no está.
; con-telefono: la libreta con el teléfono de la persona reemplazado, o
; con la persona agregada en su lugar alfabético si no estaba.
; Las tres pueden dejar de buscar en cuanto pasan el lugar del nombre.
; nombre-anterior? ya está escrita.
; (telefono-de 'dario libreta)                        ; ⇒ "11-4802-5566"
; (con-telefono 'carla "343-415-2200" '((ana . "1") (eva . "2")))
; ; ⇒ ((ana . "1") (carla . "343-415-2200") (eva . "2"))

(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; nombre-anterior?: si el nombre a va antes que b en el diccionario.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  ...)

; firma: simbolo (tabla-de simbolo cadena) -> cadena o #f
(define (telefono-de persona libreta)
  ...)

; firma: simbolo cadena (tabla-de simbolo cadena) -> (tabla-de simbolo cadena)
(define (con-telefono persona telefono libreta)
  ...)
;;; solucion
(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Cuatro casos: la libreta vacía, la persona primera, un nombre que va
; antes del primero (ya no puede estar más adelante) y uno que va
; después.
; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  (cond ((null? libreta) #f)
        ((equal? (car (car libreta)) persona) #t)
        ((nombre-anterior? persona (car (car libreta))) #f)
        (else (figura? persona (cdr libreta)))))

; firma: simbolo (tabla-de simbolo cadena) -> cadena o #f
(define (telefono-de persona libreta)
  (cond ((null? libreta) #f)
        ((equal? (car (car libreta)) persona) (cdr (car libreta)))
        ((nombre-anterior? persona (car (car libreta))) #f)
        (else (telefono-de persona (cdr libreta)))))

; Los casos de agregado-en-orden, del ejemplo 3-8-ordenados; la persona
; que ya estaba no deja la libreta igual: su par se reemplaza.
; firma: simbolo cadena (tabla-de simbolo cadena) -> (tabla-de simbolo cadena)
(define (con-telefono persona telefono libreta)
  (cond ((null? libreta) (list (cons persona telefono)))
        ((equal? (car (car libreta)) persona)
         (cons (cons persona telefono) (cdr libreta)))
        ((nombre-anterior? persona (car (car libreta)))
         (cons (cons persona telefono) libreta))
        (else (cons (car libreta)
                    (con-telefono persona telefono (cdr libreta))))))
;;; alternativa con-telefono-de
(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: simbolo (tabla-de simbolo cadena) -> cadena o #f
(define (telefono-de persona libreta)
  (cond ((null? libreta) #f)
        ((equal? (car (car libreta)) persona) (cdr (car libreta)))
        ((nombre-anterior? persona (car (car libreta))) #f)
        (else (telefono-de persona (cdr libreta)))))

; Un teléfono es una cadena, y #f no lo es: la persona figura si
; telefono-de da una cadena.
; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  (string? (telefono-de persona libreta)))

; firma: simbolo cadena (tabla-de simbolo cadena) -> (tabla-de simbolo cadena)
(define (con-telefono persona telefono libreta)
  (cond ((null? libreta) (list (cons persona telefono)))
        ((equal? (car (car libreta)) persona)
         (cons (cons persona telefono) (cdr libreta)))
        ((nombre-anterior? persona (car (car libreta)))
         (cons (cons persona telefono) libreta))
        (else (cons (car libreta)
                    (con-telefono persona telefono (cdr libreta))))))
;;; pruebas
(probar "figura" (figura? 'bruno libreta) #t)
(probar "la última" (figura? 'eva libreta) #t)
(probar "no figura, en el medio" (figura? 'carla libreta) #f)
(probar "no figura, antes de todos" (figura? 'abel libreta) #f)
(probar "no figura, después de todos" (figura? 'zoe libreta) #f)
(probar "la libreta vacía" (figura? 'ana '()) #f)
(probar "un teléfono" (telefono-de 'dario libreta) "11-4802-5566")
(probar "el primero" (telefono-de 'ana libreta) "342-455-1020")
(probar "sin teléfono" (telefono-de 'carla libreta) #f)
(probar "agregar en el medio"
        (con-telefono 'carla "343-415-2200" libreta)
        '((ana . "342-455-1020") (bruno . "342-460-7731") (carla . "343-415-2200")
          (dario . "11-4802-5566") (eva . "351-422-9087")))
(probar "agregar al principio"
        (con-telefono 'abel "1" '((ana . "2") (eva . "3")))
        '((abel . "1") (ana . "2") (eva . "3")))
(probar "agregar al final"
        (con-telefono 'zoe "9" '((ana . "2") (eva . "3")))
        '((ana . "2") (eva . "3") (zoe . "9")))
(probar "cambiar un teléfono"
        (con-telefono 'bruno "342-499-0001" libreta)
        '((ana . "342-455-1020") (bruno . "342-499-0001")
          (dario . "11-4802-5566") (eva . "351-422-9087")))
(probar "en la libreta vacía" (con-telefono 'ana "5" '()) '((ana . "5")))
(probar "leer lo que se agregó"
        (telefono-de 'carla (con-telefono 'carla "343-415-2200" libreta))
        "343-415-2200")
