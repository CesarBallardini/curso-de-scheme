; fuentes: TC-2026
;;; propuesto
; Un campeonato de automovilismo. Cada carrera es un registro con el
; circuito y la lista de los corredores en orden de llegada. La tabla
; puntos da los puntos de cada puesto; un puesto que no está, 0.
; puntos-de-la-carrera: la tabla corredor-puntos de una carrera, en el
; orden de llegada.
; tabla-de-posiciones: la tabla corredor-puntos de todo el campeonato,
; con un par por corredor, ordenada de más a menos puntos y, con un
; empate, por nombre. valor-de y antes-por-cuenta?, de la sección, ya
; están escritas.
; (puntos-de-la-carrera (carrera 'junin '(ortiz rossi)) puntos)
; ; ⇒ ((ortiz . 10) (rossi . 6))

; firma: simbolo (lista-de simbolo) -> carrera
(define (carrera circuito llegada)
  (list circuito llegada))

; firma: carrera -> simbolo
(define (carrera-circuito c)
  (car c))

; firma: carrera -> (lista-de simbolo)
(define (carrera-llegada c)
  (car (cdr c)))

(define puntos '((1 . 10) (2 . 6) (3 . 4) (4 . 3) (5 . 2) (6 . 1)))

(define carreras
  (list (carrera 'rafaela '(ortiz rossi castro vidal benitez mansilla lucero))
        (carrera 'parana '(rossi ortiz vidal lucero castro benitez mansilla))
        (carrera 'olavarria '(castro rossi ortiz mansilla vidal lucero))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; antes-por-cuenta?: si el par a va antes que b: más puntos primero, y
; con los mismos puntos, el nombre anterior.
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

; firma: carrera (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-de-la-carrera c puntos)
  ...)

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (tabla-de-posiciones carreras puntos)
  ...)
;;; solucion
; firma: simbolo (lista-de simbolo) -> carrera
(define (carrera circuito llegada)
  (list circuito llegada))

; firma: carrera -> simbolo
(define (carrera-circuito c)
  (car c))

; firma: carrera -> (lista-de simbolo)
(define (carrera-llegada c)
  (car (cdr c)))

(define puntos '((1 . 10) (2 . 6) (3 . 4) (4 . 3) (5 . 2) (6 . 1)))

(define carreras
  (list (carrera 'rafaela '(ortiz rossi castro vidal benitez mansilla lucero))
        (carrera 'parana '(rossi ortiz vidal lucero castro benitez mansilla))
        (carrera 'olavarria '(castro rossi ortiz mansilla vidal lucero))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

; puntos-desde: los puntos de cada corredor de la lista, si el primero
; llegó en el puesto dado. El puesto es un contador que crece con la
; lista.
; firma: (lista-de simbolo) natural (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-desde corredores puesto puntos)
  (if (null? corredores)
      '()
      (cons (cons (car corredores) (valor-de puesto puntos 0))
            (puntos-desde (cdr corredores) (+ puesto 1) puntos))))

; firma: carrera (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-de-la-carrera c puntos)
  (puntos-desde (carrera-llegada c) 1 puntos))

; con-puntos-sumados: con-votos-sumados del ejercicio 3-9-12.
; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-puntos-sumados corredor n tabla)
  (cond ((null? tabla) (list (cons corredor n)))
        ((equal? (car (car tabla)) corredor)
         (cons (cons corredor (+ n (cdr (car tabla)))) (cdr tabla)))
        (else (cons (car tabla) (con-puntos-sumados corredor n (cdr tabla))))))

; tablas-sumadas: la tabla con los puntos de las dos; cada par de a se
; suma a b.
; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (tablas-sumadas a b)
  (if (null? a)
      b
      (con-puntos-sumados (car (car a)) (cdr (car a)) (tablas-sumadas (cdr a) b))))

; puntos-acumulados: los puntos de la primera carrera sumados a los de
; las demás, sin ordenar.
; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-acumulados carreras puntos)
  (if (null? carreras)
      '()
      (tablas-sumadas (puntos-de-la-carrera (car carreras) puntos)
                      (puntos-acumulados (cdr carreras) puntos))))

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (tabla-de-posiciones carreras puntos)
  (sort (puntos-acumulados carreras puntos) antes-por-cuenta?))
;;; alternativa de-cola
; firma: simbolo (lista-de simbolo) -> carrera
(define (carrera circuito llegada)
  (list circuito llegada))

; firma: carrera -> simbolo
(define (carrera-circuito c)
  (car c))

; firma: carrera -> (lista-de simbolo)
(define (carrera-llegada c)
  (car (cdr c)))

(define puntos '((1 . 10) (2 . 6) (3 . 4) (4 . 3) (5 . 2) (6 . 1)))

(define carreras
  (list (carrera 'rafaela '(ortiz rossi castro vidal benitez mansilla lucero))
        (carrera 'parana '(rossi ortiz vidal lucero castro benitez mansilla))
        (carrera 'olavarria '(castro rossi ortiz mansilla vidal lucero))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

; firma: (lista-de simbolo) natural (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-desde corredores puesto puntos)
  (if (null? corredores)
      '()
      (cons (cons (car corredores) (valor-de puesto puntos 0))
            (puntos-desde (cdr corredores) (+ puesto 1) puntos))))

; firma: carrera (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-de-la-carrera c puntos)
  (puntos-desde (carrera-llegada c) 1 puntos))

; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-puntos-sumados corredor n tabla)
  (cond ((null? tabla) (list (cons corredor n)))
        ((equal? (car (car tabla)) corredor)
         (cons (cons corredor (+ n (cdr (car tabla)))) (cdr tabla)))
        (else (cons (car tabla) (con-puntos-sumados corredor n (cdr tabla))))))

; con-la-llegada: la tabla con los puntos de una llegada sumados, si el
; primero de la lista llegó en el puesto dado.
; firma: (lista-de simbolo) natural (tabla-de natural natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-la-llegada corredores puesto puntos tabla)
  (if (null? corredores)
      tabla
      (con-la-llegada (cdr corredores)
                      (+ puesto 1)
                      puntos
                      (con-puntos-sumados (car corredores) (valor-de puesto puntos 0) tabla))))

; acumulados-desde: la tabla con los puntos de las carreras sumados.
; Invariante: tabla tiene los puntos de las carreras ya recorridas.
; firma: (lista-de carrera) (tabla-de natural natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (acumulados-desde carreras puntos tabla)
  (if (null? carreras)
      tabla
      (acumulados-desde (cdr carreras)
                        puntos
                        (con-la-llegada (carrera-llegada (car carreras)) 1 puntos tabla))))

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (tabla-de-posiciones carreras puntos)
  (sort (acumulados-desde carreras puntos '()) antes-por-cuenta?))
;;; alternativa por-corredor
; firma: simbolo (lista-de simbolo) -> carrera
(define (carrera circuito llegada)
  (list circuito llegada))

; firma: carrera -> simbolo
(define (carrera-circuito c)
  (car c))

; firma: carrera -> (lista-de simbolo)
(define (carrera-llegada c)
  (car (cdr c)))

(define puntos '((1 . 10) (2 . 6) (3 . 4) (4 . 3) (5 . 2) (6 . 1)))

(define carreras
  (list (carrera 'rafaela '(ortiz rossi castro vidal benitez mansilla lucero))
        (carrera 'parana '(rossi ortiz vidal lucero castro benitez mansilla))
        (carrera 'olavarria '(castro rossi ortiz mansilla vidal lucero))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cuenta? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (palabra-anterior? a b))))

; firma: (lista-de simbolo) natural (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-desde corredores puesto puntos)
  (if (null? corredores)
      '()
      (cons (cons (car corredores) (valor-de puesto puntos 0))
            (puntos-desde (cdr corredores) (+ puesto 1) puntos))))

; firma: carrera (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (puntos-de-la-carrera c puntos)
  (puntos-desde (carrera-llegada c) 1 puntos))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; todas-las-llegadas: los corredores de todas las carreras, con
; repeticiones.
; firma: (lista-de carrera) -> (lista-de simbolo)
(define (todas-las-llegadas carreras)
  (if (null? carreras)
      '()
      (append (carrera-llegada (car carreras))
              (todas-las-llegadas (cdr carreras)))))

; puntos-del-corredor: la suma de sus puntos en todas las carreras; en
; una que no corrió, 0.
; firma: simbolo (lista-de carrera) (tabla-de natural natural) -> natural
(define (puntos-del-corredor corredor carreras puntos)
  (if (null? carreras)
      0
      (+ (valor-de corredor (puntos-de-la-carrera (car carreras) puntos) 0)
         (puntos-del-corredor corredor (cdr carreras) puntos))))

; totales: el par (corredor . puntos) de cada corredor de la lista.
; firma: (conjunto-de simbolo) (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (totales corredores carreras puntos)
  (if (null? corredores)
      '()
      (cons (cons (car corredores) (puntos-del-corredor (car corredores) carreras puntos))
            (totales (cdr corredores) carreras puntos))))

; firma: (lista-de carrera) (tabla-de natural natural) -> (tabla-de simbolo natural)
(define (tabla-de-posiciones carreras puntos)
  (sort (totales (sin-repetidos (todas-las-llegadas carreras)) carreras puntos)
        antes-por-cuenta?))
;;; pruebas
(probar "los puntos de una carrera"
        (puntos-de-la-carrera (car carreras) puntos)
        '((ortiz . 10) (rossi . 6) (castro . 4) (vidal . 3) (benitez . 2) (mansilla . 1) (lucero . 0)))
(probar "una carrera de dos"
        (puntos-de-la-carrera (carrera 'junin '(ortiz rossi)) puntos)
        '((ortiz . 10) (rossi . 6)))
(probar "otra tabla de puntos"
        (puntos-de-la-carrera (carrera 'junin '(vidal castro ortiz)) '((1 . 3) (2 . 1)))
        '((vidal . 3) (castro . 1) (ortiz . 0)))
(probar "una carrera sin llegadas" (puntos-de-la-carrera (carrera 'junin '()) puntos) '())
(probar "la tabla del campeonato"
        (tabla-de-posiciones carreras puntos)
        '((rossi . 22) (ortiz . 20) (castro . 16) (vidal . 9) (lucero . 4) (mansilla . 4) (benitez . 3)))
(probar "una sola carrera, ordenada"
        (tabla-de-posiciones (list (carrera 'junin '(vidal castro ortiz))) puntos)
        '((vidal . 10) (castro . 6) (ortiz . 4)))
(probar "un empate se ordena por nombre"
        (tabla-de-posiciones (list (carrera 'junin '(vidal castro))
                                   (carrera 'azul '(castro vidal)))
                             puntos)
        '((castro . 16) (vidal . 16)))
(probar "sin carreras" (tabla-de-posiciones '() puntos) '())
