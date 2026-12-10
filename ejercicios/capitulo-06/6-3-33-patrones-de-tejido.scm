; fuentes: 61A-MT3-1.P7
;;; propuesto
; Un patrón de tejido es una lista de los símbolos arriba y abajo, con
; al menos uno de cada: por dónde pasa el hilo horizontal respecto de
; cada hilo vertical. patrones-de-tejido: el flujo de todos los
; patrones, de menor a mayor largo; dentro de un mismo largo, en el
; orden del diccionario, con arriba antes que abajo.
;    (primeros 4 patrones-de-tejido)
;    ; ⇒ ((arriba abajo) (abajo arriba) (arriba arriba abajo) (arriba abajo arriba))
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; Del ejemplo 6-3-primera-solucion.
(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

; Del ejemplo 6-3-criba.
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (flujo-de (lista-de simbolo))
(define patrones-de-tejido
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Todas las listas de n símbolos arriba y abajo, en el orden del
; diccionario: las que empiezan con arriba, y después las que empiezan
; con abajo.
; firma: natural -> (lista-de (lista-de simbolo))
(define (listas-de-largo n)
  (if (= n 0)
      '(())
      (let ((restos (listas-de-largo (- n 1))))
        (append (map (lambda (l) (cons 'arriba l)) restos)
                (map (lambda (l) (cons 'abajo l)) restos)))))

; firma: (lista-de simbolo) -> booleano
(define (con-los-dos? l)
  (if (and (memq 'arriba l) (memq 'abajo l))
      #t
      #f))

; Los patrones de largo n, que son una cantidad finita, y la promesa de
; los de largo n + 1. Empieza en 2: con un solo hilo no hay los dos.
; firma: (flujo-de (lista-de simbolo))
(define patrones-de-tejido
  (let desde-largo ((n 2))
    (concatenado-diferido (flujo-de-lista (filtrar con-los-dos? (listas-de-largo n)))
                          (delay (desde-largo (+ n 1))))))
;;; alternativa contando-en-binario
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; iterado, del ejercicio 6-3-01, y filtrar-flujo, del ejercicio 6-3-07.
(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; Con arriba como 0 y abajo como 1, el siguiente de un mismo largo es
; sumar 1 en binario: el último arriba pasa a abajo, y los abajo que lo
; siguen, a arriba. Si todos son abajo, no hay siguiente: #f.
; firma: (lista-de simbolo) -> (o-falso (lista-de simbolo))
(define (incrementado l)
  (if (null? l)
      #f
      (let ((resto (incrementado (cdr l))))
        (cond (resto (cons (car l) resto))
              ((eq? (car l) 'arriba)
               (cons 'abajo (map (lambda (x) 'arriba) (cdr l))))
              (else #f)))))

; El siguiente del mismo largo, o el primero del largo siguiente: todos
; arriba, uno más.
; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (patron-siguiente l)
  (let ((mismo-largo (incrementado l)))
    (if mismo-largo
        mismo-largo
        (map (lambda (x) 'arriba) (cons 'arriba l)))))

; Todas las listas, de la vacía en adelante, y de ellas las que tienen
; los dos símbolos.
(define patrones-de-tejido
  (filtrar-flujo (lambda (l) (if (and (memq 'arriba l) (memq 'abajo l)) #t #f))
                 (iterado patron-siguiente '())))
;;; pruebas
(probar "los dos de largo 2"
        (primeros 2 patrones-de-tejido)
        '((arriba abajo) (abajo arriba)))
(probar "los seis de largo 3, en el orden del diccionario"
        (primeros 6 (cola (cola patrones-de-tejido)))
        '((arriba arriba abajo) (arriba abajo arriba) (arriba abajo abajo)
          (abajo arriba arriba) (abajo arriba abajo) (abajo abajo arriba)))
(probar "el primero y el último de largo 4"
        (list (elemento patrones-de-tejido 8) (elemento patrones-de-tejido 21))
        '((arriba arriba arriba abajo) (abajo abajo abajo arriba)))
(probar "de largo 4 hay 14: 16 listas, menos las dos de un solo símbolo"
        (map length (list (elemento patrones-de-tejido 7) (elemento patrones-de-tejido 8)
                          (elemento patrones-de-tejido 21) (elemento patrones-de-tejido 22)))
        '(3 4 4 5))
(probar "el primero de largo 6"
        (elemento patrones-de-tejido 52)
        '(arriba arriba arriba arriba arriba abajo))
(probar "los primeros 60 tienen arriba y abajo"
        (let revisar ((l (primeros 60 patrones-de-tejido)))
          (cond ((null? l) #t)
                ((and (memq 'arriba (car l)) (memq 'abajo (car l))) (revisar (cdr l)))
                (else (car l))))
        #t)
(probar "un patrón de largo 5 está en su lugar"
        (elemento patrones-de-tejido 30)
        '(arriba abajo arriba arriba abajo))
