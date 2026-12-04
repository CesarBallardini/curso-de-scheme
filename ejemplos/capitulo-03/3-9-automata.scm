; fuentes: HtDP2e-mp-12.8, HtDP2e-ej-226, HtDP2e-ej-227, HtDP2e-ej-228, 61A-MT2-2.P6a, 61A-MT2-2.P6b, RFSE-ej-diagramas-de-flujo
; Un autómata finito es una función finita de pares (estado entrada) a
; estados: su tabla de transiciones. Las claves son listas de dos
; elementos, y valor-de las compara con equal?.

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; La risa escrita: ja, jaja, jajaja... El estado 1 es el inicio; el 2,
; después de una j; el 3, después de una a, donde la palabra puede
; terminar.
(define risa
  '(((1 #\j) . 2)
    ((2 #\a) . 3)
    ((3 #\j) . 2)))

; estado-siguiente: el estado al que pasa el autómata desde estado al
; leer entrada, o 0 si la tabla no tiene esa transición.
; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada) tabla 0))

(estado-siguiente 1 #\j risa)                  ; ⇒ 2
(estado-siguiente 2 #\a risa)                  ; ⇒ 3
(estado-siguiente 2 #\j risa)                  ; ⇒ 0
(estado-siguiente 0 #\j risa)                  ; ⇒ 0

; estado-final: el estado al que llega el autómata desde estado, después
; de leer todas las entradas. El estado pasa de una llamada a la otra,
; como un acumulador: es un proceso iterativo.
; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

(estado-final 1 (string->list "jaja") risa)    ; ⇒ 3
(estado-final 1 (string->list "jaj") risa)     ; ⇒ 2
(estado-final 1 (string->list "jaaj") risa)    ; ⇒ 0
(estado-final 1 '() risa)                      ; ⇒ 1

; La traza de (estado-final 1 '(#\j #\a) risa): cada renglón vale lo
; mismo, y el estado avanza con las letras.
(estado-final 2 '(#\a) risa)                   ; ⇒ 3
(estado-final 3 '() risa)                      ; ⇒ 3

; risa?: si la cadena lleva al autómata al estado 3.
; firma: cadena -> booleano
(define (risa? texto)
  (= (estado-final 1 (string->list texto) risa) 3))

(risa? "jajaja")                               ; ⇒ #t
(risa? "ja")                                   ; ⇒ #t
(risa? "jaj")                                  ; ⇒ #f
(risa? "jeje")                                 ; ⇒ #f
(risa? "")                                     ; ⇒ #f

; La misma estado-final sirve para cualquier tabla. Un interruptor
; alterna entre dos estados cada vez que se lo pulsa.
(define interruptor
  '(((apagada pulsar) . encendida)
    ((encendida pulsar) . apagada)))

(estado-final 'apagada '(pulsar pulsar pulsar) interruptor) ; ⇒ encendida
(estado-final 'apagada '(pulsar pulsar) interruptor) ; ⇒ apagada
(estado-siguiente 'apagada 'soplar interruptor) ; ⇒ 0
