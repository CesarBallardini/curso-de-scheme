; fuentes: FRBA-G4-OSL12/13, MK-PL
;;; propuesto
; En un juego de fútbol, la habilidad de cada jugador es un entero de
; 0 a 12.
; A. habilidades-subidas: cada habilidad más n, sin pasar de 12.
; B. acotada: el valor de f en n llevado al intervalo [0, 12], solo con
;    min y max: sin if ni cond.
; C. habilidades-cambiadas: cada habilidad cambiada por f, acotada.
;    Redefinir habilidades-subidas con ella, y escribir en una línea
;    elevadas-a-cuatro: las habilidades menores que 4, llevadas a 4; las
;    demás, como están.
; D. equipo-cambiado: cada jugador del equipo con su habilidad cambiada
;    por f, acotada.
; E. suma-segun: la suma de los valores de f en cada elemento de l.
; F. Un historial de llamadas es un par (normales . reducidas): las
;    duraciones en minutos de las llamadas en horario normal y en
;    horario reducido. horario-de-mas-minutos ya está escrita. Escribir
;    horario-segun, que devuelve normal o reducido según en qué lista la
;    medida da más (en un empate, normal), y con ella las cuatro:
;    horario-de-mas-minutos, horario-de-mas-llamadas, horario-de-la-mas-
;    larga (la llamada más larga) y horario-de-mas-breves (las llamadas
;    de menos de 2 minutos).
; (habilidades-subidas 2 '(3 11 12))       ; ⇒ (5 12 12)
; (acotada (lambda (x) (* 2 x)) 9)         ; ⇒ 12

; firma: natural (lista-de natural) -> (lista-de natural)
(define (habilidades-subidas n habilidades)
  ...)

; firma: (entero -> entero) entero -> natural
(define (acotada f n)
  ...)

; firma: (entero -> entero) (lista-de natural) -> (lista-de natural)
(define (habilidades-cambiadas f habilidades)
  ...)

; firma: natural (lista-de natural) -> (lista-de natural)
(define (habilidades-subidas n habilidades)
  ...)

; firma: (lista-de natural) -> (lista-de natural)
(define (elevadas-a-cuatro habilidades)
  ...)

; Un jugador: (jugador nombre habilidad).
; firma: cadena natural -> jugador
(define (crea-jugador nombre habilidad)
  (list 'jugador nombre habilidad))

; firma: jugador -> cadena
(define (jugador-nombre j)
  (cadr j))

; firma: jugador -> natural
(define (jugador-habilidad j)
  (caddr j))

; firma: (entero -> entero) (lista-de jugador) -> (lista-de jugador)
(define (equipo-cambiado f equipo)
  ...)

; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  ...)

; firma: (lista-de natural) (lista-de natural) -> historial
(define (crea-historial normales reducidas)
  (cons normales reducidas))

; firma: historial -> (lista-de natural)
(define (llamadas-normales h)
  (car h))

; firma: historial -> (lista-de natural)
(define (llamadas-reducidas h)
  (cdr h))

; firma: historial -> simbolo
(define (horario-de-mas-minutos h)
  (if (>= (apply + (llamadas-normales h))
          (apply + (llamadas-reducidas h)))
      'normal
      'reducido))

; firma: ((lista-de natural) -> numero) historial -> simbolo
(define (horario-segun medida h)
  ...)

; firma: historial -> simbolo
(define (horario-de-mas-minutos h)
  ...)

; firma: historial -> simbolo
(define (horario-de-mas-llamadas h)
  ...)

; firma: historial -> simbolo
(define (horario-de-la-mas-larga h)
  ...)

; firma: historial -> simbolo
(define (horario-de-mas-breves h)
  ...)
;;; solucion
; A. Una cuenta por habilidad: map, y min pone el techo.
; firma: natural (lista-de natural) -> (lista-de natural)
(define (habilidades-subidas n habilidades)
  (map (lambda (h) (min 12 (+ h n))) habilidades))

; B. min baja lo que pasa de 12; max sube lo que queda bajo 0.
; firma: (entero -> entero) entero -> natural
(define (acotada f n)
  (max 0 (min 12 (f n))))

; C. La cuenta de A pasa a ser un parámetro, f, y el tope lo pone
; acotada.
; firma: (entero -> entero) (lista-de natural) -> (lista-de natural)
(define (habilidades-cambiadas f habilidades)
  (map (lambda (h) (acotada f h)) habilidades))

; Subir n es un caso particular de cambiar.
; firma: natural (lista-de natural) -> (lista-de natural)
(define (habilidades-subidas n habilidades)
  (habilidades-cambiadas (lambda (h) (+ h n)) habilidades))

; max con 4 sube lo que está debajo y deja igual lo demás.
; firma: (lista-de natural) -> (lista-de natural)
(define (elevadas-a-cuatro habilidades)
  (habilidades-cambiadas (lambda (h) (max h 4)) habilidades))

; firma: cadena natural -> jugador
(define (crea-jugador nombre habilidad)
  (list 'jugador nombre habilidad))

; firma: jugador -> cadena
(define (jugador-nombre j)
  (cadr j))

; firma: jugador -> natural
(define (jugador-habilidad j)
  (caddr j))

; D. Lo mismo, pero cada elemento es un registro: se arma un jugador
; nuevo con el mismo nombre.
; firma: (entero -> entero) (lista-de jugador) -> (lista-de jugador)
(define (equipo-cambiado f equipo)
  (map (lambda (j)
         (crea-jugador (jugador-nombre j)
                       (acotada f (jugador-habilidad j))))
       equipo))

; E. Los valores de f, con map; su suma, con apply +.
; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  (apply + (map f l)))

; firma: (lista-de natural) (lista-de natural) -> historial
(define (crea-historial normales reducidas)
  (cons normales reducidas))

; firma: historial -> (lista-de natural)
(define (llamadas-normales h)
  (car h))

; firma: historial -> (lista-de natural)
(define (llamadas-reducidas h)
  (cdr h))

; F. En las cuatro cambia solo la medida que se toma de cada lista.
; firma: ((lista-de natural) -> numero) historial -> simbolo
(define (horario-segun medida h)
  (if (>= (medida (llamadas-normales h))
          (medida (llamadas-reducidas h)))
      'normal
      'reducido))

; firma: historial -> simbolo
(define (horario-de-mas-minutos h)
  (horario-segun (lambda (l) (apply + l)) h))

; firma: historial -> simbolo
(define (horario-de-mas-llamadas h)
  (horario-segun length h))

; Sin llamadas, la más larga dura 0: el 0 de (apply max 0 l) evita
; aplicar max a ningún número.
; firma: historial -> simbolo
(define (horario-de-la-mas-larga h)
  (horario-segun (lambda (l) (apply max 0 l)) h))

; Contar las breves es sumar 1 por cada una: suma-segun.
; firma: historial -> simbolo
(define (horario-de-mas-breves h)
  (horario-segun (lambda (l) (suma-segun (lambda (d) (if (< d 2) 1 0)) l)) h))
;;; alternativa medidas-con-nombre
; firma: natural (lista-de natural) -> (lista-de natural)
(define (habilidades-subidas n habilidades)
  (habilidades-cambiadas (lambda (h) (+ h n)) habilidades))

; Con un if: la pregunta del enunciado, escrita tal cual.
; firma: (lista-de natural) -> (lista-de natural)
(define (elevadas-a-cuatro habilidades)
  (habilidades-cambiadas (lambda (h) (if (< h 4) 4 h)) habilidades))

; El intervalo, con nombre: cambiarlo es cambiar dos líneas.
(define habilidad-minima 0)
(define habilidad-maxima 12)

; firma: (entero -> entero) entero -> natural
(define (acotada f n)
  (max habilidad-minima (min habilidad-maxima (f n))))

; firma: (entero -> entero) (lista-de natural) -> (lista-de natural)
(define (habilidades-cambiadas f habilidades)
  (map (lambda (h) (acotada f h)) habilidades))

; firma: cadena natural -> jugador
(define (crea-jugador nombre habilidad)
  (list 'jugador nombre habilidad))

; firma: jugador -> cadena
(define (jugador-nombre j)
  (cadr j))

; firma: jugador -> natural
(define (jugador-habilidad j)
  (caddr j))

; firma: (entero -> entero) (lista-de jugador) -> (lista-de jugador)
(define (equipo-cambiado f equipo)
  (map (lambda (j)
         (crea-jugador (jugador-nombre j)
                       (acotada f (jugador-habilidad j))))
       equipo))

; suma-segun con su propia recursión, como sumarSegun en la guía.
; firma: (a -> numero) (lista-de a) -> numero
(define (suma-segun f l)
  (if (null? l)
      0
      (+ (f (car l)) (suma-segun f (cdr l)))))

; firma: (lista-de natural) (lista-de natural) -> historial
(define (crea-historial normales reducidas)
  (cons normales reducidas))

; firma: historial -> (lista-de natural)
(define (llamadas-normales h)
  (car h))

; firma: historial -> (lista-de natural)
(define (llamadas-reducidas h)
  (cdr h))

; firma: ((lista-de natural) -> numero) historial -> simbolo
(define (horario-segun medida h)
  (if (>= (medida (llamadas-normales h))
          (medida (llamadas-reducidas h)))
      'normal
      'reducido))

; Las cuatro medidas, con nombre: cada una se puede probar sola.
; firma: (lista-de natural) -> natural
(define (minutos l)
  (suma-segun (lambda (d) d) l))

; firma: (lista-de natural) -> natural
(define (la-mas-larga l)
  (apply max 0 l))

; firma: (lista-de natural) -> natural
(define (cantidad-de-breves l)
  (suma-segun (lambda (d) (if (< d 2) 1 0)) l))

; firma: historial -> simbolo
(define (horario-de-mas-minutos h)
  (horario-segun minutos h))

; firma: historial -> simbolo
(define (horario-de-mas-llamadas h)
  (horario-segun length h))

; firma: historial -> simbolo
(define (horario-de-la-mas-larga h)
  (horario-segun la-mas-larga h))

; firma: historial -> simbolo
(define (horario-de-mas-breves h)
  (horario-segun cantidad-de-breves h))
;;; pruebas
(define equipo
  (list (crea-jugador "Ana" 9) (crea-jugador "Beto" 11) (crea-jugador "Caro" 3)))
(define charlatan (crea-historial '(1 1 3 5 1) '(32 20 5)))
(define madrugador (crea-historial '(1 10 10) '(2)))

(probar "A: subir 2" (habilidades-subidas 2 '(3 6 9 10 11 12)) '(5 8 11 12 12 12))
(probar "A: subir 0" (habilidades-subidas 0 '(4 12)) '(4 12))
(probar "A: un equipo vacío" (habilidades-subidas 5 '()) '())
(probar "B: pasa de 12" (acotada (lambda (x) (* 2 x)) 9) 12)
(probar "B: queda bajo 0" (acotada (lambda (x) (- x 4)) 3) 0)
(probar "B: en el intervalo" (acotada (lambda (x) (* 2 x)) 5) 10)
(probar "B: con un procedimiento primitivo" (acotada - 5) 0)
(probar "B: justo en el borde" (acotada (lambda (x) 12) 0) 12)
(probar "C: el doble" (habilidades-cambiadas (lambda (x) (* 2 x)) '(2 4 6 8 10)) '(4 8 12 12 12))
(probar "C: restar 5" (habilidades-cambiadas (lambda (x) (- x 5)) '(3 7 12)) '(0 2 7))
(probar "C: elevadas-a-cuatro" (elevadas-a-cuatro '(2 4 5 3 8)) '(4 4 5 4 8))
(probar "C: elevadas-a-cuatro, el cero" (elevadas-a-cuatro '(0 12)) '(4 12))
(probar "D: el equipo, más 3" (equipo-cambiado (lambda (h) (+ h 3)) equipo)
        '((jugador "Ana" 12) (jugador "Beto" 12) (jugador "Caro" 6)))
(probar "D: el equipo, la mitad entera" (equipo-cambiado (lambda (h) (quotient h 2)) equipo)
        '((jugador "Ana" 4) (jugador "Beto" 5) (jugador "Caro" 1)))
(probar "D: el equipo vacío" (equipo-cambiado - '()) '())
(probar "E: suma-segun con una lambda" (suma-segun (lambda (x) x) '(1 3 5)) 9)
(probar "E: suma-segun con string-length" (suma-segun string-length '("hola" "todo" "el" "mundo")) 15)
(probar "E: suma-segun de la lista vacía" (suma-segun abs '()) 0)
(probar "E: suma-segun con abs" (suma-segun abs '(-2 3 -4)) 9)
(probar "F: horario-segun con length" (horario-segun length (crea-historial '(1 2) '(5 5 5))) 'reducido)
(probar "F: horario-segun, el empate da normal" (horario-segun length (crea-historial '(1) '(9))) 'normal)
(probar "F: horario-segun con car" (horario-segun car (crea-historial '(7) '(3 9))) 'normal)
(probar "F: más minutos, reducido" (horario-de-mas-minutos charlatan) 'reducido)
(probar "F: más minutos, normal" (horario-de-mas-minutos madrugador) 'normal)
(probar "F: más llamadas" (horario-de-mas-llamadas charlatan) 'normal)
(probar "F: más llamadas, otra vez" (horario-de-mas-llamadas (crea-historial '(4) '(1 1))) 'reducido)
(probar "F: la más larga" (horario-de-la-mas-larga charlatan) 'reducido)
(probar "F: la más larga, sin llamadas reducidas" (horario-de-la-mas-larga (crea-historial '(3) '())) 'normal)
(probar "F: la más larga, sin llamadas normales" (horario-de-la-mas-larga (crea-historial '() '(1))) 'reducido)
(probar "F: más breves" (horario-de-mas-breves charlatan) 'normal)
(probar "F: más breves, reducido" (horario-de-mas-breves (crea-historial '(5 1) '(1 0 1))) 'reducido)
(probar-error "B: f no es un procedimiento" (acotada 3 4))
