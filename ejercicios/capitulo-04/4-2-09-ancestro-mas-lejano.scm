; fuentes: HtDP2e-ej-313, COMP210-S03-HW6-1
;;; propuesto
; El árbol de ancestros de 4-2-06, con los mismos nombres. de-ojos-azules?
; ya está escrita: dice si alguien del árbol, la persona de la raíz
; incluida, tiene ojos azules. Escribir, usando solo el constructor, los
; selectores, desconocido y desconocido?:
; - ancestro-de-ojos-azules?: si algún ancestro de la persona (su padre,
;   su madre, sus abuelos...), sin contarla a ella, tiene ojos azules;
;   con desconocido, #f;
; - ancestro-de-mayor-generacion: el par (nombre . generacion) del
;   ancestro conocido más lejano de una persona. La persona es la
;   generación 0, sus padres la 1, sus abuelos la 2. Si no tiene ningún
;   ancestro conocido, es ella misma, con 0. Si los dos lados llegan
;   igual de lejos, se sigue por el lado del padre.
; alejado ya está escrita: suma 1 a la generación de un par.
; (ancestro-de-ojos-azules? lucia)          ; ⇒ #t
; (ancestro-de-mayor-generacion lucia)      ; ⇒ ("Clara" . 3)

(define desconocido '())

; firma: ancestros -> booleano
(define (desconocido? a)
  (null? a))

; firma: cadena natural simbolo ancestros ancestros -> persona
(define (crea-persona nombre nacimiento ojos padre madre)
  (list 'persona nombre nacimiento ojos padre madre))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> natural
(define (persona-nacimiento p)
  (caddr p))

; firma: persona -> simbolo
(define (persona-ojos p)
  (cadddr p))

; firma: persona -> ancestros
(define (persona-padre p)
  (car (cddddr p)))

; firma: persona -> ancestros
(define (persona-madre p)
  (cadr (cddddr p)))

; firma: a -> booleano
(define (persona? x)
  (and (pair? x) (eq? (car x) 'persona)))

; La familia de Lucía, la de 4-2-06.
(define lucia
  (crea-persona "Lucía" 2005 'verde
                (crea-persona "Martín" 1975 'negro
                              (crea-persona "Ernesto" 1948 'azul
                                            desconocido desconocido)
                              desconocido)
                (crea-persona "Sofía" 1978 'miel
                              (crea-persona "Raúl" 1950 'negro
                                            desconocido desconocido)
                              (crea-persona "Elena" 1952 'verde
                                            desconocido
                                            (crea-persona "Clara" 1925 'gris
                                                          desconocido
                                                          desconocido)))))

; Si alguien del árbol, la persona de la raíz incluida, tiene ojos
; azules.
; firma: ancestros -> booleano
(define (de-ojos-azules? a)
  (and (not (desconocido? a))
       (or (eq? (persona-ojos a) 'azul)
           (de-ojos-azules? (persona-padre a))
           (de-ojos-azules? (persona-madre a)))))

; El mismo par, con la generación aumentada en 1.
; firma: (par-de cadena natural) -> (par-de cadena natural)
(define (alejado par)
  (cons (car par) (+ 1 (cdr par))))

; firma: ancestros -> booleano
(define (ancestro-de-ojos-azules? a)
  ...)

; firma: persona -> (par-de cadena natural)
(define (ancestro-de-mayor-generacion p)
  ...)
;;; solucion
(define desconocido '())

; firma: ancestros -> booleano
(define (desconocido? a)
  (null? a))

; firma: cadena natural simbolo ancestros ancestros -> persona
(define (crea-persona nombre nacimiento ojos padre madre)
  (list 'persona nombre nacimiento ojos padre madre))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> natural
(define (persona-nacimiento p)
  (caddr p))

; firma: persona -> simbolo
(define (persona-ojos p)
  (cadddr p))

; firma: persona -> ancestros
(define (persona-padre p)
  (car (cddddr p)))

; firma: persona -> ancestros
(define (persona-madre p)
  (cadr (cddddr p)))

; firma: a -> booleano
(define (persona? x)
  (and (pair? x) (eq? (car x) 'persona)))

; La familia de Lucía, la de 4-2-06.
(define lucia
  (crea-persona "Lucía" 2005 'verde
                (crea-persona "Martín" 1975 'negro
                              (crea-persona "Ernesto" 1948 'azul
                                            desconocido desconocido)
                              desconocido)
                (crea-persona "Sofía" 1978 'miel
                              (crea-persona "Raúl" 1950 'negro
                                            desconocido desconocido)
                              (crea-persona "Elena" 1952 'verde
                                            desconocido
                                            (crea-persona "Clara" 1925 'gris
                                                          desconocido
                                                          desconocido)))))

; Si alguien del árbol, la persona de la raíz incluida, tiene ojos
; azules.
; firma: ancestros -> booleano
(define (de-ojos-azules? a)
  (and (not (desconocido? a))
       (or (eq? (persona-ojos a) 'azul)
           (de-ojos-azules? (persona-padre a))
           (de-ojos-azules? (persona-madre a)))))

; El mismo par, con la generación aumentada en 1.
; firma: (par-de cadena natural) -> (par-de cadena natural)
(define (alejado par)
  (cons (car par) (+ 1 (cdr par))))

; Los ancestros propios son los del árbol del padre y los del árbol de
; la madre, con el padre y la madre incluidos.
; firma: ancestros -> booleano
(define (ancestro-de-ojos-azules? a)
  (and (not (desconocido? a))
       (or (de-ojos-azules? (persona-padre a))
           (de-ojos-azules? (persona-madre a)))))

; Cuántas generaciones conocidas hay por encima de la raíz: es la altura
; del árbol, con -1 para desconocido y 0 para una persona sin ancestros
; conocidos.
; firma: ancestros -> entero
(define (generaciones-arriba a)
  (if (desconocido? a)
      -1
      (+ 1 (max (generaciones-arriba (persona-padre a))
                (generaciones-arriba (persona-madre a))))))

; Se baja por el lado que llega más lejos; con un empate, por el padre.
; firma: persona -> (par-de cadena natural)
(define (ancestro-de-mayor-generacion p)
  (let ((del-padre (generaciones-arriba (persona-padre p)))
        (de-la-madre (generaciones-arriba (persona-madre p))))
    (cond ((and (desconocido? (persona-padre p))
                (desconocido? (persona-madre p)))
           (cons (persona-nombre p) 0))
          ((>= del-padre de-la-madre)
           (alejado (ancestro-de-mayor-generacion (persona-padre p))))
          (else
           (alejado (ancestro-de-mayor-generacion (persona-madre p)))))))
;;; alternativa en-una-pasada
(define desconocido '())

; firma: ancestros -> booleano
(define (desconocido? a)
  (null? a))

; firma: cadena natural simbolo ancestros ancestros -> persona
(define (crea-persona nombre nacimiento ojos padre madre)
  (list 'persona nombre nacimiento ojos padre madre))

; firma: persona -> cadena
(define (persona-nombre p)
  (cadr p))

; firma: persona -> natural
(define (persona-nacimiento p)
  (caddr p))

; firma: persona -> simbolo
(define (persona-ojos p)
  (cadddr p))

; firma: persona -> ancestros
(define (persona-padre p)
  (car (cddddr p)))

; firma: persona -> ancestros
(define (persona-madre p)
  (cadr (cddddr p)))

; firma: a -> booleano
(define (persona? x)
  (and (pair? x) (eq? (car x) 'persona)))

; La familia de Lucía, la de 4-2-06.
(define lucia
  (crea-persona "Lucía" 2005 'verde
                (crea-persona "Martín" 1975 'negro
                              (crea-persona "Ernesto" 1948 'azul
                                            desconocido desconocido)
                              desconocido)
                (crea-persona "Sofía" 1978 'miel
                              (crea-persona "Raúl" 1950 'negro
                                            desconocido desconocido)
                              (crea-persona "Elena" 1952 'verde
                                            desconocido
                                            (crea-persona "Clara" 1925 'gris
                                                          desconocido
                                                          desconocido)))))

; Si alguien del árbol, la persona de la raíz incluida, tiene ojos
; azules.
; firma: ancestros -> booleano
(define (de-ojos-azules? a)
  (and (not (desconocido? a))
       (or (eq? (persona-ojos a) 'azul)
           (de-ojos-azules? (persona-padre a))
           (de-ojos-azules? (persona-madre a)))))

; El mismo par, con la generación aumentada en 1.
; firma: (par-de cadena natural) -> (par-de cadena natural)
(define (alejado par)
  (cons (car par) (+ 1 (cdr par))))

; Si la persona de la raíz tiene ojos azules.
; firma: ancestros -> booleano
(define (raiz-de-ojos-azules? a)
  (and (not (desconocido? a))
       (eq? (persona-ojos a) 'azul)))

; Sin de-ojos-azules?: el padre o la madre tienen ojos azules, o tienen
; algún ancestro que los tiene.
; firma: ancestros -> booleano
(define (ancestro-de-ojos-azules? a)
  (and (not (desconocido? a))
       (or (raiz-de-ojos-azules? (persona-padre a))
           (raiz-de-ojos-azules? (persona-madre a))
           (ancestro-de-ojos-azules? (persona-padre a))
           (ancestro-de-ojos-azules? (persona-madre a)))))

; El más lejano de un árbol de ancestros, o #f si es desconocido.
; firma: ancestros -> (par-de cadena natural) o #f
(define (de-mayor-generacion-o-falso a)
  (if (desconocido? a)
      #f
      (ancestro-de-mayor-generacion a)))

; Una sola pasada: cada lado da su más lejano, y se elige entre los dos.
; firma: persona -> (par-de cadena natural)
(define (ancestro-de-mayor-generacion p)
  (let ((del-padre (de-mayor-generacion-o-falso (persona-padre p)))
        (de-la-madre (de-mayor-generacion-o-falso (persona-madre p))))
    (cond ((and (not del-padre) (not de-la-madre))
           (cons (persona-nombre p) 0))
          ((not de-la-madre) (alejado del-padre))
          ((not del-padre) (alejado de-la-madre))
          ((>= (cdr del-padre) (cdr de-la-madre)) (alejado del-padre))
          (else (alejado de-la-madre)))))
;;; pruebas
(define lucia
  (crea-persona "Lucía" 2005 'verde
                (crea-persona "Martín" 1975 'negro
                              (crea-persona "Ernesto" 1948 'azul
                                            desconocido desconocido)
                              desconocido)
                (crea-persona "Sofía" 1978 'miel
                              (crea-persona "Raúl" 1950 'negro
                                            desconocido desconocido)
                              (crea-persona "Elena" 1952 'verde
                                            desconocido
                                            (crea-persona "Clara" 1925 'gris
                                                          desconocido
                                                          desconocido)))))

(define ernesto
  (crea-persona "Ernesto" 1948 'azul desconocido desconocido))
(define tomas
  (crea-persona "Tomás" 2010 'negro
                (crea-persona "Diego" 1980 'verde desconocido desconocido)
                (crea-persona "Ana" 1982 'negro desconocido desconocido)))
(define ines
  (crea-persona "Inés" 2012 'miel
                (crea-persona "Hugo" 1981 'negro desconocido desconocido)
                (crea-persona "Rosa" 1984 'gris
                              desconocido
                              (crea-persona "Alba" 1958 'azul
                                            desconocido desconocido))))
(probar "azules: la raíz no cuenta"
        (list (de-ojos-azules? ernesto) (ancestro-de-ojos-azules? ernesto))
        '(#t #f))
(probar "azules: desconocido"
        (ancestro-de-ojos-azules? desconocido) #f)
(probar "azules: un abuelo del lado del padre"
        (ancestro-de-ojos-azules? lucia) #t)
(probar "azules: el padre"
        (ancestro-de-ojos-azules? (persona-padre lucia)) #t)
(probar "azules: ninguno en el árbol de Sofía"
        (ancestro-de-ojos-azules? (persona-madre lucia)) #f)
(probar "azules: una bisabuela del lado de la madre"
        (ancestro-de-ojos-azules? ines) #t)
(probar "azules: ninguno"
        (ancestro-de-ojos-azules? tomas) #f)
(probar "lejano: sin ancestros conocidos, la persona misma"
        (ancestro-de-mayor-generacion ernesto) '("Ernesto" . 0))
(probar "lejano: la familia de Lucía"
        (ancestro-de-mayor-generacion lucia) '("Clara" . 3))
(probar "lejano: el árbol de Martín, un solo lado"
        (ancestro-de-mayor-generacion (persona-padre lucia)) '("Ernesto" . 1))
(probar "lejano: el árbol de Sofía, por el lado de la madre"
        (ancestro-de-mayor-generacion (persona-madre lucia)) '("Clara" . 2))
(probar "lejano: con un empate, el del lado del padre"
        (ancestro-de-mayor-generacion tomas) '("Diego" . 1))
(probar "lejano: la madre llega más lejos"
        (ancestro-de-mayor-generacion ines) '("Alba" . 2))
(define desconocido 'nadie)
(define (desconocido? a)
  (eq? a 'nadie))
(define martin
  (crea-persona "Martín" 1975 'negro
                (crea-persona "Ernesto" 1948 'azul desconocido desconocido)
                desconocido))
(probar "con nadie: el árbol se escribe distinto"
        martin
        '(persona "Martín" 1975 negro
                  (persona "Ernesto" 1948 azul nadie nadie)
                  nadie))
(probar "con nadie: azules"
        (list (ancestro-de-ojos-azules? martin)
              (ancestro-de-ojos-azules? (persona-padre martin)))
        '(#t #f))
(probar "con nadie: el más lejano"
        (list (ancestro-de-mayor-generacion martin)
              (ancestro-de-mayor-generacion (persona-padre martin)))
        '(("Ernesto" . 1) ("Ernesto" . 0)))
