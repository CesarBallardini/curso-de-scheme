; fuentes: MITP-ps4prs-4, P2-7, P2-11, MITP-ps4prs-9
;;; propuesto
; El dilema del prisionero de los ejercicios 5-3-24, 5-3-25 y 5-4-11:
; jugadas coopera y traiciona, historias con la jugada más reciente
; primero. Una estrategia recibe (mias suyas) y devuelve una jugada; una
; estrategia-3, de tres jugadores, recibe (mias suyas-1 suyas-2); una
; estrategia-con-semilla recibe (mias suyas semilla) y devuelve el par
; (jugada . semilla-nueva). Cuántas rondas se jugaron lo dice el largo
; de la historia propia.
; A. dual: recibe una estrategia primera, un natural n y una estrategia
;    segunda, y devuelve la estrategia que juega como primera durante
;    las n primeras rondas y como segunda desde entonces.
; B. ciclica: recibe una lista no vacía de estrategias y devuelve la que
;    juega la primera ronda como la primera de la lista, la segunda como
;    la segunda, y así; al terminar la lista vuelve a empezar.
; C. combinada: recibe dos estrategias de dos jugadores y un combinador,
;    una función de dos jugadas que devuelve una jugada, y devuelve la
;    estrategia-3 que juega la primera contra el primer rival, la segunda
;    contra el segundo, y decide con el combinador. Con ella,
;    duro-combinado y blando-combinado: el ojo-por-ojo-duro y el
;    ojo-por-ojo-blando de 5-4-11, con los combinadores jugada-mas-dura
;    (traiciona si alguna de las dos es traiciona) y jugada-mas-blanda
;    (traiciona solo si las dos lo son).
; D. amable, la de 5-3-25, sin lambda: con componer, seccion-derecha,
;    ablandada y con-semilla.
; ((dual cooperadora 2 traidora) '(coopera) '(coopera))         ; ⇒ coopera
; ((dual cooperadora 2 traidora) '(coopera coopera) '(coopera coopera))
; ; ⇒ traiciona
; ((ciclica (list cooperadora traidora)) '(coopera) '(coopera))  ; ⇒ traiciona
; (duro-combinado '(coopera) '(traiciona) '(coopera))            ; ⇒ traiciona
; ((amable traidora 1/3) '() '() 13)                             ; ⇒ (coopera . 235298)

; Las estrategias de 5-3-24.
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

; componer, de la sección 5.5, y seccion-derecha, de la 5.3.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; con-semilla y ablandada, del ejercicio 5-3-25: la primera da semilla a
; una estrategia; la segunda vuelve a decidir cada traición con un
; sorteo, y coopera con probabilidad p.
; firma: estrategia -> estrategia-con-semilla
(define (con-semilla estrategia)
  (lambda (mias suyas semilla)
    (cons (estrategia mias suyas) semilla)))

; firma: estrategia-con-semilla numero -> estrategia-con-semilla
(define (ablandada estrategia p)
  (lambda (mias suyas semilla)
    (let ((resultado (estrategia mias suyas semilla)))
      (if (eq? (car resultado) 'coopera)
          resultado
          (let ((sorteo (aleatorio (cdr resultado) 1000)))
            (cons (if (< (car sorteo) (* 1000 p)) 'coopera 'traiciona)
                  (cdr sorteo)))))))

; firma: estrategia natural estrategia -> estrategia
(define (dual primera n segunda)
  ...)

; firma: (lista-no-vacia-de estrategia) -> estrategia
(define (ciclica estrategias)
  ...)

; firma: estrategia estrategia (simbolo simbolo -> simbolo) -> estrategia-3
(define (combinada estrategia-1 estrategia-2 combinador)
  ...)

; firma: simbolo simbolo -> simbolo
(define (jugada-mas-dura a b)
  ...)

; firma: simbolo simbolo -> simbolo
(define (jugada-mas-blanda a b)
  ...)

; firma: estrategia-3
(define duro-combinado
  ...)

; firma: estrategia-3
(define blando-combinado
  ...)

; firma: estrategia numero -> estrategia-con-semilla
(define (amable estrategia p)
  ...)
;;; solucion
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

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: estrategia -> estrategia-con-semilla
(define (con-semilla estrategia)
  (lambda (mias suyas semilla)
    (cons (estrategia mias suyas) semilla)))

; firma: estrategia-con-semilla numero -> estrategia-con-semilla
(define (ablandada estrategia p)
  (lambda (mias suyas semilla)
    (let ((resultado (estrategia mias suyas semilla)))
      (if (eq? (car resultado) 'coopera)
          resultado
          (let ((sorteo (aleatorio (cdr resultado) 1000)))
            (cons (if (< (car sorteo) (* 1000 p)) 'coopera 'traiciona)
                  (cdr sorteo)))))))

; Las rondas ya jugadas son el largo de la historia propia: mientras
; sean menos que n, juega primera.
; firma: estrategia natural estrategia -> estrategia
(define (dual primera n segunda)
  (lambda (mias suyas)
    (if (< (length mias) n)
        (primera mias suyas)
        (segunda mias suyas))))

; En la ronda r, contando desde 0, toca la estrategia de la posición
; r módulo k, si la lista tiene k.
; firma: (lista-no-vacia-de estrategia) -> estrategia
(define (ciclica estrategias)
  (lambda (mias suyas)
    (let ((elegida (list-ref estrategias
                             (remainder (length mias) (length estrategias)))))
      (elegida mias suyas))))

; Contra cada rival, la estrategia de dos ve mi historia y la de ese
; rival. El combinador decide con las dos jugadas.
; firma: estrategia estrategia (simbolo simbolo -> simbolo) -> estrategia-3
(define (combinada estrategia-1 estrategia-2 combinador)
  (lambda (mias suyas-1 suyas-2)
    (combinador (estrategia-1 mias suyas-1)
                (estrategia-2 mias suyas-2))))

; firma: simbolo simbolo -> simbolo
(define (jugada-mas-dura a b)
  (if (or (eq? a 'traiciona) (eq? b 'traiciona))
      'traiciona
      'coopera))

; firma: simbolo simbolo -> simbolo
(define (jugada-mas-blanda a b)
  (if (and (eq? a 'traiciona) (eq? b 'traiciona))
      'traiciona
      'coopera))

; firma: estrategia-3
(define duro-combinado (combinada ojo-por-ojo ojo-por-ojo jugada-mas-dura))

; firma: estrategia-3
(define blando-combinado (combinada ojo-por-ojo ojo-por-ojo jugada-mas-blanda))

; Primero con-semilla, después ablandada con p fija: la sección deja a
; ablandada con un solo argumento, la estrategia.
; firma: estrategia numero -> estrategia-con-semilla
(define (amable estrategia p)
  ((componer (seccion-derecha ablandada p) con-semilla) estrategia))
;;; alternativa eligiendo-la-estrategia
; dual, ciclica y combinada eligen primero la estrategia y la aplican
; después: el operador de una aplicación puede ser cualquier expresión
; cuyo valor sea un procedimiento. amable, con la definición de una
; función currificada: dado p, la función de estrategias en estrategias
; con semilla.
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

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: estrategia -> estrategia-con-semilla
(define (con-semilla estrategia)
  (lambda (mias suyas semilla)
    (cons (estrategia mias suyas) semilla)))

; firma: estrategia-con-semilla numero -> estrategia-con-semilla
(define (ablandada estrategia p)
  (lambda (mias suyas semilla)
    (let ((resultado (estrategia mias suyas semilla)))
      (if (eq? (car resultado) 'coopera)
          resultado
          (let ((sorteo (aleatorio (cdr resultado) 1000)))
            (cons (if (< (car sorteo) (* 1000 p)) 'coopera 'traiciona)
                  (cdr sorteo)))))))

; firma: estrategia natural estrategia -> estrategia
(define (dual primera n segunda)
  (lambda (mias suyas)
    ((if (< (length mias) n) primera segunda) mias suyas)))

; firma: (lista-no-vacia-de estrategia) -> estrategia
(define (ciclica estrategias)
  (lambda (mias suyas)
    ((list-ref estrategias (remainder (length mias) (length estrategias)))
     mias
     suyas)))

; firma: estrategia estrategia (simbolo simbolo -> simbolo) -> estrategia-3
(define (combinada estrategia-1 estrategia-2 combinador)
  (lambda (mias suyas-1 suyas-2)
    (combinador (estrategia-1 mias suyas-1)
                (estrategia-2 mias suyas-2))))

; La más dura traiciona si alguna traiciona: si a coopera, decide b.
; firma: simbolo simbolo -> simbolo
(define (jugada-mas-dura a b)
  (if (eq? a 'coopera) b a))

; La más blanda coopera si alguna coopera: si a traiciona, decide b.
; firma: simbolo simbolo -> simbolo
(define (jugada-mas-blanda a b)
  (if (eq? a 'traiciona) b a))

; firma: estrategia-3
(define duro-combinado (combinada ojo-por-ojo ojo-por-ojo jugada-mas-dura))

; firma: estrategia-3
(define blando-combinado (combinada ojo-por-ojo ojo-por-ojo jugada-mas-blanda))

; firma: numero -> (estrategia -> estrategia-con-semilla)
(define (amable-con p)
  (componer (seccion-derecha ablandada p) con-semilla))

; firma: estrategia numero -> estrategia-con-semilla
(define (amable estrategia p)
  ((amable-con p) estrategia))
;;; pruebas
(probar "A: primera ronda, juega la primera" ((dual cooperadora 2 traidora) '() '()) 'coopera)
(probar "A: segunda ronda, todavía la primera"
        ((dual cooperadora 2 traidora) '(coopera) '(coopera))
        'coopera)
(probar "A: tercera ronda, ya la segunda"
        ((dual cooperadora 2 traidora) '(coopera coopera) '(coopera coopera))
        'traiciona)
(probar "A: y sigue con la segunda"
        ((dual cooperadora 2 traidora) '(traiciona traiciona coopera coopera) '(coopera coopera coopera coopera))
        'traiciona)
(probar "A: con n = 0, siempre la segunda" ((dual traidora 0 ojo-por-ojo) '() '()) 'coopera)
(probar "A: la segunda ve las historias"
        ((dual traidora 1 ojo-por-ojo) '(traiciona) '(coopera))
        'coopera)
(probar "A: dos duales a la vez"
        (let ((d1 (dual cooperadora 1 traidora)) (d3 (dual cooperadora 3 traidora)))
          (list (d1 '(coopera) '(coopera)) (d3 '(coopera) '(coopera))))
        '(traiciona coopera))

(probar "B: la ronda 0 usa la primera" ((ciclica (list cooperadora traidora)) '() '()) 'coopera)
(probar "B: la ronda 1 usa la segunda"
        ((ciclica (list cooperadora traidora)) '(coopera) '(coopera))
        'traiciona)
(probar "B: la ronda 2 vuelve a la primera"
        ((ciclica (list cooperadora traidora)) '(traiciona coopera) '(coopera coopera))
        'coopera)
(probar "B: tres estrategias, ronda 2"
        ((ciclica (list cooperadora cooperadora ojo-por-ojo)) '(coopera coopera) '(traiciona coopera))
        'traiciona)
(probar "B: tres estrategias, ronda 4"
        ((ciclica (list traidora cooperadora ojo-por-ojo)) '(coopera coopera coopera coopera) '(traiciona coopera coopera coopera))
        'coopera)
(probar "B: una sola estrategia" ((ciclica (list traidora)) '(coopera coopera) '(coopera coopera)) 'traiciona)
(probar "B: dos cíclicas a la vez"
        (let ((ct (ciclica (list cooperadora traidora))) (tc (ciclica (list traidora cooperadora))))
          (list (ct '() '()) (tc '() '())))
        '(coopera traiciona))

(probar "C: combinadas con un combinador cualquiera"
        ((combinada cooperadora traidora (lambda (a b) b)) '() '() '())
        'traiciona)
(probar "C: cada estrategia ve a su rival"
        ((combinada ojo-por-ojo cooperadora (lambda (a b) a)) '(coopera) '(traiciona) '(coopera))
        'traiciona)
(probar "C: el segundo rival"
        ((combinada cooperadora ojo-por-ojo (lambda (a b) b)) '(coopera) '(coopera) '(traiciona))
        'traiciona)
(probar "C: las dos jugadas, en orden"
        ((combinada traidora cooperadora (lambda (a b) (if (eq? a b) 'coopera a))) '() '() '())
        'traiciona)
(probar "C: la más dura" (map (lambda (par) (jugada-mas-dura (car par) (cdr par)))
                              '((coopera . coopera) (coopera . traiciona) (traiciona . coopera) (traiciona . traiciona)))
        '(coopera traiciona traiciona traiciona))
(probar "C: la más blanda" (map (lambda (par) (jugada-mas-blanda (car par) (cdr par)))
                                '((coopera . coopera) (coopera . traiciona) (traiciona . coopera) (traiciona . traiciona)))
        '(coopera coopera coopera traiciona))
(probar "C: el duro, primera ronda" (duro-combinado '() '() '()) 'coopera)
(probar "C: el duro con una traición" (duro-combinado '(coopera) '(traiciona) '(coopera)) 'traiciona)
(probar "C: el duro con la traición del segundo" (duro-combinado '(coopera) '(coopera) '(traiciona)) 'traiciona)
(probar "C: el blando con una traición" (blando-combinado '(coopera) '(traiciona) '(coopera)) 'coopera)
(probar "C: el blando con dos" (blando-combinado '(coopera) '(traiciona) '(traiciona)) 'traiciona)

(probar "D: si la estrategia coopera, no se sortea" ((amable cooperadora 1/2) '() '() 42) '(coopera . 42))
(probar "D: traiciona y el sorteo da cooperar" ((amable traidora 1/3) '() '() 13) '(coopera . 235298))
(probar "D: traiciona y el sorteo no alcanza" ((amable traidora 1/3) '() '() 5) '(traiciona . 100842))
(probar "D: ojo-por-ojo, con p = 1" ((amable ojo-por-ojo 1) '(coopera) '(traiciona) 5) '(coopera . 100842))
(probar "D: dos a la vez"
        (let ((nunca (amable traidora 0)) (siempre (amable traidora 1)))
          (list (nunca '() '() 3) (car (siempre '() '() 3))))
        (list (cons 'traiciona (cdr (aleatorio 3 1000))) 'coopera))
