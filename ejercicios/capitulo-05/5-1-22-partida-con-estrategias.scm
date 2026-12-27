; fuentes: CA-6.14, CA-6.20, CA-6.3
;;; propuesto
; La interfaz del juego y la partida, como en el ejemplo
; 5-1-estrategias-de-nim.
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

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

; El resultado de una partida: sus estados y el número de la ganadora.
; firma: (lista-de estado) natural -> resultado
(define (crea-resultado estados ganadora)
  (list 'resultado estados ganadora))

; firma: resultado -> (lista-de estado)
(define (resultado-estados r)
  (cadr r))

; firma: resultado -> natural
(define (resultado-ganadora r)
  (caddr r))

; Una regla recibe el número (1 o 2) de quien hizo la última jugada y
; devuelve el de la ganadora. La del juego de siempre:
; firma: natural -> natural
(define (ganadora-si-gana-la-ultima ultima)
  ultima)

; A. La regla de la variante en que pierde quien saca la última ficha.
; firma: natural -> natural
(define (ganadora-si-pierde-la-ultima ultima)
  ...)

; B. partida: los estados de la partida desde estado, en la que la
;    primera estrategia hace la primera jugada, y la ganadora según la
;    regla. El estado inicial no está terminado.
; (partida (crea-estado 3 5) una-del-primero todas-del-mayor
;          ganadora-si-gana-la-ultima)
; ; ⇒ (resultado ((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0)) 2)
; firma: estado (estado -> jugada) (estado -> jugada) (natural -> natural) -> resultado
(define (partida estado primera segunda regla)
  ...)

; C. ganadoras-del-torneo: cada estrategia de la lista juega contra cada
;    una, ella misma incluida. La fila i tiene las ganadoras de las
;    partidas en que la estrategia i empieza; la columna j, las de las
;    partidas en que la estrategia j juega segunda.
; (ganadoras-del-torneo (crea-estado 3 5)
;                       (list una-del-primero todas-del-mayor)
;                       ganadora-si-gana-la-ultima)
; ; ⇒ ((2 2) (1 2))
; firma: estado (lista-de (estado -> jugada)) (natural -> natural) -> (lista-de (lista-de natural))
(define (ganadoras-del-torneo estado estrategias regla)
  ...)
;;; solucion
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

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

; El resultado de una partida: sus estados y el número de la ganadora.
; firma: (lista-de estado) natural -> resultado
(define (crea-resultado estados ganadora)
  (list 'resultado estados ganadora))

; firma: resultado -> (lista-de estado)
(define (resultado-estados r)
  (cadr r))

; firma: resultado -> natural
(define (resultado-ganadora r)
  (caddr r))

; Una regla recibe el número (1 o 2) de quien hizo la última jugada y
; devuelve el de la ganadora. La del juego de siempre:
; firma: natural -> natural
(define (ganadora-si-gana-la-ultima ultima)
  ultima)

; firma: natural -> natural
(define (ganadora-si-pierde-la-ultima ultima)
  (- 3 ultima))

; firma: estado (estado -> jugada) (estado -> jugada) (natural -> natural) -> resultado
(define (partida estado primera segunda regla)
  (let ((estados (estados-de-la-partida estado primera segunda)))
    (crea-resultado estados
                    (regla (if (odd? (- (length estados) 1)) 1 2)))))

; firma: estado (lista-de (estado -> jugada)) (natural -> natural) -> (lista-de (lista-de natural))
(define (ganadoras-del-torneo estado estrategias regla)
  (map (lambda (primera)
         (map (lambda (segunda)
                (resultado-ganadora (partida estado primera segunda regla)))
              estrategias))
       estrategias))
;;; alternativa con-turno
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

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


; El resultado de una partida: sus estados y el número de la ganadora.
; firma: (lista-de estado) natural -> resultado
(define (crea-resultado estados ganadora)
  (list 'resultado estados ganadora))

; firma: resultado -> (lista-de estado)
(define (resultado-estados r)
  (cadr r))

; firma: resultado -> natural
(define (resultado-ganadora r)
  (caddr r))

; Una regla recibe el número (1 o 2) de quien hizo la última jugada y
; devuelve el de la ganadora. La del juego de siempre:
; firma: natural -> natural
(define (ganadora-si-gana-la-ultima ultima)
  ultima)

; firma: natural -> natural
(define (ganadora-si-pierde-la-ultima ultima)
  (- 3 ultima))

; Sin contar los estados: la recursión lleva el número de quien juega
; (1 o 2), que cambia en cada turno junto con las estrategias, como en
; el ejemplo. Al llegar al final le tocaría jugar a quien, así que la
; última jugada la hizo la otra: (- 3 quien).
; firma: estado (estado -> jugada) (estado -> jugada) natural (natural -> natural) -> resultado
(define (partida-desde estado juega espera quien regla)
  (if (terminado? estado)
      (crea-resultado (list estado) (regla (- 3 quien)))
      (let ((resto (partida-desde (estado-siguiente estado (juega estado))
                                  espera juega (- 3 quien) regla)))
        (crea-resultado (cons estado (resultado-estados resto))
                        (resultado-ganadora resto)))))

; firma: estado (estado -> jugada) (estado -> jugada) (natural -> natural) -> resultado
(define (partida estado primera segunda regla)
  (partida-desde estado primera segunda 1 regla))

; Con un define interno: la ganadora de una sola partida, con nombre.
; firma: estado (lista-de (estado -> jugada)) (natural -> natural) -> (lista-de (lista-de natural))
(define (ganadoras-del-torneo estado estrategias regla)
  (define (ganadora-entre primera segunda)
    (resultado-ganadora (partida estado primera segunda regla)))
  (map (lambda (primera)
         (map (lambda (segunda) (ganadora-entre primera segunda))
              estrategias))
       estrategias))
;;; pruebas
; Dos estrategias más, solo para las pruebas.
(define (todas-del-primero-de-prueba estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))
(define (diferencia-del-mayor-de-prueba estado)
  (let ((a (fichas-en estado 1)) (b (fichas-en estado 2)))
    (cond ((> a b) (crea-jugada (- a b) 1))
          ((< a b) (crea-jugada (- b a) 2))
          (else (crea-jugada 1 1)))))
(define cuatro-de-prueba
  (list una-del-primero todas-del-mayor todas-del-primero-de-prueba diferencia-del-mayor-de-prueba))

(probar "A: si la última fue la 1, gana la 2" (ganadora-si-pierde-la-ultima 1) 2)
(probar "A: si la última fue la 2, gana la 1" (ganadora-si-pierde-la-ultima 2) 1)
(probar "A: aplicada dos veces, vuelve" (ganadora-si-pierde-la-ultima (ganadora-si-pierde-la-ultima 1)) 1)

(probar "B: la partida del ejemplo"
        (partida (crea-estado 3 5) una-del-primero todas-del-mayor ganadora-si-gana-la-ultima)
        '(resultado ((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0)) 2))
(probar "B: la misma partida, con la otra regla"
        (partida (crea-estado 3 5) una-del-primero todas-del-mayor ganadora-si-pierde-la-ultima)
        '(resultado ((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0)) 1))
(probar "B: tres jugadas, pierde la primera"
        (partida (crea-estado 4 1) diferencia-del-mayor-de-prueba una-del-primero ganadora-si-pierde-la-ultima)
        '(resultado ((4 . 1) (1 . 1) (0 . 1) (0 . 0)) 2))
(probar "B: dos jugadas con la misma estrategia"
        (partida (crea-estado 2 2) todas-del-mayor todas-del-mayor ganadora-si-pierde-la-ultima)
        '(resultado ((2 . 2) (0 . 2) (0 . 0)) 1))
(probar "B: una sola jugada" (resultado-ganadora (partida (crea-estado 1 0) una-del-primero una-del-primero ganadora-si-gana-la-ultima)) 1)
(probar "B: con una regla que siempre da 2"
        (resultado-ganadora (partida (crea-estado 1 0) una-del-primero una-del-primero (lambda (ultima) 2)))
        2)
(probar "B: los estados no dependen de la regla"
        (resultado-estados (partida (crea-estado 2 7) todas-del-mayor una-del-primero (lambda (ultima) 0)))
        '((2 . 7) (2 . 0) (1 . 0) (0 . 0)))

(probar "C: dos estrategias" (ganadoras-del-torneo (crea-estado 2 7) (list una-del-primero todas-del-mayor) ganadora-si-gana-la-ultima)
        '((1 1) (1 2)))
(probar "C: cuatro estrategias" (ganadoras-del-torneo (crea-estado 3 5) cuatro-de-prueba ganadora-si-gana-la-ultima)
        '((2 2 2 2) (1 2 2 2) (1 2 2 2) (1 1 1 1)))
(probar "C: con la otra regla, todo al revés" (ganadoras-del-torneo (crea-estado 3 5) cuatro-de-prueba ganadora-si-pierde-la-ultima)
        '((1 1 1 1) (2 1 1 1) (2 1 1 1) (2 2 2 2)))
(probar "C: desde montones iguales" (ganadoras-del-torneo (crea-estado 4 4) cuatro-de-prueba ganadora-si-gana-la-ultima)
        '((2 2 2 2) (1 2 2 2) (1 2 2 2) (1 1 1 2)))
(probar "C: una sola estrategia" (ganadoras-del-torneo (crea-estado 3 5) (list todas-del-mayor) ganadora-si-gana-la-ultima) '((2)))
(probar "C: ninguna estrategia" (ganadoras-del-torneo (crea-estado 3 5) '() ganadora-si-gana-la-ultima) '())
;;; clasificar
; En el programa del ejemplo 5-1-estrategias-de-nim, la regla no es un
; parámetro. Para que pierda quien saca la última ficha, ¿hay que cambiar
; cada definición?
; opciones: cambia, no cambia
"terminado?"                                   ; ⇒ no cambia
; La partida sigue terminando cuando no quedan fichas: lo que cambia es quién gana, no cuándo se termina.
"estados-de-la-partida"                        ; ⇒ no cambia
; Las jugadas son las mismas: cada estrategia mira el estado, y el estado no sabe nada de la regla.
"ganadora"                                     ; ⇒ cambia
; Es la única que decide quién gana: con una cantidad impar de jugadas, ahora gana la segunda.
"una-del-primero"                              ; ⇒ no cambia
; Sigue siendo una jugada válida. Si es una buena jugada con la regla nueva es otra pregunta: el programa funciona igual.
"crea-jugada"                                  ; ⇒ no cambia
; La interfaz de los datos no tiene nada que ver con las reglas del juego.
