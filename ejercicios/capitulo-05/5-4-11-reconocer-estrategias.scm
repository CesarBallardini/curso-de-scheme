; fuentes: P2-10, P2-14, MITP-ps4prs-2
;;; propuesto
; El dilema del prisionero de los ejercicios 5-3-24 y 5-3-25, ahora
; también de a tres. Las jugadas son coopera y traiciona, y la historia
; de un jugador es la lista de sus jugadas, la más reciente primero.
; Una estrategia de tres jugadores recibe la historia propia y las de
; los dos rivales, y devuelve la jugada de la ronda siguiente: su firma,
; (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> simbolo,
; se abrevia estrategia-3. Con semilla, recibe además una semilla y
; devuelve el par (jugada . semilla-nueva), como en 5-3-25.
; A. Cinco estrategias de tres: cooperadora-3, que siempre coopera;
;    traidora-3, que siempre traiciona; azarosa-3, con semilla, que
;    sortea (aleatorio semilla 1000), que da (k . semilla-nueva), y
;    coopera si k < 500; ojo-por-ojo-duro, que traiciona si alguno de los
;    dos rivales traicionó en la ronda anterior, y ojo-por-ojo-blando,
;    que traiciona solo si los dos traicionaron en la ronda anterior.
;    Las dos ojo-por-ojo cooperan en la primera ronda. Con alguno? y
;    todos? sobre la lista de las dos historias de los rivales.
; B. Tres preguntas sobre la historia de un rival: siempre-coopero? y
;    alguna-vez-traiciono? (con todos? y alguno?), y juega-como?, que
;    recibe una estrategia de tres, la historia h de un jugador y las de
;    sus dos rivales, y dice si en cada ronda de h el jugador jugó lo que
;    esa estrategia habría jugado con las historias hasta la ronda
;    anterior.
; C. intolerante: coopera durante las diez primeras rondas; después,
;    traiciona si los dos rivales cooperaron siempre, y si no coopera.
; D. ingenuo?: recibe mi historia y la de un rival, y dice si el rival
;    respondió cooperando cada vez que yo traicioné, habiéndolo hecho yo
;    alguna vez. respuestas, dada, junta cada jugada mía con la que el
;    rival jugó en la ronda siguiente. Con filtrar y todos?.
; E. perdonadora, para dos jugadores (mias suyas): perdona una traición
;    aislada; traiciona solo si el rival traicionó en cada una de sus dos
;    últimas jugadas. Con todos? y primeros.
; (ojo-por-ojo-duro '(coopera) '(traiciona) '(coopera))    ; ⇒ traiciona
; (ojo-por-ojo-blando '(coopera) '(traiciona) '(coopera))  ; ⇒ coopera
; (azarosa-3 '() '() '() 13)                               ; ⇒ (coopera . 235298)
; (ingenuo? '(coopera traiciona) '(coopera coopera))       ; ⇒ #t
; (perdonadora '(coopera coopera) '(traiciona coopera))    ; ⇒ coopera

; filtrar, alguno? y todos?, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; primeros, de la sección 3.3.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Los pares (mi jugada . su respuesta): cada jugada mía, salvo la más
; reciente, con la que el rival jugó en la ronda siguiente. Las dos
; historias tienen el mismo largo.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (respuestas mias suyas)
  (if (or (null? mias) (null? (cdr mias)))
      '()
      (cons (cons (cadr mias) (car suyas))
            (respuestas (cdr mias) (cdr suyas)))))

; firma: estrategia-3
(define (cooperadora-3 mias suyas-1 suyas-2)
  ...)

; firma: estrategia-3
(define (traidora-3 mias suyas-1 suyas-2)
  ...)

; firma: estrategia-3-con-semilla
(define (azarosa-3 mias suyas-1 suyas-2 semilla)
  ...)

; firma: estrategia-3
(define (ojo-por-ojo-duro mias suyas-1 suyas-2)
  ...)

; firma: estrategia-3
(define (ojo-por-ojo-blando mias suyas-1 suyas-2)
  ...)

; firma: (lista-de simbolo) -> booleano
(define (siempre-coopero? historia)
  ...)

; firma: (lista-de simbolo) -> booleano
(define (alguna-vez-traiciono? historia)
  ...)

; firma: estrategia-3 (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> booleano
(define (juega-como? estrategia h otras-1 otras-2)
  ...)

; firma: estrategia-3
(define (intolerante mias suyas-1 suyas-2)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (ingenuo? mias suyas)
  ...)

; firma: estrategia
(define (perdonadora mias suyas)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (respuestas mias suyas)
  (if (or (null? mias) (null? (cdr mias)))
      '()
      (cons (cons (cadr mias) (car suyas))
            (respuestas (cdr mias) (cdr suyas)))))

; firma: estrategia-3
(define (cooperadora-3 mias suyas-1 suyas-2)
  'coopera)

; firma: estrategia-3
(define (traidora-3 mias suyas-1 suyas-2)
  'traiciona)

; La mitad de los mil números posibles, del 0 al 499, dan cooperar.
; firma: estrategia-3-con-semilla
(define (azarosa-3 mias suyas-1 suyas-2 semilla)
  (let ((sorteo (aleatorio semilla 1000)))
    (cons (if (< (car sorteo) 500) 'coopera 'traiciona)
          (cdr sorteo))))

; La pregunta que se le hace a cada historia rival: ¿su jugada más
; reciente fue una traición? Una historia vacía no traicionó.
; firma: (lista-de simbolo) -> booleano
(define (traiciono-la-ultima? historia)
  (and (pair? historia) (eq? (car historia) 'traiciona)))

; Duro: basta con que alguno de los dos haya traicionado.
; firma: estrategia-3
(define (ojo-por-ojo-duro mias suyas-1 suyas-2)
  (if (alguno? traiciono-la-ultima? (list suyas-1 suyas-2))
      'traiciona
      'coopera))

; Blando: tienen que haber traicionado los dos.
; firma: estrategia-3
(define (ojo-por-ojo-blando mias suyas-1 suyas-2)
  (if (todos? traiciono-la-ultima? (list suyas-1 suyas-2))
      'traiciona
      'coopera))

; firma: (lista-de simbolo) -> booleano
(define (siempre-coopero? historia)
  (todos? (lambda (jugada) (eq? jugada 'coopera)) historia))

; firma: (lista-de simbolo) -> booleano
(define (alguna-vez-traiciono? historia)
  (alguno? (lambda (jugada) (eq? jugada 'traiciona)) historia))

; La jugada más reciente de h tiene que ser la de la estrategia con las
; tres historias de antes, los cdr; y lo mismo con las rondas
; anteriores. Las tres historias tienen el mismo largo.
; firma: estrategia-3 (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> booleano
(define (juega-como? estrategia h otras-1 otras-2)
  (or (null? h)
      (and (eq? (car h) (estrategia (cdr h) (cdr otras-1) (cdr otras-2)))
           (juega-como? estrategia (cdr h) (cdr otras-1) (cdr otras-2)))))

; Las rondas jugadas son el largo de la historia propia.
; firma: estrategia-3
(define (intolerante mias suyas-1 suyas-2)
  (if (and (>= (length mias) 10)
           (todos? siempre-coopero? (list suyas-1 suyas-2)))
      'traiciona
      'coopera))

; Las respuestas a mis traiciones, y todas fueron cooperar. Si nunca
; traicioné, todos? daría #t sin mirar nada: por eso se pide que haya
; alguna.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (ingenuo? mias suyas)
  (let ((tras-mis-traiciones
         (filtrar (lambda (r) (eq? (car r) 'traiciona))
                  (respuestas mias suyas))))
    (and (not (null? tras-mis-traiciones))
         (todos? (lambda (r) (eq? (cdr r) 'coopera)) tras-mis-traiciones))))

; Las dos últimas jugadas del rival son las dos primeras de su historia;
; si jugó menos de dos rondas, no hay a quién castigar.
; firma: estrategia
(define (perdonadora mias suyas)
  (if (and (>= (length suyas) 2)
           (todos? (lambda (jugada) (eq? jugada 'traiciona)) (primeros 2 suyas)))
      'traiciona
      'coopera))
;;; alternativa con-recursion-y-sufijos
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (respuestas mias suyas)
  (if (or (null? mias) (null? (cdr mias)))
      '()
      (cons (cons (cadr mias) (car suyas))
            (respuestas (cdr mias) (cdr suyas)))))

; firma: estrategia-3
(define (cooperadora-3 mias suyas-1 suyas-2)
  'coopera)

; firma: estrategia-3
(define (traidora-3 mias suyas-1 suyas-2)
  'traiciona)

; firma: estrategia-3-con-semilla
(define (azarosa-3 mias suyas-1 suyas-2 semilla)
  (let ((sorteo (aleatorio semilla 1000)))
    (cons (if (< (car sorteo) 500) 'coopera 'traiciona)
          (cdr sorteo))))

; Las dos de primer orden, con las preguntas escritas: la vacía no
; traicionó.
; firma: estrategia-3
(define (ojo-por-ojo-duro mias suyas-1 suyas-2)
  (if (or (and (pair? suyas-1) (eq? (car suyas-1) 'traiciona))
          (and (pair? suyas-2) (eq? (car suyas-2) 'traiciona)))
      'traiciona
      'coopera))

; firma: estrategia-3
(define (ojo-por-ojo-blando mias suyas-1 suyas-2)
  (if (and (pair? suyas-1) (eq? (car suyas-1) 'traiciona)
           (pair? suyas-2) (eq? (car suyas-2) 'traiciona))
      'traiciona
      'coopera))

; Cooperó siempre si no tiene ninguna traición: el filtro de las
; traiciones queda vacío.
; firma: (lista-de simbolo) -> booleano
(define (siempre-coopero? historia)
  (null? (filtrar (lambda (jugada) (eq? jugada 'traiciona)) historia)))

; firma: (lista-de simbolo) -> booleano
(define (alguna-vez-traiciono? historia)
  (not (siempre-coopero? historia)))

; Los sufijos no vacíos de una lista: la lista, su cdr, y así.
; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (sufijos l)
  (if (null? l)
      '()
      (cons l (sufijos (cdr l)))))

; Cada ronda es un sufijo de las tres historias: map de tres listas da
; una respuesta por ronda, y todos? pide que todas sean #t.
; firma: estrategia-3 (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> booleano
(define (juega-como? estrategia h otras-1 otras-2)
  (todos? (lambda (acerto) acerto)
          (map (lambda (sh s1 s2)
                 (eq? (car sh) (estrategia (cdr sh) (cdr s1) (cdr s2))))
               (sufijos h)
               (sufijos otras-1)
               (sufijos otras-2))))

; firma: estrategia-3
(define (intolerante mias suyas-1 suyas-2)
  (if (and (>= (length mias) 10)
           (siempre-coopero? suyas-1)
           (siempre-coopero? suyas-2))
      'traiciona
      'coopera))

; Recursión directa sobre las dos historias: hubo alguna traición mía
; con respuesta, y ninguna respuesta fue una traición.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (ingenuo? mias suyas)
  (and (alguno? (lambda (r) (eq? (car r) 'traiciona)) (respuestas mias suyas))
       (not (alguno? (lambda (r) (and (eq? (car r) 'traiciona) (eq? (cdr r) 'traiciona)))
                     (respuestas mias suyas)))))

; firma: estrategia
(define (perdonadora mias suyas)
  (if (and (pair? suyas) (pair? (cdr suyas))
           (eq? (car suyas) 'traiciona)
           (eq? (cadr suyas) 'traiciona))
      'traiciona
      'coopera))
;;; pruebas
; Una historia de k cooperaciones.
(define (cooperaciones k)
  (if (= k 0)
      '()
      (cons 'coopera (cooperaciones (- k 1)))))

; Las tres historias después de k rondas entre e0, e1 y e2. Cada uno
; recibe su historia y después las de los otros dos, en el orden 0, 1, 2.
(define (partida e0 e1 e2 k)
  (if (= k 0)
      (list '() '() '())
      (let* ((antes (partida e0 e1 e2 (- k 1)))
             (h0 (car antes))
             (h1 (cadr antes))
             (h2 (caddr antes)))
        (list (cons (e0 h0 h1 h2) h0)
              (cons (e1 h1 h0 h2) h1)
              (cons (e2 h2 h0 h1) h2)))))

(probar "A: cooperadora-3" (cooperadora-3 '(coopera) '(traiciona) '(traiciona)) 'coopera)
(probar "A: cooperadora-3 en la primera ronda" (cooperadora-3 '() '() '()) 'coopera)
(probar "A: traidora-3" (traidora-3 '(coopera) '(coopera) '(coopera)) 'traiciona)
(probar "A: traidora-3 en la primera ronda" (traidora-3 '() '() '()) 'traiciona)
(probar "A: azarosa-3 coopera" (azarosa-3 '() '() '() 13) '(coopera . 235298))
(probar "A: azarosa-3 traiciona" (azarosa-3 '(coopera) '(coopera) '(coopera) 5) '(traiciona . 100842))
(probar "A: azarosa-3 devuelve la semilla del sorteo"
        (cdr (azarosa-3 '() '() '() 2026))
        (cdr (aleatorio 2026 1000)))
(probar "A: duro en la primera ronda" (ojo-por-ojo-duro '() '() '()) 'coopera)
(probar "A: duro, traicionó el primero" (ojo-por-ojo-duro '(coopera) '(traiciona) '(coopera)) 'traiciona)
(probar "A: duro, traicionó el segundo" (ojo-por-ojo-duro '(coopera) '(coopera) '(traiciona)) 'traiciona)
(probar "A: duro, ninguno traicionó" (ojo-por-ojo-duro '(traiciona) '(coopera) '(coopera)) 'coopera)
(probar "A: duro, las traiciones viejas no cuentan"
        (ojo-por-ojo-duro '(coopera coopera) '(coopera traiciona) '(coopera traiciona))
        'coopera)
(probar "A: blando en la primera ronda" (ojo-por-ojo-blando '() '() '()) 'coopera)
(probar "A: blando, traicionó uno solo" (ojo-por-ojo-blando '(coopera) '(traiciona) '(coopera)) 'coopera)
(probar "A: blando, traicionaron los dos" (ojo-por-ojo-blando '(coopera) '(traiciona) '(traiciona)) 'traiciona)
(probar "A: blando, las traiciones viejas no cuentan"
        (ojo-por-ojo-blando '(coopera coopera) '(coopera traiciona) '(traiciona traiciona))
        'coopera)
(probar "A: duro y blando contra una traidora"
        (partida ojo-por-ojo-duro ojo-por-ojo-blando traidora-3 6)
        '((traiciona traiciona traiciona traiciona traiciona coopera)
          (traiciona traiciona traiciona traiciona coopera coopera)
          (traiciona traiciona traiciona traiciona traiciona traiciona)))
(probar-error "A: una estrategia de tres recibe tres historias" (ojo-por-ojo-blando '() '()))

(probar "B: siempre cooperó" (siempre-coopero? '(coopera coopera coopera)) #t)
(probar "B: no siempre cooperó" (siempre-coopero? '(coopera traiciona coopera)) #f)
(probar "B: la historia vacía cooperó siempre" (siempre-coopero? '()) #t)
(probar "B: traicionó alguna vez" (alguna-vez-traiciono? '(coopera coopera traiciona)) #t)
(probar "B: nunca traicionó" (alguna-vez-traiciono? '(coopera coopera)) #f)
(probar "B: la historia vacía no traicionó" (alguna-vez-traiciono? '()) #f)
(probar "B: una es la negación de la otra"
        (map (lambda (h) (eq? (alguna-vez-traiciono? h) (not (siempre-coopero? h))))
             '(() (coopera) (traiciona) (coopera traiciona) (traiciona traiciona)))
        '(#t #t #t #t #t))
(probar "B: juega-como?, el blando de una partida"
        (let ((g (partida traidora-3 ojo-por-ojo-blando ojo-por-ojo-duro 6)))
          (juega-como? ojo-por-ojo-blando (cadr g) (car g) (caddr g)))
        #t)
(probar "B: juega-como?, el duro de una partida"
        (let ((g (partida traidora-3 ojo-por-ojo-blando ojo-por-ojo-duro 6)))
          (juega-como? ojo-por-ojo-duro (caddr g) (car g) (cadr g)))
        #t)
(probar "B: juega-como?, el blando no juega como el duro"
        (let ((g (partida ojo-por-ojo-duro ojo-por-ojo-blando traidora-3 6)))
          (list (juega-como? ojo-por-ojo-duro (cadr g) (car g) (caddr g))
                (juega-como? ojo-por-ojo-blando (car g) (cadr g) (caddr g))))
        '(#f #f))
(probar "B: juega-como?, dos estrategias explican la misma historia"
        (let ((g (partida traidora-3 ojo-por-ojo-blando cooperadora-3 6)))
          (list (juega-como? ojo-por-ojo-blando (cadr g) (car g) (caddr g))
                (juega-como? cooperadora-3 (cadr g) (car g) (caddr g))
                (juega-como? ojo-por-ojo-duro (cadr g) (car g) (caddr g))))
        '(#t #t #f))
(probar "B: juega-como?, sin rondas" (juega-como? traidora-3 '() '() '()) #t)
(probar "B: juega-como?, la traición más reciente todavía no cuenta"
        (juega-como? ojo-por-ojo-duro '(coopera coopera) '(traiciona coopera) '(coopera coopera))
        #t)
(probar "B: juega-como?, la primera ronda distinta"
        (juega-como? ojo-por-ojo-duro '(traiciona traiciona) '(traiciona coopera) '(coopera coopera))
        #f)

(probar "C: las nueve primeras, coopera"
        (intolerante (cooperaciones 9) (cooperaciones 9) (cooperaciones 9))
        'coopera)
(probar "C: en la ronda once castiga"
        (intolerante (cooperaciones 10) (cooperaciones 10) (cooperaciones 10))
        'traiciona)
(probar "C: si uno traicionó alguna vez, coopera"
        (intolerante (cooperaciones 10) (cooperaciones 10) (cons 'coopera (cons 'traiciona (cooperaciones 8))))
        'coopera)
(probar "C: contra dos cooperadoras"
        (car (partida intolerante cooperadora-3 cooperadora-3 12))
        (cons 'traiciona (cons 'traiciona (cooperaciones 10))))
(probar "C: contra una cooperadora y un duro"
        (car (partida intolerante cooperadora-3 ojo-por-ojo-duro 13))
        (cons 'coopera (cons 'traiciona (cons 'traiciona (cooperaciones 10)))))

(probar "D: nunca traicioné" (ingenuo? '(coopera coopera coopera) '(coopera coopera coopera)) #f)
(probar "D: cooperó después de mi traición"
        (ingenuo? '(coopera traiciona coopera) '(coopera coopera coopera))
        #t)
(probar "D: respondió traicionando"
        (ingenuo? '(coopera traiciona coopera) '(traiciona coopera coopera))
        #f)
(probar "D: mi traición más reciente todavía no tiene respuesta"
        (ingenuo? '(traiciona coopera) '(coopera coopera))
        #f)
(probar "D: dos traiciones, una respuesta mala"
        (ingenuo? '(coopera traiciona coopera traiciona) '(coopera coopera traiciona coopera))
        #f)
(probar "D: dos traiciones, dos respuestas buenas"
        (ingenuo? '(coopera traiciona coopera traiciona) '(coopera coopera coopera traiciona))
        #t)
(probar "D: sin rondas" (ingenuo? '() '()) #f)

(probar "E: la primera ronda" (perdonadora '() '()) 'coopera)
(probar "E: una traición aislada" (perdonadora '(coopera coopera) '(traiciona coopera)) 'coopera)
(probar "E: dos traiciones seguidas" (perdonadora '(coopera coopera) '(traiciona traiciona)) 'traiciona)
(probar "E: una sola ronda jugada" (perdonadora '(coopera) '(traiciona)) 'coopera)
(probar "E: la anterior fue cooperar"
        (perdonadora '(coopera coopera coopera) '(coopera traiciona traiciona))
        'coopera)
(probar "E: las dos últimas, aunque antes cooperó"
        (perdonadora '(coopera coopera coopera) '(traiciona traiciona coopera))
        'traiciona)
