; fuentes: HtDP2e-mp-6.1, HtDP2e-ej-95, HtDP2e-ej-98, HtDP2e-ej-99, CS2500-S23-Lab4-mp2, CS2500-S23-Lab4-mp5, HtDP2e-ej-88
;;; propuesto
; Estados de juegos, sin dibujar: solo la función que calcula el estado
; un instante después. Las posiciones son puntos (punto x y), con y la
; altura sobre el suelo.
; Calentamiento.
; - Una mascota es (mascota x felicidad): camina 3 a la derecha por
;   instante y pierde 2 de felicidad, sin bajar de 0. Escribir
;   mascota-siguiente.
; - Un personaje es (personaje posicion direccion), con la dirección uno
;   de los símbolos norte, sur, este y oeste: avanza 1 en su dirección
;   por instante. Escribir personaje-siguiente.
; El juego. Un ovni baja hacia el suelo, y un tanque que se mueve por el
; suelo le dispara un misil. El estado es una de dos variantes:
; - (apuntando ovni tanque): el misil todavía no salió;
; - (disparado ovni tanque misil): el misil está en el aire.
; El ovni y el misil son puntos; el tanque es (tanque x velocidad).
; - terminado?: si el ovni aterrizó (su altura llegó a 0 o menos), o si
;   hay un misil a una distancia de impacto del ovni o menos.
; - estado-siguiente: recibe un estado y una semilla, y devuelve el par
;   (estado-nuevo . semilla-nueva). En un instante el ovni baja 3 y salta
;   de costado entre -2 y 2, al azar: (aleatorio semilla 5) da un k de 0
;   a 4 y la semilla nueva, y el salto es k - 2. El tanque avanza su
;   velocidad, y el misil, si hay, sube 10.
; (mascota-siguiente (crea-mascota 10 1)) ; ⇒ (mascota 13 0)
; (car (estado-siguiente (crea-apuntando (crea-punto 50 90) (crea-tanque 20 4)) 42))
; ; ⇒ (apuntando (punto 49 87) (tanque 24 4))

(define distancia-de-impacto 5)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: numero natural -> mascota
(define (crea-mascota x felicidad)
  (list 'mascota x felicidad))

; firma: mascota -> numero
(define (mascota-x m)
  (cadr m))

; firma: mascota -> natural
(define (mascota-felicidad m)
  (caddr m))

; firma: punto simbolo -> personaje
(define (crea-personaje posicion direccion)
  (list 'personaje posicion direccion))

; firma: personaje -> punto
(define (personaje-posicion p)
  (cadr p))

; firma: personaje -> simbolo
(define (personaje-direccion p)
  (caddr p))

; firma: numero numero -> tanque
(define (crea-tanque x velocidad)
  (list 'tanque x velocidad))

; firma: tanque -> numero
(define (tanque-x t)
  (cadr t))

; firma: tanque -> numero
(define (tanque-velocidad t)
  (caddr t))

; firma: punto tanque -> estado
(define (crea-apuntando ovni tanque)
  (list 'apuntando ovni tanque))

; firma: punto tanque punto -> estado
(define (crea-disparado ovni tanque misil)
  (list 'disparado ovni tanque misil))

; firma: estado -> booleano
(define (apuntando? s)
  (eq? (car s) 'apuntando))

; firma: estado -> booleano
(define (disparado? s)
  (eq? (car s) 'disparado))

; Las dos variantes guardan el ovni y el tanque en el mismo lugar.
; firma: estado -> punto
(define (estado-ovni s)
  (cadr s))

; firma: estado -> tanque
(define (estado-tanque s)
  (caddr s))

; firma: estado -> punto
(define (disparado-misil s)
  (cadddr s))

; firma: mascota -> mascota
(define (mascota-siguiente m)
  ...)

; firma: personaje -> personaje
(define (personaje-siguiente p)
  ...)

; firma: estado -> booleano
(define (terminado? s)
  ...)

; firma: estado natural -> (par-de estado natural)
(define (estado-siguiente s semilla)
  ...)
;;; solucion
(define distancia-de-impacto 5)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: numero natural -> mascota
(define (crea-mascota x felicidad)
  (list 'mascota x felicidad))

; firma: mascota -> numero
(define (mascota-x m)
  (cadr m))

; firma: mascota -> natural
(define (mascota-felicidad m)
  (caddr m))

; firma: punto simbolo -> personaje
(define (crea-personaje posicion direccion)
  (list 'personaje posicion direccion))

; firma: personaje -> punto
(define (personaje-posicion p)
  (cadr p))

; firma: personaje -> simbolo
(define (personaje-direccion p)
  (caddr p))

; firma: numero numero -> tanque
(define (crea-tanque x velocidad)
  (list 'tanque x velocidad))

; firma: tanque -> numero
(define (tanque-x t)
  (cadr t))

; firma: tanque -> numero
(define (tanque-velocidad t)
  (caddr t))

; firma: punto tanque -> estado
(define (crea-apuntando ovni tanque)
  (list 'apuntando ovni tanque))

; firma: punto tanque punto -> estado
(define (crea-disparado ovni tanque misil)
  (list 'disparado ovni tanque misil))

; firma: estado -> booleano
(define (apuntando? s)
  (eq? (car s) 'apuntando))

; firma: estado -> booleano
(define (disparado? s)
  (eq? (car s) 'disparado))

; firma: estado -> punto
(define (estado-ovni s)
  (cadr s))

; firma: estado -> tanque
(define (estado-tanque s)
  (caddr s))

; firma: estado -> punto
(define (disparado-misil s)
  (cadddr s))

; firma: mascota -> mascota
(define (mascota-siguiente m)
  (crea-mascota (+ (mascota-x m) 3)
                (max 0 (- (mascota-felicidad m) 2))))

; Un desplazamiento por dirección, con case sobre el símbolo.
; firma: personaje -> personaje
(define (personaje-siguiente p)
  (let ((pos (personaje-posicion p))
        (dir (personaje-direccion p)))
    (crea-personaje (case dir
                      ((norte) (punto-desplazado pos 0 1))
                      ((sur) (punto-desplazado pos 0 -1))
                      ((este) (punto-desplazado pos 1 0))
                      ((oeste) (punto-desplazado pos -1 0)))
                    dir)))

; cerca?: comparar cuadrados, sin sqrt.
; firma: punto punto -> booleano
(define (cerca? p q)
  (let ((dx (- (punto-x p) (punto-x q)))
        (dy (- (punto-y p) (punto-y q))))
    (<= (+ (* dx dx) (* dy dy))
        (* distancia-de-impacto distancia-de-impacto))))

; firma: estado -> booleano
(define (aterrizo? s)
  (<= (punto-y (estado-ovni s)) 0))

; Solo la variante disparado tiene misil: and pregunta primero.
; firma: estado -> booleano
(define (impacto? s)
  (and (disparado? s) (cerca? (disparado-misil s) (estado-ovni s))))

; firma: estado -> booleano
(define (terminado? s)
  (or (aterrizo? s) (impacto? s)))

; Lo que le pasa a cada objeto en un instante.
; firma: tanque -> tanque
(define (tanque-movido t)
  (crea-tanque (+ (tanque-x t) (tanque-velocidad t)) (tanque-velocidad t)))

; firma: punto -> punto
(define (misil-movido m)
  (punto-desplazado m 0 10))

; firma: punto numero -> punto
(define (ovni-movido o salto)
  (punto-desplazado o salto -3))

; El azar entra con la semilla y sale con la semilla nueva: el mismo
; estado y la misma semilla dan siempre el mismo resultado.
; firma: estado natural -> (par-de estado natural)
(define (estado-siguiente s semilla)
  (let* ((azar (aleatorio semilla 5))
         (ovni (ovni-movido (estado-ovni s) (- (car azar) 2)))
         (tanque (tanque-movido (estado-tanque s))))
    (cons (if (disparado? s)
              (crea-disparado ovni tanque (misil-movido (disparado-misil s)))
              (crea-apuntando ovni tanque))
          (cdr azar))))
;;; alternativa por-variante
(define distancia-de-impacto 5)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; firma: numero natural -> mascota
(define (crea-mascota x felicidad)
  (list 'mascota x felicidad))

; firma: mascota -> numero
(define (mascota-x m)
  (cadr m))

; firma: mascota -> natural
(define (mascota-felicidad m)
  (caddr m))

; firma: punto simbolo -> personaje
(define (crea-personaje posicion direccion)
  (list 'personaje posicion direccion))

; firma: personaje -> punto
(define (personaje-posicion p)
  (cadr p))

; firma: personaje -> simbolo
(define (personaje-direccion p)
  (caddr p))

; firma: numero numero -> tanque
(define (crea-tanque x velocidad)
  (list 'tanque x velocidad))

; firma: tanque -> numero
(define (tanque-x t)
  (cadr t))

; firma: tanque -> numero
(define (tanque-velocidad t)
  (caddr t))

; firma: punto tanque -> estado
(define (crea-apuntando ovni tanque)
  (list 'apuntando ovni tanque))

; firma: punto tanque punto -> estado
(define (crea-disparado ovni tanque misil)
  (list 'disparado ovni tanque misil))

; firma: estado -> booleano
(define (apuntando? s)
  (eq? (car s) 'apuntando))

; firma: estado -> booleano
(define (disparado? s)
  (eq? (car s) 'disparado))

; firma: estado -> punto
(define (estado-ovni s)
  (cadr s))

; firma: estado -> tanque
(define (estado-tanque s)
  (caddr s))

; firma: estado -> punto
(define (disparado-misil s)
  (cadddr s))

; firma: mascota -> mascota
(define (mascota-siguiente m)
  (crea-mascota (+ (mascota-x m) 3)
                (if (< (mascota-felicidad m) 2) 0 (- (mascota-felicidad m) 2))))

; El paso de cada dirección, como un punto: norte es (0, 1).
; firma: simbolo -> punto
(define (paso-hacia dir)
  (case dir
    ((norte) (crea-punto 0 1))
    ((sur) (crea-punto 0 -1))
    ((este) (crea-punto 1 0))
    ((oeste) (crea-punto -1 0))))

; firma: personaje -> personaje
(define (personaje-siguiente p)
  (let ((paso (paso-hacia (personaje-direccion p))))
    (crea-personaje (punto-desplazado (personaje-posicion p) (punto-x paso) (punto-y paso))
                    (personaje-direccion p))))

; firma: punto punto -> numero
(define (distancia-al-cuadrado p q)
  (+ (* (- (punto-x p) (punto-x q)) (- (punto-x p) (punto-x q)))
     (* (- (punto-y p) (punto-y q)) (- (punto-y p) (punto-y q)))))

; Una cláusula por variante, como pide la plantilla.
; firma: estado -> booleano
(define (terminado? s)
  (cond ((apuntando? s) (<= (punto-y (estado-ovni s)) 0))
        ((disparado? s)
         (or (<= (punto-y (estado-ovni s)) 0)
             (<= (distancia-al-cuadrado (disparado-misil s) (estado-ovni s))
                 (* distancia-de-impacto distancia-de-impacto))))))

; firma: estado natural -> (par-de estado natural)
(define (estado-siguiente s semilla)
  (let* ((azar (aleatorio semilla 5))
         (salto (- (car azar) 2))
         (ovni (punto-desplazado (estado-ovni s) salto -3))
         (t (estado-tanque s))
         (tanque (crea-tanque (+ (tanque-x t) (tanque-velocidad t)) (tanque-velocidad t))))
    (cond ((apuntando? s) (cons (crea-apuntando ovni tanque) (cdr azar)))
          ((disparado? s)
           (cons (crea-disparado ovni tanque (punto-desplazado (disparado-misil s) 0 10))
                 (cdr azar))))))
;;; pruebas
(probar "la mascota camina y se aburre" (mascota-siguiente (crea-mascota 10 50)) (crea-mascota 13 48))
(probar "la felicidad no baja de 0" (mascota-siguiente (crea-mascota 10 1)) (crea-mascota 13 0))
(probar "la mascota ya aburrida" (mascota-siguiente (crea-mascota 0 0)) (crea-mascota 3 0))
(probar "al norte"
        (personaje-siguiente (crea-personaje (crea-punto 2 2) 'norte))
        (crea-personaje (crea-punto 2 3) 'norte))
(probar "al oeste"
        (personaje-siguiente (crea-personaje (crea-punto 2 2) 'oeste))
        (crea-personaje (crea-punto 1 2) 'oeste))
(probar "dos pasos al sur"
        (personaje-siguiente (personaje-siguiente (crea-personaje (crea-punto 0 0) 'sur)))
        (crea-personaje (crea-punto 0 -2) 'sur))
(probar "al este" (personaje-siguiente (crea-personaje (crea-punto 5 0) 'este)) (crea-personaje (crea-punto 6 0) 'este))

(define arriba (crea-apuntando (crea-punto 50 90) (crea-tanque 20 4)))
(define en-vuelo (crea-disparado (crea-punto 50 90) (crea-tanque 20 -4) (crea-punto 30 40)))

(probar "el ovni en el aire" (terminado? arriba) #f)
(probar "el ovni aterrizó" (terminado? (crea-apuntando (crea-punto 50 0) (crea-tanque 20 4))) #t)
(probar "por debajo del suelo" (terminado? (crea-apuntando (crea-punto 50 -2) (crea-tanque 20 4))) #t)
(probar "un misil lejos" (terminado? en-vuelo) #f)
(probar "un misil a la distancia justa"
        (terminado? (crea-disparado (crea-punto 50 90) (crea-tanque 0 1) (crea-punto 53 86)))
        #t)
(probar "un misil apenas lejos"
        (terminado? (crea-disparado (crea-punto 50 90) (crea-tanque 0 1) (crea-punto 54 86)))
        #f)
(probar "aterrizó con un misil en el aire"
        (terminado? (crea-disparado (crea-punto 50 0) (crea-tanque 0 1) (crea-punto 10 10)))
        #t)

(probar "un instante apuntando, con la semilla 42"
        (estado-siguiente arriba 42)
        (cons (crea-apuntando (crea-punto 49 87) (crea-tanque 24 4)) 722701))
(probar "un instante con el misil en el aire"
        (car (estado-siguiente en-vuelo 42))
        (crea-disparado (crea-punto 49 87) (crea-tanque 16 -4) (crea-punto 30 50)))
(probar "la semilla nueva es la de aleatorio"
        (cdr (estado-siguiente en-vuelo 2026))
        (cdr (aleatorio 2026 5)))
(probar "dos instantes, pasando la semilla"
        (let* ((paso1 (estado-siguiente arriba 42))
               (paso2 (estado-siguiente (car paso1) (cdr paso1))))
          (car paso2))
        (crea-apuntando (crea-punto 51 84) (crea-tanque 28 4)))
(probar "la misma semilla, el mismo estado"
        (equal? (estado-siguiente arriba 7) (estado-siguiente arriba 7))
        #t)
(probar "el estado original no cambia"
        (let ((nuevo (car (estado-siguiente arriba 42))))
          (list (estado-ovni arriba) (estado-ovni nuevo)))
        (list (crea-punto 50 90) (crea-punto 49 87)))
;;; clasificar
; Cada expresión arma un dato. ¿Qué variante del estado del juego es, o
; no es un estado?
; opciones: apuntando, disparado, no es un estado
(crea-apuntando (crea-punto 20 10) (crea-tanque 28 -3))   ; ⇒ apuntando
; El ovni y el tanque, sin misil: el disparo todavía no salió.
(crea-disparado (crea-punto 20 10) (crea-tanque 28 -3) (crea-punto 28 5)) ; ⇒ disparado
; Tres campos: el tercero es el misil, que está cerca del suelo, recién disparado.
(crea-disparado (crea-punto 20 10) (crea-tanque 28 -3) (crea-punto 22 9)) ; ⇒ disparado
; Un misil casi encima del ovni: terminado? da #t, pero sigue siendo un estado.
(crea-apuntando (crea-tanque 28 -3) (crea-punto 20 10))   ; ⇒ no es un estado
; Los campos en otro orden: el primero tiene que ser un punto, el ovni, y el segundo un tanque.
(crea-tanque 28 -3)                                       ; ⇒ no es un estado
; Un tanque solo es una parte del estado, no un estado.
;;; clasificar
; ¿Qué cambia durante el juego, y va en el estado, y qué queda fijo y es
; una constante del programa?
; opciones: estado, constante
"La posición del ovni."                                   ; ⇒ estado
; Cambia en cada instante: está en el estado, en las dos variantes.
"La distancia de impacto."                                ; ⇒ constante
; Es la misma durante todo el juego: es distancia-de-impacto.
"La posición del misil."                                  ; ⇒ estado
; Cambia, y solo existe en la variante disparado.
"Cuánto baja el ovni en cada instante."                   ; ⇒ constante
; Siempre 3: está escrito en ovni-movido.
"La velocidad del tanque."                                ; ⇒ estado
; Se guarda en el tanque: una tecla podría cambiar su dirección.
"La altura a la que el ovni aterriza."                    ; ⇒ constante
; Siempre 0: el suelo no se mueve.
