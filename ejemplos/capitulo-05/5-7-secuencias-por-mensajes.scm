; fuentes: CA-ej-secuencia-por-mensajes, CA-ej-lista-a-secuencia, CA-ej-nim-procedimental
; Una secuencia de enteros consecutivos, de a hasta b, guardada solo por
; sus dos extremos. La secuencia es un procedimiento: recibe un mensaje,
; un símbolo que dice qué se le pregunta, y responde.

; firma: entero entero -> secuencia
(define (secuencia-entre a b)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (> a b))
      ((primero) a)
      ((resto) (secuencia-entre (+ a 1) b))
      ((largo) (if (> a b) 0 (+ (- b a) 1)))
      (else 'mensaje-desconocido))))

(define del-7-al-250 (secuencia-entre 7 250))

(del-7-al-250 'primero)                        ; ⇒ 7
(del-7-al-250 'largo)                          ; ⇒ 244
((del-7-al-250 'resto) 'primero)               ; ⇒ 8
(del-7-al-250 'vacia?)                         ; ⇒ #f
((secuencia-entre 5 4) 'vacia?)                ; ⇒ #t
(del-7-al-250 'ultimo)                         ; ⇒ mensaje-desconocido

; La interfaz: un procedimiento por mensaje, como los selectores de la
; sección 4.1. Quien usa secuencias no escribe mensajes.
; firma: secuencia -> booleano
(define (secuencia-vacia? s)
  (s 'vacia?))

; firma: secuencia -> entero
(define (secuencia-primero s)
  (s 'primero))

; firma: secuencia -> secuencia
(define (secuencia-resto s)
  (s 'resto))

; firma: secuencia -> natural
(define (secuencia-largo s)
  (s 'largo))

(secuencia-primero (secuencia-resto (secuencia-resto del-7-al-250)))
                                               ; ⇒ 9
(secuencia-largo (secuencia-resto del-7-al-250)) ; ⇒ 243

; Una función que usa solo la interfaz: la suma de los elementos.
; firma: secuencia -> numero
(define (suma-de-secuencia s)
  (if (secuencia-vacia? s)
      0
      (+ (secuencia-primero s) (suma-de-secuencia (secuencia-resto s)))))

(suma-de-secuencia (secuencia-entre 1 10))     ; ⇒ 55
(suma-de-secuencia (secuencia-entre 1 0))      ; ⇒ 0

; Otra representación: una secuencia que envuelve una lista y pasa
; cada mensaje a la primitiva de listas que corresponde.
; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista l)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (null? l))
      ((primero) (car l))
      ((resto) (secuencia-de-lista (cdr l)))
      ((largo) (length l))
      (else 'mensaje-desconocido))))

(define pocos (secuencia-de-lista '(4 3 7 9)))

(secuencia-primero pocos)                      ; ⇒ 4
(secuencia-largo pocos)                        ; ⇒ 4
(suma-de-secuencia pocos)                      ; ⇒ 23
(pocos 'ultimo)                                ; ⇒ mensaje-desconocido

; Las dos conviven: suma-de-secuencia no sabe de cuál es cada una.
(map suma-de-secuencia
     (list (secuencia-entre 4 6) (secuencia-de-lista '(4 5 6)))) ; ⇒ (15 15)

; El estado del juego de dos montones, de las secciones 4.1 y 5.1, como
; procedimiento: recibe el número de montón y responde cuántas fichas
; tiene.
; firma: natural natural -> estado
(define (crea-estado a b)
  (lambda (monton)
    (if (= monton 1)
        a
        b)))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (estado monton))

; Las dos ecuaciones que unen al constructor con el selector se cumplen.
(fichas-en (crea-estado 3 5) 1)                ; ⇒ 3
(fichas-en (crea-estado 3 5) 2)                ; ⇒ 5

; Lo demás, copiado sin cambios de 5-1-estrategias-de-nim: solo usa
; crea-estado y fichas-en.
; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; firma: estado (estado -> jugada) (estado -> jugada) -> (lista-de estado)
(define (estados-de-la-partida estado juega espera)
  (if (terminado? estado)
      (list estado)
      (cons estado
            (estados-de-la-partida (estado-siguiente estado (juega estado))
                                   espera
                                   juega))))

; firma: estado (estado -> jugada) (estado -> jugada) -> natural
(define (ganadora estado primera segunda)
  (if (odd? (- (length (estados-de-la-partida estado primera segunda)) 1))
      1
      2))

(define inicio (crea-estado 3 5))

(total-de-fichas inicio)                       ; ⇒ 8
(fichas-en (estado-sin-fichas inicio 2 1) 1)   ; ⇒ 1
(ganadora inicio una-del-primero todas-del-mayor)    ; ⇒ 2
(ganadora inicio todas-del-mayor una-del-primero)    ; ⇒ 1

; Los estados de la partida son procedimientos, y el intérprete no los
; muestra por dentro. Para verlos, se le pregunta a cada uno.
(map (lambda (e) (list (fichas-en e 1) (fichas-en e 2)))
     (estados-de-la-partida inicio una-del-primero todas-del-mayor))
                                   ; ⇒ ((3 5) (2 5) (2 0) (1 0) (0 0))
