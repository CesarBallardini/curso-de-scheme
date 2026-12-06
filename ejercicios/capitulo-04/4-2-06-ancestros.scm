; fuentes: HtDP2e-ej-310, COMP210-S03-HW5-1, HtDP2e-ej-312, HtDP2e-ej-311
;;; propuesto
; Un árbol de ancestros es desconocido, o una persona con su nombre, el
; año de nacimiento, el color de ojos, y los árboles de ancestros de su
; padre y de su madre. El año se llama nacimiento en el código: la eñe
; no puede ir en un nombre. Escribir, usando solo el constructor, los
; selectores, desconocido y desconocido?:
; - cantidad-personas: cuántas personas conocidas tiene el árbol;
; - cantidad-con-desconocidos: cuántos lugares tiene, contando también
;   cada desconocido;
; - colores-de-ojos: los colores de ojos de todas las personas, con
;   repetidos: primero el de la persona, después los del árbol del padre
;   y al final los del árbol de la madre;
; - edad-promedio: la edad promedio de las personas del árbol, dado el
;   año actual; el árbol tiene al menos una persona.
; (cantidad-personas lucia)          ; ⇒ 7
; (edad-promedio lucia 2026)         ; ⇒ 449/7

; El ancestro que no se conoce.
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

; La familia de Lucía: siete personas conocidas.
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

; firma: ancestros -> natural
(define (cantidad-personas a)
  ...)

; firma: ancestros -> natural
(define (cantidad-con-desconocidos a)
  ...)

; firma: ancestros -> (lista-de simbolo)
(define (colores-de-ojos a)
  ...)

; firma: ancestros natural -> numero
(define (edad-promedio a periodo-actual)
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

; firma: ancestros -> natural
(define (cantidad-personas a)
  (if (desconocido? a)
      0
      (+ 1
         (cantidad-personas (persona-padre a))
         (cantidad-personas (persona-madre a)))))

; Un desconocido también ocupa un lugar.
; firma: ancestros -> natural
(define (cantidad-con-desconocidos a)
  (if (desconocido? a)
      1
      (+ 1
         (cantidad-con-desconocidos (persona-padre a))
         (cantidad-con-desconocidos (persona-madre a)))))

; firma: ancestros -> (lista-de simbolo)
(define (colores-de-ojos a)
  (if (desconocido? a)
      '()
      (cons (persona-ojos a)
            (append (colores-de-ojos (persona-padre a))
                    (colores-de-ojos (persona-madre a))))))

; La suma de las edades de todas las personas del árbol.
; firma: ancestros natural -> natural
(define (suma-de-edades a periodo-actual)
  (if (desconocido? a)
      0
      (+ (- periodo-actual (persona-nacimiento a))
         (suma-de-edades (persona-padre a) periodo-actual)
         (suma-de-edades (persona-madre a) periodo-actual))))

; firma: ancestros natural -> numero
(define (edad-promedio a periodo-actual)
  (/ (suma-de-edades a periodo-actual)
     (cantidad-personas a)))
;;; alternativa formula-y-acumulador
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

; firma: ancestros -> natural
(define (cantidad-personas a)
  (if (desconocido? a)
      0
      (+ 1
         (cantidad-personas (persona-padre a))
         (cantidad-personas (persona-madre a)))))

; Cada persona tiene dos lugares para sus padres; todos, salvo el de la
; persona de la raíz, los ocupa otra persona, y los demás son
; desconocidos: n personas dejan n + 1 desconocidos.
; firma: ancestros -> natural
(define (cantidad-con-desconocidos a)
  (+ 1 (* 2 (cantidad-personas a))))

; Los colores del árbol puestos delante de la lista resto, sin append:
; primero se junta el árbol de la madre sobre resto, después el del
; padre sobre lo que quedó, y al final la persona va adelante.
; firma: ancestros (lista-de simbolo) -> (lista-de simbolo)
(define (colores-sobre a resto)
  (if (desconocido? a)
      resto
      (cons (persona-ojos a)
            (colores-sobre (persona-padre a)
                           (colores-sobre (persona-madre a) resto)))))

; firma: ancestros -> (lista-de simbolo)
(define (colores-de-ojos a)
  (colores-sobre a '()))

; firma: ancestros -> natural
(define (suma-de-nacimientos a)
  (if (desconocido? a)
      0
      (+ (persona-nacimiento a)
         (suma-de-nacimientos (persona-padre a))
         (suma-de-nacimientos (persona-madre a)))))

; El promedio de las edades es el año actual menos el promedio de los
; nacimientos.
; firma: ancestros natural -> numero
(define (edad-promedio a periodo-actual)
  (- periodo-actual
     (/ (suma-de-nacimientos a) (cantidad-personas a))))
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
(probar "personas: desconocido"
        (cantidad-personas desconocido) 0)
(probar "personas: una sola"
        (cantidad-personas ernesto) 1)
(probar "personas: la familia de Lucía"
        (cantidad-personas lucia) 7)
(probar "personas: solo el árbol de Sofía"
        (cantidad-personas (persona-madre lucia)) 4)
(probar "lugares: desconocido"
        (cantidad-con-desconocidos desconocido) 1)
(probar "lugares: una persona sola y sus dos padres desconocidos"
        (cantidad-con-desconocidos ernesto) 3)
(probar "lugares: la familia de Lucía"
        (cantidad-con-desconocidos lucia) 15)
(probar "lugares: el árbol de Martín"
        (cantidad-con-desconocidos (persona-padre lucia)) 5)
(probar "ojos: desconocido"
        (colores-de-ojos desconocido) '())
(probar "ojos: una sola persona"
        (colores-de-ojos ernesto) '(azul))
(probar "ojos: la familia de Lucía, con repetidos"
        (colores-de-ojos lucia)
        '(verde negro azul miel negro verde gris))
(probar "ojos: el árbol de Sofía"
        (colores-de-ojos (persona-madre lucia))
        '(miel negro verde gris))
(probar "edad: una sola persona"
        (edad-promedio ernesto 2026) 78)
(probar "edad: la familia de Lucía da un racional"
        (edad-promedio lucia 2026) 449/7)
(probar "edad: el árbol de Martín"
        (edad-promedio (persona-padre lucia) 2026) 129/2)
(probar "edad: otro año actual"
        (edad-promedio (persona-madre lucia) 2030) 315/4)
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
(probar "con nadie: personas y lugares"
        (list (cantidad-personas martin) (cantidad-con-desconocidos martin))
        '(2 5))
(probar "con nadie: ojos y edad"
        (list (colores-de-ojos martin) (edad-promedio martin 2026))
        '((negro azul) 129/2))
