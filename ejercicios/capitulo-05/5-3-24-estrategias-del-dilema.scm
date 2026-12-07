; fuentes: P2-5, MITP-ps4prs-3, P2-6
;;; propuesto
; El dilema del prisionero se juega de a dos, en rondas. En cada ronda
; los dos jugadores eligen a la vez una jugada, coopera o traiciona, y
; ganan los puntos de tabla-de-pagos. La historia de un jugador es la
; lista de sus jugadas, la más reciente primero, como en el ejercicio
; 3-2-18. Una estrategia es una función de dos argumentos, la historia
; propia y la del rival, que devuelve la jugada de la ronda siguiente:
; su firma es (lista-de simbolo) (lista-de simbolo) -> simbolo, y aquí se
; abrevia estrategia.
; A. ojo-por-n-ojos: recibe n, un natural positivo, y devuelve la
;    estrategia que traiciona si el rival traicionó en cada una de sus
;    últimas n jugadas, y si no coopera (también cuando todavía no jugó
;    n rondas).
; B. rotativa: recibe una estrategia primera, un natural positivo n, una
;    estrategia segunda y un natural positivo m, y devuelve la estrategia
;    que juega como primera durante n rondas, como segunda durante las m
;    siguientes, y vuelve a empezar. Cuántas rondas se jugaron lo dice el
;    largo de la historia.
; ((ojo-por-n-ojos 2) '(coopera coopera) '(traiciona traiciona))   ; ⇒ traiciona
; ((ojo-por-n-ojos 2) '(coopera coopera) '(traiciona coopera))     ; ⇒ coopera
; ((rotativa cooperadora 2 traidora 1) '(coopera coopera) '(coopera coopera))
; ; ⇒ traiciona

; Cada fila: las dos jugadas, los puntos del primero y los del segundo.
(define tabla-de-pagos
  '(((coopera coopera) 3 3)
    ((coopera traiciona) 0 5)
    ((traiciona coopera) 5 0)
    ((traiciona traiciona) 1 1)))

; Los puntos que gana quien juega mia contra suya.
; firma: simbolo simbolo -> natural
(define (puntos-de mia suya)
  (cadr (assoc (list mia suya) tabla-de-pagos)))

; Tres estrategias: siempre coopera, siempre traiciona, y la que empieza
; cooperando y después repite la última jugada del rival.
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

; firma: natural-positivo -> estrategia
(define (ojo-por-n-ojos n)
  ...)

; firma: estrategia natural-positivo estrategia natural-positivo -> estrategia
(define (rotativa primera n segunda m)
  ...)
;;; solucion
(define tabla-de-pagos
  '(((coopera coopera) 3 3)
    ((coopera traiciona) 0 5)
    ((traiciona coopera) 5 0)
    ((traiciona traiciona) 1 1)))

; firma: simbolo simbolo -> natural
(define (puntos-de mia suya)
  (cadr (assoc (list mia suya) tabla-de-pagos)))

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

; Si las n jugadas más recientes de la historia son traiciones. Con
; menos de n jugadas, no.
; firma: natural (lista-de simbolo) -> booleano
(define (traiciones-seguidas? n historia)
  (cond ((= n 0) #t)
        ((null? historia) #f)
        ((eq? (car historia) 'traiciona)
         (traiciones-seguidas? (- n 1) (cdr historia)))
        (else #f)))

; La fábrica recibe n y devuelve la estrategia: una lambda de las dos
; historias que ve a n.
; firma: natural-positivo -> estrategia
(define (ojo-por-n-ojos n)
  (lambda (mias suyas)
    (if (traiciones-seguidas? n suyas)
        'traiciona
        'coopera)))

; Las rondas ya jugadas son el largo de la historia. En cada vuelta de
; n + m rondas, las n primeras son de primera; el resto de dividir dice
; en qué ronda de la vuelta se está, contando desde 0.
; firma: estrategia natural-positivo estrategia natural-positivo -> estrategia
(define (rotativa primera n segunda m)
  (lambda (mias suyas)
    (if (< (remainder (length mias) (+ n m)) n)
        (primera mias suyas)
        (segunda mias suyas))))
;;; alternativa con-primeros
(define tabla-de-pagos
  '(((coopera coopera) 3 3)
    ((coopera traiciona) 0 5)
    ((traiciona coopera) 5 0)
    ((traiciona traiciona) 1 1)))

; firma: simbolo simbolo -> natural
(define (puntos-de mia suya)
  (cadr (assoc (list mia suya) tabla-de-pagos)))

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

; primeros, de la sección 3.3.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Traiciona si el rival jugó al menos n rondas y entre sus n últimas
; jugadas no hay ninguna cooperación.
; firma: natural-positivo -> estrategia
(define (ojo-por-n-ojos n)
  (lambda (mias suyas)
    (if (and (>= (length suyas) n)
             (not (member 'coopera (primeros n suyas))))
        'traiciona
        'coopera)))

; El if elige la estrategia, y el resultado se aplica a las historias:
; el operador de una aplicación puede ser cualquier expresión cuyo valor
; sea un procedimiento.
; firma: estrategia natural-positivo estrategia natural-positivo -> estrategia
(define (rotativa primera n segunda m)
  (lambda (mias suyas)
    ((if (< (remainder (length mias) (+ n m)) n) primera segunda)
     mias
     suyas)))
;;; pruebas
; Una historia de k cooperaciones.
(define (cooperaciones k)
  (if (= k 0)
      '()
      (cons 'coopera (cooperaciones (- k 1)))))

; La jugada de una estrategia en las rondas 0 a k - 1, contra un rival
; que siempre coopera.
(define (jugadas-contra-cooperadora estrategia k)
  (map (lambda (i) (estrategia (cooperaciones i) (cooperaciones i)))
       (primeras-rondas k)))

(define (primeras-rondas k)
  (let contar ((i (- k 1)) (rondas '()))
    (if (< i 0)
        rondas
        (contar (- i 1) (cons i rondas)))))

(probar "A: la primera ronda" ((ojo-por-n-ojos 2) '() '()) 'coopera)
(probar "A: dos traiciones" ((ojo-por-n-ojos 2) '(coopera coopera) '(traiciona traiciona)) 'traiciona)
(probar "A: la anterior fue cooperar"
        ((ojo-por-n-ojos 2) '(coopera coopera coopera) '(traiciona coopera traiciona))
        'coopera)
(probar "A: una sola ronda jugada" ((ojo-por-n-ojos 2) '(coopera) '(traiciona)) 'coopera)
(probar "A: las traiciones viejas no cuentan"
        ((ojo-por-n-ojos 2) '(coopera coopera coopera coopera) '(coopera traiciona traiciona traiciona))
        'coopera)
(probar "A: tres de tres"
        ((ojo-por-n-ojos 3) '(coopera coopera coopera coopera) '(traiciona traiciona traiciona coopera))
        'traiciona)
(probar "A: dos de tres"
        ((ojo-por-n-ojos 3) '(coopera coopera coopera) '(traiciona traiciona coopera))
        'coopera)
(probar "A: la historia propia no importa"
        ((ojo-por-n-ojos 2) '(traiciona traiciona) '(traiciona traiciona))
        'traiciona)
(probar "A: con n = 1 es ojo-por-ojo"
        (map (lambda (suyas) ((ojo-por-n-ojos 1) (cooperaciones (length suyas)) suyas))
             '(() (traiciona) (coopera traiciona) (traiciona coopera)))
        (map (lambda (suyas) (ojo-por-ojo (cooperaciones (length suyas)) suyas))
             '(() (traiciona) (coopera traiciona) (traiciona coopera))))
(probar "A: dos estrategias a la vez"
        (let ((dos (ojo-por-n-ojos 2)) (tres (ojo-por-n-ojos 3)))
          (list (dos '(coopera coopera) '(traiciona traiciona))
                (tres '(coopera coopera) '(traiciona traiciona))))
        '(traiciona coopera))
(probar "B: dos y una"
        (jugadas-contra-cooperadora (rotativa cooperadora 2 traidora 1) 7)
        '(coopera coopera traiciona coopera coopera traiciona coopera))
(probar "B: una y tres"
        (jugadas-contra-cooperadora (rotativa traidora 1 cooperadora 3) 8)
        '(traiciona coopera coopera coopera traiciona coopera coopera coopera))
(probar "B: de a una"
        (jugadas-contra-cooperadora (rotativa cooperadora 1 traidora 1) 4)
        '(coopera traiciona coopera traiciona))
(probar "B: la estrategia elegida recibe las historias enteras"
        ((rotativa traidora 1 ojo-por-ojo 1) '(traiciona) '(traiciona))
        'traiciona)
(probar "B: con ojo-por-ojo, la primera ronda"
        ((rotativa ojo-por-ojo 2 traidora 2) '() '())
        'coopera)
(probar "B: con ojo-por-ojo, la quinta ronda"
        ((rotativa ojo-por-ojo 2 traidora 2)
         '(traiciona traiciona coopera coopera)
         '(coopera coopera coopera coopera))
        'coopera)
(probar "B: con una fabricada"
        ((rotativa traidora 3 (ojo-por-n-ojos 2) 1)
         '(traiciona traiciona traiciona)
         '(traiciona traiciona coopera))
        'traiciona)
(probar "B: dos rotativas a la vez"
        (let ((corta (rotativa cooperadora 1 traidora 1))
              (larga (rotativa cooperadora 3 traidora 1)))
          (list (corta (cooperaciones 1) (cooperaciones 1))
                (larga (cooperaciones 1) (cooperaciones 1))))
        '(traiciona coopera))
