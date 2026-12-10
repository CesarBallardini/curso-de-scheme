; fuentes: 61A-H11.X2
;;; propuesto
; Las varillas son a, b y c, y todos los discos empiezan en a. Una jugada
; es un par (de . a), como en el ejercicio 1-8-43.
; A. jugadas-de-hanoi: un flujo infinito de jugadas cuyas primeras
;    2^n - 1 llevan los n discos más chicos de a a otra varilla, para cada
;    n: a c cuando n es impar y a b cuando n es par.
;    (primeros 3 jugadas-de-hanoi)  ; ⇒ ((a . c) (a . b) (c . b))
; B. discos-movidos: el flujo del disco que mueve cada jugada, del 1 (el
;    más chico) en adelante.
;    (primeros 7 discos-movidos)    ; ⇒ (1 2 1 3 1 2 1)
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; hanoi, del ejercicio 1-8-43: las jugadas que llevan n discos de origen
; a destino.
; firma: natural simbolo simbolo simbolo -> (lista-de (par-de simbolo simbolo))
(define (hanoi n origen destino auxiliar)
  (if (= n 0)
      '()
      (append (hanoi (- n 1) origen auxiliar destino)
              (list (cons origen destino))
              (hanoi (- n 1) auxiliar destino origen))))

; flujo-de-lista y concatenado-diferido, del ejemplo 6-3-primera-solucion.
; firma: (lista-de a) -> (flujo-de a)
(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

; firma: (flujo-de a) (promesa-de (flujo-de a)) -> (flujo-de a)
(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

; firma: (flujo-de (par-de simbolo simbolo))
(define jugadas-de-hanoi
  ...)

; firma: (flujo-de natural-positivo)
(define discos-movidos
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (hanoi n origen destino auxiliar)
  (if (= n 0)
      '()
      (append (hanoi (- n 1) origen auxiliar destino)
              (list (cons origen destino))
              (hanoi (- n 1) auxiliar destino origen))))

(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

; El bloque n: los n - 1 discos chicos están en otra; el disco n va de a
; a destino, y los n - 1 pasan de otra a destino, con a de auxiliar.
; Después, el bloque n + 1, con las varillas de llegada cambiadas.
(define jugadas-de-hanoi
  (let bloque ((n 1) (destino 'c) (otra 'b))
    (concatenado-diferido
     (flujo-de-lista (cons (cons 'a destino) (hanoi (- n 1) otra destino 'a)))
     (delay (bloque (+ n 1) otra destino)))))

; La jugada k, desde 1, mueve el disco 1 + las veces que 2 divide a k.
(define discos-movidos
  (mapa-flujo (lambda (k)
                (let disco ((k k) (d 1))
                  (if (even? k)
                      (disco (quotient k 2) (+ d 1))
                      d)))
              (naturales-desde 1)))
;;; alternativa rotando-las-varillas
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

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

; intercalar-flujos, del ejercicio 6-3-17.
(define (intercalar-flujos a b)
  (cons (cabeza a) (delay (intercalar-flujos b (cola a)))))

; Sin hanoi: hechas son las jugadas que llevaron los n - 1 discos chicos
; de a a otra. El bloque n mueve el disco n de a a destino y repite
; hechas con las varillas rotadas: a pasa a otra, otra a destino y
; destino a a.
(define jugadas-de-hanoi
  (let bloque ((hechas '()) (destino 'c) (otra 'b))
    (let* ((rotada (lambda (v)
                     (cond ((eq? v 'a) otra)
                           ((eq? v otra) destino)
                           (else 'a))))
           (nuevas (cons (cons 'a destino)
                         (map (lambda (j) (cons (rotada (car j)) (rotada (cdr j))))
                              hechas))))
      (concatenado-diferido
       (flujo-de-lista nuevas)
       (delay (bloque (append hechas nuevas) otra destino))))))

; Entre dos jugadas del disco 1 se mueve otro disco, y esos otros discos
; repiten la sucesión con un disco más: 1 seguido de intercalar la
; sucesión más 1 con los unos.
(define discos-movidos
  (letrec ((unos (cons 1 (delay unos)))
           (discos (cons 1 (delay (intercalar-flujos
                                   (mapa-flujo (lambda (d) (+ d 1)) discos)
                                   unos)))))
    discos))
;;; pruebas
(probar "un disco: una jugada, de a a c"
        (primeros 1 jugadas-de-hanoi)
        '((a . c)))
(probar "dos discos: tres jugadas, de a a b"
        (primeros 3 jugadas-de-hanoi)
        '((a . c) (a . b) (c . b)))
(probar "tres discos: las de (hanoi 3 'a 'c 'b)"
        (primeros 7 jugadas-de-hanoi)
        '((a . c) (a . b) (c . b) (a . c) (b . a) (b . c) (a . c)))
(probar "cuatro discos: de a a b"
        (primeros 15 jugadas-de-hanoi)
        '((a . c) (a . b) (c . b) (a . c) (b . a) (b . c) (a . c) (a . b)
          (c . b) (c . a) (b . a) (c . b) (a . c) (a . b) (c . b)))
(probar "siete discos: las 127 primeras son las de hanoi de a a c"
        (letrec ((hanoi (lambda (n origen destino auxiliar)
                          (if (= n 0)
                              '()
                              (append (hanoi (- n 1) origen auxiliar destino)
                                      (list (cons origen destino))
                                      (hanoi (- n 1) auxiliar destino origen))))))
          (equal? (primeros 127 jugadas-de-hanoi) (hanoi 7 'a 'c 'b)))
        #t)
(probar "la jugada 512 mueve el disco 10 de a a b"
        (elemento jugadas-de-hanoi 511)
        '(a . b))
(probar "los primeros discos movidos"
        (primeros 15 discos-movidos)
        '(1 2 1 3 1 2 1 4 1 2 1 3 1 2 1))
(probar "la jugada 1024 mueve el disco 11"
        (elemento discos-movidos 1023)
        11)
(probar "la jugada 96 mueve el disco 6"
        (elemento discos-movidos 95)
        6)
