; fuentes: FRBA-P2019 Thanos
;;; propuesto
; Los personajes de un juego: nombre, energía, fuerza y habilidades.
; firma: simbolo natural natural (lista-de simbolo) -> personaje
(define (crea-personaje nombre energia fuerza habilidades)
  (list nombre energia fuerza habilidades))

; firma: personaje -> simbolo
(define (personaje-nombre p) (car p))
; firma: personaje -> natural
(define (personaje-energia p) (cadr p))
; firma: personaje -> natural
(define (personaje-fuerza p) (caddr p))
; firma: personaje -> (lista-de simbolo)
(define (personaje-habilidades p) (cadddr p))

(define grupo-del-valle
  (list (crea-personaje 'olga 40 12 '(curar trepar))
        (crea-personaje 'bruno 25 30 '(nadar))
        (crea-personaje 'irene 60 8 '(leer-runas curar volar))
        (crea-personaje 'tomas 10 5 '())))

; Las pociones (dadas).
; Una poción es una función de personaje a personaje: devuelve el
; personaje cambiado, como lo deja la poción.
; firma: natural -> (personaje -> personaje)
(define (energizante n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (+ (personaje-energia p) n)
                    (personaje-fuerza p)
                    (personaje-habilidades p))))

; firma: natural -> (personaje -> personaje)
(define (fortalecedora n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (personaje-energia p)
                    (+ (personaje-fuerza p) n)
                    (personaje-habilidades p))))

; La fuerza, a la mitad (sin decimales).
; firma: personaje -> personaje
(define (debilitadora p)
  (crea-personaje (personaje-nombre p)
                  (personaje-energia p)
                  (quotient (personaje-fuerza p) 2)
                  (personaje-habilidades p)))

; Una habilidad nueva, adelante; si ya la tiene, nada cambia.
; firma: simbolo -> (personaje -> personaje)
(define (aprendizaje habilidad)
  (lambda (p)
    (if (memq habilidad (personaje-habilidades p))
        p
        (crea-personaje (personaje-nombre p)
                        (personaje-energia p)
                        (personaje-fuerza p)
                        (cons habilidad (personaje-habilidades p))))))

; Sin la primera habilidad; si no tiene ninguna, nada cambia.
; firma: personaje -> personaje
(define (olvido p)
  (if (null? (personaje-habilidades p))
      p
      (crea-personaje (personaje-nombre p)
                      (personaje-energia p)
                      (personaje-fuerza p)
                      (cdr (personaje-habilidades p)))))

; Un criterio sobre personajes: ¿sabe esa habilidad?
; firma: simbolo -> (personaje -> booleano)
(define (sabe? habilidad)
  (lambda (p) (if (memq habilidad (personaje-habilidades p)) #t #f)))

; filtrar, de la sección 5.4, y plegar-izquierda, de la 5.6 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; Los flujos de la sección 6.3 (dados).
; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; El cofre de la alquimista no se vacía nunca: una energizante de n, una
; fortalecedora de n, y el cofre desde n + 1.
; firma: natural -> (flujo-de (personaje -> personaje))
(define (cofre-desde n)
  (cons (energizante n)
        (delay (cons (fortalecedora n)
                     (delay (cofre-desde (+ n 1)))))))

; A. con-pociones: el personaje después de tomar las pociones de la
;    lista, una por una, en su orden.
;    (con-pociones (list (aprendizaje 'nadar) olvido) (car grupo-del-valle))
;    ; ⇒ (olga 40 12 (curar trepar))
; firma: (lista-de (personaje -> personaje)) personaje -> personaje
(define (con-pociones pociones personaje)
  ...)

; B. poder: la energía más la fuerza. aptos: los nombres de los
;    personajes del grupo cuyo poder llega al mínimo, en su orden, sin
;    recursión explícita.
;    (aptos 55 grupo-del-valle)
;    ; ⇒ (bruno irene)
; firma: personaje -> natural
(define (poder personaje)
  ...)

; firma: natural (lista-de personaje) -> (lista-de simbolo)
(define (aptos minimo grupo)
  ...)

; C. pocion-mas-poderosa: de una lista no vacía de pociones, la que deja
;    al personaje con más poder si la toma sola; con un empate, la
;    primera. Con recursión.
;    ((pocion-mas-poderosa (list (fortalecedora 5) (energizante 8) olvido)
;                          (car grupo-del-valle))
;     (car grupo-del-valle))
;    ; ⇒ (olga 48 12 (curar trepar))
; firma: (lista-no-vacia-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (pocion-mas-poderosa pociones personaje)
  ...)

; D. primera-que-cumple: la primera poción de un flujo de pociones que,
;    tomada sola, deja al personaje cumpliendo el criterio.
;    ((primera-que-cumple (lambda (p) (> (personaje-energia p) 15))
;                         (cofre-desde 1)
;                         (cadddr grupo-del-valle))
;     (cadddr grupo-del-valle))
;    ; ⇒ (tomas 16 5 ())
; firma: (personaje -> booleano) (flujo-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (primera-que-cumple criterio pociones personaje)
  ...)
;;; solucion
; firma: simbolo natural natural (lista-de simbolo) -> personaje
(define (crea-personaje nombre energia fuerza habilidades)
  (list nombre energia fuerza habilidades))

; firma: personaje -> simbolo
(define (personaje-nombre p) (car p))
; firma: personaje -> natural
(define (personaje-energia p) (cadr p))
; firma: personaje -> natural
(define (personaje-fuerza p) (caddr p))
; firma: personaje -> (lista-de simbolo)
(define (personaje-habilidades p) (cadddr p))

(define grupo-del-valle
  (list (crea-personaje 'olga 40 12 '(curar trepar))
        (crea-personaje 'bruno 25 30 '(nadar))
        (crea-personaje 'irene 60 8 '(leer-runas curar volar))
        (crea-personaje 'tomas 10 5 '())))

; Una poción es una función de personaje a personaje: devuelve el
; personaje cambiado, como lo deja la poción.
; firma: natural -> (personaje -> personaje)
(define (energizante n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (+ (personaje-energia p) n)
                    (personaje-fuerza p)
                    (personaje-habilidades p))))

; firma: natural -> (personaje -> personaje)
(define (fortalecedora n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (personaje-energia p)
                    (+ (personaje-fuerza p) n)
                    (personaje-habilidades p))))

; La fuerza, a la mitad (sin decimales).
; firma: personaje -> personaje
(define (debilitadora p)
  (crea-personaje (personaje-nombre p)
                  (personaje-energia p)
                  (quotient (personaje-fuerza p) 2)
                  (personaje-habilidades p)))

; Una habilidad nueva, adelante; si ya la tiene, nada cambia.
; firma: simbolo -> (personaje -> personaje)
(define (aprendizaje habilidad)
  (lambda (p)
    (if (memq habilidad (personaje-habilidades p))
        p
        (crea-personaje (personaje-nombre p)
                        (personaje-energia p)
                        (personaje-fuerza p)
                        (cons habilidad (personaje-habilidades p))))))

; Sin la primera habilidad; si no tiene ninguna, nada cambia.
; firma: personaje -> personaje
(define (olvido p)
  (if (null? (personaje-habilidades p))
      p
      (crea-personaje (personaje-nombre p)
                      (personaje-energia p)
                      (personaje-fuerza p)
                      (cdr (personaje-habilidades p)))))

; Un criterio sobre personajes: ¿sabe esa habilidad?
; firma: simbolo -> (personaje -> booleano)
(define (sabe? habilidad)
  (lambda (p) (if (memq habilidad (personaje-habilidades p)) #t #f)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; El cofre de la alquimista no se vacía nunca: una energizante de n, una
; fortalecedora de n, y el cofre desde n + 1.
; firma: natural -> (flujo-de (personaje -> personaje))
(define (cofre-desde n)
  (cons (energizante n)
        (delay (cons (fortalecedora n)
                     (delay (cofre-desde (+ n 1)))))))

; A. Un plegado por la izquierda: cada poción se toma después de las
;    anteriores.
; firma: (lista-de (personaje -> personaje)) personaje -> personaje
(define (con-pociones pociones personaje)
  (plegar-izquierda (lambda (p pocion) (pocion p)) personaje pociones))

; B.
; firma: personaje -> natural
(define (poder personaje)
  (+ (personaje-energia personaje) (personaje-fuerza personaje)))

; firma: natural (lista-de personaje) -> (lista-de simbolo)
(define (aptos minimo grupo)
  (map personaje-nombre
       (filtrar (lambda (p) (>= (poder p) minimo)) grupo)))

; C. La mejor del resto contra la primera; con un empate gana la
;    primera.
; firma: (lista-no-vacia-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (pocion-mas-poderosa pociones personaje)
  (if (null? (cdr pociones))
      (car pociones)
      (let ((del-resto (pocion-mas-poderosa (cdr pociones) personaje)))
        (if (>= (poder ((car pociones) personaje))
                (poder (del-resto personaje)))
            (car pociones)
            del-resto))))

; D. Una búsqueda en el flujo: termina en la primera que sirve.
; firma: (personaje -> booleano) (flujo-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (primera-que-cumple criterio pociones personaje)
  (if (criterio ((cabeza pociones) personaje))
      (cabeza pociones)
      (primera-que-cumple criterio (cola pociones) personaje)))
;;; alternativa con-plegado
; firma: simbolo natural natural (lista-de simbolo) -> personaje
(define (crea-personaje nombre energia fuerza habilidades)
  (list nombre energia fuerza habilidades))

; firma: personaje -> simbolo
(define (personaje-nombre p) (car p))
; firma: personaje -> natural
(define (personaje-energia p) (cadr p))
; firma: personaje -> natural
(define (personaje-fuerza p) (caddr p))
; firma: personaje -> (lista-de simbolo)
(define (personaje-habilidades p) (cadddr p))

(define grupo-del-valle
  (list (crea-personaje 'olga 40 12 '(curar trepar))
        (crea-personaje 'bruno 25 30 '(nadar))
        (crea-personaje 'irene 60 8 '(leer-runas curar volar))
        (crea-personaje 'tomas 10 5 '())))

; Una poción es una función de personaje a personaje: devuelve el
; personaje cambiado, como lo deja la poción.
; firma: natural -> (personaje -> personaje)
(define (energizante n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (+ (personaje-energia p) n)
                    (personaje-fuerza p)
                    (personaje-habilidades p))))

; firma: natural -> (personaje -> personaje)
(define (fortalecedora n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (personaje-energia p)
                    (+ (personaje-fuerza p) n)
                    (personaje-habilidades p))))

; La fuerza, a la mitad (sin decimales).
; firma: personaje -> personaje
(define (debilitadora p)
  (crea-personaje (personaje-nombre p)
                  (personaje-energia p)
                  (quotient (personaje-fuerza p) 2)
                  (personaje-habilidades p)))

; Una habilidad nueva, adelante; si ya la tiene, nada cambia.
; firma: simbolo -> (personaje -> personaje)
(define (aprendizaje habilidad)
  (lambda (p)
    (if (memq habilidad (personaje-habilidades p))
        p
        (crea-personaje (personaje-nombre p)
                        (personaje-energia p)
                        (personaje-fuerza p)
                        (cons habilidad (personaje-habilidades p))))))

; Sin la primera habilidad; si no tiene ninguna, nada cambia.
; firma: personaje -> personaje
(define (olvido p)
  (if (null? (personaje-habilidades p))
      p
      (crea-personaje (personaje-nombre p)
                      (personaje-energia p)
                      (personaje-fuerza p)
                      (cdr (personaje-habilidades p)))))

; Un criterio sobre personajes: ¿sabe esa habilidad?
; firma: simbolo -> (personaje -> booleano)
(define (sabe? habilidad)
  (lambda (p) (if (memq habilidad (personaje-habilidades p)) #t #f)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; El cofre de la alquimista no se vacía nunca: una energizante de n, una
; fortalecedora de n, y el cofre desde n + 1.
; firma: natural -> (flujo-de (personaje -> personaje))
(define (cofre-desde n)
  (cons (energizante n)
        (delay (cons (fortalecedora n)
                     (delay (cofre-desde (+ n 1)))))))

; A. Con recursión: tomar la primera, y con ese personaje, el resto.
; firma: (lista-de (personaje -> personaje)) personaje -> personaje
(define (con-pociones pociones personaje)
  (if (null? pociones)
      personaje
      (con-pociones (cdr pociones) ((car pociones) personaje))))

; firma: personaje -> natural
(define (poder personaje)
  (+ (personaje-energia personaje) (personaje-fuerza personaje)))

; firma: natural (lista-de personaje) -> (lista-de simbolo)
(define (aptos minimo grupo)
  (map personaje-nombre
       (filtrar (lambda (p) (>= (poder p) minimo)) grupo)))

; C. Un plegado por la izquierda que cambia de poción solo ante una
;    estrictamente mejor: con un empate se queda la que ya tenía.
; firma: (lista-no-vacia-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (pocion-mas-poderosa pociones personaje)
  (plegar-izquierda (lambda (mejor pocion)
                      (if (> (poder (pocion personaje))
                             (poder (mejor personaje)))
                          pocion
                          mejor))
                    (car pociones)
                    (cdr pociones)))

; D. Con el filtro de la sección 6.3: la cabeza del flujo de las que
;    sirven.
; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; firma: (personaje -> booleano) (flujo-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (primera-que-cumple criterio pociones personaje)
  (cabeza (filtrar-flujo (lambda (pocion) (criterio (pocion personaje)))
                         pociones)))
;;; pruebas
(define grupo-del-valle
  (list (crea-personaje 'olga 40 12 '(curar trepar))
        (crea-personaje 'bruno 25 30 '(nadar))
        (crea-personaje 'irene 60 8 '(leer-runas curar volar))
        (crea-personaje 'tomas 10 5 '())))
(define grupo-de-la-sierra
  (list (crea-personaje 'nahuel 30 30 '(rastrear))
        (crea-personaje 'pilar 45 15 '(curar))
        (crea-personaje 'quique 5 50 '(volar nadar))
        (crea-personaje 'rosa 0 0 '())))
; Un flujo de dos pociones y un error: una búsqueda que lo pide calcula
; de más.
(define prueba-corto
  (cons (energizante 1)
        (delay (cons (fortalecedora 1)
                     (delay (car '()))))))
(probar "A: aprender y olvidar, en ese orden" (con-pociones (list (aprendizaje 'nadar) olvido) (car grupo-del-valle)) '(olga 40 12 (curar trepar)))
(probar "A: olvidar y aprender, en ese orden" (con-pociones (list olvido (aprendizaje 'nadar)) (car grupo-del-valle)) '(olga 40 12 (nadar trepar)))
(probar "A: el orden importa: fortalecer y después debilitar" (con-pociones (list (energizante 8) (fortalecedora 5) debilitadora) (cadddr grupo-del-valle)) '(tomas 18 5 ()))
(probar "A: debilitar antes de fortalecer" (con-pociones (list debilitadora (energizante 8) (fortalecedora 5)) (cadddr grupo-del-valle)) '(tomas 18 7 ()))
(probar "A: olvidarlo todo, y una vez más" (con-pociones (list olvido olvido olvido olvido) (caddr grupo-del-valle)) '(irene 60 8 ()))
(probar "A: aprender dos veces lo mismo" (con-pociones (list (aprendizaje 'volar) (fortalecedora 20) (aprendizaje 'volar)) (cadr grupo-de-la-sierra)) '(pilar 45 35 (volar curar)))
(probar "A: debilitar tres veces" (con-pociones (list debilitadora debilitadora debilitadora) (caddr grupo-de-la-sierra)) '(quique 5 6 (volar nadar)))
(probar "A: sin pociones, el mismo personaje" (con-pociones '() (cadr grupo-de-la-sierra)) '(pilar 45 15 (curar)))
(probar "B: el poder de cada personaje de grupo-del-valle" (map poder grupo-del-valle) '(52 55 68 15))
(probar "B: el poder de cada personaje de grupo-de-la-sierra" (map poder grupo-de-la-sierra) '(60 60 55 0))
(probar "B: aptos con mínimo 55 en grupo-del-valle" (aptos 55 grupo-del-valle) '(bruno irene))
(probar "B: aptos con mínimo 53 en grupo-del-valle" (aptos 53 grupo-del-valle) '(bruno irene))
(probar "B: aptos con mínimo 60 en grupo-de-la-sierra" (aptos 60 grupo-de-la-sierra) '(nahuel pilar))
(probar "B: aptos con mínimo 61 en grupo-de-la-sierra" (aptos 61 grupo-de-la-sierra) '())
(probar "B: aptos con mínimo 0 en grupo-del-valle" (aptos 0 grupo-del-valle) '(olga bruno irene tomas))
(probar "B: aptos de un grupo vacío" (aptos 10 '()) '())
(probar "C: la mejor, en el medio" ((pocion-mas-poderosa (list (fortalecedora 5) (energizante 8) olvido) (car grupo-del-valle)) (car grupo-del-valle)) '(olga 48 12 (curar trepar)))
(probar "C: la mejor, al final" ((pocion-mas-poderosa (list olvido debilitadora (fortalecedora 5)) (cadr grupo-del-valle)) (cadr grupo-del-valle)) '(bruno 25 35 (nadar)))
(probar "C: un empate: la primera" ((pocion-mas-poderosa (list (energizante 10) (fortalecedora 10)) (cadddr grupo-del-valle)) (cadddr grupo-del-valle)) '(tomas 20 5 ()))
(probar "C: el mismo empate, al revés" ((pocion-mas-poderosa (list (fortalecedora 10) (energizante 10)) (cadddr grupo-del-valle)) (cadddr grupo-del-valle)) '(tomas 10 15 ()))
(probar "C: ninguna suma: empatan las dos que no cambian el poder" ((pocion-mas-poderosa (list debilitadora olvido (aprendizaje 'nadar)) (caddr grupo-de-la-sierra)) (caddr grupo-de-la-sierra)) '(quique 5 50 (nadar)))
(probar "C: una sola poción" ((pocion-mas-poderosa (list (energizante 8)) (car grupo-de-la-sierra)) (car grupo-de-la-sierra)) '(nahuel 38 30 (rastrear)))
(probar "C: entre cinco" ((pocion-mas-poderosa (list debilitadora (fortalecedora 5) (energizante 8) (fortalecedora 20) olvido) (cadddr grupo-de-la-sierra)) (cadddr grupo-de-la-sierra)) '(rosa 0 20 ()))
(probar "D: una energía mayor que 15" ((primera-que-cumple (lambda (p) (> (personaje-energia p) 15)) (cofre-desde 1) (cadddr grupo-del-valle)) (cadddr grupo-del-valle)) '(tomas 16 5 ()))
(probar "D: una fuerza mayor que 20" ((primera-que-cumple (lambda (p) (> (personaje-fuerza p) 20)) (cofre-desde 1) (car grupo-del-valle)) (car grupo-del-valle)) '(olga 40 21 (curar trepar)))
(probar "D: un poder de 100" ((primera-que-cumple (lambda (p) (>= (poder p) 100)) (cofre-desde 1) (caddr grupo-del-valle)) (caddr grupo-del-valle)) '(irene 92 8 (leer-runas curar volar)))
(probar "D: si ya cumple, la primera" ((primera-que-cumple (lambda (p) (> (personaje-fuerza p) (personaje-energia p))) (cofre-desde 1) (caddr grupo-de-la-sierra)) (caddr grupo-de-la-sierra)) '(quique 6 50 (volar nadar)))
(probar "D: una fuerza de exactamente 7, desde 4" ((primera-que-cumple (lambda (p) (= (personaje-fuerza p) 7)) (cofre-desde 4) (cadddr grupo-de-la-sierra)) (cadddr grupo-de-la-sierra)) '(rosa 0 7 ()))
(probar "D: el doble de energía que de fuerza" ((primera-que-cumple (lambda (p) (> (personaje-energia p) (* 2 (personaje-fuerza p)))) (cofre-desde 1) (car grupo-de-la-sierra)) (car grupo-de-la-sierra)) '(nahuel 61 30 (rastrear)))
(probar "D: no calcula de más" ((primera-que-cumple (lambda (p) (> (personaje-fuerza p) 5)) prueba-corto (cadddr grupo-del-valle)) (cadddr grupo-del-valle)) '(tomas 10 6 ()))
(probar "D: devuelve una poción" (procedure? (primera-que-cumple (lambda (p) #t) (cofre-desde 1) (car grupo-del-valle))) #t)
;;; contexto
; Los personajes, las pociones, el cofre y la solución de este
; ejercicio.
; firma: simbolo natural natural (lista-de simbolo) -> personaje
(define (crea-personaje nombre energia fuerza habilidades)
  (list nombre energia fuerza habilidades))

; firma: personaje -> simbolo
(define (personaje-nombre p) (car p))
; firma: personaje -> natural
(define (personaje-energia p) (cadr p))
; firma: personaje -> natural
(define (personaje-fuerza p) (caddr p))
; firma: personaje -> (lista-de simbolo)
(define (personaje-habilidades p) (cadddr p))

(define grupo-del-valle
  (list (crea-personaje 'olga 40 12 '(curar trepar))
        (crea-personaje 'bruno 25 30 '(nadar))
        (crea-personaje 'irene 60 8 '(leer-runas curar volar))
        (crea-personaje 'tomas 10 5 '())))

; Una poción es una función de personaje a personaje: devuelve el
; personaje cambiado, como lo deja la poción.
; firma: natural -> (personaje -> personaje)
(define (energizante n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (+ (personaje-energia p) n)
                    (personaje-fuerza p)
                    (personaje-habilidades p))))

; firma: natural -> (personaje -> personaje)
(define (fortalecedora n)
  (lambda (p)
    (crea-personaje (personaje-nombre p)
                    (personaje-energia p)
                    (+ (personaje-fuerza p) n)
                    (personaje-habilidades p))))

; La fuerza, a la mitad (sin decimales).
; firma: personaje -> personaje
(define (debilitadora p)
  (crea-personaje (personaje-nombre p)
                  (personaje-energia p)
                  (quotient (personaje-fuerza p) 2)
                  (personaje-habilidades p)))

; Una habilidad nueva, adelante; si ya la tiene, nada cambia.
; firma: simbolo -> (personaje -> personaje)
(define (aprendizaje habilidad)
  (lambda (p)
    (if (memq habilidad (personaje-habilidades p))
        p
        (crea-personaje (personaje-nombre p)
                        (personaje-energia p)
                        (personaje-fuerza p)
                        (cons habilidad (personaje-habilidades p))))))

; Sin la primera habilidad; si no tiene ninguna, nada cambia.
; firma: personaje -> personaje
(define (olvido p)
  (if (null? (personaje-habilidades p))
      p
      (crea-personaje (personaje-nombre p)
                      (personaje-energia p)
                      (personaje-fuerza p)
                      (cdr (personaje-habilidades p)))))

; Un criterio sobre personajes: ¿sabe esa habilidad?
; firma: simbolo -> (personaje -> booleano)
(define (sabe? habilidad)
  (lambda (p) (if (memq habilidad (personaje-habilidades p)) #t #f)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; El cofre de la alquimista no se vacía nunca: una energizante de n, una
; fortalecedora de n, y el cofre desde n + 1.
; firma: natural -> (flujo-de (personaje -> personaje))
(define (cofre-desde n)
  (cons (energizante n)
        (delay (cons (fortalecedora n)
                     (delay (cofre-desde (+ n 1)))))))

; A. Un plegado por la izquierda: cada poción se toma después de las
;    anteriores.
; firma: (lista-de (personaje -> personaje)) personaje -> personaje
(define (con-pociones pociones personaje)
  (plegar-izquierda (lambda (p pocion) (pocion p)) personaje pociones))

; B.
; firma: personaje -> natural
(define (poder personaje)
  (+ (personaje-energia personaje) (personaje-fuerza personaje)))

; firma: natural (lista-de personaje) -> (lista-de simbolo)
(define (aptos minimo grupo)
  (map personaje-nombre
       (filtrar (lambda (p) (>= (poder p) minimo)) grupo)))

; C. La mejor del resto contra la primera; con un empate gana la
;    primera.
; firma: (lista-no-vacia-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (pocion-mas-poderosa pociones personaje)
  (if (null? (cdr pociones))
      (car pociones)
      (let ((del-resto (pocion-mas-poderosa (cdr pociones) personaje)))
        (if (>= (poder ((car pociones) personaje))
                (poder (del-resto personaje)))
            (car pociones)
            del-resto))))

; D. Una búsqueda en el flujo: termina en la primera que sirve.
; firma: (personaje -> booleano) (flujo-de (personaje -> personaje)) personaje
;        -> (personaje -> personaje)
(define (primera-que-cumple criterio pociones personaje)
  (if (criterio ((cabeza pociones) personaje))
      (cabeza pociones)
      (primera-que-cumple criterio (cola pociones) personaje)))
;;; clasificar
; El cofre no se vacía nunca. ¿Cuáles de estas preguntas sobre él
; terminan? Se clasifica cada una pensando cuántas pociones necesita
; mirar.
; opciones: termina, no-termina
"Tomar las diez primeras pociones del cofre, en orden."            ; ⇒ termina
; Diez pociones son una lista finita, y con-pociones la recorre.
"Tomar todas las pociones del cofre, en orden."                    ; ⇒ no-termina
; El plegado necesita la última poción para devolver el personaje, y no hay última.
"La poción más poderosa del cofre."                                ; ⇒ no-termina
; Para saber cuál es la mejor hay que compararla con todas, y siempre queda otra. Que las pociones crezcan no ayuda: la búsqueda no lo sabe.
"La primera poción del cofre que deja a irene con más de 100 de energía." ; ⇒ termina
; La energizante de 41 lo logra, y la búsqueda se detiene en ella.
"La primera poción del cofre que le enseña a volar a tomas."       ; ⇒ no-termina
; En el cofre hay energizantes y fortalecedoras, y ninguna enseña nada: la búsqueda sigue para siempre.
"Saber si alguna poción del cofre deja a olga con más de 50 de fuerza." ; ⇒ termina
; Sí, la fortalecedora de 39: «¿hay alguna?» termina cuando la respuesta es sí.
"Saber si todas las pociones del cofre dejan a olga con 12 de fuerza." ; ⇒ termina
; No: la segunda, la fortalecedora de 1, la deja con 13, y la respuesta ya está. «¿Son todas?» termina cuando la respuesta es no.
"Saber si todas las pociones del cofre dejan a olga con más de 30 de energía." ; ⇒ no-termina
; Ninguna poción le baja la energía, así que la respuesta es sí, pero ninguna poción lo demuestra: siempre falta mirar la siguiente.
;;; predecir
((primera-que-cumple (lambda (p) (> (personaje-fuerza p) 20)) (cofre-desde 1) (car grupo-del-valle)) (car grupo-del-valle)) ; ⇒ (olga 40 21 (curar trepar))
; olga tiene 12 de fuerza: la primera poción que la deja con más de 20 es la fortalecedora de 9, la decimoctava del cofre.
(primera-que-cumple (sabe? 'volar) (cofre-desde 1) (cadddr grupo-del-valle)) ; ⇒ no-termina
; Ninguna poción del cofre enseña a volar: la búsqueda no encuentra ninguna, y el cofre no se termina.
