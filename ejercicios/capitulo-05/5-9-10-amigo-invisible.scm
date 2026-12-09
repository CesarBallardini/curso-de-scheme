; fuentes: HtDP2e-ej-399
;;; propuesto
; Un grupo sortea el amigo invisible: cada persona le hace un regalo a
; otra, y nadie se regala a sí mismo. Un sorteo es una permutación de la
; lista de personas: la persona del lugar i le regala a la del lugar i
; de la permutación. Es válido si ninguna persona queda en su propio
; lugar (no tiene puntos fijos).
;
; A. sin-puntos-fijos?: ¿la permutación p de la lista l no deja ningún
;    elemento en su lugar?
;    (sin-puntos-fijos? '(ana beto caro) '(beto caro ana)) ; ⇒ #t
; B. desarreglos: los sorteos válidos de una lista de personas, con
;    permutaciones y filtrar. Su orden no importa.
;    (length (desarreglos '(ana beto caro dani))) ; ⇒ 9
; C. sorteo: uno de los sorteos válidos, elegido al azar con
;    (aleatorio semilla n) y list-ref, como el par
;    (sorteo-elegido . semilla-siguiente); #f si no hay ningún sorteo
;    válido.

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

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; De la sección 3.2.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; Del ★ 5-9-01.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; A.
; firma: (lista-de a) (lista-de a) -> booleano
(define (sin-puntos-fijos? l p)
  ...)

; B.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (desarreglos personas)
  ...)

; C.
; firma: (lista-de a) natural -> (o-falso (par-de (lista-de a) natural))
(define (sorteo personas semilla)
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; (map cons l p) junta cada persona con la que le toca: el par
; (quien . a-quien). Ningún par puede tener los dos iguales.
; firma: (lista-de a) (lista-de a) -> booleano
(define (sin-puntos-fijos? l p)
  (todos? (lambda (par) (not (equal? (car par) (cdr par))))
          (map cons l p)))

; Generar todas las permutaciones y quedarse con las válidas.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (desarreglos personas)
  (filtrar (lambda (p) (sin-puntos-fijos? personas p))
           (permutaciones personas)))

; La lista de éxitos se calcula una vez; aleatorio da un lugar entre 0 y
; su largo menos uno, y la semilla siguiente.
; firma: (lista-de a) natural -> (o-falso (par-de (lista-de a) natural))
(define (sorteo personas semilla)
  (let ((validos (desarreglos personas)))
    (if (null? validos)
        #f
        (let ((tirada (aleatorio semilla (length validos))))
          (cons (list-ref validos (car tirada)) (cdr tirada))))))
;;; alternativa podando
; La prueba se adelanta a la generación: en cada lugar solo se pone a
; alguien distinto de la persona de ese lugar. No se construye ninguna
; permutación con un punto fijo.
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

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; Primer orden: recorre las dos listas a la vez.
; firma: (lista-de a) (lista-de a) -> booleano
(define (sin-puntos-fijos? l p)
  (cond ((null? l) #t)
        ((equal? (car l) (car p)) #f)
        (else (sin-puntos-fijos? (cdr l) (cdr p)))))

; completados: los finales válidos para los lugares que faltan,
; usando las personas que quedan sin asignar.
; firma: (lista-de a) (lista-de a) -> (lista-de (lista-de a))
(define (completados lugares quedan)
  (if (null? lugares)
      '(())
      (mapeo-aplanado
       (lambda (x)
         (map (lambda (resto) (cons x resto))
              (completados (cdr lugares) (sin-primero x quedan))))
       (filtrar (lambda (x) (not (equal? x (car lugares)))) quedan))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (desarreglos personas)
  (completados personas personas))

; firma: (lista-de a) natural -> (o-falso (par-de (lista-de a) natural))
(define (sorteo personas semilla)
  (let ((validos (desarreglos personas)))
    (if (null? validos)
        #f
        (let ((tirada (aleatorio semilla (length validos))))
          (cons (list-ref validos (car tirada)) (cdr tirada))))))
;;; pruebas
(probar "A. una ronda sin puntos fijos"
        (sin-puntos-fijos? '(ana beto caro) '(beto caro ana)) #t)
(probar "A. caro se regala a sí misma"
        (sin-puntos-fijos? '(ana beto caro) '(beto ana caro)) #f)
(probar "A. la identidad tiene todos fijos"
        (sin-puntos-fijos? '(1 2 3 4) '(1 2 3 4)) #f)
(probar "A. sin personas no hay puntos fijos" (sin-puntos-fijos? '() '()) #t)
(probar "B. de tres personas, las dos rondas"
        (let ((ds (desarreglos '(ana beto caro))))
          (list (length ds)
                (if (member '(beto caro ana) ds) #t #f)
                (if (member '(caro ana beto) ds) #t #f)))
        '(2 #t #t))
(probar "B. de dos, el intercambio" (desarreglos '(ana beto)) '((beto ana)))
(probar "B. una persona sola no tiene a quién regalarle"
        (desarreglos '(ana)) '())
(probar "B. de cuatro son 9 y de cinco, 44"
        (list (length (desarreglos '(a b c d)))
              (length (desarreglos '(a b c d e))))
        '(9 44))
(probar "B. de seis son 265, todas sin puntos fijos"
        (let ((l '(1 2 3 4 5 6)))
          (let ((ds (desarreglos l)))
            (list (length ds)
                  (apply + (map (lambda (p)
                                  (apply + (map (lambda (x y) (if (= x y) 1 0)) l p)))
                                ds)))))
        '(265 0))
(probar "C. el sorteo es una permutación sin puntos fijos"
        (let* ((personas '(ana beto caro dani eli))
               (elegido (car (sorteo personas 2026))))
          (list (length elegido)
                (apply + (map (lambda (x) (if (memq x elegido) 1 0)) personas))
                (apply + (map (lambda (x y) (if (eq? x y) 1 0)) personas elegido))))
        '(5 5 0))
(probar "C. devuelve la semilla siguiente"
        (cdr (sorteo '(ana beto caro dani) 7))
        (cdr (aleatorio 7 9)))
(probar "C. dos sorteos seguidos, los dos válidos"
        (let* ((personas '(ana beto caro dani))
               (primero (sorteo personas 11))
               (segundo (sorteo personas (cdr primero))))
          (map (lambda (s)
                 (apply + (map (lambda (x y) (if (eq? x y) 1 0)) personas (car s))))
               (list primero segundo)))
        '(0 0))
(probar "C. con una persona no hay sorteo" (sorteo '(ana) 5) #f)
