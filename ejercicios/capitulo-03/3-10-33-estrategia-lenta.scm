; fuentes: P2-3, MITP-ps4prs-1, DP-3.3-4
;;; propuesto
; Dos almacenes vecinos juegan cada semana: bajan el precio (baja) o lo
; mantienen (mantiene). La estrategia «mayoría» responde con la jugada
; que el vecino hizo más veces hasta la semana anterior; si empatan, o
; si todavía no hay historia, mantiene.
; jugadas-por-mayoria ya está escrita: recibe las jugadas del vecino,
; semana por semana, y devuelve las de la mayoría. Cada semana recorre
; toda la historia.
; jugadas-con-conteos: las mismas jugadas, llevando en dos acumuladores
; cuántas veces bajó y cuántas mantuvo el vecino.
; comparaciones-de-jugadas-por-mayoria y comparaciones-de-jugadas-con-conteos:
; cuántas comparaciones hace cada una, contando cada equal? y cada >
; entre dos cuentas.
; (jugadas-por-mayoria '(baja baja mantiene)) ; ⇒ (mantiene baja baja)
; (comparaciones-de-jugadas-por-mayoria '(baja baja mantiene)) ; ⇒ 9

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; mayoria: la jugada que más aparece en la historia; mantiene si empatan.
; firma: (lista-de jugada) -> jugada
(define (mayoria historia)
  (if (> (apariciones 'baja historia) (apariciones 'mantiene historia))
      'baja
      'mantiene))

; respuestas-por-mayoria: historia son las jugadas del vecino que ya
; pasaron, la última adelante; del-vecino, las que faltan.
; firma: (lista-de jugada) (lista-de jugada) -> (lista-de jugada)
(define (respuestas-por-mayoria historia del-vecino)
  (if (null? del-vecino)
      '()
      (cons (mayoria historia)
            (respuestas-por-mayoria (cons (car del-vecino) historia)
                                    (cdr del-vecino)))))

; firma: (lista-de jugada) -> (lista-de jugada)
(define (jugadas-por-mayoria del-vecino)
  (respuestas-por-mayoria '() del-vecino))

; firma: (lista-de jugada) -> (lista-de jugada)
(define (jugadas-con-conteos del-vecino)
  ...)

; firma: (lista-de jugada) -> natural
(define (comparaciones-de-jugadas-por-mayoria del-vecino)
  ...)

; firma: (lista-de jugada) -> natural
(define (comparaciones-de-jugadas-con-conteos del-vecino)
  ...)
;;; solucion
; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de jugada) -> jugada
(define (mayoria historia)
  (if (> (apariciones 'baja historia) (apariciones 'mantiene historia))
      'baja
      'mantiene))

; firma: (lista-de jugada) (lista-de jugada) -> (lista-de jugada)
(define (respuestas-por-mayoria historia del-vecino)
  (if (null? del-vecino)
      '()
      (cons (mayoria historia)
            (respuestas-por-mayoria (cons (car del-vecino) historia)
                                    (cdr del-vecino)))))

; firma: (lista-de jugada) -> (lista-de jugada)
(define (jugadas-por-mayoria del-vecino)
  (respuestas-por-mayoria '() del-vecino))

; respuestas-con-conteos: en lugar de la historia, cuántas veces bajó y
; cuántas mantuvo el vecino. La respuesta compara las dos cuentas, y la
; jugada nueva suma uno a la suya.
; firma: natural natural (lista-de jugada) -> (lista-de jugada)
(define (respuestas-con-conteos bajas mantenidas del-vecino)
  (if (null? del-vecino)
      '()
      (cons (if (> bajas mantenidas) 'baja 'mantiene)
            (if (equal? (car del-vecino) 'baja)
                (respuestas-con-conteos (+ bajas 1) mantenidas (cdr del-vecino))
                (respuestas-con-conteos bajas (+ mantenidas 1) (cdr del-vecino))))))

; firma: (lista-de jugada) -> (lista-de jugada)
(define (jugadas-con-conteos del-vecino)
  (respuestas-con-conteos 0 0 del-vecino))

; apariciones compara cada elemento de l una vez.
; firma: a (lista-de a) -> natural
(define (comparaciones-de-apariciones x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-apariciones x (cdr l)))))

; Dos recorridos de la historia y un >.
; firma: (lista-de jugada) -> natural
(define (comparaciones-de-mayoria historia)
  (+ (comparaciones-de-apariciones 'baja historia)
     (comparaciones-de-apariciones 'mantiene historia)
     1))

; firma: (lista-de jugada) (lista-de jugada) -> natural
(define (comparaciones-de-respuestas-por-mayoria historia del-vecino)
  (if (null? del-vecino)
      0
      (+ (comparaciones-de-mayoria historia)
         (comparaciones-de-respuestas-por-mayoria (cons (car del-vecino) historia)
                                                  (cdr del-vecino)))))

; firma: (lista-de jugada) -> natural
(define (comparaciones-de-jugadas-por-mayoria del-vecino)
  (comparaciones-de-respuestas-por-mayoria '() del-vecino))

; Cada semana, un > y un equal?, sea cual sea la rama: las cuentas que
; se llevan no cambian cuántas comparaciones se hacen.
; firma: natural natural (lista-de jugada) -> natural
(define (comparaciones-de-respuestas-con-conteos bajas mantenidas del-vecino)
  (if (null? del-vecino)
      0
      (+ 2 (comparaciones-de-respuestas-con-conteos bajas mantenidas (cdr del-vecino)))))

; firma: (lista-de jugada) -> natural
(define (comparaciones-de-jugadas-con-conteos del-vecino)
  (comparaciones-de-respuestas-con-conteos 0 0 del-vecino))
;;; alternativa diferencia
; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de jugada) -> jugada
(define (mayoria historia)
  (if (> (apariciones 'baja historia) (apariciones 'mantiene historia))
      'baja
      'mantiene))

; firma: (lista-de jugada) (lista-de jugada) -> (lista-de jugada)
(define (respuestas-por-mayoria historia del-vecino)
  (if (null? del-vecino)
      '()
      (cons (mayoria historia)
            (respuestas-por-mayoria (cons (car del-vecino) historia)
                                    (cdr del-vecino)))))

; firma: (lista-de jugada) -> (lista-de jugada)
(define (jugadas-por-mayoria del-vecino)
  (respuestas-por-mayoria '() del-vecino))

; Alcanza con un solo acumulador: cuántas veces más bajó que mantuvo. La
; mayoría baja cuando esa ventaja es positiva.
; firma: entero (lista-de jugada) -> (lista-de jugada)
(define (respuestas-con-ventaja ventaja del-vecino)
  (if (null? del-vecino)
      '()
      (cons (if (> ventaja 0) 'baja 'mantiene)
            (respuestas-con-ventaja (if (equal? (car del-vecino) 'baja)
                                        (+ ventaja 1)
                                        (- ventaja 1))
                                    (cdr del-vecino)))))

; firma: (lista-de jugada) -> (lista-de jugada)
(define (jugadas-con-conteos del-vecino)
  (respuestas-con-ventaja 0 del-vecino))

; Las cuentas, resueltas: en la semana k la historia tiene k - 1
; jugadas, y la mayoría hace 2(k - 1) + 1 comparaciones. La suma de los
; n primeros impares es n².
; firma: (lista-de jugada) -> natural
(define (comparaciones-de-jugadas-por-mayoria del-vecino)
  (* (length del-vecino) (length del-vecino)))

; firma: (lista-de jugada) -> natural
(define (comparaciones-de-jugadas-con-conteos del-vecino)
  (* 2 (length del-vecino)))
;;; pruebas
; jugadas-al-azar: n jugadas del vecino, sorteadas con aleatorio desde la
; semilla.
; firma: entero natural -> (lista-de jugada)
(define (jugadas-al-azar semilla n)
  (if (= n 0)
      '()
      (let ((sorteo (aleatorio semilla 2)))
        (cons (if (= (car sorteo) 0) 'baja 'mantiene)
              (jugadas-al-azar (cdr sorteo) (- n 1))))))

; firma: natural a -> (lista-de a)
(define (copias n x)
  (if (= n 0)
      '()
      (cons x (copias (- n 1) x))))

(probar "del ejemplo" (jugadas-con-conteos '(baja baja mantiene)) '(mantiene baja baja))
(probar "sin semanas" (jugadas-con-conteos '()) '())
(probar "empate: mantiene"
        (jugadas-con-conteos '(baja mantiene baja mantiene))
        '(mantiene baja mantiene baja))
(probar "siempre baja" (jugadas-con-conteos (copias 4 'baja)) '(mantiene baja baja baja))
(probar "cuarenta semanas al azar, como la mayoría"
        (jugadas-con-conteos (jugadas-al-azar 2026 40))
        (jugadas-por-mayoria (jugadas-al-azar 2026 40)))
(probar "otras treinta, como la mayoría"
        (jugadas-con-conteos (jugadas-al-azar 7 30))
        (jugadas-por-mayoria (jugadas-al-azar 7 30)))
(probar "la mayoría, del ejemplo" (comparaciones-de-jugadas-por-mayoria '(baja baja mantiene)) 9)
(probar "la mayoría: n semanas, n²"
        (map (lambda (n) (comparaciones-de-jugadas-por-mayoria (jugadas-al-azar 11 n)))
             '(0 1 2 10 40))
        '(0 1 4 100 1600))
(probar "con conteos: n semanas, 2n"
        (map (lambda (n) (comparaciones-de-jugadas-con-conteos (jugadas-al-azar 11 n)))
             '(0 1 2 10 40))
        '(0 2 4 20 80))
(probar "con conteos, del ejemplo" (comparaciones-de-jugadas-con-conteos '(baja baja mantiene)) 6)
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las comparaciones de una sola semana de la mayoría, la semana n." ; ⇒ lineal
; Recorre dos veces la historia de n - 1 jugadas: 2(n - 1) + 1.
"Las comparaciones de una sola semana con conteos, la semana n." ; ⇒ constante
; Un > y un equal?, sea cual sea la semana.
"Las comparaciones de jugadas-por-mayoria en un juego de n semanas." ; ⇒ cuadrático
; 1 + 3 + 5 + ... + (2n - 1) = n².
"Las comparaciones de jugadas-con-conteos en un juego de n semanas." ; ⇒ lineal
; 2n.
