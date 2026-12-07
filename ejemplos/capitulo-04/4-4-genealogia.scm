; fuentes: COMP210-S03-Lab06, HtDP2e-mp-19.2, HtDP2e-ej-315
; Un árbol genealógico de descendientes: cada persona tiene la lista de
; sus hijos, que es un bosque de personas. Las funciones van de a pares:
; una para una persona y otra para una lista de personas.

; Una persona: nombre, nacimiento, color de ojos y la lista de sus hijos.
; firma: cadena natural simbolo (lista-de persona) -> persona
(define (crea-persona nombre nacimiento ojos hijos)
  (list 'persona nombre nacimiento ojos hijos))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> natural
(define (persona-nacimiento p)
  (caddr p))

; firma: persona -> simbolo
(define (persona-ojos p)
  (cadddr p))

; firma: persona -> (lista-de persona)
(define (persona-hijos p)
  (car (cddddr p)))

; firma: a -> booleano
(define (persona? x)
  (and (pair? x) (eq? (car x) 'persona)))

; Ana, sus tres hijos, y los hijos de los hijos.
(define ana
  (crea-persona "Ana" 1950 'marron
                (list (crea-persona "Beto" 1972 'marron
                                    (list (crea-persona "Dora" 1998 'azul '())
                                          (crea-persona "Ezequiel" 2001 'marron '())))
                      (crea-persona "Carla" 1975 'verde
                                    (list (crea-persona "Facundo" 2000 'negro
                                                        (list (crea-persona "Gala" 2024 'marron '())))))
                      (crea-persona "Hugo" 1981 'negro '()))))

(persona-nombre ana)                   ; ⇒ "Ana"
(length (persona-hijos ana))           ; ⇒ 3
(persona-nombre (car (persona-hijos ana))) ; ⇒ "Beto"
(persona? ana)                         ; ⇒ #t

; Cuántas personas hay en el árbol de p, p incluida.
; firma: persona -> natural
(define (cantidad-personas p)
  (+ 1 (cantidad-personas-lista (persona-hijos p))))

; firma: (lista-de persona) -> natural
(define (cantidad-personas-lista lp)
  (if (null? lp)
      0
      (+ (cantidad-personas (car lp))
         (cantidad-personas-lista (cdr lp)))))

(cantidad-personas ana)                ; ⇒ 8
(- (cantidad-personas ana) 1)          ; ⇒ 7
(cantidad-personas (cadr (persona-hijos ana))) ; ⇒ 3

; Cuántas generaciones hay, contando la de p: los niveles del árbol. Una
; lista sin personas tiene 0 generaciones.
; firma: persona -> natural
(define (generaciones p)
  (+ 1 (generaciones-lista (persona-hijos p))))

; firma: (lista-de persona) -> natural
(define (generaciones-lista lp)
  (if (null? lp)
      0
      (max (generaciones (car lp))
           (generaciones-lista (cdr lp)))))

(generaciones ana)                     ; ⇒ 4
(generaciones (car (persona-hijos ana))) ; ⇒ 2
(generaciones (crea-persona "Iris" 2020 'gris '())) ; ⇒ 1

; Los ojos claros: azules, verdes o grises.
; firma: simbolo -> booleano
(define (claro? color)
  (or (eq? color 'azul)
      (eq? color 'verde)
      (eq? color 'gris)))

; ¿Tiene ojos claros alguien del árbol de p?
; firma: persona -> booleano
(define (alguno-de-ojos-claros? p)
  (or (claro? (persona-ojos p))
      (alguno-de-ojos-claros-lista? (persona-hijos p))))

; firma: (lista-de persona) -> booleano
(define (alguno-de-ojos-claros-lista? lp)
  (and (not (null? lp))
       (or (alguno-de-ojos-claros? (car lp))
           (alguno-de-ojos-claros-lista? (cdr lp)))))

(alguno-de-ojos-claros? ana)           ; ⇒ #t
(alguno-de-ojos-claros? (car (persona-hijos ana))) ; ⇒ #t
(alguno-de-ojos-claros? (caddr (persona-hijos ana))) ; ⇒ #f
(alguno-de-ojos-claros-lista? '())     ; ⇒ #f

; La edad promedio de las personas de un bosque genealógico: la suma de
; las edades dividida por la cantidad de personas. Una función más por
; cada clase de dato: la suma necesita su propio par.
; firma: persona natural -> natural
(define (suma-de-edades p periodo-actual)
  (+ (- periodo-actual (persona-nacimiento p))
     (suma-de-edades-lista (persona-hijos p) periodo-actual)))

; firma: (lista-de persona) natural -> natural
(define (suma-de-edades-lista lp periodo-actual)
  (if (null? lp)
      0
      (+ (suma-de-edades (car lp) periodo-actual)
         (suma-de-edades-lista (cdr lp) periodo-actual))))

; firma: (lista-de persona) natural -> numero
(define (edad-promedio lp periodo-actual)
  (/ (suma-de-edades-lista lp periodo-actual)
     (cantidad-personas-lista lp)))

(suma-de-edades-lista (persona-hijos ana) 2026) ; ⇒ 231
(cantidad-personas-lista (persona-hijos ana)) ; ⇒ 7
(edad-promedio (persona-hijos ana) 2026) ; ⇒ 33
(edad-promedio (list ana) 2026)        ; ⇒ 307/8
