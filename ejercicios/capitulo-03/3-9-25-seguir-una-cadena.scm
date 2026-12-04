; fuentes: C311-a2-4
;;; propuesto
; En una tabla de derivaciones, el valor de una clave puede ser otra
; clave: ana deriva a bruno, bruno a carla, y carla a la casilla 4012.
; Seguir la cadena desde ana lleva a 4012, el primer valor que no es
; clave.
; recorrido: la lista de lo que se visita al seguir la cadena desde x,
; de x al valor final. La cadena desde x no tiene ciclos.
; destino-seguro: el valor al que lleva la cadena desde x, o el símbolo
; ciclo si la cadena vuelve a una clave por la que ya pasó.
; (recorrido 'ana derivaciones) ; ⇒ (ana bruno carla 4012)
; (destino-seguro 'ana '((ana . bruno) (bruno . ana))) ; ⇒ ciclo

; pertenece?, de la sección 3.2, ya está escrita.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define derivaciones
  '((ana . bruno) (bruno . carla) (carla . 4012) (eva . ana) (fede . gabi)))

; firma: a (tabla-de a a) -> (lista-de a)
(define (recorrido x tabla)
  ...)

; firma: a (tabla-de a a) -> a
(define (destino-seguro x tabla)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define derivaciones
  '((ana . bruno) (bruno . carla) (carla . 4012) (eva . ana) (fede . gabi)))

; Si x es una clave, se visita y se sigue desde su valor; si no, es el
; final de la cadena.
; firma: a (tabla-de a a) -> (lista-de a)
(define (recorrido x tabla)
  (let ((par (assoc x tabla)))
    (if par
        (cons x (recorrido (cdr par) tabla))
        (list x))))

; destino-sin-volver: como misterio, pero con la lista de las claves ya
; visitadas. Volver a una es un ciclo.
; firma: a (tabla-de a a) (lista-de a) -> a
(define (destino-sin-volver x tabla visitadas)
  (let ((par (assoc x tabla)))
    (cond ((not par) x)
          ((pertenece? x visitadas) 'ciclo)
          (else (destino-sin-volver (cdr par) tabla (cons x visitadas))))))

; firma: a (tabla-de a a) -> a
(define (destino-seguro x tabla)
  (destino-sin-volver x tabla '()))
;;; alternativa contando-pasos
(define derivaciones
  '((ana . bruno) (bruno . carla) (carla . 4012) (eva . ana) (fede . gabi)))

; firma: a (tabla-de a a) -> (lista-de a)
(define (recorrido x tabla)
  (let ((par (assoc x tabla)))
    (if par
        (cons x (recorrido (cdr par) tabla))
        (list x))))

; Sin recordar las claves: una cadena sin ciclos pasa por cada clave a
; lo sumo una vez, así que da a lo sumo tantos pasos como pares tiene la
; tabla. Si después de esos pasos todavía está en una clave, pasó dos
; veces por alguna.
; firma: a (tabla-de a a) natural -> a
(define (destino-en-pasos x tabla pasos)
  (let ((par (assoc x tabla)))
    (cond ((not par) x)
          ((= pasos 0) 'ciclo)
          (else (destino-en-pasos (cdr par) tabla (- pasos 1))))))

; firma: a (tabla-de a a) -> a
(define (destino-seguro x tabla)
  (destino-en-pasos x tabla (length tabla)))
;;; pruebas
(define ronda '((ana . bruno) (bruno . ana)))
(probar "el recorrido desde ana" (recorrido 'ana derivaciones) '(ana bruno carla 4012))
(probar "el recorrido desde eva" (recorrido 'eva derivaciones) '(eva ana bruno carla 4012))
(probar "un paso" (recorrido 'fede derivaciones) '(fede gabi))
(probar "una clave que no está" (recorrido 'hugo derivaciones) '(hugo))
(probar "en la tabla vacía" (recorrido 'ana '()) '(ana))
(probar "con números" (recorrido 1 '((1 . 2) (2 . 3))) '(1 2 3))
(probar "el destino desde ana" (destino-seguro 'ana derivaciones) 4012)
(probar "el destino desde fede" (destino-seguro 'fede derivaciones) 'gabi)
(probar "el destino de una clave que no está" (destino-seguro 'hugo derivaciones) 'hugo)
(probar "un ciclo de dos" (destino-seguro 'ana ronda) 'ciclo)
(probar "fuera del ciclo" (destino-seguro 'carla ronda) 'carla)
(probar "una clave que se deriva a sí misma" (destino-seguro 'x '((x . x))) 'ciclo)
(probar "un ciclo después de dos pasos"
        (destino-seguro 'a '((a . b) (b . c) (c . d) (d . c)))
        'ciclo)
(probar "un valor que es una lista" (destino-seguro 'a '((a . b) (b . (1 2)))) '(1 2))
(probar "una tabla con un par tapado"
        (destino-seguro 'a '((a . b) (a . a) (b . 7)))
        7)
;;; contexto
; Una función sin nombre.
(define (misterio x tabla)
  (let ((par (assoc x tabla)))
    (if par
        (misterio (cdr par) tabla)
        x)))

(define derivaciones
  '((ana . bruno) (bruno . carla) (carla . 4012) (eva . ana) (fede . gabi)))

(define ronda '((ana . bruno) (bruno . ana)))
;;; predecir
(misterio 'carla derivaciones)                     ; ⇒ 4012
; carla es una clave, y su valor, 4012, no lo es: un paso.
(misterio 'ana derivaciones)                       ; ⇒ 4012
; De ana a bruno, de bruno a carla, de carla a 4012.
(misterio 'eva derivaciones)                       ; ⇒ 4012
; eva deriva a ana, y desde ana la cadena es la de la fila anterior.
(misterio 'fede derivaciones)                      ; ⇒ gabi
; gabi no es una clave: la cadena termina en un símbolo.
(misterio 'hugo derivaciones)                      ; ⇒ hugo
; hugo no es una clave: la cadena termina sin dar ningún paso, en el mismo símbolo.
(misterio 'carla ronda)                      ; ⇒ carla
; carla no es clave de ronda: el ciclo entre ana y bruno no se recorre.
(misterio 'ana ronda)                        ; ⇒ no-termina
; De ana a bruno y de bruno a ana, para siempre: ningún valor deja de ser clave. La llamada está en posición de cola, así que no se agota la memoria: el cálculo no termina.
;;; clasificar
; opciones: valor-de, destino, recorrido, primera-clave
"¿Qué nombre le corresponde a misterio?"       ; ⇒ destino
; Devuelve el valor al que lleva la cadena: el destino. No es valor-de, que da un solo paso; ni recorrido, que devolvería la lista de lo visitado.
