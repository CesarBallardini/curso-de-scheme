; fuentes: P2-8, MITP-ps4prs-5
;;; propuesto
; El juego, las historias y las estrategias son los del ejercicio
; 5-3-24: jugadas coopera y traiciona, historias con la más reciente
; primero, y una estrategia es una función de las dos historias que
; devuelve una jugada. Para jugar al azar sin efectos, una estrategia
; con semilla recibe además una semilla y devuelve un par: la jugada y la
; semilla para la ronda siguiente, (jugada . semilla-nueva). Su firma,
; (lista-de simbolo) (lista-de simbolo) entero -> (par-de simbolo entero),
; se abrevia estrategia-con-semilla.
; A. con-semilla: recibe una estrategia y devuelve la estrategia con
;    semilla que juega lo mismo y devuelve la semilla sin cambios.
; B. amable: recibe una estrategia y una probabilidad p, un racional
;    entre 0 y 1, y devuelve la estrategia con semilla que juega como la
;    estrategia, salvo que cuando esta traiciona, coopera con
;    probabilidad p. Así: si la estrategia coopera, el resultado es
;    (coopera . semilla), sin sortear; si traiciona, se sortea una sola
;    vez, (aleatorio semilla 1000), que da (k . semilla-nueva), y el
;    resultado es (coopera . semilla-nueva) si k < 1000 p, o
;    (traiciona . semilla-nueva) si no.
; C. traidora-amable y ojo-por-ojo-amable: traidora y ojo-por-ojo, que
;    cuando traicionan cooperan con probabilidad 1/10.
; D. cantidad-de-cooperaciones: recibe una estrategia con semilla, las
;    dos historias, una semilla y un natural k, y cuenta cuántas de k
;    jugadas seguidas de la estrategia, con las mismas historias, son
;    cooperaciones; cada jugada usa la semilla que dejó la anterior.
; ((con-semilla traidora) '() '() 7)                      ; ⇒ (traiciona . 7)
; ((amable cooperadora 1/2) '() '() 42)                    ; ⇒ (coopera . 42)
; ((amable traidora 1/3) '() '() 13)                       ; ⇒ (coopera . 235298)
; (cantidad-de-cooperaciones (amable traidora 1/3) '() '() 2026 300)  ; ⇒ 100

; Tres estrategias del ejercicio 5-3-24.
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
  ...)

; firma: estrategia numero -> estrategia-con-semilla
(define (amable estrategia p)
  ...)

; firma: estrategia-con-semilla
(define traidora-amable
  ...)

; firma: estrategia-con-semilla
(define ojo-por-ojo-amable
  ...)

; firma: estrategia-con-semilla (lista-de simbolo) (lista-de simbolo) entero natural -> natural
(define (cantidad-de-cooperaciones estrategia mias suyas semilla k)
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

; La jugada de la estrategia, con la semilla tal como llegó.
; firma: estrategia -> estrategia-con-semilla
(define (con-semilla estrategia)
  (lambda (mias suyas semilla)
    (cons (estrategia mias suyas) semilla)))

; Si la estrategia traiciona, se sortea un número de 0 a 999: si es
; menor que 1000 p, coopera. La semilla nueva es la del sorteo.
; firma: estrategia numero -> estrategia-con-semilla
(define (amable estrategia p)
  (lambda (mias suyas semilla)
    (if (eq? (estrategia mias suyas) 'coopera)
        (cons 'coopera semilla)
        (let ((sorteo (aleatorio semilla 1000)))
          (cons (if (< (car sorteo) (* 1000 p)) 'coopera 'traiciona)
                (cdr sorteo))))))

; Lo que devuelve amable ya es la estrategia: basta con darle nombre.
; firma: estrategia-con-semilla
(define traidora-amable (amable traidora 1/10))

; firma: estrategia-con-semilla
(define ojo-por-ojo-amable (amable ojo-por-ojo 1/10))

; Cada jugada da la semilla de la siguiente: la recursión la pasa.
; firma: estrategia-con-semilla (lista-de simbolo) (lista-de simbolo) entero natural -> natural
(define (cantidad-de-cooperaciones estrategia mias suyas semilla k)
  (if (= k 0)
      0
      (let ((resultado (estrategia mias suyas semilla)))
        (+ (if (eq? (car resultado) 'coopera) 1 0)
           (cantidad-de-cooperaciones estrategia mias suyas (cdr resultado) (- k 1))))))
;;; alternativa ablandada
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

; ablandada hace el trabajo sobre una estrategia que ya tiene semilla:
; si la jugada es una traición, la vuelve a decidir con un sorteo que
; parte de la semilla que dejó esa jugada. Sirve también para ablandar
; una estrategia al azar.
; firma: estrategia-con-semilla numero -> estrategia-con-semilla
(define (ablandada estrategia p)
  (lambda (mias suyas semilla)
    (let ((resultado (estrategia mias suyas semilla)))
      (if (eq? (car resultado) 'coopera)
          resultado
          (let ((sorteo (aleatorio (cdr resultado) 1000)))
            (cons (if (< (car sorteo) (* 1000 p)) 'coopera 'traiciona)
                  (cdr sorteo)))))))

; firma: estrategia numero -> estrategia-con-semilla
(define (amable estrategia p)
  (ablandada (con-semilla estrategia) p))

; firma: estrategia-con-semilla
(define traidora-amable (amable traidora 1/10))

; firma: estrategia-con-semilla
(define ojo-por-ojo-amable (amable ojo-por-ojo 1/10))

; Con un acumulador y let con nombre: un proceso iterativo.
; firma: estrategia-con-semilla (lista-de simbolo) (lista-de simbolo) entero natural -> natural
(define (cantidad-de-cooperaciones estrategia mias suyas semilla k)
  (let contar ((restantes k) (semilla semilla) (cuenta 0))
    (if (= restantes 0)
        cuenta
        (let ((resultado (estrategia mias suyas semilla)))
          (contar (- restantes 1)
                  (cdr resultado)
                  (if (eq? (car resultado) 'coopera) (+ cuenta 1) cuenta))))))
;;; pruebas
(probar "A: traidora con semilla" ((con-semilla traidora) '() '() 7) '(traiciona . 7))
(probar "A: cooperadora con semilla" ((con-semilla cooperadora) '(traiciona) '(coopera) 99) '(coopera . 99))
(probar "A: ojo-por-ojo con semilla" ((con-semilla ojo-por-ojo) '(coopera) '(traiciona) 3) '(traiciona . 3))
(probar "A: dos a la vez"
        (let ((t (con-semilla traidora)) (o (con-semilla ojo-por-ojo)))
          (list (t '() '() 1) (o '() '() 2)))
        '((traiciona . 1) (coopera . 2)))
(probar "B: si la estrategia coopera, no se sortea" ((amable cooperadora 1/2) '() '() 42) '(coopera . 42))
(probar "B: ojo-por-ojo coopera, no se sortea"
        ((amable ojo-por-ojo 1/2) '(coopera) '(coopera) 42)
        '(coopera . 42))
(probar "B: traiciona y el sorteo da cooperar" ((amable traidora 1/3) '() '() 13) '(coopera . 235298))
(probar "B: traiciona y el sorteo no alcanza" ((amable traidora 1/3) '() '() 5) '(traiciona . 100842))
(probar "B: la semilla nueva es la del sorteo"
        (cdr ((amable traidora 1/3) '() '() 2026))
        (cdr (aleatorio 2026 1000)))
(probar "B: con p = 0 nunca coopera" ((amable traidora 0) '() '() 13) '(traiciona . 235298))
(probar "B: con p = 1 siempre coopera" ((amable traidora 1) '() '() 5) '(coopera . 100842))
(probar "B: ojo-por-ojo traiciona y el sorteo decide"
        ((amable ojo-por-ojo 1/3) '(coopera) '(traiciona) 13)
        '(coopera . 235298))
(probar "B: dos a la vez"
        (let ((nunca (amable traidora 0)) (siempre (amable traidora 1)))
          (list (car (nunca '() '() 3)) (car (siempre '() '() 3))))
        '(traiciona coopera))
(probar "C: traidora-amable, con la semilla 13" (traidora-amable '() '() 13) '(traiciona . 235298))
(probar "C: ojo-por-ojo-amable, si el rival cooperó" (ojo-por-ojo-amable '() '(coopera) 13) '(coopera . 13))
(probar "C: ojo-por-ojo-amable, si el rival traicionó"
        (ojo-por-ojo-amable '(coopera) '(traiciona) 5)
        '(traiciona . 100842))
(probar "D: ninguna jugada" (cantidad-de-cooperaciones traidora-amable '() '() 7 0) 0)
(probar "D: cooperadora coopera siempre"
        (cantidad-de-cooperaciones (con-semilla cooperadora) '() '() 1 10)
        10)
(probar "D: traidora nunca" (cantidad-de-cooperaciones (con-semilla traidora) '() '() 1 10) 0)
(probar "D: un tercio de 300" (cantidad-de-cooperaciones (amable traidora 1/3) '() '() 2026 300) 100)
(probar "D: traidora-amable, de 1000" (cantidad-de-cooperaciones traidora-amable '() '() 7 1000) 96)
(probar "D: ojo-por-ojo-amable contra una traición, de 1000"
        (cantidad-de-cooperaciones ojo-por-ojo-amable '() '(traiciona) 7 1000)
        96)
(probar "D: ojo-por-ojo-amable contra una cooperación"
        (cantidad-de-cooperaciones ojo-por-ojo-amable '() '(coopera) 7 50)
        50)
(probar "D: la mitad de 100" (cantidad-de-cooperaciones (amable traidora 1/2) '() '() 1 100) 41)
