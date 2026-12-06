; fuentes: HtDP2e-ej-187, HtDP2e-ej-188, NAV-13.1..13.7
;;; propuesto
; Ordenar listas de registros por inserción, como ordenada-por-insercion
; de la sección 3.6, que está aquí abajo como modelo. Cada orden tiene su
; comparación, una función auxiliar con nombre que recibe dos registros.
; Los registros, sus constructores y sus selectores ya están escritos.
; Escribir:
; - jugadores-por-puntaje: los jugadores, del puntaje más alto al más
;   bajo;
; - fecha-anterior?: si la fecha f es anterior a la g;
; - mensajes-por-fecha: los mensajes, del más viejo al más nuevo;
; - sin-tildes: la cadena con cada vocal con tilde cambiada por la misma
;   vocal sin tilde, según la tabla tildes;
; - mensajes-por-remitente: los mensajes en el orden alfabético de su
;   remitente, sin que las tildes cuenten (Ángela va antes que Bruno);
; - puntos-por-distancia: los puntos, del más cercano al origen al más
;   lejano.
; Si dos registros empatan, quedan en el orden en que venían.
; (fecha-anterior? (crea-fecha 30 4 2026) (crea-fecha 2 5 2026)) ; ⇒ #t
; (sin-tildes "Ángela Ruíz") ; ⇒ "Angela Ruiz"

; El modelo, sobre números.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; Un jugador: (jugador nombre puntaje).
; firma: cadena natural -> jugador
(define (crea-jugador nombre puntaje)
  (list 'jugador nombre puntaje))

; firma: jugador -> cadena
(define (jugador-nombre j)
  (cadr j))

; firma: jugador -> natural
(define (jugador-puntaje j)
  (caddr j))

; Una fecha: (fecha dia mes anio).
; firma: natural natural natural -> fecha
(define (crea-fecha dia mes anio)
  (list 'fecha dia mes anio))

; firma: fecha -> natural
(define (fecha-dia f)
  (cadr f))

; firma: fecha -> natural
(define (fecha-mes f)
  (caddr f))

; firma: fecha -> natural
(define (fecha-anio f)
  (cadddr f))

; Un mensaje: (mensaje remitente fecha asunto).
; firma: cadena fecha cadena -> mensaje
(define (crea-mensaje remitente fecha asunto)
  (list 'mensaje remitente fecha asunto))

; firma: mensaje -> cadena
(define (mensaje-remitente m)
  (cadr m))

; firma: mensaje -> fecha
(define (mensaje-fecha m)
  (caddr m))

; firma: mensaje -> cadena
(define (mensaje-asunto m)
  (cadddr m))

; El punto de 4-1-registros.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; Cada vocal con tilde y la misma sin tilde.
(define tildes
  '((#\á . #\a) (#\é . #\e) (#\í . #\i) (#\ó . #\o) (#\ú . #\u) (#\ü . #\u)
    (#\Á . #\A) (#\É . #\E) (#\Í . #\I) (#\Ó . #\O) (#\Ú . #\U)))

; firma: (lista-de jugador) -> (lista-de jugador)
(define (jugadores-por-puntaje jugadores)
  ...)

; firma: fecha fecha -> booleano
(define (fecha-anterior? f g)
  ...)

; firma: (lista-de mensaje) -> (lista-de mensaje)
(define (mensajes-por-fecha mensajes)
  ...)

; firma: cadena -> cadena
(define (sin-tildes s)
  ...)

; firma: (lista-de mensaje) -> (lista-de mensaje)
(define (mensajes-por-remitente mensajes)
  ...)

; firma: (lista-de punto) -> (lista-de punto)
(define (puntos-por-distancia puntos)
  ...)
;;; solucion
; firma: cadena natural -> jugador
(define (crea-jugador nombre puntaje)
  (list 'jugador nombre puntaje))

; firma: jugador -> cadena
(define (jugador-nombre j)
  (cadr j))

; firma: jugador -> natural
(define (jugador-puntaje j)
  (caddr j))

; firma: natural natural natural -> fecha
(define (crea-fecha dia mes anio)
  (list 'fecha dia mes anio))

; firma: fecha -> natural
(define (fecha-dia f)
  (cadr f))

; firma: fecha -> natural
(define (fecha-mes f)
  (caddr f))

; firma: fecha -> natural
(define (fecha-anio f)
  (cadddr f))

; firma: cadena fecha cadena -> mensaje
(define (crea-mensaje remitente fecha asunto)
  (list 'mensaje remitente fecha asunto))

; firma: mensaje -> cadena
(define (mensaje-remitente m)
  (cadr m))

; firma: mensaje -> fecha
(define (mensaje-fecha m)
  (caddr m))

; firma: mensaje -> cadena
(define (mensaje-asunto m)
  (cadddr m))

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

(define tildes
  '((#\á . #\a) (#\é . #\e) (#\í . #\i) (#\ó . #\o) (#\ú . #\u) (#\ü . #\u)
    (#\Á . #\A) (#\É . #\E) (#\Í . #\I) (#\Ó . #\O) (#\Ú . #\U)))

; Las cuatro inserciones tienen la misma forma: el nuevo pasa por encima
; de los que van estrictamente antes que él, y se queda delante del
; primero que no. Así, ante un empate, el que venía antes sigue antes.

; Jugadores. mas-puntos?: si a tiene más puntos que b.
; firma: jugador jugador -> booleano
(define (mas-puntos? a b)
  (> (jugador-puntaje a) (jugador-puntaje b)))

; firma: jugador (lista-de jugador) -> (lista-de jugador)
(define (insertado-por-puntaje j l)
  (cond ((null? l) (list j))
        ((mas-puntos? (car l) j) (cons (car l) (insertado-por-puntaje j (cdr l))))
        (else (cons j l))))

; firma: (lista-de jugador) -> (lista-de jugador)
(define (jugadores-por-puntaje jugadores)
  (if (null? jugadores)
      '()
      (insertado-por-puntaje (car jugadores) (jugadores-por-puntaje (cdr jugadores)))))

; Fechas: decide el año; si empatan, el mes; si también, el día.
; firma: fecha fecha -> booleano
(define (fecha-anterior? f g)
  (cond ((not (= (fecha-anio f) (fecha-anio g))) (< (fecha-anio f) (fecha-anio g)))
        ((not (= (fecha-mes f) (fecha-mes g))) (< (fecha-mes f) (fecha-mes g)))
        (else (< (fecha-dia f) (fecha-dia g)))))

; firma: mensaje mensaje -> booleano
(define (mensaje-anterior? a b)
  (fecha-anterior? (mensaje-fecha a) (mensaje-fecha b)))

; firma: mensaje (lista-de mensaje) -> (lista-de mensaje)
(define (insertado-por-fecha m l)
  (cond ((null? l) (list m))
        ((mensaje-anterior? (car l) m) (cons (car l) (insertado-por-fecha m (cdr l))))
        (else (cons m l))))

; firma: (lista-de mensaje) -> (lista-de mensaje)
(define (mensajes-por-fecha mensajes)
  (if (null? mensajes)
      '()
      (insertado-por-fecha (car mensajes) (mensajes-por-fecha (cdr mensajes)))))

; Tildes: cada carácter se busca en la tabla; si no está, queda igual.
; firma: caracter -> caracter
(define (letra-sin-tilde c)
  (let ((par (assv c tildes)))
    (if par (cdr par) c)))

; firma: (lista-de caracter) -> (lista-de caracter)
(define (letras-sin-tilde cs)
  (if (null? cs)
      '()
      (cons (letra-sin-tilde (car cs)) (letras-sin-tilde (cdr cs)))))

; firma: cadena -> cadena
(define (sin-tildes s)
  (list->string (letras-sin-tilde (string->list s))))

; firma: mensaje mensaje -> booleano
(define (remitente-anterior? a b)
  (string<? (sin-tildes (mensaje-remitente a)) (sin-tildes (mensaje-remitente b))))

; firma: mensaje (lista-de mensaje) -> (lista-de mensaje)
(define (insertado-por-remitente m l)
  (cond ((null? l) (list m))
        ((remitente-anterior? (car l) m) (cons (car l) (insertado-por-remitente m (cdr l))))
        (else (cons m l))))

; firma: (lista-de mensaje) -> (lista-de mensaje)
(define (mensajes-por-remitente mensajes)
  (if (null? mensajes)
      '()
      (insertado-por-remitente (car mensajes) (mensajes-por-remitente (cdr mensajes)))))

; Puntos: se comparan los cuadrados de las distancias, sin sqrt.
; firma: punto -> numero
(define (distancia-al-cuadrado p)
  (+ (* (punto-x p) (punto-x p)) (* (punto-y p) (punto-y p))))

; firma: punto punto -> booleano
(define (mas-cerca? p q)
  (< (distancia-al-cuadrado p) (distancia-al-cuadrado q)))

; firma: punto (lista-de punto) -> (lista-de punto)
(define (insertado-por-distancia p l)
  (cond ((null? l) (list p))
        ((mas-cerca? (car l) p) (cons (car l) (insertado-por-distancia p (cdr l))))
        (else (cons p l))))

; firma: (lista-de punto) -> (lista-de punto)
(define (puntos-por-distancia puntos)
  (if (null? puntos)
      '()
      (insertado-por-distancia (car puntos) (puntos-por-distancia (cdr puntos)))))
;;; alternativa por-clave
; Cada registro se resume en una clave que se compara con <=, como los
; números del modelo: la fecha 30/4/2026 es el número 20260430, y un
; jugador, su puntaje con el signo cambiado (más puntos, clave menor).
; firma: cadena natural -> jugador
(define (crea-jugador nombre puntaje)
  (list 'jugador nombre puntaje))

; firma: jugador -> cadena
(define (jugador-nombre j)
  (cadr j))

; firma: jugador -> natural
(define (jugador-puntaje j)
  (caddr j))

; firma: natural natural natural -> fecha
(define (crea-fecha dia mes anio)
  (list 'fecha dia mes anio))

; firma: fecha -> natural
(define (fecha-dia f)
  (cadr f))

; firma: fecha -> natural
(define (fecha-mes f)
  (caddr f))

; firma: fecha -> natural
(define (fecha-anio f)
  (cadddr f))

; firma: cadena fecha cadena -> mensaje
(define (crea-mensaje remitente fecha asunto)
  (list 'mensaje remitente fecha asunto))

; firma: mensaje -> cadena
(define (mensaje-remitente m)
  (cadr m))

; firma: mensaje -> fecha
(define (mensaje-fecha m)
  (caddr m))

; firma: mensaje -> cadena
(define (mensaje-asunto m)
  (cadddr m))

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

(define tildes
  '((#\á . #\a) (#\é . #\e) (#\í . #\i) (#\ó . #\o) (#\ú . #\u) (#\ü . #\u)
    (#\Á . #\A) (#\É . #\E) (#\Í . #\I) (#\Ó . #\O) (#\Ú . #\U)))

; firma: jugador -> numero
(define (clave-de-jugador j)
  (- (jugador-puntaje j)))

; firma: jugador (lista-de jugador) -> (lista-de jugador)
(define (insertado-por-puntaje j l)
  (cond ((null? l) (list j))
        ((<= (clave-de-jugador j) (clave-de-jugador (car l))) (cons j l))
        (else (cons (car l) (insertado-por-puntaje j (cdr l))))))

; firma: (lista-de jugador) -> (lista-de jugador)
(define (jugadores-por-puntaje jugadores)
  (if (null? jugadores)
      '()
      (insertado-por-puntaje (car jugadores) (jugadores-por-puntaje (cdr jugadores)))))

; firma: fecha -> natural
(define (clave-de-fecha f)
  (+ (* 10000 (fecha-anio f)) (* 100 (fecha-mes f)) (fecha-dia f)))

; firma: fecha fecha -> booleano
(define (fecha-anterior? f g)
  (< (clave-de-fecha f) (clave-de-fecha g)))

; firma: mensaje (lista-de mensaje) -> (lista-de mensaje)
(define (insertado-por-fecha m l)
  (cond ((null? l) (list m))
        ((<= (clave-de-fecha (mensaje-fecha m)) (clave-de-fecha (mensaje-fecha (car l))))
         (cons m l))
        (else (cons (car l) (insertado-por-fecha m (cdr l))))))

; firma: (lista-de mensaje) -> (lista-de mensaje)
(define (mensajes-por-fecha mensajes)
  (if (null? mensajes)
      '()
      (insertado-por-fecha (car mensajes) (mensajes-por-fecha (cdr mensajes)))))

; La clave de un remitente es su nombre sin tildes, y se compara con
; string<=?.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (letras-sin-tilde cs)
  (cond ((null? cs) '())
        ((assv (car cs) tildes)
         (cons (cdr (assv (car cs) tildes)) (letras-sin-tilde (cdr cs))))
        (else (cons (car cs) (letras-sin-tilde (cdr cs))))))

; firma: cadena -> cadena
(define (sin-tildes s)
  (list->string (letras-sin-tilde (string->list s))))

; firma: mensaje (lista-de mensaje) -> (lista-de mensaje)
(define (insertado-por-remitente m l)
  (cond ((null? l) (list m))
        ((string<=? (sin-tildes (mensaje-remitente m))
                    (sin-tildes (mensaje-remitente (car l))))
         (cons m l))
        (else (cons (car l) (insertado-por-remitente m (cdr l))))))

; firma: (lista-de mensaje) -> (lista-de mensaje)
(define (mensajes-por-remitente mensajes)
  (if (null? mensajes)
      '()
      (insertado-por-remitente (car mensajes) (mensajes-por-remitente (cdr mensajes)))))

; firma: punto -> numero
(define (clave-de-punto p)
  (+ (* (punto-x p) (punto-x p)) (* (punto-y p) (punto-y p))))

; firma: punto (lista-de punto) -> (lista-de punto)
(define (insertado-por-distancia p l)
  (cond ((null? l) (list p))
        ((<= (clave-de-punto p) (clave-de-punto (car l))) (cons p l))
        (else (cons (car l) (insertado-por-distancia p (cdr l))))))

; firma: (lista-de punto) -> (lista-de punto)
(define (puntos-por-distancia puntos)
  (if (null? puntos)
      '()
      (insertado-por-distancia (car puntos) (puntos-por-distancia (cdr puntos)))))
;;; pruebas
(define ana (crea-jugador "Ana" 1200))
(define beto (crea-jugador "Beto" 3400))
(define ceci (crea-jugador "Ceci" 800))
(define dino (crea-jugador "Dino" 3400))

(probar "jugadores ordenados por puntaje"
        (jugadores-por-puntaje (list ana beto ceci))
        (list beto ana ceci))
(probar "un empate conserva el orden"
        (jugadores-por-puntaje (list ceci dino ana beto))
        (list dino beto ana ceci))
(probar "ningún jugador" (jugadores-por-puntaje '()) '())

(probar "otro año" (fecha-anterior? (crea-fecha 31 12 2025) (crea-fecha 1 1 2026)) #t)
(probar "otro mes" (fecha-anterior? (crea-fecha 30 4 2026) (crea-fecha 2 5 2026)) #t)
(probar "otro día" (fecha-anterior? (crea-fecha 9 7 2026) (crea-fecha 8 7 2026)) #f)
(probar "la misma fecha" (fecha-anterior? (crea-fecha 9 7 2026) (crea-fecha 9 7 2026)) #f)

(define m1 (crea-mensaje "Óscar" (crea-fecha 2 5 2026) "Turnos"))
(define m2 (crea-mensaje "Bruno" (crea-fecha 30 4 2026) "Cuotas"))
(define m3 (crea-mensaje "Ángela" (crea-fecha 15 1 2027) "Viaje"))
(define m4 (crea-mensaje "Úrsula" (crea-fecha 30 4 2026) "Cuotas pagadas"))
(define m5 (crea-mensaje "Nadia" (crea-fecha 3 11 2025) "Bienvenida"))

(probar "mensajes por fecha"
        (mensajes-por-fecha (list m1 m2 m3 m4 m5))
        (list m5 m2 m4 m1 m3))
(probar "sin tildes" (sin-tildes "Ángela Ruíz") "Angela Ruiz")
(probar "sin tildes en minúsculas" (sin-tildes "pingüino, árbol, canción") "pinguino, arbol, cancion")
(probar "una cadena sin tildes no cambia" (sin-tildes "Bruno") "Bruno")
(probar "mensajes por remitente"
        (mensajes-por-remitente (list m1 m2 m3 m4 m5))
        (list m3 m2 m5 m1 m4))
(probar "el mismo remitente conserva el orden"
        (mensajes-por-remitente
         (list (crea-mensaje "Óscar" (crea-fecha 1 1 2026) "Uno")
               (crea-mensaje "Oscar" (crea-fecha 2 1 2026) "Dos")
               (crea-mensaje "Lía" (crea-fecha 3 1 2026) "Tres")))
        (list (crea-mensaje "Lía" (crea-fecha 3 1 2026) "Tres")
              (crea-mensaje "Óscar" (crea-fecha 1 1 2026) "Uno")
              (crea-mensaje "Oscar" (crea-fecha 2 1 2026) "Dos")))
(probar "la lista original no cambia"
        (let ((l (list m2 m5)))
          (list (mensajes-por-fecha l) l))
        (list (list m5 m2) (list m2 m5)))
(probar "puntos por distancia"
        (puntos-por-distancia
         (list (crea-punto 3 4) (crea-punto -1 0) (crea-punto 0 -6) (crea-punto 2 2)))
        (list (crea-punto -1 0) (crea-punto 2 2) (crea-punto 3 4) (crea-punto 0 -6)))
(probar "puntos a la misma distancia"
        (puntos-por-distancia (list (crea-punto 0 5) (crea-punto 1 1) (crea-punto -3 4)))
        (list (crea-punto 1 1) (crea-punto 0 5) (crea-punto -3 4)))
(probar "ningún punto" (puntos-por-distancia '()) '())
