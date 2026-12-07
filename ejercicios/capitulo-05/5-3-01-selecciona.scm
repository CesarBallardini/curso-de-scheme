; fuentes: FRSF-varios-ej2, FRSF-rkt03-P1, DP-ej-map-sobre-pares
;;; propuesto
; Una persona es un registro (persona nombre actividades): el nombre es
; una cadena y las actividades, una lista de símbolos. Una base es una
; lista de personas.
; A. quienes-hacen: recibe una base y devuelve una función de un
;    argumento que, dada una actividad, da los nombres de las personas
;    de la base que la hacen, en el orden de la base.
; B. pintores: los nombres de quienes hacen pintura en una base, en una
;    línea, con quienes-hacen.
; ((quienes-hacen personas) 'musica)
; ; ⇒ ("Astor Piazzolla" "Mercedes Sosa" "María Elena Walsh")

; firma: cadena (lista-de simbolo) -> persona
(define (crea-persona nombre actividades)
  (list 'persona nombre actividades))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> (lista-de simbolo)
(define (persona-actividades p)
  (caddr p))

(define personas
  (list (crea-persona "Xul Solar" '(pintura))
        (crea-persona "Ernesto Sábato" '(literatura ciencia))
        (crea-persona "Astor Piazzolla" '(musica))
        (crea-persona "Antonio Berni" '(pintura))
        (crea-persona "Bernardo Houssay" '(ciencia))
        (crea-persona "Mercedes Sosa" '(musica))
        (crea-persona "Clorindo Testa" '(arquitectura pintura))
        (crea-persona "María Elena Walsh" '(literatura musica))))

; firma: (lista-de persona) -> (simbolo -> (lista-de cadena))
(define (quienes-hacen base)
  ...)

; firma: (lista-de persona) -> (lista-de cadena)
(define (pintores base)
  ...)
;;; solucion
; firma: cadena (lista-de simbolo) -> persona
(define (crea-persona nombre actividades)
  (list 'persona nombre actividades))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> (lista-de simbolo)
(define (persona-actividades p)
  (caddr p))

(define personas
  (list (crea-persona "Xul Solar" '(pintura))
        (crea-persona "Ernesto Sábato" '(literatura ciencia))
        (crea-persona "Astor Piazzolla" '(musica))
        (crea-persona "Antonio Berni" '(pintura))
        (crea-persona "Bernardo Houssay" '(ciencia))
        (crea-persona "Mercedes Sosa" '(musica))
        (crea-persona "Clorindo Testa" '(arquitectura pintura))
        (crea-persona "María Elena Walsh" '(literatura musica))))

; La función que se devuelve recibe la actividad y recorre la base. La
; llamada recursiva arma la función del resto de la base y la aplica a
; la misma actividad.
; firma: (lista-de persona) -> (simbolo -> (lista-de cadena))
(define (quienes-hacen base)
  (lambda (actividad)
    (cond ((null? base) '())
          ((member actividad (persona-actividades (car base)))
           (cons (persona-nombre (car base))
                 ((quienes-hacen (cdr base)) actividad)))
          (else ((quienes-hacen (cdr base)) actividad)))))

; firma: (lista-de persona) -> (lista-de cadena)
(define (pintores base)
  ((quienes-hacen base) 'pintura))
;;; alternativa con-auxiliar
; firma: cadena (lista-de simbolo) -> persona
(define (crea-persona nombre actividades)
  (list 'persona nombre actividades))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> (lista-de simbolo)
(define (persona-actividades p)
  (caddr p))

(define personas
  (list (crea-persona "Xul Solar" '(pintura))
        (crea-persona "Ernesto Sábato" '(literatura ciencia))
        (crea-persona "Astor Piazzolla" '(musica))
        (crea-persona "Antonio Berni" '(pintura))
        (crea-persona "Bernardo Houssay" '(ciencia))
        (crea-persona "Mercedes Sosa" '(musica))
        (crea-persona "Clorindo Testa" '(arquitectura pintura))
        (crea-persona "María Elena Walsh" '(literatura musica))))

; Primero, la función de primer orden con los dos datos juntos; después,
; quienes-hacen solo los separa: recibe la base y espera la actividad.
; firma: simbolo (lista-de persona) -> (lista-de cadena)
(define (nombres-con-actividad actividad base)
  (cond ((null? base) '())
        ((member actividad (persona-actividades (car base)))
         (cons (persona-nombre (car base))
               (nombres-con-actividad actividad (cdr base))))
        (else (nombres-con-actividad actividad (cdr base)))))

; firma: (lista-de persona) -> (simbolo -> (lista-de cadena))
(define (quienes-hacen base)
  (lambda (actividad) (nombres-con-actividad actividad base)))

; firma: (lista-de persona) -> (lista-de cadena)
(define (pintores base)
  ((quienes-hacen base) 'pintura))
;;; alternativa con-map
; firma: cadena (lista-de simbolo) -> persona
(define (crea-persona nombre actividades)
  (list 'persona nombre actividades))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> (lista-de simbolo)
(define (persona-actividades p)
  (caddr p))

(define personas
  (list (crea-persona "Xul Solar" '(pintura))
        (crea-persona "Ernesto Sábato" '(literatura ciencia))
        (crea-persona "Astor Piazzolla" '(musica))
        (crea-persona "Antonio Berni" '(pintura))
        (crea-persona "Bernardo Houssay" '(ciencia))
        (crea-persona "Mercedes Sosa" '(musica))
        (crea-persona "Clorindo Testa" '(arquitectura pintura))
        (crea-persona "María Elena Walsh" '(literatura musica))))

; Sin recursión propia: cada persona da una lista con su nombre, o la
; lista vacía, y apply append las junta (como mapeo-aplanado, 5.2).
; firma: (lista-de persona) -> (simbolo -> (lista-de cadena))
(define (quienes-hacen base)
  (lambda (actividad)
    (apply append
           (map (lambda (p)
                  (if (member actividad (persona-actividades p))
                      (list (persona-nombre p))
                      '()))
                base))))

; firma: (lista-de persona) -> (lista-de cadena)
(define (pintores base)
  ((quienes-hacen base) 'pintura))
;;; pruebas
(define orquesta
  (list (crea-persona "Ana" '(violin canto))
        (crea-persona "Beto" '(piano))
        (crea-persona "Ciro" '(canto piano))))

(probar "A: música" ((quienes-hacen personas) 'musica)
        '("Astor Piazzolla" "Mercedes Sosa" "María Elena Walsh"))
(probar "A: literatura" ((quienes-hacen personas) 'literatura)
        '("Ernesto Sábato" "María Elena Walsh"))
(probar "A: una sola persona" ((quienes-hacen personas) 'arquitectura)
        '("Clorindo Testa"))
(probar "A: nadie" ((quienes-hacen personas) 'danza) '())
(probar "A: otra base" ((quienes-hacen orquesta) 'piano) '("Beto" "Ciro"))
(probar "A: otra base, canto" ((quienes-hacen orquesta) 'canto) '("Ana" "Ciro"))
(probar "A: la base vacía" ((quienes-hacen '()) 'pintura) '())
(probar "A: la misma función, dos actividades"
        (let ((de-la-orquesta (quienes-hacen orquesta)))
          (list (de-la-orquesta 'violin) (de-la-orquesta 'bombo)))
        '(("Ana") ()))
(probar "B: pintores" (pintores personas)
        '("Xul Solar" "Antonio Berni" "Clorindo Testa"))
(probar "B: sin pintores" (pintores orquesta) '())
(probar "B: una base de un pintor" (pintores (list (crea-persona "Raquel Forner" '(pintura))))
        '("Raquel Forner"))
