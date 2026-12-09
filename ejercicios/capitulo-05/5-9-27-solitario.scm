; fuentes: HtDP1e-ext-17
;;; propuesto
; El solitario de clavijas en un tablero triangular de 10 agujeros, en
; cuatro filas, numerados así:
;
;          0
;         1 2
;        3 4 5
;       6 7 8 9
;
; Un estado es la lista de los agujeros que tienen clavija, en cualquier
; orden. Un salto es la terna (desde sobre hasta): la clavija de desde
; salta por encima de la de sobre, que se saca, y cae en hasta, que
; tiene que estar vacío. Los tres agujeros están en línea recta y
; seguidos: son las líneas de lineas-del-triangulo, en un sentido o en
; el otro.
;
; A. saltos-del-tablero: la lista de los 18 saltos del tablero: primero
;    cada línea como está, después cada línea al revés, en el mismo
;    orden. (Es una lista, no una función.)
; B. saltos-validos: los saltos que se pueden hacer en un estado, en el
;    orden de saltos-del-tablero. Escribirla con filtrar.
;    (saltos-validos '(1 3)) ; ⇒ ((1 3 6) (3 1 0))
; C. despues-del-salto: el estado que queda después de un salto válido.
;    (despues-del-salto '(1 3) '(1 3 6)) ; ⇒ (6)
; D. soluciones-del-solitario: la lista de éxitos, con todas las
;    secuencias de saltos que dejan una sola clavija. Escribirla con
;    mapeo-aplanado.
;    (soluciones-del-solitario '(1 3)) ; ⇒ (((1 3 6)) ((3 1 0)))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Las nueve líneas de tres agujeros seguidos: tres horizontales y seis
; en diagonal.
(define lineas-del-triangulo
  '((3 4 5) (6 7 8) (7 8 9)
    (0 1 3) (1 3 6) (2 4 7)
    (0 2 5) (1 4 8) (2 5 9)))

; firma: (lista-de (lista-de natural))
(define saltos-del-tablero
  ...)

; firma: (lista-de natural) -> (lista-de (lista-de natural))
(define (saltos-validos estado)
  ...)

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define (despues-del-salto estado salto)
  ...)

; firma: (lista-de natural) -> (lista-de (lista-de (lista-de natural)))
(define (soluciones-del-solitario estado)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define lineas-del-triangulo
  '((3 4 5) (6 7 8) (7 8 9)
    (0 1 3) (1 3 6) (2 4 7)
    (0 2 5) (1 4 8) (2 5 9)))

; Cada línea da dos saltos: hacia un lado y hacia el otro.
; firma: (lista-de (lista-de natural))
(define saltos-del-tablero
  (append lineas-del-triangulo (map reverse lineas-del-triangulo)))

; Un salto se puede hacer si hay clavija en desde y en sobre, y no en
; hasta.
; firma: (lista-de natural) -> (lista-de (lista-de natural))
(define (saltos-validos estado)
  (filtrar (lambda (s)
             (and (member (car s) estado)
                  (member (cadr s) estado)
                  (not (member (caddr s) estado))))
           saltos-del-tablero))

; Salen las clavijas de desde y de sobre, y entra una en hasta.
; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define (despues-del-salto estado salto)
  (cons (caddr salto)
        (filtrar (lambda (h) (not (or (= h (car salto)) (= h (cadr salto)))))
                 estado)))

; Con una sola clavija ya está: la secuencia vacía es la única. Si no,
; cada salto válido va delante de cada secuencia que resuelve el estado
; que deja. Sin saltos válidos, no hay ninguna.
; firma: (lista-de natural) -> (lista-de (lista-de (lista-de natural)))
(define (soluciones-del-solitario estado)
  (if (= (length estado) 1)
      '(())
      (mapeo-aplanado (lambda (s)
                        (map (lambda (resto) (cons s resto))
                             (soluciones-del-solitario (despues-del-salto estado s))))
                      (saltos-validos estado))))
;;; alternativa estado-ordenado
; El estado se guarda siempre ordenado: el de después del salto se arma
; filtrando los diez agujeros. Las secuencias se arman como en el
; ejemplo 5-2-combinaciones, con antepuesto-a-cada-una.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

(define lineas-del-triangulo
  '((3 4 5) (6 7 8) (7 8 9)
    (0 1 3) (1 3 6) (2 4 7)
    (0 2 5) (1 4 8) (2 5 9)))

; firma: (lista-de (lista-de natural))
(define saltos-del-tablero
  (append lineas-del-triangulo (map reverse lineas-del-triangulo)))

; firma: (lista-de natural) -> (lista-de (lista-de natural))
(define (saltos-validos estado)
  (filtrar (lambda (s)
             (and (member (car s) estado)
                  (member (cadr s) estado)
                  (not (member (caddr s) estado))))
           saltos-del-tablero))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define (despues-del-salto estado salto)
  (filtrar (lambda (h)
             (or (= h (caddr salto))
                 (and (member h estado)
                      (not (= h (car salto)))
                      (not (= h (cadr salto))))))
           (intervalo 0 9)))

; firma: (lista-de natural) -> (lista-de (lista-de (lista-de natural)))
(define (soluciones-del-solitario estado)
  (if (= (length estado) 1)
      '(())
      (mapeo-aplanado (lambda (s)
                        (antepuesto-a-cada-una
                         s
                         (soluciones-del-solitario (despues-del-salto estado s))))
                      (saltos-validos estado))))
;;; pruebas
(probar "A: son 18" (length saltos-del-tablero) 18)
(probar "A: primero las líneas como están, después al revés"
        (list (car saltos-del-tablero) (list-ref saltos-del-tablero 9))
        '((3 4 5) (5 4 3)))
(probar "A: los dos sentidos de una diagonal"
        (list (if (member '(1 3 6) saltos-del-tablero) #t #f)
              (if (member '(6 3 1) saltos-del-tablero) #t #f)
              (if (member '(0 4 9) saltos-del-tablero) #t #f))
        '(#t #t #f))
(probar "B: con el agujero de arriba vacío, dos saltos llegan a él"
        (saltos-validos '(1 2 3 4 5 6 7 8 9))
        '((3 1 0) (5 2 0)))
(probar "B: en un estado a mitad de partida"
        (saltos-validos '(1 2 4 5 9))
        '((2 4 7) (1 4 8) (5 4 3) (5 2 0)))
(probar "B: el orden del estado no importa"
        (saltos-validos '(7 4 2 1))
        '((1 4 8)))
(probar "B: dos clavijas lejos no saltan" (saltos-validos '(0 9)) '())
(probar "C: el primer salto"
        (sort (despues-del-salto '(1 2 3 4 5 6 7 8 9) '(3 1 0)) <)
        '(0 2 4 5 6 7 8 9))
(probar "C: queda una"
        (despues-del-salto '(5 9) '(9 5 2))
        '(2))
(probar "C: las demás clavijas no se mueven"
        (sort (despues-del-salto '(7 4 2 1) '(1 4 8)) <)
        '(2 7 8))
(probar "D: dos maneras de terminar con dos clavijas"
        (let ((s (soluciones-del-solitario '(3 1))))
          (list (length s)
                (if (member '((1 3 6)) s) #t #f)
                (if (member '((3 1 0)) s) #t #f)))
        '(2 #t #t))
(probar "D: con una clavija, la secuencia vacía"
        (soluciones-del-solitario '(4))
        '(()))
(probar "D: un estado a mitad de partida"
        (let ((s (soluciones-del-solitario '(1 2 4 5 9))))
          (list (length s)
                (if (member '((5 4 3) (3 1 0) (0 2 5) (9 5 2)) s) #t #f)
                (if (member '((5 2 0) (0 1 3) (3 4 5) (9 5 2)) s) #t #f)))
        '(2 #t #t))
(probar "D: hay saltos, pero ninguna secuencia termina en una"
        (soluciones-del-solitario '(0 1 4 7))
        '())
(probar "D: el tablero lleno, con el agujero 1 vacío"
        (map length (soluciones-del-solitario '(0 2 3 4 5 6 7 8 9)))
        '(8 8 8 8 8 8 8 8 8 8 8 8 8 8))
; Se juega cada secuencia desde el principio, salto por salto, y se
; mira dónde queda la clavija.
(probar "D: cada secuencia del tablero lleno deja una clavija en el 2"
        (map (lambda (secuencia)
               (let jugar ((estado '(0 2 3 4 5 6 7 8 9)) (saltos secuencia))
                 (if (null? saltos)
                     estado
                     (jugar (let quitar ((resto estado))
                              (cond ((null? resto) (list (caddr (car saltos))))
                                    ((or (= (car resto) (car (car saltos)))
                                         (= (car resto) (cadr (car saltos))))
                                     (quitar (cdr resto)))
                                    (else (cons (car resto) (quitar (cdr resto))))))
                            (cdr saltos)))))
             (soluciones-del-solitario '(0 2 3 4 5 6 7 8 9)))
        '((2) (2) (2) (2) (2) (2) (2) (2) (2) (2) (2) (2) (2) (2)))
(probar "D: con el agujero de una esquina vacío, ninguna"
        (soluciones-del-solitario '(1 2 3 4 5 6 7 8 9))
        '())
(probar "D: con el del centro vacío, ningún salto"
        (soluciones-del-solitario '(0 1 2 3 5 6 7 8 9))
        '())
