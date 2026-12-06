; fuentes: HtDP2e-ej-65, CS2500-S23-HW4-1, CS2500-S23-Lab3-1, CS3-fa04-mt1-P3a, CS3-fa04-mt1-P3b, CS3-fa04-mt1-P3c, CS3-sp01-f-P6d
;;; propuesto
; Una escuela tiene un nombre corto, como "ENS 32", un nombre completo,
; como "Escuela Normal Superior 32", y una matrícula: la cantidad de
; alumnos. Escribir, con las convenciones de la sección:
; - crea-escuela, el constructor;
; - escuela-nombre-corto, escuela-nombre-completo y escuela-matricula,
;   los selectores;
; - escuela?, el predicado.
; (escuela-matricula (crea-escuela "ENS 32" "Escuela Normal Superior 32" 640))
; ; ⇒ 640

; firma: cadena cadena natural -> escuela
(define (crea-escuela nombre-corto nombre-completo matricula)
  ...)

; firma: escuela -> cadena
(define (escuela-nombre-corto e)
  ...)

; firma: escuela -> cadena
(define (escuela-nombre-completo e)
  ...)

; firma: escuela -> natural
(define (escuela-matricula e)
  ...)

; firma: a -> booleano
(define (escuela? x)
  ...)
;;; solucion
; La etiqueta va primero, y los campos en el orden del constructor.
; firma: cadena cadena natural -> escuela
(define (crea-escuela nombre-corto nombre-completo matricula)
  (list 'escuela nombre-corto nombre-completo matricula))

; firma: escuela -> cadena
(define (escuela-nombre-corto e)
  (cadr e))

; firma: escuela -> cadena
(define (escuela-nombre-completo e)
  (caddr e))

; firma: escuela -> natural
(define (escuela-matricula e)
  (cadddr e))

; Primero si es un par, para no tomar el car de un número.
; firma: a -> booleano
(define (escuela? x)
  (and (pair? x) (eq? (car x) 'escuela)))
;;; pruebas
(define normal (crea-escuela "ENS 32" "Escuela Normal Superior 32" 640))
(define tecnica (crea-escuela "EET 9" "Escuela de Educación Técnica 9" 415))

(probar "el nombre corto" (escuela-nombre-corto normal) "ENS 32")
(probar "el nombre completo" (escuela-nombre-completo tecnica) "Escuela de Educación Técnica 9")
(probar "la matrícula" (escuela-matricula normal) 640)
(probar "la matrícula de otra" (escuela-matricula tecnica) 415)
(probar "cada selector devuelve su campo"
        (let ((e (crea-escuela "a" "b" 3)))
          (list (escuela-nombre-corto e) (escuela-nombre-completo e) (escuela-matricula e)))
        '("a" "b" 3))
(probar "una escuela es una escuela" (escuela? tecnica) #t)
(probar "una escuela recién construida" (escuela? (crea-escuela "x" "y" 0)) #t)
(probar "un número no es una escuela" (escuela? 640) #f)
(probar "la lista vacía no es una escuela" (escuela? '()) #f)
(probar "una cadena no es una escuela" (escuela? "ENS 32") #f)
(probar "otro registro no es una escuela" (escuela? '(punto 3 4)) #f)
(probar "los campos sin la etiqueta no son una escuela"
        (escuela? '("ENS 32" "Escuela Normal Superior 32" 640))
        #f)
;;; contexto
; Cuatro clases de registros, escritas con las convenciones de la sección.
(define (crea-cancion titulo artista segundos)
  (list 'cancion titulo artista segundos))
(define (cancion-titulo c) (cadr c))
(define (cancion-artista c) (caddr c))
(define (cancion-segundos c) (cadddr c))
(define (cancion? x) (and (pair? x) (eq? (car x) 'cancion)))
(define (minutos-de-cancion c) (/ (cancion-segundos c) 60))

(define (crea-alumno legajo nombre nota)
  (list 'alumno legajo nombre nota))
(define (alumno-legajo a) (cadr a))
(define (alumno-nombre a) (caddr a))
(define (alumno-nota a) (cadddr a))
(define (alumno? x) (and (pair? x) (eq? (car x) 'alumno)))
(define (aprobado? a) (>= (alumno-nota a) 6))

(define (crea-tren numero origen destino)
  (list 'tren numero origen destino))
(define (tren-numero t) (cadr t))
(define (tren-origen t) (caddr t))
(define (tren-destino t) (cadddr t))
(define (tren? x) (and (pair? x) (eq? (car x) 'tren)))
(define (tren-con-destino t destino)
  (crea-tren (tren-numero t) (tren-origen t) destino))

(define (crea-maceta planta litros)
  (list 'maceta planta litros))
(define (maceta-planta m) (cadr m))
(define (maceta-litros m) (caddr m))
(define (maceta? x) (and (pair? x) (eq? (car x) 'maceta)))
;;; clasificar
; ¿Qué es cada nombre de las definiciones?
; opciones: constructor, selector, predicado del tipo, otra función
crea-cancion                                   ; ⇒ constructor
; Arma una canción con sus tres campos: empieza con crea- y devuelve una lista que empieza con la etiqueta.
cancion-artista                                ; ⇒ selector
; Recibe una canción y devuelve uno de sus campos, sin calcular nada.
cancion?                                       ; ⇒ predicado del tipo
; Recibe cualquier dato y mira su etiqueta.
minutos-de-cancion                             ; ⇒ otra función
; Recibe una canción, pero calcula algo con un campo: no es un campo. Usa el selector cancion-segundos, como manda la regla de oro.
alumno-legajo                                  ; ⇒ selector
; El nombre del tipo, un guion y el nombre del campo.
aprobado?                                      ; ⇒ otra función
; Termina en ? como un predicado, pero no dice si un dato es un alumno: dice si un alumno aprobó. Solo recibe alumnos.
crea-tren                                      ; ⇒ constructor
; Pide los tres campos: no hay un tren sin destino.
tren-con-destino                               ; ⇒ otra función
; Devuelve un tren nuevo, armado con el constructor: cambia un campo sin modificar el original. No es el constructor, porque recibe un tren.
tren?                                          ; ⇒ predicado del tipo
; Pregunta primero si es un par, y después mira el car.
maceta-litros                                  ; ⇒ selector
; Toma el tercer elemento de la lista con caddr: el segundo campo, después de la etiqueta.
;;; clasificar
; opciones: abstracción de datos, recursión, transparencia referencial, evaluación diferida
"La idea que deja usar un punto, con punto-x y punto-y, sin saber si es una lista, un par o un número" ; ⇒ abstracción de datos
; El resto del programa usa el constructor y los selectores, y no la representación: es el principio de abstracción de datos de la sección 2.8, que la regla de oro pone en práctica.
