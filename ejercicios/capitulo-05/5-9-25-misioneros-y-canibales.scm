; fuentes: HtDP1e-ext-16, COMP210-S03-HW10, CS017-F07-HW8
;;; propuesto
; El acertijo del ejercicio 4-7-13, con n misioneros, n caníbales y un
; bote de b lugares. Un estado es el del ejercicio 4-7-13: cuántos
; misioneros y caníbales hay en la orilla izquierda, y en qué orilla
; está el bote (izq o der). Escribir:
; A. viajes: los pares (misioneros . canibales) que puede llevar el
;    bote, al menos uno y a lo sumo b, generados con mapeo-aplanado e
;    intervalo y filtrados, con los misioneros de menor a mayor y,
;    para cada cantidad de misioneros, los caníbales de menor a mayor.
; B. estados-siguientes: recibe n y b y devuelve una función: la que
;    lleva un estado a la lista de los estados a los que se pasa con un
;    viaje del bote, quitando con filtrar los que no son válidos (una
;    cantidad fuera de 0 a n, o una orilla con misioneros en minoría).
; C. soluciones-mas-cortas: la búsqueda por niveles, para cualquier
;    acertijo. Recibe el estado inicial, la función de los siguientes y
;    el predicado final?, y devuelve todos los caminos (listas de
;    estados, del inicial al final) con la menor cantidad de pasos; la
;    lista vacía si no hay ninguno. Un estado alcanzado en un nivel
;    anterior no se vuelve a visitar.
; D. travesias: las soluciones del acertijo de n y n con bote de b.
; Las pruebas llegan a n = 4 (a lo sumo 32 soluciones).
; (viajes 2) ; ⇒ ((0 . 1) (0 . 2) (1 . 0) (1 . 1) (2 . 0))
; (length (travesias 3 2)) ; ⇒ 4, de 11 viajes cada una

; Del ejercicio 4-7-13.
; firma: natural natural simbolo -> estado
(define (crea-estado m c bote)
  (list m c bote))

; firma: estado -> natural
(define (estado-misioneros e)
  (car e))

; firma: estado -> natural
(define (estado-canibales e)
  (cadr e))

; firma: estado -> simbolo
(define (estado-bote e)
  (caddr e))

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: natural -> (lista-de (natural . natural))
(define (viajes b)
  ...)

; firma: natural natural -> (estado -> (lista-de estado))
(define (estados-siguientes n b)
  ...)

; firma: a (a -> (lista-de a)) (a -> booleano) -> (lista-de (lista-de a))
(define (soluciones-mas-cortas inicial siguientes final?)
  ...)

; firma: natural natural -> (lista-de (lista-de estado))
(define (travesias n b)
  ...)
;;; solucion
; firma: natural natural simbolo -> estado
(define (crea-estado m c bote)
  (list m c bote))

; firma: estado -> natural
(define (estado-misioneros e)
  (car e))

; firma: estado -> natural
(define (estado-canibales e)
  (cadr e))

; firma: estado -> simbolo
(define (estado-bote e)
  (caddr e))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Generar todos los pares de 0 a b y probar que lleven de 1 a b.
; firma: natural -> (lista-de (natural . natural))
(define (viajes b)
  (filtrar (lambda (v) (<= 1 (+ (car v) (cdr v)) b))
           (mapeo-aplanado (lambda (m)
                             (map (lambda (c) (cons m c)) (intervalo 0 b)))
                           (intervalo 0 b))))

; orilla-segura?: sin misioneros, o con tantos como caníbales o más.
; firma: entero entero -> booleano
(define (orilla-segura? m c)
  (or (= m 0) (>= m c)))

; Cada viaje resta de la orilla izquierda si el bote sale de ella, y
; suma si vuelve: el signo depende de dónde está el bote.
; firma: natural natural -> (estado -> (lista-de estado))
(define (estados-siguientes n b)
  (lambda (e)
    (let ((signo (if (eq? (estado-bote e) 'izq) -1 1))
          (otra-orilla (if (eq? (estado-bote e) 'izq) 'der 'izq)))
      (filtrar (lambda (s)
                 (let ((m (estado-misioneros s))
                       (c (estado-canibales s)))
                   (and (<= 0 m n)
                        (<= 0 c n)
                        (orilla-segura? m c)
                        (orilla-segura? (- n m) (- n c)))))
               (map (lambda (v)
                      (crea-estado (+ (estado-misioneros e) (* signo (car v)))
                                   (+ (estado-canibales e) (* signo (cdr v)))
                                   otra-orilla))
                    (viajes b))))))

; Un nivel es la lista de los caminos de la misma cantidad de pasos,
; cada uno al revés (el último estado adelante). Si alguno llega, esos
; son las soluciones. Si no, cada camino se extiende con los siguientes
; de su último estado que no se vieron en un nivel anterior.
; firma: a (a -> (lista-de a)) (a -> booleano) -> (lista-de (lista-de a))
(define (soluciones-mas-cortas inicial siguientes final?)
  (let buscar ((nivel (list (list inicial)))
               (vistos (list inicial)))
    (let ((llegados (filtrar (lambda (camino) (final? (car camino))) nivel)))
      (cond ((not (null? llegados)) (map reverse llegados))
            ((null? nivel) '())
            (else
             (let ((proximo
                    (mapeo-aplanado
                     (lambda (camino)
                       (map (lambda (e) (cons e camino))
                            (filtrar (lambda (e) (not (member e vistos)))
                                     (siguientes (car camino)))))
                     nivel)))
               (buscar proximo (append (map car proximo) vistos))))))))

; firma: natural natural -> (lista-de (lista-de estado))
(define (travesias n b)
  (soluciones-mas-cortas (crea-estado n n 'izq)
                         (estados-siguientes n b)
                         (lambda (e) (equal? e (crea-estado 0 0 'der)))))
;;; alternativa sin-repetir-en-el-camino
; Como en el ejercicio 4-7-13, cada camino solo evita sus propios
; estados, sin la lista de los vistos en los niveles anteriores. Da las
; mismas soluciones, porque un camino más corto nunca repite un estado,
; pero los niveles son más largos. Los viajes se generan sin filtrar:
; para m misioneros, los caníbales van de 0 a b - m.
; firma: natural natural simbolo -> estado
(define (crea-estado m c bote)
  (list m c bote))

; firma: estado -> natural
(define (estado-misioneros e)
  (car e))

; firma: estado -> natural
(define (estado-canibales e)
  (cadr e))

; firma: estado -> simbolo
(define (estado-bote e)
  (caddr e))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; El par (0 . 0) es el único que lleva menos de uno: se lo saltea
; empezando los caníbales en 1 cuando no hay misioneros.
; firma: natural -> (lista-de (natural . natural))
(define (viajes b)
  (mapeo-aplanado (lambda (m)
                    (map (lambda (c) (cons m c))
                         (intervalo (if (= m 0) 1 0) (- b m))))
                  (intervalo 0 b)))

; firma: entero entero -> booleano
(define (orilla-segura? m c)
  (or (= m 0) (>= m c)))

; firma: natural natural -> (estado -> (lista-de estado))
(define (estados-siguientes n b)
  (lambda (e)
    (let ((signo (if (eq? (estado-bote e) 'izq) -1 1))
          (otra-orilla (if (eq? (estado-bote e) 'izq) 'der 'izq)))
      (filtrar (lambda (s)
                 (let ((m (estado-misioneros s))
                       (c (estado-canibales s)))
                   (and (<= 0 m n)
                        (<= 0 c n)
                        (orilla-segura? m c)
                        (orilla-segura? (- n m) (- n c)))))
               (map (lambda (v)
                      (crea-estado (+ (estado-misioneros e) (* signo (car v)))
                                   (+ (estado-canibales e) (* signo (cdr v)))
                                   otra-orilla))
                    (viajes b))))))

; firma: a (a -> (lista-de a)) (a -> booleano) -> (lista-de (lista-de a))
(define (soluciones-mas-cortas inicial siguientes final?)
  (let buscar ((nivel (list (list inicial))))
    (let ((llegados (filtrar (lambda (camino) (final? (car camino))) nivel)))
      (cond ((not (null? llegados)) (map reverse llegados))
            ((null? nivel) '())
            (else
             (buscar (mapeo-aplanado
                      (lambda (camino)
                        (map (lambda (e) (cons e camino))
                             (filtrar (lambda (e) (not (member e camino)))
                                      (siguientes (car camino)))))
                      nivel)))))))

; firma: natural natural -> (lista-de (lista-de estado))
(define (travesias n b)
  (soluciones-mas-cortas (crea-estado n n 'izq)
                         (estados-siguientes n b)
                         (lambda (e) (equal? e (crea-estado 0 0 'der)))))
;;; pruebas
(probar "viajes: bote de 1" (viajes 1) '((0 . 1) (1 . 0)))
(probar "viajes: bote de 2" (viajes 2) '((0 . 1) (0 . 2) (1 . 0) (1 . 1) (2 . 0)))
(probar "viajes: bote de 3, cuántos" (length (viajes 3)) 9)
(probar "siguientes: desde el inicio"
        ((estados-siguientes 3 2) '(3 3 izq))
        '((3 2 der) (3 1 der) (2 2 der)))
(probar "siguientes: volviendo"
        ((estados-siguientes 3 2) '(3 1 der))
        '((3 2 izq) (3 3 izq)))
(probar "siguientes: sin salida"
        ((estados-siguientes 1 1) '(1 0 der))
        '((1 1 izq)))
(probar "siguientes: devuelve una función" (procedure? (estados-siguientes 3 2)) #t)
(probar "más cortas: en un grafo, dos caminos de cuatro pasos"
        (let ((g '((a1 b1 a2) (a2 a1 a3) (a3 a2 b3) (b1 a1 c1) (b2 c2)
                   (b3 a3 c3) (c1 b1 c2) (c2 c1 b2 c3) (c3 c2 b3))))
          (let ((cs (soluciones-mas-cortas 'a1
                                           (lambda (x) (cdr (assq x g)))
                                           (lambda (x) (eq? x 'c3)))))
            (list (length cs)
                  (if (member '(a1 b1 c1 c2 c3) cs) #t #f)
                  (if (member '(a1 a2 a3 b3 c3) cs) #t #f))))
        '(2 #t #t))
(probar "más cortas: el inicial ya es final"
        (soluciones-mas-cortas 5 (lambda (x) (list (+ x 1))) (lambda (x) (= x 5)))
        '((5)))
(probar "más cortas: sin salida"
        (soluciones-mas-cortas 'a (lambda (x) (if (eq? x 'a) '(b) '(a))) (lambda (x) (eq? x 'c)))
        '())
(probar "más cortas: contar de 1 a 4 de a uno o de a dos"
        (soluciones-mas-cortas 1
                               (lambda (x) (list (+ x 1) (+ x 2)))
                               (lambda (x) (= x 4)))
        '((1 2 4) (1 3 4)))
(probar "travesías: tres y tres, cuatro de once viajes"
        (map length (travesias 3 2))
        '(12 12 12 12))
(probar "travesías: tres y tres, todas distintas, del inicio al final"
        (let ((ts (travesias 3 2)))
          (list (car (car ts))
                (map (lambda (t) (list-ref t 11)) ts)
                (if (member (car ts) (cdr ts)) #t #f)))
        '((3 3 izq) ((0 0 der) (0 0 der) (0 0 der) (0 0 der)) #f))
(probar "travesías: cada paso es un viaje válido"
        (let ((pasos-validos?
               (lambda (t)
                 (let revisar ((resto t))
                   (or (null? (cdr resto))
                       (and (member (cadr resto) ((estados-siguientes 3 2) (car resto)))
                            (revisar (cdr resto))))))))
          (map (lambda (t) (if (pasos-validos? t) #t #f)) (travesias 3 2)))
        '(#t #t #t #t))
(probar "travesías: dos y dos" (map length (travesias 2 2)) '(6 6 6 6))
(probar "travesías: uno y uno con bote de 1, ninguna" (travesias 1 1) '())
(probar "travesías: cuatro y cuatro con bote de 2, ninguna" (travesias 4 2) '())
(probar "travesías: cuatro y cuatro con bote de 3"
        (let ((ts (travesias 4 3)))
          (list (length ts) (length (car ts))))
        '(32 10))
