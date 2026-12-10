; fuentes: —
; Un turnero de guardias: los días de la semana y las personas se repiten
; sin fin, y cada día le toca a la persona que sigue. Sin números: solo
; símbolos y pares.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; ciclo: los elementos de una lista no vacía, repetidos sin fin. Cuando
; se acaba la lista, vuelve a empezar.
; firma: (lista-no-vacia-de a) -> (flujo-de a)
(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

(define dias
  (ciclo '(lunes martes miercoles jueves viernes sabado domingo)))

(define personas
  (ciclo '(ana beto carla)))

(primeros 9 dias)        ; ⇒ (lunes martes miercoles jueves viernes sabado domingo lunes martes)
(primeros 5 personas)    ; ⇒ (ana beto carla ana beto)

; emparejar-flujos: el flujo de los pares (x . y) de los elementos de dos
; flujos, posición por posición.
; firma: (flujo-de a) (flujo-de b) -> (flujo-de (par-de a b))
(define (emparejar-flujos a b)
  (cons (cons (cabeza a) (cabeza b))
        (delay (emparejar-flujos (cola a) (cola b)))))

(define turnos
  (emparejar-flujos dias personas))

(primeros 4 turnos)      ; ⇒ ((lunes . ana) (martes . beto) (miercoles . carla) (jueves . ana))
(primeros 10 turnos)
; ⇒ ((lunes . ana) (martes . beto) (miercoles . carla) (jueves . ana) (viernes . beto) (sabado . carla) (domingo . ana) (lunes . beto) (martes . carla) (miercoles . ana))

; de-fin-de-semana: los turnos de sábado y domingo. Un filtro: salta los
; turnos de los otros días, y deja prometido el resto.
; firma: (flujo-de (par-de simbolo simbolo)) -> (flujo-de (par-de simbolo simbolo))
(define (de-fin-de-semana s)
  (if (memq (car (cabeza s)) '(sabado domingo))
      (cons (cabeza s) (delay (de-fin-de-semana (cola s))))
      (de-fin-de-semana (cola s))))

(primeros 6 (de-fin-de-semana turnos))
; ⇒ ((sabado . carla) (domingo . ana) (sabado . ana) (domingo . beto) (sabado . beto) (domingo . carla))

; dia-del-primer-domingo: en qué día, contando desde 1, le toca a una
; persona su primer domingo. Una búsqueda: recorre el flujo hasta
; encontrar el turno. Como los turnos se repiten, a cada persona le toca
; algún domingo, y la búsqueda termina.
; firma: simbolo (flujo-de (par-de simbolo simbolo)) -> natural-positivo
(define (dia-del-primer-domingo persona s)
  (if (equal? (cabeza s) (cons 'domingo persona))
      1
      (+ 1 (dia-del-primer-domingo persona (cola s)))))

(dia-del-primer-domingo 'ana turnos)    ; ⇒ 7
(map (lambda (p) (dia-del-primer-domingo p turnos)) '(ana beto carla))
                                        ; ⇒ (7 14 21)
