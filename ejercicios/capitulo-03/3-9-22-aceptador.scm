; fuentes: L99-P96, FRSF-guia2-ej32, HtDP2e-ej-230, HtDP2e-ej-476
;;; propuesto
; Un autómata acepta una lista de entradas si, desde su estado inicial,
; la lectura de todas termina en uno de sus estados finales.
; aceptada?: si el autómata de la tabla, con ese estado inicial y esa
; lista de estados finales, acepta las entradas.
; clase-de: la clase de un carácter: letra, digito, guion (para #\_) u
; otro.
; tabla-ada: la tabla de un autómata que lee clases de caracteres y
; acepta los identificadores de Ada: empiezan con una letra, siguen con
; letras y dígitos, y pueden tener guiones bajos, pero no dos seguidos
; ni uno al final. Su estado inicial es inicio, y su único final,
; palabra.
; identificador-ada?: si una cadena es un identificador de Ada.
; (aceptada? circuito 'p '(q) '(m n m)) ; ⇒ #t
; (identificador-ada? "Paso_2") ; ⇒ #t
; (identificador-ada? "paso__2") ; ⇒ #f

; valor-de, estado-siguiente, estado-final (del texto) y pertenece?
; (de la sección 3.2) ya están escritas.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada) tabla 0))

; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Un autómata de tres estados: p es el inicial, y q, el final.
(define circuito
  '(((p m) . q)
    ((q n) . p)
    ((p n) . r)
    ((r o) . q)))

; firma: (tabla-de (lista estado entrada) estado) estado (lista-de estado) (lista-de entrada) -> booleano
(define (aceptada? tabla inicial finales entradas)
  ...)

; firma: caracter -> simbolo
(define (clase-de c)
  ...)

; firma: (tabla-de (lista simbolo simbolo) simbolo)
(define tabla-ada
  '(...))

; firma: cadena -> booleano
(define (identificador-ada? texto)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada) tabla 0))

; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define circuito
  '(((p m) . q)
    ((q n) . p)
    ((p n) . r)
    ((r o) . q)))

; La lectura la hace estado-final; aceptar es preguntar si el estado al
; que llega es uno de los finales. El 0 nunca es final.
; firma: (tabla-de (lista estado entrada) estado) estado (lista-de estado) (lista-de entrada) -> booleano
(define (aceptada? tabla inicial finales entradas)
  (pertenece? (estado-final inicial entradas tabla) finales))

; firma: caracter -> simbolo
(define (clase-de c)
  (cond ((char-alphabetic? c) 'letra)
        ((char-numeric? c) 'digito)
        ((char=? c #\_) 'guion)
        (else 'otro)))

; palabra: se leyó un identificador completo. tras-guion: el último fue
; un guion, y falta una letra o un dígito. Desde inicio solo sale una
; letra; desde tras-guion no sale otro guion.
; firma: (tabla-de (lista simbolo simbolo) simbolo)
(define tabla-ada
  '(((inicio letra) . palabra)
    ((palabra letra) . palabra)
    ((palabra digito) . palabra)
    ((palabra guion) . tras-guion)
    ((tras-guion letra) . palabra)
    ((tras-guion digito) . palabra)))

; Los caracteres pasan a clases con map, y el aceptador lee las clases.
; firma: cadena -> booleano
(define (identificador-ada? texto)
  (aceptada? tabla-ada 'inicio '(palabra) (map clase-de (string->list texto))))
;;; alternativa con-su-propio-recorrido
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada) tabla 0))

(define circuito
  '(((p m) . q)
    ((q n) . p)
    ((p n) . r)
    ((r o) . q)))

; Sin estado-final: el aceptador recorre las entradas con el estado
; actual en el lugar del inicial, y al final pregunta con member, que
; devuelve la cola desde el estado (verdadera) o #f. Al caer en el 0
; deja de leer: de ahí no se sale.
; firma: (tabla-de (lista estado entrada) estado) estado (lista-de estado) (lista-de entrada) -> booleano
(define (aceptada? tabla inicial finales entradas)
  (cond ((equal? inicial 0) #f)
        ((null? entradas) (if (member inicial finales) #t #f))
        (else (aceptada? tabla
                         (estado-siguiente inicial (car entradas) tabla)
                         finales
                         (cdr entradas)))))

; firma: caracter -> simbolo
(define (clase-de c)
  (cond ((char-alphabetic? c) 'letra)
        ((char-numeric? c) 'digito)
        ((char=? c #\_) 'guion)
        (else 'otro)))

; firma: (tabla-de (lista simbolo simbolo) simbolo)
(define tabla-ada
  '(((inicio letra) . palabra)
    ((palabra letra) . palabra)
    ((palabra digito) . palabra)
    ((palabra guion) . tras-guion)
    ((tras-guion letra) . palabra)
    ((tras-guion digito) . palabra)))

; clases: la clase de cada carácter, sin map.
; firma: (lista-de caracter) -> (lista-de simbolo)
(define (clases caracteres)
  (if (null? caracteres)
      '()
      (cons (clase-de (car caracteres)) (clases (cdr caracteres)))))

; firma: cadena -> booleano
(define (identificador-ada? texto)
  (aceptada? tabla-ada 'inicio '(palabra) (clases (string->list texto))))
;;; pruebas
(define risa
  '(((1 #\j) . 2)
    ((2 #\a) . 3)
    ((3 #\j) . 2)))
(probar "la máquina acepta m" (aceptada? circuito 'p '(q) '(m)) #t)
(probar "la máquina acepta m n m" (aceptada? circuito 'p '(q) '(m n m)) #t)
(probar "la máquina acepta n o n m" (aceptada? circuito 'p '(q) '(n o n m)) #t)
(probar "la máquina rechaza m n" (aceptada? circuito 'p '(q) '(m n)) #f)
(probar "la máquina rechaza n m" (aceptada? circuito 'p '(q) '(n m)) #f)
(probar "la máquina rechaza la lista vacía" (aceptada? circuito 'p '(q) '()) #f)
(probar "la lista vacía, si el inicial es final" (aceptada? circuito 'p '(p q) '()) #t)
(probar "otro estado inicial" (aceptada? circuito 'r '(q) '(o)) #t)
(probar "dos finales" (aceptada? risa 1 '(2 3) (string->list "jaj")) #t)
(probar "la risa con un final" (aceptada? risa 1 '(3) (string->list "jaj")) #f)
(probar "la risa" (aceptada? risa 1 '(3) (string->list "jajaja")) #t)
(probar "una letra" (clase-de #\K) 'letra)
(probar "un dígito" (clase-de #\7) 'digito)
(probar "el guion bajo" (clase-de #\_) 'guion)
(probar "otro carácter" (clase-de #\-) 'otro)
(probar "un espacio" (clase-de #\space) 'otro)
(probar "Paso_2" (identificador-ada? "Paso_2") #t)
(probar "una letra sola" (identificador-ada? "x") #t)
(probar "letras y dígitos" (identificador-ada? "Tabla3Final") #t)
(probar "varios guiones separados" (identificador-ada? "a_b_c_1") #t)
(probar "dos guiones seguidos" (identificador-ada? "paso__2") #f)
(probar "un guion al final" (identificador-ada? "paso_") #f)
(probar "un guion al principio" (identificador-ada? "_paso") #f)
(probar "un dígito al principio" (identificador-ada? "2pasos") #f)
(probar "un guion medio" (identificador-ada? "paso-2") #f)
(probar "la cadena vacía" (identificador-ada? "") #f)
(probar "la tabla con el aceptador"
        (aceptada? tabla-ada 'inicio '(palabra) '(letra guion digito))
        #t)
