; fuentes: UA06-C3-E5
;;; propuesto
; Un autómata revisa que un número romano del 1 al 99 esté bien escrito.
; El número es una lista de símbolos en minúscula, como en el ejercicio
; 3-7-31: (x l i x) es 49. Las decenas van primero (hasta tres x; l con
; hasta tres x después; o xl, xc), y después las unidades, con el mismo
; patrón y los símbolos i, v y x en lugar de x, l y c.
; En los nombres de los estados, quedan-2-x dice que todavía se pueden
; poner dos x más; una-x, que se leyó una sola x, que todavía puede
; restar (xl, xc). Lo mismo con las i.
; transiciones-de-decenas, ya escrita, tiene las filas de las decenas y
; las que pasan a las unidades.
; transiciones-de-unidades: las filas que faltan, las de las unidades,
; copiando las de las decenas con i, v y x en lugar de x, l y c.
; finales-romanos: los estados en que un número puede terminar.
; romano-valido?: si la lista es un número romano bien escrito, del 1 al
; 99, con el aceptador aceptada?.
; valor-si-bien-escrito: el valor del número, con valor-romano de 3-7-31,
; o #f si no está bien escrito.
; Ya están escritas: valor-de, estado-siguiente y estado-final (ejemplo
; 3-9-automata), pertenece? (sección 3.2), aceptada? (ejercicio 3-9-22),
; y valor-de-simbolo, romano-desde y valor-romano (ejercicio 3-7-31).
; (romano-valido? '(x l i x)) ; ⇒ #t
; (romano-valido? '(i i i i)) ; ⇒ #f
; (valor-si-bien-escrito '(x c i x)) ; ⇒ 99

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

; aceptada?: si las entradas llevan al autómata desde inicial hasta uno
; de los estados finales.
; firma: (tabla-de (lista estado entrada) estado) estado (lista-de estado) (lista-de entrada) -> booleano
(define (aceptada? tabla inicial finales entradas)
  (pertenece? (estado-final inicial entradas tabla) finales))

; firma: simbolo -> natural
(define (valor-de-simbolo s)
  (case s
    ((i) 1)
    ((v) 5)
    ((x) 10)
    ((l) 50)
    ((c) 100)
    ((d) 500)
    ((m) 1000)
    (else 0)))

; firma: (lista-de simbolo) entero -> entero
(define (romano-desde l total)
  (cond ((null? l) total)
        ((and (not (null? (cdr l)))
              (< (valor-de-simbolo (car l)) (valor-de-simbolo (car (cdr l)))))
         (romano-desde (cdr l) (- total (valor-de-simbolo (car l)))))
        (else (romano-desde (cdr l) (+ total (valor-de-simbolo (car l)))))))

; firma: (lista-de simbolo) -> natural
(define (valor-romano l)
  (romano-desde l 0))

(define transiciones-de-decenas
  '(((inicio x) . una-x)
    ((inicio l) . quedan-3-x)
    ((una-x x) . quedan-1-x)
    ((una-x l) . quedan-0-x)
    ((una-x c) . quedan-0-x)
    ((quedan-3-x x) . quedan-2-x)
    ((quedan-2-x x) . quedan-1-x)
    ((quedan-1-x x) . quedan-0-x)
    ; Las unidades empiezan con una i o con una v, desde el inicio o
    ; desde cualquier estado de las decenas.
    ((inicio i) . una-i)          ((inicio v) . quedan-3-i)
    ((una-x i) . una-i)           ((una-x v) . quedan-3-i)
    ((quedan-3-x i) . una-i)      ((quedan-3-x v) . quedan-3-i)
    ((quedan-2-x i) . una-i)      ((quedan-2-x v) . quedan-3-i)
    ((quedan-1-x i) . una-i)      ((quedan-1-x v) . quedan-3-i)
    ((quedan-0-x i) . una-i)      ((quedan-0-x v) . quedan-3-i)))

(define transiciones-de-unidades
  '(...))

(define romanos (append transiciones-de-decenas transiciones-de-unidades))

(define finales-romanos
  '(...))

; firma: (lista-de simbolo) -> booleano
(define (romano-valido? numero)
  ...)

; firma: (lista-de simbolo) -> natural o #f
(define (valor-si-bien-escrito numero)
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

; firma: (tabla-de (lista estado entrada) estado) estado (lista-de estado) (lista-de entrada) -> booleano
(define (aceptada? tabla inicial finales entradas)
  (pertenece? (estado-final inicial entradas tabla) finales))

; firma: simbolo -> natural
(define (valor-de-simbolo s)
  (case s
    ((i) 1)
    ((v) 5)
    ((x) 10)
    ((l) 50)
    ((c) 100)
    ((d) 500)
    ((m) 1000)
    (else 0)))

; firma: (lista-de simbolo) entero -> entero
(define (romano-desde l total)
  (cond ((null? l) total)
        ((and (not (null? (cdr l)))
              (< (valor-de-simbolo (car l)) (valor-de-simbolo (car (cdr l)))))
         (romano-desde (cdr l) (- total (valor-de-simbolo (car l)))))
        (else (romano-desde (cdr l) (+ total (valor-de-simbolo (car l)))))))

; firma: (lista-de simbolo) -> natural
(define (valor-romano l)
  (romano-desde l 0))

(define transiciones-de-decenas
  '(((inicio x) . una-x)
    ((inicio l) . quedan-3-x)
    ((una-x x) . quedan-1-x)
    ((una-x l) . quedan-0-x)
    ((una-x c) . quedan-0-x)
    ((quedan-3-x x) . quedan-2-x)
    ((quedan-2-x x) . quedan-1-x)
    ((quedan-1-x x) . quedan-0-x)
    ((inicio i) . una-i)          ((inicio v) . quedan-3-i)
    ((una-x i) . una-i)           ((una-x v) . quedan-3-i)
    ((quedan-3-x i) . una-i)      ((quedan-3-x v) . quedan-3-i)
    ((quedan-2-x i) . una-i)      ((quedan-2-x v) . quedan-3-i)
    ((quedan-1-x i) . una-i)      ((quedan-1-x v) . quedan-3-i)
    ((quedan-0-x i) . una-i)      ((quedan-0-x v) . quedan-3-i)))

; Las seis filas de las decenas que no pasan a las unidades, con i, v y
; x en lugar de x, l y c. Después de las unidades no viene nada más.
(define transiciones-de-unidades
  '(((una-i i) . quedan-1-i)
    ((una-i v) . quedan-0-i)
    ((una-i x) . quedan-0-i)
    ((quedan-3-i i) . quedan-2-i)
    ((quedan-2-i i) . quedan-1-i)
    ((quedan-1-i i) . quedan-0-i)))

(define romanos (append transiciones-de-decenas transiciones-de-unidades))

; Todos los estados menos el inicio: la lista vacía no es un número.
(define finales-romanos
  '(una-x quedan-3-x quedan-2-x quedan-1-x quedan-0-x
    una-i quedan-3-i quedan-2-i quedan-1-i quedan-0-i))

; firma: (lista-de simbolo) -> booleano
(define (romano-valido? numero)
  (aceptada? romanos 'inicio finales-romanos numero))

; firma: (lista-de simbolo) -> natural o #f
(define (valor-si-bien-escrito numero)
  (if (romano-valido? numero)
      (valor-romano numero)
      #f))
;;; alternativa hasta-3999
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

; firma: (tabla-de (lista estado entrada) estado) estado (lista-de estado) (lista-de entrada) -> booleano
(define (aceptada? tabla inicial finales entradas)
  (pertenece? (estado-final inicial entradas tabla) finales))

; firma: simbolo -> natural
(define (valor-de-simbolo s)
  (case s
    ((i) 1)
    ((v) 5)
    ((x) 10)
    ((l) 50)
    ((c) 100)
    ((d) 500)
    ((m) 1000)
    (else 0)))

; firma: (lista-de simbolo) entero -> entero
(define (romano-desde l total)
  (cond ((null? l) total)
        ((and (not (null? (cdr l)))
              (< (valor-de-simbolo (car l)) (valor-de-simbolo (car (cdr l)))))
         (romano-desde (cdr l) (- total (valor-de-simbolo (car l)))))
        (else (romano-desde (cdr l) (+ total (valor-de-simbolo (car l)))))))

; firma: (lista-de simbolo) -> natural
(define (valor-romano l)
  (romano-desde l 0))

; La tabla se genera. Un estado de una cifra es una lista
; (cifra primero) o (cifra k): (decenas 2) es quedan-2-x.
; estados-de-cifra: los cinco estados de una cifra.
; firma: simbolo -> (lista-de estado)
(define (estados-de-cifra cifra)
  (list (list cifra 'primero) (list cifra 3) (list cifra 2) (list cifra 1) (list cifra 0)))

; filas-de-cifra: las seis filas de dentro de una cifra escrita con los
; símbolos uno, cinco y diez.
; firma: simbolo simbolo simbolo simbolo -> (tabla-de (lista estado simbolo) estado)
(define (filas-de-cifra cifra uno cinco diez)
  (list (cons (list (list cifra 'primero) uno) (list cifra 1))
        (cons (list (list cifra 'primero) cinco) (list cifra 0))
        (cons (list (list cifra 'primero) diez) (list cifra 0))
        (cons (list (list cifra 3) uno) (list cifra 2))
        (cons (list (list cifra 2) uno) (list cifra 1))
        (cons (list (list cifra 1) uno) (list cifra 0))))

; entradas-a-cifra: las dos filas que entran a la cifra desde cada uno
; de los estados anteriores: con uno y con cinco.
; firma: (lista-de estado) simbolo simbolo simbolo -> (tabla-de (lista estado simbolo) estado)
(define (entradas-a-cifra anteriores cifra uno cinco)
  (if (null? anteriores)
      '()
      (cons (cons (list (car anteriores) uno) (list cifra 'primero))
            (cons (cons (list (car anteriores) cinco) (list cifra 3))
                  (entradas-a-cifra (cdr anteriores) cifra uno cinco)))))

; Los miles son solo m, mm o mmm.
(define estados-de-miles '((miles 2) (miles 1) (miles 0)))

(define filas-de-miles
  '(((inicio m) . (miles 2))
    (((miles 2) m) . (miles 1))
    (((miles 1) m) . (miles 0))))

(define antes-de-centenas (cons 'inicio estados-de-miles))
(define antes-de-decenas (append antes-de-centenas (estados-de-cifra 'centenas)))
(define antes-de-unidades (append antes-de-decenas (estados-de-cifra 'decenas)))

(define romanos
  (append filas-de-miles
          (entradas-a-cifra antes-de-centenas 'centenas 'c 'd)
          (filas-de-cifra 'centenas 'c 'd 'm)
          (entradas-a-cifra antes-de-decenas 'decenas 'x 'l)
          (filas-de-cifra 'decenas 'x 'l 'c)
          (entradas-a-cifra antes-de-unidades 'unidades 'i 'v)
          (filas-de-cifra 'unidades 'i 'v 'x)))

; Todos los estados menos el inicio.
(define finales-romanos
  (append (cdr antes-de-unidades) (estados-de-cifra 'unidades)))

; firma: (lista-de simbolo) -> booleano
(define (romano-valido? numero)
  (aceptada? romanos 'inicio finales-romanos numero))

; firma: (lista-de simbolo) -> natural o #f
(define (valor-si-bien-escrito numero)
  (if (romano-valido? numero)
      (valor-romano numero)
      #f))
;;; pruebas
(probar "uno" (romano-valido? '(i)) #t)
(probar "cuatro" (romano-valido? '(i v)) #t)
(probar "nueve" (romano-valido? '(i x)) #t)
(probar "ocho" (romano-valido? '(v i i i)) #t)
(probar "diecinueve" (romano-valido? '(x i x)) #t)
(probar "treinta y nueve" (romano-valido? '(x x x i x)) #t)
(probar "cuarenta y nueve" (romano-valido? '(x l i x)) #t)
(probar "cincuenta" (romano-valido? '(l)) #t)
(probar "ochenta y ocho" (romano-valido? '(l x x x v i i i)) #t)
(probar "noventa y nueve" (romano-valido? '(x c i x)) #t)
(probar "la lista vacía" (romano-valido? '()) #f)
(probar "cuatro unos" (romano-valido? '(i i i i)) #f)
(probar "cuatro x" (romano-valido? '(x x x x)) #f)
(probar "dos v" (romano-valido? '(v v)) #f)
(probar "dos l" (romano-valido? '(l l)) #f)
(probar "i solo resta a v y a x" (romano-valido? '(i l)) #f)
(probar "i no resta a c" (romano-valido? '(i c)) #f)
(probar "v no resta" (romano-valido? '(v x)) #f)
(probar "nada después de iv" (romano-valido? '(i v i)) #f)
(probar "nada después de ix" (romano-valido? '(i x i)) #f)
(probar "una x después de xl" (romano-valido? '(x l x)) #f)
(probar "una resta después de dos i" (romano-valido? '(i i v)) #f)
(probar "un símbolo que no es romano" (romano-valido? '(x a)) #f)
(probar "el valor de uno bien escrito" (valor-si-bien-escrito '(x c i x)) 99)
(probar "el valor de otro" (valor-si-bien-escrito '(x l i v)) 44)
(probar "uno mal escrito no tiene valor" (valor-si-bien-escrito '(i i i i)) #f)
(probar "otro mal escrito" (valor-si-bien-escrito '(i c)) #f)
