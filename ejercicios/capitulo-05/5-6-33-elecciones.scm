; fuentes: CS3-fa92-f-P1a, CS3-fa92-f-P1b
;;; propuesto
; Una elección es una lista de distritos; cada distrito es la lista
; (nombre electores (candidato . votos) ...), con al menos un candidato.
; Las reglas: en cada distrito gana el candidato con más votos, y si
; empatan, el que aparece primero en la lista del distrito; el ganador
; se lleva todos los electores del distrito. Gana la elección el que
; suma más electores; si empatan, el que tiene más votos en todo el país,
; y si también empatan, el primero en orden alfabético.
; Sin recursión propia: map, plegados, reduccion-izquierda y sort.
; A. ganadores-por-distrito: la lista de (distrito candidato votos) con
;    el ganador de cada distrito y sus votos, en el orden de la elección.
; B. electores-por-candidato: los electores que ganó cada candidato que
;    ganó algún distrito, como pares (candidato . electores), en orden
;    alfabético.
; C. votos-por-candidato: los votos de cada candidato en todo el país,
;    como pares (candidato . votos), en orden alfabético.
; D. ganador-de-la-eleccion: el nombre del ganador.
; (ganadores-por-distrito (list (car eleccion)))   ; ⇒ ((norte rivas 1200))
; (electores-por-candidato eleccion)               ; ⇒ ((pardo . 7) (rivas . 11) (sosa . 9))
; (ganador-de-la-eleccion eleccion)                ; ⇒ rivas

; plegar-izquierda y plegar-derecha, de la sección; reduccion-izquierda,
; del ★ 5-6-02; valor-de y sobrescrita, de la 3.9, y sumada, del
; ejercicio 3-9-36.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; La tabla con monto sumado a lo que tenía la clave (0 si no estaba).
; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; El orden alfabético de los pares de una tabla, por su clave.
; firma: (par-de simbolo a) (par-de simbolo a) -> booleano
(define (candidato-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; Cada distrito: su nombre, cuántos electores tiene y los votos de cada
; candidato.
(define eleccion
  '((norte 5 (rivas . 1200) (sosa . 980) (pardo . 400))
    (centro 9 (rivas . 2100) (sosa . 2300) (pardo . 1500))
    (sur 4 (rivas . 700) (sosa . 650) (pardo . 900))
    (litoral 6 (rivas . 1800) (sosa . 1800) (pardo . 300))
    (cordillera 3 (rivas . 500) (sosa . 450) (pardo . 520))))

; firma: (lista-de distrito) -> (lista-de (lista simbolo simbolo natural))
(define (ganadores-por-distrito eleccion)
  ...)

; firma: (lista-de distrito) -> (tabla-de simbolo natural)
(define (electores-por-candidato eleccion)
  ...)

; firma: (lista-de distrito) -> (tabla-de simbolo natural)
(define (votos-por-candidato eleccion)
  ...)

; firma: (lista-de distrito) -> simbolo
(define (ganador-de-la-eleccion eleccion)
  ...)
;;; solucion
; plegar-izquierda y plegar-derecha, de la sección; reduccion-izquierda,
; del ★ 5-6-02; valor-de y sobrescrita, de la 3.9, y sumada, del
; ejercicio 3-9-36.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; La tabla con monto sumado a lo que tenía la clave (0 si no estaba).
; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; El orden alfabético de los pares de una tabla, por su clave.
; firma: (par-de simbolo a) (par-de simbolo a) -> booleano
(define (candidato-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; Cada distrito: su nombre, cuántos electores tiene y los votos de cada
; candidato.
(define eleccion
  '((norte 5 (rivas . 1200) (sosa . 980) (pardo . 400))
    (centro 9 (rivas . 2100) (sosa . 2300) (pardo . 1500))
    (sur 4 (rivas . 700) (sosa . 650) (pardo . 900))
    (litoral 6 (rivas . 1800) (sosa . 1800) (pardo . 300))
    (cordillera 3 (rivas . 500) (sosa . 450) (pardo . 520))))

; El par (candidato . votos) del que más votos tiene en un distrito. Con
; > estricto, en un empate queda el que ya estaba: el primero de la
; lista.
; firma: distrito -> (par-de simbolo natural)
(define (ganador-del-distrito distrito)
  ((reduccion-izquierda (lambda (mejor par) (if (> (cdr par) (cdr mejor)) par mejor)))
   (cddr distrito)))

; firma: (lista-de distrito) -> (lista-de (lista simbolo simbolo natural))
(define (ganadores-por-distrito eleccion)
  (map (lambda (distrito)
         (let ((ganador (ganador-del-distrito distrito)))
           (list (car distrito) (car ganador) (cdr ganador))))
       eleccion))

; Cada distrito suma sus electores a su ganador.
; firma: (lista-de distrito) -> (tabla-de simbolo natural)
(define (electores-por-candidato eleccion)
  (sort (plegar-izquierda (lambda (tabla distrito)
                            (sumada (car (ganador-del-distrito distrito)) (cadr distrito) tabla))
                          '()
                          eleccion)
        candidato-anterior?))

; Todos los pares (candidato . votos) del país, uno detrás de otro, y
; cada uno sumado a su candidato.
; firma: (lista-de distrito) -> (tabla-de simbolo natural)
(define (votos-por-candidato eleccion)
  (sort (plegar-izquierda (lambda (tabla par) (sumada (car par) (cdr par) tabla))
                          '()
                          (plegar-derecha (lambda (distrito resto) (append (cddr distrito) resto))
                                          '()
                                          eleccion))
        candidato-anterior?))

; Un candidato le gana a otro si tiene más electores, o los mismos y más
; votos. Los candidatos llegan en orden alfabético, y en un empate
; completo queda el que ya estaba.
; firma: (lista-de distrito) -> simbolo
(define (ganador-de-la-eleccion eleccion)
  (let ((votos (votos-por-candidato eleccion)))
    (car ((reduccion-izquierda
           (lambda (mejor par)
             (if (or (> (cdr par) (cdr mejor))
                     (and (= (cdr par) (cdr mejor))
                          (> (valor-de (car par) votos 0) (valor-de (car mejor) votos 0))))
                 par
                 mejor)))
          (electores-por-candidato eleccion)))))
;;; alternativa como-en-el-examen
; plegar-izquierda y plegar-derecha, de la sección; reduccion-izquierda,
; del ★ 5-6-02; valor-de y sobrescrita, de la 3.9, y sumada, del
; ejercicio 3-9-36.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; La tabla con monto sumado a lo que tenía la clave (0 si no estaba).
; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; El orden alfabético de los pares de una tabla, por su clave.
; firma: (par-de simbolo a) (par-de simbolo a) -> booleano
(define (candidato-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; Cada distrito: su nombre, cuántos electores tiene y los votos de cada
; candidato.
(define eleccion
  '((norte 5 (rivas . 1200) (sosa . 980) (pardo . 400))
    (centro 9 (rivas . 2100) (sosa . 2300) (pardo . 1500))
    (sur 4 (rivas . 700) (sosa . 650) (pardo . 900))
    (litoral 6 (rivas . 1800) (sosa . 1800) (pardo . 300))
    (cordillera 3 (rivas . 500) (sosa . 450) (pardo . 520))))

; Como en el examen original: para cada distrito, su ganador junto con
; el total de electores que ese candidato ganó en todo el país, con un
; filtro de los ganadores por distrito. Hace una pasada por distrito, y
; repite cada candidato tantas veces como distritos ganó; la tabla de la
; solución hace una sola.
; firma: distrito -> (par-de simbolo natural)
(define (ganador-del-distrito distrito)
  ((reduccion-izquierda (lambda (mejor par) (if (>= (cdr mejor) (cdr par)) mejor par)))
   (cddr distrito)))

; firma: (lista-de distrito) -> (lista-de (lista simbolo simbolo natural))
(define (ganadores-por-distrito eleccion)
  (map (lambda (distrito)
         (list (car distrito)
               (car (ganador-del-distrito distrito))
               (cdr (ganador-del-distrito distrito))))
       eleccion))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (plegar-derecha (lambda (x resto) (if (p x) (cons x resto) resto)) '() l))

; Los electores que ganó un candidato: los de los distritos que ganó.
; firma: simbolo (lista-de distrito) -> natural
(define (electores-de candidato eleccion)
  (plegar-derecha + 0 (map cadr (filtrar (lambda (distrito)
                                           (eq? (car (ganador-del-distrito distrito)) candidato))
                                         eleccion))))

; Cada ganador una sola vez: los que no vuelven a aparecer más adelante.
; firma: (lista-de distrito) -> (tabla-de simbolo natural)
(define (electores-por-candidato eleccion)
  (let ((ganadores (map (lambda (distrito) (car (ganador-del-distrito distrito))) eleccion)))
    (sort (map (lambda (candidato) (cons candidato (electores-de candidato eleccion)))
               (plegar-derecha (lambda (c resto) (if (memq c resto) resto (cons c resto)))
                               '()
                               ganadores))
          candidato-anterior?)))

; firma: (lista-de distrito) -> (tabla-de simbolo natural)
(define (votos-por-candidato eleccion)
  (sort (plegar-izquierda (lambda (tabla distrito)
                            (plegar-izquierda (lambda (t par) (sumada (car par) (cdr par) t))
                                              tabla
                                              (cddr distrito)))
                          '()
                          eleccion)
        candidato-anterior?))

; Primero se ordenan los candidatos por mérito y se toma el primero:
; sort es estable, y los empates completos quedan en orden alfabético.
; firma: (lista-de distrito) -> simbolo
(define (ganador-de-la-eleccion eleccion)
  (let ((votos (votos-por-candidato eleccion)))
    (car (car (sort (electores-por-candidato eleccion)
                    (lambda (a b)
                      (or (> (cdr a) (cdr b))
                          (and (= (cdr a) (cdr b))
                               (> (valor-de (car a) votos 0) (valor-de (car b) votos 0))))))))))
;;; pruebas
; Dos distritos con los electores empatados; dos con empate completo;
; uno de un solo candidato; muchos distritos chicos contra uno grande.
(define empate-electores
  '((a 4 (lara . 100) (moya . 90))
    (b 4 (lara . 50) (moya . 70))))

(define empate-total
  '((a 3 (moya . 10) (lara . 5))
    (b 3 (lara . 10) (moya . 5))))

(define uno '((unico 7 (solo . 0))))

(define muchos-chicos
  '((d1 1 (vera . 10) (ibarra . 9))
    (d2 1 (vera . 10) (ibarra . 9))
    (d3 1 (vera . 10) (ibarra . 9))
    (d4 5 (ibarra . 40) (vera . 1))))

(probar "A: la elección"
        (ganadores-por-distrito eleccion)
        '((norte rivas 1200) (centro sosa 2300) (sur pardo 900)
          (litoral rivas 1800) (cordillera pardo 520)))
(probar "A: un empate va al primero del distrito"
        (ganadores-por-distrito '((x 2 (b . 5) (a . 5) (c . 4))))
        '((x b 5)))
(probar "A: un solo candidato" (ganadores-por-distrito uno) '((unico solo 0)))
(probar "A: sin distritos" (ganadores-por-distrito '()) '())

(probar "B: la elección" (electores-por-candidato eleccion) '((pardo . 7) (rivas . 11) (sosa . 9)))
(probar "B: empatados en electores" (electores-por-candidato empate-electores) '((lara . 4) (moya . 4)))
(probar "B: muchos distritos chicos"
        (electores-por-candidato muchos-chicos)
        '((ibarra . 5) (vera . 3)))
(probar "B: un solo candidato" (electores-por-candidato uno) '((solo . 7)))

(probar "C: la elección" (votos-por-candidato eleccion) '((pardo . 3620) (rivas . 6300) (sosa . 6180)))
(probar "C: candidatos distintos en cada distrito"
        (votos-por-candidato '((d 2 (b . 1) (a . 2)) (e 1 (c . 3) (a . 1))))
        '((a . 3) (b . 1) (c . 3)))
(probar "C: muchos distritos chicos"
        (votos-por-candidato muchos-chicos)
        '((ibarra . 67) (vera . 31)))

(probar "D: la elección" (ganador-de-la-eleccion eleccion) 'rivas)
(probar "D: el empate en electores lo deciden los votos" (ganador-de-la-eleccion empate-electores) 'moya)
(probar "D: el empate completo, el orden alfabético" (ganador-de-la-eleccion empate-total) 'lara)
(probar "D: gana el de más electores, no el de más distritos"
        (ganador-de-la-eleccion muchos-chicos)
        'ibarra)
(probar "D: un solo candidato" (ganador-de-la-eleccion uno) 'solo)
(probar "D: más electores con menos votos"
        (ganador-de-la-eleccion '((d1 5 (ana . 51) (beto . 49)) (d2 1 (beto . 100) (ana . 0))))
        'ana)
