; fuentes: CA-ej-pattern-action, CA-ej-matches-wildcards, CA-ej-movie-query-loop
; Preguntas escritas como listas de palabras. Una regla junta un patrón,
; que es un dato, con una acción, que es una función: si la pregunta
; coincide con el patrón, la acción recibe lo que cubrió el comodín y
; consulta la base. Una sesión es una lista de preguntas, y su valor es
; la lista de las respuestas.


; Las barreras de los tres registros y de la base (ejemplo
; 8-1-biblioteca).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))
; firma: libro -> cadena
(define (libro-titulo l) (cadr l))
; firma: libro -> simbolo
(define (libro-autor l) (caddr l))
; firma: libro -> natural
(define (libro-anio l) (cadddr l))
; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: socio -> natural
(define (socio-numero s) (car s))
; firma: socio -> cadena
(define (socio-nombre s) (cadr s))
; firma: socio -> simbolo
(define (socio-barrio s) (caddr s))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: prestamo -> natural
(define (prestamo-codigo p) (car p))
; firma: prestamo -> natural
(define (prestamo-numero p) (cadr p))
; firma: prestamo -> dia
(define (prestamo-salida p) (caddr p))
; firma: prestamo -> (o-falso dia)
(define (prestamo-devolucion p) (cadddr p))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))
; firma: base -> (lista-de socio)
(define (base-socios b) (cadr b))
; firma: base -> (lista-de prestamo)
(define (base-prestamos b) (caddr b))

(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

; filtrar, de la sección 5.4, y libros-de-autores, del ejemplo
; 8-2-consultas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de simbolo) (lista-de libro) -> (lista-de libro)
(define (libros-de-autores autores libros)
  (filtrar (lambda (l) (memq (libro-autor l) autores)) libros))

; Una pregunta es una lista de palabras: símbolos, y números si hace
; falta un año. Sin signos de pregunta ni tildes.
(define pregunta '(quien escribio el faro de arena))
(car pregunta)                       ; ⇒ quien
(length pregunta)                    ; ⇒ 6

; Los títulos de la base son cadenas. Para comparar un título con las
; palabras de una pregunta, las palabras se juntan en una cadena, con
; un espacio entre cada dos. Una palabra puede ser un número.
; firma: (simbolo o numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (simbolo o numero)) -> cadena
(define (texto-de palabras)
  (if (null? (cdr palabras))
      (texto-de-palabra (car palabras))
      (string-append (texto-de-palabra (car palabras))
                     " "
                     (texto-de (cdr palabras)))))

(texto-de '(el faro de arena))       ; ⇒ "el faro de arena"
(texto-de '(poemas de la linea 9))   ; ⇒ "poemas de la linea 9"

; string-ci=? compara dos cadenas sin mirar mayúsculas y minúsculas.
(string=? "El faro de arena" (texto-de '(el faro de arena)))    ; ⇒ #f
(string-ci=? "El faro de arena" (texto-de '(el faro de arena))) ; ⇒ #t

; Una fábrica de criterios, como las de la sección 8.3.
; firma: (lista-de simbolo) -> (libro -> booleano)
(define (con-titulo palabras)
  (lambda (l) (string-ci=? (libro-titulo l) (texto-de palabras))))

(map libro-codigo
     (filtrar (con-titulo '(noches de laguna))
              (base-libros biblioteca-del-barrio)))      ; ⇒ (107)

; Un patrón es una lista de palabras que puede terminar con el comodín
; ..., que cubre una palabra o más.
; firma: patron (lista-de palabra) -> booleano
(define (coincide? patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) #t)
        ((equal? (car patron) (car pregunta))
         (coincide? (cdr patron) (cdr pregunta)))
        (else #f)))

(coincide? '(quien escribio ...) '(quien escribio el faro de arena)) ; ⇒ #t
(coincide? '(quien escribio ...) '(quien presto el faro de arena))   ; ⇒ #f
(coincide? '(quien escribio ...) '(quien escribio))                  ; ⇒ #f
(coincide? '(cuantos libros hay) '(cuantos libros hay))              ; ⇒ #t
(coincide? '(cuantos libros hay) '(cuantos libros hay hoy))          ; ⇒ #f

; Las sustituciones: la lista de lo que cubre cada comodín. Con un solo
; ... al final, es una lista de un elemento, las palabras que siguen;
; sin comodín, la lista vacía. Se llama solo si la pregunta coincide.
; firma: patron (lista-de palabra) -> (lista-de (lista-de palabra))
(define (sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...) (list pregunta))
        (else (sustituciones (cdr patron) (cdr pregunta)))))

(sustituciones '(quien escribio ...) '(quien escribio el faro de arena))
; ⇒ ((el faro de arena))
(sustituciones '(cuantos libros hay) '(cuantos libros hay)) ; ⇒ ()

; Una regla es un registro de dos campos: el patrón y la acción.
; firma: patron procedimiento -> regla
(define (crea-regla patron accion)
  (list patron accion))

; firma: regla -> patron
(define (regla-patron r) (car r))
; firma: regla -> procedimiento
(define (regla-accion r) (cadr r))

; Las reglas de una base: cada acción es una lambda que recibe una
; sustitución por comodín y ve la base que recibió reglas-de.
; firma: base -> (lista-de regla)
(define (reglas-de b)
  (list (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (map libro-autor
                           (filtrar (con-titulo titulo) (base-libros b)))))
        (crea-regla '(que libros escribio ...)
                    (lambda (autores)
                      (map libro-titulo
                           (libros-de-autores autores (base-libros b)))))
        (crea-regla '(cuantos libros hay)
                    (lambda ()
                      (length (base-libros b))))))

(define reglas (reglas-de biblioteca-del-barrio))
(length reglas)                      ; ⇒ 3
(regla-patron (car reglas))          ; ⇒ (quien escribio ...)

; apply, de la sección 1.5, aplica la acción a la lista de sustituciones.
(apply (regla-accion (car reglas)) '((el faro de arena))) ; ⇒ (ferreyra)
(apply (regla-accion (caddr reglas)) '())                 ; ⇒ 8

; La respuesta prueba las reglas en orden. La primera que coincide
; responde: con la lista vacía, la respuesta es no-se. Si ninguna
; coincide, es no-entiendo.
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (cond ((null? reglas) 'no-entiendo)
        ((coincide? (regla-patron (car reglas)) pregunta)
         (let ((resultado
                (apply (regla-accion (car reglas))
                       (sustituciones (regla-patron (car reglas)) pregunta))))
           (if (null? resultado) 'no-se resultado)))
        (else (respuesta pregunta (cdr reglas)))))

(respuesta '(quien escribio el faro de arena) reglas)   ; ⇒ (ferreyra)
(respuesta '(que libros escribio ibarra) reglas)
; ⇒ ("Cuentos del río Salado" "Noches de laguna")
(respuesta '(que libros escribio ibarra y molina) reglas)
; ⇒ ("Cuentos del río Salado" "Historia de un puerto" "Noches de laguna" "El jardín de los números")
(respuesta '(cuantos libros hay) reglas)                ; ⇒ 8
(respuesta '(quien escribio la isla del tesoro) reglas) ; ⇒ no-se
(respuesta '(quien escribio el jardin de los numeros) reglas) ; ⇒ no-se
(respuesta '(quien escribio) reglas)                    ; ⇒ no-entiendo
(respuesta '(cuando abre la biblioteca) reglas)         ; ⇒ no-entiendo

; Una sesión: map de la respuesta sobre la lista de preguntas.
; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

(sesion '((quien escribio noches de laguna)
          (que libros escribio quintana)
          (que libros escribio borges)
          (por que el cielo es azul))
        reglas)
; ⇒ ((ibarra) ("Las islas de enfrente") no-se no-entiendo)
