; fuentes: FRBA-P2025 Perruna
;;; propuesto
; Los juguetes y las mascotas. A cada mascota le gustan los juguetes
; que cumplen su criterio, un predicado guardado en el registro.
; firma: simbolo natural booleano -> juguete
(define (crea-juguete nombre peso blando)
  (list nombre peso blando))

; firma: juguete -> simbolo
(define (juguete-nombre j) (car j))
; firma: juguete -> natural
(define (juguete-peso j) (cadr j))
; firma: juguete -> booleano
(define (juguete-blando? j) (caddr j))

; firma: simbolo natural (lista-de juguete) (juguete -> booleano) -> mascota
(define (crea-mascota nombre energia juguetes criterio)
  (list nombre energia juguetes criterio))

; firma: mascota -> simbolo
(define (mascota-nombre m) (car m))
; firma: mascota -> natural
(define (mascota-energia m) (cadr m))
; firma: mascota -> (lista-de juguete)
(define (mascota-juguetes m) (caddr m))
; firma: mascota -> (juguete -> booleano)
(define (mascota-criterio m) (cadddr m))

; Dos fábricas de criterios (dadas); juguete-blando? también es uno.
; firma: natural -> (juguete -> booleano)
(define (liviano-hasta gramos)
  (lambda (j) (<= (juguete-peso j) gramos)))

; firma: simbolo -> (juguete -> booleano)
(define (llamado nombre)
  (lambda (j) (eq? (juguete-nombre j) nombre)))

(define pelota (crea-juguete 'pelota 120 #f))
(define soga (crea-juguete 'soga 250 #t))
(define hueso (crea-juguete 'hueso 400 #f))
(define peluche (crea-juguete 'peluche 90 #t))
(define disco (crea-juguete 'disco 150 #f))

(define mascotas-de-la-plaza
  (list (crea-mascota 'tango 70 (list pelota) (liviano-hasta 300))
        (crea-mascota 'luna 40 '() juguete-blando?)
        (crea-mascota 'coco 90 (list soga hueso) (lambda (j) #t))))

; y-tambien, de la etapa 8.3, y plegar-izquierda, de la sección 5.6
; (dadas).
; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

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

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; La fábrica de juguetes no para: el juguete n pesa 40 por n gramos, es
; blando si n es par, y su nombre sale de una lista que se repite.
; firma: natural -> (flujo-de juguete)
(define (fabrica-desde n)
  (cons (crea-juguete (list-ref '(pelota soga disco peluche hueso) (remainder n 5))
                      (* 40 n)
                      (even? n))
        (delay (fabrica-desde (+ n 1)))))

; Las tareas de una rutina (dadas). regalo usa con-juguete.
; Una tarea de la rutina es una función de mascota a mascota.
; firma: natural -> (mascota -> mascota)
(define (paseo minutos)
  (lambda (m)
    (crea-mascota (mascota-nombre m)
                  (max 0 (- (mascota-energia m) minutos))
                  (mascota-juguetes m)
                  (mascota-criterio m))))

; firma: mascota -> mascota
(define (siesta m)
  (crea-mascota (mascota-nombre m)
                100
                (mascota-juguetes m)
                (mascota-criterio m)))

; firma: juguete -> (mascota -> mascota)
(define (regalo juguete)
  (lambda (m) (con-juguete juguete m)))

; A. con-juguete: la mascota con el juguete agregado adelante de los
;    suyos, si le gusta; si no, la misma mascota. Esta versión tiene un
;    error: encontrarlo y corregirlo.
;    (mascota-juguetes (con-juguete disco (car mascotas-de-la-plaza)))
;    ; ⇒ ((disco 150 #f) (pelota 120 #f))
; firma: juguete mascota -> mascota
(define (con-juguete juguete m)
  (if ((mascota-criterio m) juguete)
      (crea-mascota (mascota-nombre m)
                    (cons juguete (mascota-juguetes m))
                    (mascota-energia m)
                    (mascota-criterio m))
      m))

; B. mas-exigente: la mascota a la que le gusta un juguete si le gustaba
;    antes y además cumple el criterio nuevo. Lo demás no cambia.
;    ((mascota-criterio (mas-exigente juguete-blando? (car mascotas-de-la-plaza)))
;     pelota)
;    ; ⇒ #f
; firma: (juguete -> booleano) mascota -> mascota
(define (mas-exigente criterio m)
  ...)

; C. tras-la-rutina: la mascota después de hacer las tareas de la
;    lista, en su orden.
;    (mascota-energia (tras-la-rutina (list (paseo 30) siesta (paseo 25))
;                                     (car mascotas-de-la-plaza)))
;    ; ⇒ 75
; firma: (lista-de (mascota -> mascota)) mascota -> mascota
(define (tras-la-rutina tareas m)
  ...)

; D. primeros-compatibles: los primeros n juguetes de un flujo que le
;    gustan a la mascota, en una lista, sin buscar ninguno después del
;    enésimo: si el flujo tiene justo n juguetes que le gustan, la
;    consulta termina igual.
;    (primeros-compatibles 3 (car mascotas-de-la-plaza) (fabrica-desde 1))
;    ; ⇒ ((soga 40 #f) (disco 80 #t) (peluche 120 #f))
; firma: natural mascota (flujo-de juguete) -> (lista-de juguete)
(define (primeros-compatibles n m juguetes)
  ...)
;;; solucion
; firma: simbolo natural booleano -> juguete
(define (crea-juguete nombre peso blando)
  (list nombre peso blando))

; firma: juguete -> simbolo
(define (juguete-nombre j) (car j))
; firma: juguete -> natural
(define (juguete-peso j) (cadr j))
; firma: juguete -> booleano
(define (juguete-blando? j) (caddr j))

; firma: simbolo natural (lista-de juguete) (juguete -> booleano) -> mascota
(define (crea-mascota nombre energia juguetes criterio)
  (list nombre energia juguetes criterio))

; firma: mascota -> simbolo
(define (mascota-nombre m) (car m))
; firma: mascota -> natural
(define (mascota-energia m) (cadr m))
; firma: mascota -> (lista-de juguete)
(define (mascota-juguetes m) (caddr m))
; firma: mascota -> (juguete -> booleano)
(define (mascota-criterio m) (cadddr m))

; firma: natural -> (juguete -> booleano)
(define (liviano-hasta gramos)
  (lambda (j) (<= (juguete-peso j) gramos)))

; firma: simbolo -> (juguete -> booleano)
(define (llamado nombre)
  (lambda (j) (eq? (juguete-nombre j) nombre)))

(define pelota (crea-juguete 'pelota 120 #f))
(define soga (crea-juguete 'soga 250 #t))
(define hueso (crea-juguete 'hueso 400 #f))
(define peluche (crea-juguete 'peluche 90 #t))
(define disco (crea-juguete 'disco 150 #f))

(define mascotas-de-la-plaza
  (list (crea-mascota 'tango 70 (list pelota) (liviano-hasta 300))
        (crea-mascota 'luna 40 '() juguete-blando?)
        (crea-mascota 'coco 90 (list soga hueso) (lambda (j) #t))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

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

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; La fábrica de juguetes no para: el juguete n pesa 40 por n gramos, es
; blando si n es par, y su nombre sale de una lista que se repite.
; firma: natural -> (flujo-de juguete)
(define (fabrica-desde n)
  (cons (crea-juguete (list-ref '(pelota soga disco peluche hueso) (remainder n 5))
                      (* 40 n)
                      (even? n))
        (delay (fabrica-desde (+ n 1)))))

; Una tarea de la rutina es una función de mascota a mascota.
; firma: natural -> (mascota -> mascota)
(define (paseo minutos)
  (lambda (m)
    (crea-mascota (mascota-nombre m)
                  (max 0 (- (mascota-energia m) minutos))
                  (mascota-juguetes m)
                  (mascota-criterio m))))

; firma: mascota -> mascota
(define (siesta m)
  (crea-mascota (mascota-nombre m)
                100
                (mascota-juguetes m)
                (mascota-criterio m)))

; firma: juguete -> (mascota -> mascota)
(define (regalo juguete)
  (lambda (m) (con-juguete juguete m)))

; A. Los campos, en el orden de crea-mascota: la energía antes que los
;    juguetes.
; firma: juguete mascota -> mascota
(define (con-juguete juguete m)
  (if ((mascota-criterio m) juguete)
      (crea-mascota (mascota-nombre m)
                    (mascota-energia m)
                    (cons juguete (mascota-juguetes m))
                    (mascota-criterio m))
      m))

; B. El criterio nuevo es la conjunción del viejo y el que se agrega.
; firma: (juguete -> booleano) mascota -> mascota
(define (mas-exigente criterio m)
  (crea-mascota (mascota-nombre m)
                (mascota-energia m)
                (mascota-juguetes m)
                (y-tambien (mascota-criterio m) criterio)))

; C. Un plegado por la izquierda: cada tarea, con la mascota que dejó la
;    anterior.
; firma: (lista-de (mascota -> mascota)) mascota -> mascota
(define (tras-la-rutina tareas m)
  (plegar-izquierda (lambda (mascota tarea) (tarea mascota)) m tareas))

; D. Con recursión sobre n y el flujo a la vez: un juguete que le gusta
;    cuenta uno; uno que no, se salta. Con n = 0 se detiene sin buscar
;    el siguiente.
; firma: natural mascota (flujo-de juguete) -> (lista-de juguete)
(define (primeros-compatibles n m juguetes)
  (cond ((= n 0) '())
        (((mascota-criterio m) (cabeza juguetes))
         (cons (cabeza juguetes)
               (primeros-compatibles (- n 1) m (cola juguetes))))
        (else (primeros-compatibles n m (cola juguetes)))))
;;; alternativa con-primeros-justos
; firma: simbolo natural booleano -> juguete
(define (crea-juguete nombre peso blando)
  (list nombre peso blando))

; firma: juguete -> simbolo
(define (juguete-nombre j) (car j))
; firma: juguete -> natural
(define (juguete-peso j) (cadr j))
; firma: juguete -> booleano
(define (juguete-blando? j) (caddr j))

; firma: simbolo natural (lista-de juguete) (juguete -> booleano) -> mascota
(define (crea-mascota nombre energia juguetes criterio)
  (list nombre energia juguetes criterio))

; firma: mascota -> simbolo
(define (mascota-nombre m) (car m))
; firma: mascota -> natural
(define (mascota-energia m) (cadr m))
; firma: mascota -> (lista-de juguete)
(define (mascota-juguetes m) (caddr m))
; firma: mascota -> (juguete -> booleano)
(define (mascota-criterio m) (cadddr m))

; firma: natural -> (juguete -> booleano)
(define (liviano-hasta gramos)
  (lambda (j) (<= (juguete-peso j) gramos)))

; firma: simbolo -> (juguete -> booleano)
(define (llamado nombre)
  (lambda (j) (eq? (juguete-nombre j) nombre)))

(define pelota (crea-juguete 'pelota 120 #f))
(define soga (crea-juguete 'soga 250 #t))
(define hueso (crea-juguete 'hueso 400 #f))
(define peluche (crea-juguete 'peluche 90 #t))
(define disco (crea-juguete 'disco 150 #f))

(define mascotas-de-la-plaza
  (list (crea-mascota 'tango 70 (list pelota) (liviano-hasta 300))
        (crea-mascota 'luna 40 '() juguete-blando?)
        (crea-mascota 'coco 90 (list soga hueso) (lambda (j) #t))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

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

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; La fábrica de juguetes no para: el juguete n pesa 40 por n gramos, es
; blando si n es par, y su nombre sale de una lista que se repite.
; firma: natural -> (flujo-de juguete)
(define (fabrica-desde n)
  (cons (crea-juguete (list-ref '(pelota soga disco peluche hueso) (remainder n 5))
                      (* 40 n)
                      (even? n))
        (delay (fabrica-desde (+ n 1)))))

; Una tarea de la rutina es una función de mascota a mascota.
; firma: natural -> (mascota -> mascota)
(define (paseo minutos)
  (lambda (m)
    (crea-mascota (mascota-nombre m)
                  (max 0 (- (mascota-energia m) minutos))
                  (mascota-juguetes m)
                  (mascota-criterio m))))

; firma: mascota -> mascota
(define (siesta m)
  (crea-mascota (mascota-nombre m)
                100
                (mascota-juguetes m)
                (mascota-criterio m)))

; firma: juguete -> (mascota -> mascota)
(define (regalo juguete)
  (lambda (m) (con-juguete juguete m)))

; A. Los campos, en el orden de crea-mascota: la energía antes que los
;    juguetes.
; firma: juguete mascota -> mascota
(define (con-juguete juguete m)
  (if ((mascota-criterio m) juguete)
      (crea-mascota (mascota-nombre m)
                    (mascota-energia m)
                    (cons juguete (mascota-juguetes m))
                    (mascota-criterio m))
      m))

; B. El criterio nuevo, escrito como una lambda.
; firma: (juguete -> booleano) mascota -> mascota
(define (mas-exigente criterio m)
  (crea-mascota (mascota-nombre m)
                (mascota-energia m)
                (mascota-juguetes m)
                (lambda (j) (and ((mascota-criterio m) j) (criterio j)))))

; C. Con recursión: la primera tarea, y con esa mascota, el resto.
; firma: (lista-de (mascota -> mascota)) mascota -> mascota
(define (tras-la-rutina tareas m)
  (if (null? tareas)
      m
      (tras-la-rutina (cdr tareas) ((car tareas) m))))

; D. primeros, de la sección 6.3, pide la cola del último antes de ver
;    que n llegó a 0. primeros-justos devuelve la lista de uno sin
;    pedirla, y el filtro no busca un juguete más.
; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros-justos n s)
  (cond ((= n 0) '())
        ((= n 1) (list (cabeza s)))
        (else (cons (cabeza s) (primeros-justos (- n 1) (cola s))))))

; firma: natural mascota (flujo-de juguete) -> (lista-de juguete)
(define (primeros-compatibles n m juguetes)
  (primeros-justos n (filtrar-flujo (mascota-criterio m) juguetes)))
;;; pruebas
(define pelota (crea-juguete 'pelota 120 #f))
(define soga (crea-juguete 'soga 250 #t))
(define hueso (crea-juguete 'hueso 400 #f))
(define peluche (crea-juguete 'peluche 90 #t))
(define disco (crea-juguete 'disco 150 #f))
(define mascotas-de-la-plaza
  (list (crea-mascota 'tango 70 (list pelota) (liviano-hasta 300))
        (crea-mascota 'luna 40 '() juguete-blando?)
        (crea-mascota 'coco 90 (list soga hueso) (lambda (j) #t))))
(define mascotas-del-refugio
  (list (crea-mascota 'milo 55 (list peluche) (llamado 'hueso))
        (crea-mascota 'frida 20 '() (liviano-hasta 100))
        (crea-mascota 'simon 100 (list disco disco)
                      (y-tambien juguete-blando? (liviano-hasta 200)))))
; Lo que se ve de una mascota: nombre, energía y juguetes (el criterio es
; una función, y se prueba aplicándolo).
(define (prueba-vista m)
  (list (mascota-nombre m) (mascota-energia m) (mascota-juguetes m)))
; A qué juguetes de la lista le dice que sí.
(define (prueba-gustos m)
  (map (mascota-criterio m) (list pelota soga hueso peluche disco)))
; Un flujo de dos juguetes y un error: una consulta que pide el tercero
; calcula de más.
(define prueba-corto
  (cons (crea-juguete 'globo 10 #t)
        (delay (cons (crea-juguete 'cubo 20 #f)
                     (delay (car '()))))))
(probar "A: le gusta: adelante" (prueba-vista (con-juguete disco (car mascotas-de-la-plaza))) '(tango 70 ((disco 150 #f) (pelota 120 #f))))
(probar "A: no le gusta: la misma mascota" (prueba-vista (con-juguete hueso (car mascotas-de-la-plaza))) '(tango 70 ((pelota 120 #f))))
(probar "A: la primera de luna" (prueba-vista (con-juguete peluche (cadr mascotas-de-la-plaza))) '(luna 40 ((peluche 90 #t))))
(probar "A: a coco le gusta todo" (prueba-vista (con-juguete pelota (caddr mascotas-de-la-plaza))) '(coco 90 ((pelota 120 #f) (soga 250 #t) (hueso 400 #f))))
(probar "A: solo los que se llaman hueso" (prueba-vista (con-juguete hueso (car mascotas-del-refugio))) '(milo 55 ((hueso 400 #f) (peluche 90 #t))))
(probar "A: blando y liviano" (prueba-vista (con-juguete peluche (caddr mascotas-del-refugio))) '(simon 100 ((peluche 90 #t) (disco 150 #f) (disco 150 #f))))
(probar "A: blanda pero pesada" (prueba-vista (con-juguete soga (caddr mascotas-del-refugio))) '(simon 100 ((disco 150 #f) (disco 150 #f))))
(probar "A: el criterio sigue andando" (prueba-gustos (con-juguete disco (car mascotas-de-la-plaza))) '(#t #t #f #t #t))
(probar "B: tango, solo blandos" (prueba-gustos (mas-exigente juguete-blando? (car mascotas-de-la-plaza))) '(#f #t #f #t #f))
(probar "B: coco, hasta 150 gramos" (prueba-gustos (mas-exigente (liviano-hasta 150) (caddr mascotas-de-la-plaza))) '(#t #f #f #t #t))
(probar "B: luna, solo la soga" (prueba-gustos (mas-exigente (llamado 'soga) (cadr mascotas-de-la-plaza))) '(#f #t #f #f #f))
(probar "B: milo, un criterio que no agrega nada" (prueba-gustos (mas-exigente (liviano-hasta 500) (car mascotas-del-refugio))) '(#f #f #t #f #f))
(probar "B: frida, liviano y blando" (prueba-gustos (mas-exigente juguete-blando? (cadr mascotas-del-refugio))) '(#f #f #f #t #f))
(probar "B: lo demás no cambia" (prueba-vista (mas-exigente juguete-blando? (caddr mascotas-de-la-plaza))) '(coco 90 ((soga 250 #t) (hueso 400 #f))))
(probar "B: dos veces más exigente" (prueba-gustos (mas-exigente (llamado 'peluche) (mas-exigente juguete-blando? (caddr mascotas-de-la-plaza)))) '(#f #f #f #t #f))
(probar "B: el criterio es una función" (procedure? (mascota-criterio (mas-exigente juguete-blando? (car mascotas-de-la-plaza)))) #t)
(probar "C: pasear, dormir y pasear" (prueba-vista (tras-la-rutina (list (paseo 30) siesta (paseo 25)) (car mascotas-de-la-plaza))) '(tango 75 ((pelota 120 #f))))
(probar "C: el orden importa" (prueba-vista (tras-la-rutina (list siesta (paseo 30) (paseo 25)) (car mascotas-de-la-plaza))) '(tango 45 ((pelota 120 #f))))
(probar "C: un paseo largo y dos regalos" (prueba-vista (tras-la-rutina (list (paseo 100) (regalo soga) (regalo disco)) (cadr mascotas-de-la-plaza))) '(luna 0 ((soga 250 #t))))
(probar "C: dos regalos y una siesta" (prueba-vista (tras-la-rutina (list (regalo peluche) (regalo pelota) siesta) (caddr mascotas-de-la-plaza))) '(coco 100 ((pelota 120 #f) (peluche 90 #t) (soga 250 #t) (hueso 400 #f))))
(probar "C: simon" (prueba-vista (tras-la-rutina (list (regalo peluche) (regalo soga) (paseo 45) (paseo 45)) (caddr mascotas-del-refugio))) '(simon 10 ((peluche 90 #t) (disco 150 #f) (disco 150 #f))))
(probar "C: sin tareas" (prueba-vista (tras-la-rutina '() (cadr mascotas-del-refugio))) '(frida 20 ()))
(probar "D: tango, los tres primeros" (primeros-compatibles 3 (car mascotas-de-la-plaza) (fabrica-desde 1)) '((soga 40 #f) (disco 80 #t) (peluche 120 #f)))
(probar "D: luna, cuatro blandos" (primeros-compatibles 4 (cadr mascotas-de-la-plaza) (fabrica-desde 1)) '((disco 80 #t) (hueso 160 #t) (soga 240 #t) (peluche 320 #t)))
(probar "D: coco, desde el séptimo" (primeros-compatibles 5 (caddr mascotas-de-la-plaza) (fabrica-desde 7)) '((disco 280 #f) (peluche 320 #t) (hueso 360 #f) (pelota 400 #t) (soga 440 #f)))
(probar "D: milo, tres huesos" (primeros-compatibles 3 (car mascotas-del-refugio) (fabrica-desde 1)) '((hueso 160 #t) (hueso 360 #f) (hueso 560 #t)))
(probar "D: simon, el primero blando y liviano" (primeros-compatibles 1 (caddr mascotas-del-refugio) (fabrica-desde 1)) '((disco 80 #t)))
(probar "D: frida, el primero" (primeros-compatibles 1 (cadr mascotas-del-refugio) (fabrica-desde 1)) '((soga 40 #f)))
(probar "D: cero juguetes" (primeros-compatibles 0 (car mascotas-de-la-plaza) (fabrica-desde 1)) '())
(probar "D: no calcula de más" (car (primeros-compatibles 1 (cadr mascotas-de-la-plaza) prueba-corto)) '(globo 10 #t))
;;; contexto
; Los juguetes, las mascotas, la fábrica y la solución de este
; ejercicio.
; firma: simbolo natural booleano -> juguete
(define (crea-juguete nombre peso blando)
  (list nombre peso blando))

; firma: juguete -> simbolo
(define (juguete-nombre j) (car j))
; firma: juguete -> natural
(define (juguete-peso j) (cadr j))
; firma: juguete -> booleano
(define (juguete-blando? j) (caddr j))

; firma: simbolo natural (lista-de juguete) (juguete -> booleano) -> mascota
(define (crea-mascota nombre energia juguetes criterio)
  (list nombre energia juguetes criterio))

; firma: mascota -> simbolo
(define (mascota-nombre m) (car m))
; firma: mascota -> natural
(define (mascota-energia m) (cadr m))
; firma: mascota -> (lista-de juguete)
(define (mascota-juguetes m) (caddr m))
; firma: mascota -> (juguete -> booleano)
(define (mascota-criterio m) (cadddr m))

; firma: natural -> (juguete -> booleano)
(define (liviano-hasta gramos)
  (lambda (j) (<= (juguete-peso j) gramos)))

; firma: simbolo -> (juguete -> booleano)
(define (llamado nombre)
  (lambda (j) (eq? (juguete-nombre j) nombre)))

(define pelota (crea-juguete 'pelota 120 #f))
(define soga (crea-juguete 'soga 250 #t))
(define hueso (crea-juguete 'hueso 400 #f))
(define peluche (crea-juguete 'peluche 90 #t))
(define disco (crea-juguete 'disco 150 #f))

(define mascotas-de-la-plaza
  (list (crea-mascota 'tango 70 (list pelota) (liviano-hasta 300))
        (crea-mascota 'luna 40 '() juguete-blando?)
        (crea-mascota 'coco 90 (list soga hueso) (lambda (j) #t))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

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

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; La fábrica de juguetes no para: el juguete n pesa 40 por n gramos, es
; blando si n es par, y su nombre sale de una lista que se repite.
; firma: natural -> (flujo-de juguete)
(define (fabrica-desde n)
  (cons (crea-juguete (list-ref '(pelota soga disco peluche hueso) (remainder n 5))
                      (* 40 n)
                      (even? n))
        (delay (fabrica-desde (+ n 1)))))

; Una tarea de la rutina es una función de mascota a mascota.
; firma: natural -> (mascota -> mascota)
(define (paseo minutos)
  (lambda (m)
    (crea-mascota (mascota-nombre m)
                  (max 0 (- (mascota-energia m) minutos))
                  (mascota-juguetes m)
                  (mascota-criterio m))))

; firma: mascota -> mascota
(define (siesta m)
  (crea-mascota (mascota-nombre m)
                100
                (mascota-juguetes m)
                (mascota-criterio m)))

; firma: juguete -> (mascota -> mascota)
(define (regalo juguete)
  (lambda (m) (con-juguete juguete m)))

; A. Los campos, en el orden de crea-mascota: la energía antes que los
;    juguetes.
; firma: juguete mascota -> mascota
(define (con-juguete juguete m)
  (if ((mascota-criterio m) juguete)
      (crea-mascota (mascota-nombre m)
                    (mascota-energia m)
                    (cons juguete (mascota-juguetes m))
                    (mascota-criterio m))
      m))

; B. El criterio nuevo es la conjunción del viejo y el que se agrega.
; firma: (juguete -> booleano) mascota -> mascota
(define (mas-exigente criterio m)
  (crea-mascota (mascota-nombre m)
                (mascota-energia m)
                (mascota-juguetes m)
                (y-tambien (mascota-criterio m) criterio)))

; C. Un plegado por la izquierda: cada tarea, con la mascota que dejó la
;    anterior.
; firma: (lista-de (mascota -> mascota)) mascota -> mascota
(define (tras-la-rutina tareas m)
  (plegar-izquierda (lambda (mascota tarea) (tarea mascota)) m tareas))

; D. Con recursión sobre n y el flujo a la vez: un juguete que le gusta
;    cuenta uno; uno que no, se salta. Con n = 0 se detiene sin buscar
;    el siguiente.
; firma: natural mascota (flujo-de juguete) -> (lista-de juguete)
(define (primeros-compatibles n m juguetes)
  (cond ((= n 0) '())
        (((mascota-criterio m) (cabeza juguetes))
         (cons (cabeza juguetes)
               (primeros-compatibles (- n 1) m (cola juguetes))))
        (else (primeros-compatibles n m (cola juguetes)))))
;;; predecir
(length (primeros-compatibles 5 (car mascotas-de-la-plaza) (fabrica-desde 1))) ; ⇒ 5
; A tango le gustan los juguetes de hasta 300 gramos: los de la fábrica del 1 al 7 pesan de 40 a 280.
(primeros-compatibles 7 (car mascotas-de-la-plaza) (fabrica-desde 1)) ; ⇒ ((soga 40 #f) (disco 80 #t) (peluche 120 #f) (hueso 160 #t) (pelota 200 #f) (soga 240 #t) (disco 280 #f))
; Son exactamente los siete que le gustan, y la consulta termina: con n = 0 no busca otro.
(primeros 7 (filtrar-flujo (mascota-criterio (car mascotas-de-la-plaza)) (fabrica-desde 1))) ; ⇒ no-termina
; La misma pregunta con primeros, el de la sección 6.3, no termina: antes de ver que n llegó a 0 pide la cola del séptimo, y el filtro busca un octavo juguete de hasta 300 gramos. No hay: el juguete 8 pesa 320, y los que siguen, más.
