; fuentes: CA-ej-alist-from-onto
;;; propuesto
; La tabla equipo da el número de camiseta de cada jugadora. Las que se
; suman reciben los números siguientes, en el orden en que llegan.
; numeradas-sobre: la tabla con cada nombre de nombres asociado a un
; número, empezando por n y de uno en uno, agregada sobre tabla. Que
; sea un proceso iterativo: n es el contador, y tabla el acumulador.
; equipo-ampliado: el equipo con las jugadoras nuevas, numeradas desde
; el número que sigue al último (el equipo tiene camisetas de 1 en
; adelante, sin huecos).
; (numeradas-sobre '(dora eva) 4 equipo)
; ; ⇒ ((eva . 5) (dora . 4) (ana . 1) (bruna . 2) (celia . 3))

(define equipo '((ana . 1) (bruna . 2) (celia . 3)))

; firma: (lista-de simbolo) natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (numeradas-sobre nombres n tabla)
  ...)

; firma: (lista-de simbolo) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (equipo-ampliado nuevas equipo)
  ...)
;;; solucion
(define equipo '((ana . 1) (bruna . 2) (celia . 3)))

; Invariante: (numeradas-sobre nombres n tabla) es tabla con cada nombre
; de nombres asociado a n, n + 1, ..., agregado adelante. Cada vuelta
; pasa un nombre a la tabla, y el número que le toca al siguiente.
; firma: (lista-de simbolo) natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (numeradas-sobre nombres n tabla)
  (if (null? nombres)
      tabla
      (numeradas-sobre (cdr nombres)
                       (+ n 1)
                       (cons (cons (car nombres) n) tabla))))

; Sin huecos, el número que sigue es el largo más uno.
; firma: (lista-de simbolo) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (equipo-ampliado nuevas equipo)
  (numeradas-sobre nuevas (+ (length equipo) 1) equipo))
;;; alternativa recursiva
(define equipo '((ana . 1) (bruna . 2) (celia . 3)))

; El proceso recursivo: cada nombre espera a que se numeren los
; siguientes, y se pone adelante. Las nuevas quedan en el orden en que
; llegaron, y la tabla vieja sigue siendo la cola.
; firma: (lista-de simbolo) natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (numeradas-sobre nombres n tabla)
  (if (null? nombres)
      tabla
      (cons (cons (car nombres) n)
            (numeradas-sobre (cdr nombres) (+ n 1) tabla))))

; firma: (lista-de simbolo) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (equipo-ampliado nuevas equipo)
  (numeradas-sobre nuevas (+ (length equipo) 1) equipo))
;;; pruebas
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (numero-menor? a b)
  (< (cdr a) (cdr b)))

(probar "dos nuevas, en orden de número"
        (sort (numeradas-sobre '(dora eva) 4 equipo) numero-menor?)
        '((ana . 1) (bruna . 2) (celia . 3) (dora . 4) (eva . 5)))
(probar "la primera nueva recibe n" (cdr (assq 'dora (numeradas-sobre '(dora eva) 4 equipo))) 4)
(probar "la segunda, n + 1" (cdr (assq 'eva (numeradas-sobre '(dora eva) 4 equipo))) 5)
(probar "la tabla vieja queda como cola"
        (eq? (list-tail (numeradas-sobre '(dora eva) 4 equipo) 2) equipo)
        #t)
(probar "ningún nombre" (numeradas-sobre '() 7 equipo) equipo)
(probar "sobre la tabla vacía"
        (sort (numeradas-sobre '(x y z) 0 '()) numero-menor?)
        '((x . 0) (y . 1) (z . 2)))
(probar "equipo ampliado"
        (sort (equipo-ampliado '(dora eva fabiana) equipo) numero-menor?)
        '((ana . 1) (bruna . 2) (celia . 3) (dora . 4) (eva . 5) (fabiana . 6)))
(probar "un equipo vacío empieza en 1" (equipo-ampliado '(ana) '()) '((ana . 1)))
