; fuentes: P2-9, MITP-ps4prs-6, P2-13, P2-2, FT96-PS3-P1, ST97-PS3
;;; propuesto
; El dilema del prisionero de los ejercicios 5-3-24 a 5-5-12: jugadas
; coopera y traiciona, historias con la jugada más reciente primero. En
; el torneo, todas las estrategias llevan semilla: reciben (mias suyas
; semilla) y devuelven (jugada . semilla-nueva); con-semilla se la da a
; una estrategia que no la usa. Una estrategia-3 recibe (mias suyas-1
; suyas-2) y devuelve una jugada, sin semilla.
; A. partida: recibe dos estrategias con semilla, e1 y e2, una cantidad
;    de rondas y una semilla, y devuelve la lista (historia-1 historia-2
;    semilla-final). En cada ronda, e1 juega con la semilla que dejó la
;    ronda anterior, y e2, con la que dejó e1. Con un plegado sobre
;    (intervalo 1 rondas): lo acumulado es esa misma lista.
; B. puntos-totales: los puntos que gana quien jugó la historia mias
;    contra la historia suyas, con map y un plegado.
; C. fila-de-promedios: recibe una estrategia e1, una lista de rivales,
;    las rondas y una semilla, y devuelve el par (fila . semilla-final):
;    fila es la lista de los puntos por ronda que gana e1 en una partida
;    contra cada rival, en orden. Cada partida empieza con la semilla que
;    dejó la anterior.
; D. matriz-de-promedios: recibe una lista de estrategias, las rondas y
;    una semilla, y devuelve la lista de las filas de cada estrategia
;    contra todas (ella misma incluida). Cada fila empieza con la semilla
;    que dejó la anterior.
; E. De a tres: partida-3 recibe tres estrategias-3 y las rondas, y
;    devuelve (historia-1 historia-2 historia-3); cada una recibe su
;    historia y después las de los otros dos, en el orden del juego:
;    e1 (h1 h2 h3), e2 (h2 h1 h3), e3 (h3 h1 h2). puntos-totales-3 recibe
;    las tres historias y devuelve la lista de los puntos de cada uno,
;    según tabla-de-pagos-3.
; F. probabilidades-de-cooperar: recibe un resumen (ver
;    resumen-de-historias) y devuelve, para cada una de sus tres
;    situaciones, la fracción de las veces en que el jugador cooperó, o
;    #f si la situación no se dio nunca.
; (partida (con-semilla ojo-por-ojo) (con-semilla traidora) 4 7)
; ; ⇒ ((traiciona traiciona traiciona coopera)
; ;    (traiciona traiciona traiciona traiciona) 7)
; (puntos-totales '(coopera traiciona) '(coopera coopera))    ; ⇒ 8
; (probabilidades-de-cooperar '((3 . 4) (0 . 0) (1 . 3)))     ; ⇒ (3/4 #f 1/3)

; plegar-izquierda y plegar-derecha, de la sección 5.6, e intervalo, de
; la 3.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; La tabla de pagos y puntos-de, de 5-3-24.
(define tabla-de-pagos
  '(((coopera coopera) 3 3)
    ((coopera traiciona) 0 5)
    ((traiciona coopera) 5 0)
    ((traiciona traiciona) 1 1)))

; firma: simbolo simbolo -> natural
(define (puntos-de mia suya)
  (cadr (assoc (list mia suya) tabla-de-pagos)))

; Tres estrategias de 5-3-24, y con-semilla, de 5-3-25.
; firma: estrategia
(define (cooperadora mias suyas)
  'coopera)

; firma: estrategia
(define (traidora mias suyas)
  'traiciona)

; firma: estrategia
(define (ojo-por-ojo mias suyas)
  (if (null? suyas)
      'coopera
      (car suyas)))

; firma: estrategia -> estrategia-con-semilla
(define (con-semilla estrategia)
  (lambda (mias suyas semilla)
    (cons (estrategia mias suyas) semilla)))

; Coopera si el sorteo de 0 a 999 da menos de 500, como azarosa-3 de
; 5-4-11.
; firma: estrategia-con-semilla
(define (azarosa mias suyas semilla)
  (let ((sorteo (aleatorio semilla 1000)))
    (cons (if (< (car sorteo) 500) 'coopera 'traiciona)
          (cdr sorteo))))

; De a tres: cada fila, las tres jugadas y los puntos de cada jugador.
; Quien traiciona solo gana 6, y los que cooperan con él, 2; quien
; coopera solo no gana nada, y los dos que traicionan, 3.
(define tabla-de-pagos-3
  '(((coopera coopera coopera) 4 4 4)
    ((coopera coopera traiciona) 2 2 6)
    ((coopera traiciona coopera) 2 6 2)
    ((traiciona coopera coopera) 6 2 2)
    ((coopera traiciona traiciona) 0 3 3)
    ((traiciona coopera traiciona) 3 0 3)
    ((traiciona traiciona coopera) 3 3 0)
    ((traiciona traiciona traiciona) 1 1 1)))

; La lista de los puntos de los tres en una ronda.
; firma: simbolo simbolo simbolo -> (lista-de natural)
(define (pagos-3 jugada-1 jugada-2 jugada-3)
  (cdr (assoc (list jugada-1 jugada-2 jugada-3) tabla-de-pagos-3)))

; El resumen de un jugador de tres: tres pares (cooperaciones . veces),
; uno por situación, según cuántos rivales traicionaron en la ronda
; anterior: ninguno, uno o los dos. veces cuenta las rondas que
; siguieron a esa situación, y cooperaciones, en cuántas de ellas el
; jugador cooperó.
; firma: simbolo simbolo -> natural
(define (cantidad-de-traiciones a b)
  (+ (if (eq? a 'traiciona) 1 0)
     (if (eq? b 'traiciona) 1 0)))

; firma: simbolo natural resumen -> resumen
(define (resumen-con-respuesta jugada k resumen)
  (map (lambda (cuenta i)
         (if (= i k)
             (cons (+ (car cuenta) (if (eq? jugada 'coopera) 1 0))
                   (+ (cdr cuenta) 1))
             cuenta))
       resumen
       '(0 1 2)))

; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> resumen
(define (resumen-de-historias mias suyas-1 suyas-2)
  (if (or (null? mias) (null? (cdr mias)))
      '((0 . 0) (0 . 0) (0 . 0))
      (resumen-con-respuesta (car mias)
               (cantidad-de-traiciones (cadr suyas-1) (cadr suyas-2))
               (resumen-de-historias (cdr mias) (cdr suyas-1) (cdr suyas-2)))))

; firma: estrategia-con-semilla estrategia-con-semilla natural entero -> (lista (lista-de simbolo) (lista-de simbolo) entero)
(define (partida e1 e2 rondas semilla)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (puntos-totales mias suyas)
  ...)

; firma: estrategia-con-semilla (lista-de estrategia-con-semilla) natural-positivo entero -> (par-de (lista-de numero) entero)
(define (fila-de-promedios e1 rivales rondas semilla)
  ...)

; firma: (lista-de estrategia-con-semilla) natural-positivo entero -> (lista-de (lista-de numero))
(define (matriz-de-promedios estrategias rondas semilla)
  ...)

; firma: estrategia-3 estrategia-3 estrategia-3 natural -> (lista (lista-de simbolo) (lista-de simbolo) (lista-de simbolo))
(define (partida-3 e1 e2 e3 rondas)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> (lista-de natural)
(define (puntos-totales-3 h1 h2 h3)
  ...)

; firma: resumen -> (lista-de (o-falso numero))
(define (probabilidades-de-cooperar resumen)
  ...)
;;; solucion
; plegar-izquierda y plegar-derecha, de la sección 5.6, e intervalo, de
; la 3.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; La tabla de pagos y puntos-de, de 5-3-24.
(define tabla-de-pagos
  '(((coopera coopera) 3 3)
    ((coopera traiciona) 0 5)
    ((traiciona coopera) 5 0)
    ((traiciona traiciona) 1 1)))

; firma: simbolo simbolo -> natural
(define (puntos-de mia suya)
  (cadr (assoc (list mia suya) tabla-de-pagos)))

; Tres estrategias de 5-3-24, y con-semilla, de 5-3-25.
; firma: estrategia
(define (cooperadora mias suyas)
  'coopera)

; firma: estrategia
(define (traidora mias suyas)
  'traiciona)

; firma: estrategia
(define (ojo-por-ojo mias suyas)
  (if (null? suyas)
      'coopera
      (car suyas)))

; firma: estrategia -> estrategia-con-semilla
(define (con-semilla estrategia)
  (lambda (mias suyas semilla)
    (cons (estrategia mias suyas) semilla)))

; Coopera si el sorteo de 0 a 999 da menos de 500, como azarosa-3 de
; 5-4-11.
; firma: estrategia-con-semilla
(define (azarosa mias suyas semilla)
  (let ((sorteo (aleatorio semilla 1000)))
    (cons (if (< (car sorteo) 500) 'coopera 'traiciona)
          (cdr sorteo))))

; De a tres: cada fila, las tres jugadas y los puntos de cada jugador.
; Quien traiciona solo gana 6, y los que cooperan con él, 2; quien
; coopera solo no gana nada, y los dos que traicionan, 3.
(define tabla-de-pagos-3
  '(((coopera coopera coopera) 4 4 4)
    ((coopera coopera traiciona) 2 2 6)
    ((coopera traiciona coopera) 2 6 2)
    ((traiciona coopera coopera) 6 2 2)
    ((coopera traiciona traiciona) 0 3 3)
    ((traiciona coopera traiciona) 3 0 3)
    ((traiciona traiciona coopera) 3 3 0)
    ((traiciona traiciona traiciona) 1 1 1)))

; La lista de los puntos de los tres en una ronda.
; firma: simbolo simbolo simbolo -> (lista-de natural)
(define (pagos-3 jugada-1 jugada-2 jugada-3)
  (cdr (assoc (list jugada-1 jugada-2 jugada-3) tabla-de-pagos-3)))

; El resumen de un jugador de tres: tres pares (cooperaciones . veces),
; uno por situación, según cuántos rivales traicionaron en la ronda
; anterior: ninguno, uno o los dos. veces cuenta las rondas que
; siguieron a esa situación, y cooperaciones, en cuántas de ellas el
; jugador cooperó.
; firma: simbolo simbolo -> natural
(define (cantidad-de-traiciones a b)
  (+ (if (eq? a 'traiciona) 1 0)
     (if (eq? b 'traiciona) 1 0)))

; firma: simbolo natural resumen -> resumen
(define (resumen-con-respuesta jugada k resumen)
  (map (lambda (cuenta i)
         (if (= i k)
             (cons (+ (car cuenta) (if (eq? jugada 'coopera) 1 0))
                   (+ (cdr cuenta) 1))
             cuenta))
       resumen
       '(0 1 2)))

; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> resumen
(define (resumen-de-historias mias suyas-1 suyas-2)
  (if (or (null? mias) (null? (cdr mias)))
      '((0 . 0) (0 . 0) (0 . 0))
      (resumen-con-respuesta (car mias)
               (cantidad-de-traiciones (cadr suyas-1) (cadr suyas-2))
               (resumen-de-historias (cdr mias) (cdr suyas-1) (cdr suyas-2)))))

; El estado de la partida es (historia-1 historia-2 semilla). Cada
; ronda lo cambia: e1 juega con la semilla del estado, e2 con la que
; dejó e1, y las dos jugadas van adelante de sus historias. El número de
; ronda no se usa: el intervalo solo dice cuántas veces se pliega.
; firma: estrategia-con-semilla estrategia-con-semilla natural entero -> (lista (lista-de simbolo) (lista-de simbolo) entero)
(define (partida e1 e2 rondas semilla)
  (plegar-izquierda
   (lambda (estado ronda)
     (let* ((h1 (car estado))
            (h2 (cadr estado))
            (r1 (e1 h1 h2 (caddr estado)))
            (r2 (e2 h2 h1 (cdr r1))))
       (list (cons (car r1) h1) (cons (car r2) h2) (cdr r2))))
   (list '() '() semilla)
   (intervalo 1 rondas)))

; Los puntos de cada ronda, con map de dos listas, y su suma.
; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (puntos-totales mias suyas)
  (plegar-derecha + 0 (map puntos-de mias suyas)))

; Lo acumulado es el par (promedios-al-reves . semilla): la semilla
; pasa de una partida a la siguiente, y por eso no sirve map.
; firma: estrategia-con-semilla (lista-de estrategia-con-semilla) natural-positivo entero -> (par-de (lista-de numero) entero)
(define (fila-de-promedios e1 rivales rondas semilla)
  (let ((final
         (plegar-izquierda
          (lambda (estado e2)
            (let ((jugada (partida e1 e2 rondas (cdr estado))))
              (cons (cons (/ (puntos-totales (car jugada) (cadr jugada)) rondas)
                          (car estado))
                    (caddr jugada))))
          (cons '() semilla)
          rivales)))
    (cons (reverse (car final)) (cdr final))))

; El mismo molde, una fila por estrategia: lo acumulado es
; (filas-al-reves . semilla).
; firma: (lista-de estrategia-con-semilla) natural-positivo entero -> (lista-de (lista-de numero))
(define (matriz-de-promedios estrategias rondas semilla)
  (reverse
   (car (plegar-izquierda
         (lambda (estado e1)
           (let ((fila (fila-de-promedios e1 estrategias rondas (cdr estado))))
             (cons (cons (car fila) (car estado)) (cdr fila))))
         (cons '() semilla)
         estrategias))))

; Como partida, con tres historias y sin semilla. Cada estrategia ve su
; historia primero.
; firma: estrategia-3 estrategia-3 estrategia-3 natural -> (lista (lista-de simbolo) (lista-de simbolo) (lista-de simbolo))
(define (partida-3 e1 e2 e3 rondas)
  (plegar-izquierda
   (lambda (historias ronda)
     (let ((h1 (car historias))
           (h2 (cadr historias))
           (h3 (caddr historias)))
       (list (cons (e1 h1 h2 h3) h1)
             (cons (e2 h2 h1 h3) h2)
             (cons (e3 h3 h1 h2) h3))))
   (list '() '() '())
   (intervalo 1 rondas)))

; map de tres listas da los pagos de cada ronda, una lista de tres
; números; el plegado los suma lugar por lugar, con map de dos listas.
; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> (lista-de natural)
(define (puntos-totales-3 h1 h2 h3)
  (plegar-derecha (lambda (pagos suma) (map + pagos suma))
                  '(0 0 0)
                  (map pagos-3 h1 h2 h3)))

; firma: resumen -> (lista-de (o-falso numero))
(define (probabilidades-de-cooperar resumen)
  (map (lambda (cuenta)
         (if (= (cdr cuenta) 0)
             #f
             (/ (car cuenta) (cdr cuenta))))
       resumen))
;;; alternativa con-recursion
; plegar-izquierda y plegar-derecha, de la sección 5.6, e intervalo, de
; la 3.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; La tabla de pagos y puntos-de, de 5-3-24.
(define tabla-de-pagos
  '(((coopera coopera) 3 3)
    ((coopera traiciona) 0 5)
    ((traiciona coopera) 5 0)
    ((traiciona traiciona) 1 1)))

; firma: simbolo simbolo -> natural
(define (puntos-de mia suya)
  (cadr (assoc (list mia suya) tabla-de-pagos)))

; Tres estrategias de 5-3-24, y con-semilla, de 5-3-25.
; firma: estrategia
(define (cooperadora mias suyas)
  'coopera)

; firma: estrategia
(define (traidora mias suyas)
  'traiciona)

; firma: estrategia
(define (ojo-por-ojo mias suyas)
  (if (null? suyas)
      'coopera
      (car suyas)))

; firma: estrategia -> estrategia-con-semilla
(define (con-semilla estrategia)
  (lambda (mias suyas semilla)
    (cons (estrategia mias suyas) semilla)))

; Coopera si el sorteo de 0 a 999 da menos de 500, como azarosa-3 de
; 5-4-11.
; firma: estrategia-con-semilla
(define (azarosa mias suyas semilla)
  (let ((sorteo (aleatorio semilla 1000)))
    (cons (if (< (car sorteo) 500) 'coopera 'traiciona)
          (cdr sorteo))))

; De a tres: cada fila, las tres jugadas y los puntos de cada jugador.
; Quien traiciona solo gana 6, y los que cooperan con él, 2; quien
; coopera solo no gana nada, y los dos que traicionan, 3.
(define tabla-de-pagos-3
  '(((coopera coopera coopera) 4 4 4)
    ((coopera coopera traiciona) 2 2 6)
    ((coopera traiciona coopera) 2 6 2)
    ((traiciona coopera coopera) 6 2 2)
    ((coopera traiciona traiciona) 0 3 3)
    ((traiciona coopera traiciona) 3 0 3)
    ((traiciona traiciona coopera) 3 3 0)
    ((traiciona traiciona traiciona) 1 1 1)))

; La lista de los puntos de los tres en una ronda.
; firma: simbolo simbolo simbolo -> (lista-de natural)
(define (pagos-3 jugada-1 jugada-2 jugada-3)
  (cdr (assoc (list jugada-1 jugada-2 jugada-3) tabla-de-pagos-3)))

; El resumen de un jugador de tres: tres pares (cooperaciones . veces),
; uno por situación, según cuántos rivales traicionaron en la ronda
; anterior: ninguno, uno o los dos. veces cuenta las rondas que
; siguieron a esa situación, y cooperaciones, en cuántas de ellas el
; jugador cooperó.
; firma: simbolo simbolo -> natural
(define (cantidad-de-traiciones a b)
  (+ (if (eq? a 'traiciona) 1 0)
     (if (eq? b 'traiciona) 1 0)))

; firma: simbolo natural resumen -> resumen
(define (resumen-con-respuesta jugada k resumen)
  (map (lambda (cuenta i)
         (if (= i k)
             (cons (+ (car cuenta) (if (eq? jugada 'coopera) 1 0))
                   (+ (cdr cuenta) 1))
             cuenta))
       resumen
       '(0 1 2)))

; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> resumen
(define (resumen-de-historias mias suyas-1 suyas-2)
  (if (or (null? mias) (null? (cdr mias)))
      '((0 . 0) (0 . 0) (0 . 0))
      (resumen-con-respuesta (car mias)
               (cantidad-de-traiciones (cadr suyas-1) (cadr suyas-2))
               (resumen-de-historias (cdr mias) (cdr suyas-1) (cdr suyas-2)))))

; Cada bucle con su propia recursión: un let con nombre que lleva el
; estado en sus variables, como los procesos iterativos de la sección
; 3.7. Son las mismas cuentas que los plegados de la solución.
; firma: estrategia-con-semilla estrategia-con-semilla natural entero -> (lista (lista-de simbolo) (lista-de simbolo) entero)
(define (partida e1 e2 rondas semilla)
  (let jugar ((faltan rondas) (h1 '()) (h2 '()) (s semilla))
    (if (= faltan 0)
        (list h1 h2 s)
        (let* ((r1 (e1 h1 h2 s))
               (r2 (e2 h2 h1 (cdr r1))))
          (jugar (- faltan 1) (cons (car r1) h1) (cons (car r2) h2) (cdr r2))))))

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (puntos-totales mias suyas)
  (if (null? mias)
      0
      (+ (puntos-de (car mias) (car suyas))
         (puntos-totales (cdr mias) (cdr suyas)))))

; firma: estrategia-con-semilla (lista-de estrategia-con-semilla) natural-positivo entero -> (par-de (lista-de numero) entero)
(define (fila-de-promedios e1 rivales rondas semilla)
  (if (null? rivales)
      (cons '() semilla)
      (let* ((jugada (partida e1 (car rivales) rondas semilla))
             (resto (fila-de-promedios e1 (cdr rivales) rondas (caddr jugada))))
        (cons (cons (/ (puntos-totales (car jugada) (cadr jugada)) rondas)
                    (car resto))
              (cdr resto)))))

; firma: (lista-de estrategia-con-semilla) natural-positivo entero -> (lista-de (lista-de numero))
(define (matriz-de-promedios estrategias rondas semilla)
  (let filas ((pendientes estrategias) (s semilla))
    (if (null? pendientes)
        '()
        (let ((fila (fila-de-promedios (car pendientes) estrategias rondas s)))
          (cons (car fila) (filas (cdr pendientes) (cdr fila)))))))

; firma: estrategia-3 estrategia-3 estrategia-3 natural -> (lista (lista-de simbolo) (lista-de simbolo) (lista-de simbolo))
(define (partida-3 e1 e2 e3 rondas)
  (let jugar ((faltan rondas) (h1 '()) (h2 '()) (h3 '()))
    (if (= faltan 0)
        (list h1 h2 h3)
        (jugar (- faltan 1)
               (cons (e1 h1 h2 h3) h1)
               (cons (e2 h2 h1 h3) h2)
               (cons (e3 h3 h1 h2) h3)))))

; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> (lista-de natural)
(define (puntos-totales-3 h1 h2 h3)
  (if (null? h1)
      '(0 0 0)
      (map + (pagos-3 (car h1) (car h2) (car h3))
           (puntos-totales-3 (cdr h1) (cdr h2) (cdr h3)))))

; firma: resumen -> (lista-de (o-falso numero))
(define (probabilidades-de-cooperar resumen)
  (if (null? resumen)
      '()
      (cons (if (= (cdr (car resumen)) 0)
                #f
                (/ (car (car resumen)) (cdr (car resumen))))
            (probabilidades-de-cooperar (cdr resumen)))))
;;; pruebas
; Estrategias para las pruebas: dual, de 5-5-12; dos de tres de 5-4-11;
; una de tres que copia al primer rival; combinada y jugada-mas-dura,
; de 5-5-12.
(define (dual primera n segunda)
  (lambda (mias suyas)
    (if (< (length mias) n)
        (primera mias suyas)
        (segunda mias suyas))))

(define (cooperadora-3 mias suyas-1 suyas-2)
  'coopera)

(define (traidora-3 mias suyas-1 suyas-2)
  'traiciona)

(define (copia-al-primero mias suyas-1 suyas-2)
  (if (null? suyas-1)
      'coopera
      (car suyas-1)))

(define (combinada estrategia-1 estrategia-2 combinador)
  (lambda (mias suyas-1 suyas-2)
    (combinador (estrategia-1 mias suyas-1)
                (estrategia-2 mias suyas-2))))

(define (jugada-mas-dura a b)
  (if (or (eq? a 'traiciona) (eq? b 'traiciona))
      'traiciona
      'coopera))

(define tres (map con-semilla (list cooperadora traidora ojo-por-ojo)))

(probar "A: ojo-por-ojo contra traidora"
        (partida (con-semilla ojo-por-ojo) (con-semilla traidora) 4 7)
        '((traiciona traiciona traiciona coopera) (traiciona traiciona traiciona traiciona) 7))
(probar "A: sin azar, la semilla no cambia"
        (partida (con-semilla cooperadora) (con-semilla ojo-por-ojo) 3 5)
        '((coopera coopera coopera) (coopera coopera coopera) 5))
(probar "A: cero rondas"
        (partida azarosa (con-semilla cooperadora) 0 99)
        '(() () 99))
(probar "A: e2 juega con la semilla que dejó e1"
        (partida azarosa azarosa 4 13)
        '((coopera traiciona traiciona coopera) (traiciona traiciona traiciona traiciona) 1393025708))
(probar "A: otra semilla, otra partida"
        (partida azarosa azarosa 4 14)
        '((traiciona traiciona coopera coopera) (traiciona traiciona coopera traiciona) 703392939))
(probar "A: al azar contra ojo-por-ojo"
        (partida azarosa (con-semilla ojo-por-ojo) 5 2026)
        '((coopera coopera coopera coopera traiciona) (coopera coopera coopera traiciona coopera) 569064490))
(probar "A: una dual de 5-5-12 juega la partida"
        (partida (con-semilla (dual cooperadora 2 traidora)) (con-semilla ojo-por-ojo) 4 0)
        '((traiciona traiciona coopera coopera) (traiciona coopera coopera coopera) 0))

(probar "B: dos rondas" (puntos-totales '(coopera traiciona) '(coopera coopera)) 8)
(probar "B: tres rondas"
        (puntos-totales '(traiciona coopera traiciona) '(coopera coopera traiciona))
        9)
(probar "B: el otro lado de la misma partida"
        (puntos-totales '(coopera coopera traiciona) '(traiciona coopera traiciona))
        4)
(probar "B: sin rondas" (puntos-totales '() '()) 0)

(probar "C: ojo-por-ojo contra las tres"
        (fila-de-promedios (con-semilla ojo-por-ojo) tres 10 1)
        '((3 9/10 3) . 1))
(probar "C: al azar contra las tres"
        (fila-de-promedios azarosa tres 10 1)
        '((22/5 2/5 21/10) . 1029033816))
(probar "C: la semilla pasa de partida en partida"
        (fila-de-promedios azarosa (list azarosa azarosa) 4 2026)
        '((3 11/4) . 2065096637))
(probar "C: sin rivales" (fila-de-promedios azarosa '() 4 2026) '(() . 2026))

(probar "D: una sola estrategia" (matriz-de-promedios (list (con-semilla traidora)) 3 0) '((1)))
(probar "D: tres estrategias"
        (matriz-de-promedios tres 6 5)
        '((3 0 3) (5 1 5/3) (3 5/6 3)))
(probar "D: la semilla pasa de fila en fila"
        (matriz-de-promedios (list azarosa azarosa) 4 99)
        '((5 5/2) (5/4 11/4)))
(probar "D: el torneo de cinco, con una dual de 5-5-12"
        (matriz-de-promedios (list (con-semilla cooperadora)
                                   (con-semilla traidora)
                                   (con-semilla ojo-por-ojo)
                                   azarosa
                                   (con-semilla (dual cooperadora 3 traidora)))
                             10
                             2026)
        '((3 0 3 21/10 9/10)
          (5 1 7/5 17/5 11/5)
          (3 9/10 3 23/10 3/2)
          (19/5 3/5 23/10 13/5 17/10)
          (22/5 7/10 2 12/5 8/5)))

(probar "E: cada una ve su historia primero"
        (partida-3 cooperadora-3 traidora-3 copia-al-primero 3)
        '((coopera coopera coopera) (traiciona traiciona traiciona) (coopera coopera coopera)))
(probar "E: la segunda ve al primero como su primer rival"
        (partida-3 traidora-3 copia-al-primero cooperadora-3 3)
        '((traiciona traiciona traiciona) (traiciona traiciona coopera) (coopera coopera coopera)))
(probar "E: una combinada de 5-5-12 juega de a tres"
        (partida-3 (combinada ojo-por-ojo ojo-por-ojo jugada-mas-dura) traidora-3 cooperadora-3 3)
        '((traiciona traiciona coopera) (traiciona traiciona traiciona) (coopera coopera coopera)))
(probar "E: cero rondas" (partida-3 cooperadora-3 cooperadora-3 cooperadora-3 0) '(() () ()))
(probar "E: los puntos de dos rondas"
        (puntos-totales-3 '(coopera traiciona) '(coopera coopera) '(traiciona coopera))
        '(8 4 8))
(probar "E: sin rondas" (puntos-totales-3 '() '() '()) '(0 0 0))
(probar "E: los puntos de la combinada"
        (apply puntos-totales-3
               (partida-3 (combinada ojo-por-ojo ojo-por-ojo jugada-mas-dura) traidora-3 cooperadora-3 3))
        '(8 12 2))

(probar "F: el ejemplo" (probabilidades-de-cooperar '((3 . 4) (0 . 0) (1 . 3))) '(3/4 #f 1/3))
(probar "F: desde unas historias"
        (probabilidades-de-cooperar
         (resumen-de-historias '(coopera traiciona coopera coopera)
                               '(traiciona coopera coopera coopera)
                               '(coopera traiciona coopera traiciona)))
        '(0 1 #f))
(probar "F: una sola ronda, sin datos"
        (probabilidades-de-cooperar (resumen-de-historias '(coopera) '(coopera) '(coopera)))
        '(#f #f #f))
(probar "F: la combinada nunca coopera tras una traición"
        (probabilidades-de-cooperar
         (apply resumen-de-historias
                (partida-3 (combinada ojo-por-ojo ojo-por-ojo jugada-mas-dura) traidora-3 cooperadora-3 5)))
        '(#f 0 #f))
(probar "F: todas cooperaron"
        (probabilidades-de-cooperar '((5 . 5) (2 . 2) (1 . 1)))
        '(1 1 1))
