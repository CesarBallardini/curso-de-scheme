; fuentes: FRSF-guia2-ej25
;;; propuesto
; Un día de clases tiene módulos horarios fijos (mod1, mod2, ...). Cada
; cursada de una materia tiene sus inscriptos y su módulo; cada aula,
; su capacidad. Una distribución da a cada cursada un aula con lugar
; para todos sus inscriptos, sin que dos cursadas del mismo módulo
; compartan aula. Es la lista de los pares (cursada . aula), por sus
; nombres, en el orden de las cursadas. Escribir:
; A. aula-adecuada?: si el aula alcanza para la cursada y está libre en
;    su módulo; ocupadas es la lista de los pares (modulo . aula) ya
;    usados.
; B. distribuciones: la lista de éxitos, todas las distribuciones; a
;    cada cursada se le prueban las aulas en el orden de la lista.
; C. distribucion-ajustada: la distribución con menos asientos vacíos
;    (en un empate, la primera), con argumento-minimo; #f si no hay.
; Las pruebas tienen hasta 4 cursadas y 3 aulas: a lo sumo 81 candidatas.
; (distribuciones (list (crea-cursada 'fisica 20 'mod1))
;                 (list (crea-aula 'a101 40) (crea-aula 'lab 15)))
; ⇒ (((fisica . a101)))

; firma: simbolo natural simbolo -> cursada
(define (crea-cursada nombre inscriptos modulo)
  (list nombre inscriptos modulo))

; firma: cursada -> simbolo
(define (cursada-nombre c)
  (car c))

; firma: cursada -> natural
(define (cursada-inscriptos c)
  (cadr c))

; firma: cursada -> simbolo
(define (cursada-modulo c)
  (caddr c))

; firma: simbolo natural -> aula
(define (crea-aula nombre capacidad)
  (list nombre capacidad))

; firma: aula -> simbolo
(define (aula-nombre a)
  (car a))

; firma: aula -> natural
(define (aula-capacidad a)
  (cadr a))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; Del ejercicio 5-2-08.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define aulas
  (list (crea-aula 'a101 40) (crea-aula 'a102 25) (crea-aula 'lab 15)))

(define cursadas
  (list (crea-cursada 'algebra 35 'mod1)
        (crea-cursada 'fisica 20 'mod1)
        (crea-cursada 'quimica 12 'mod2)
        (crea-cursada 'sistemas 22 'mod2)))

; firma: cursada aula (lista-de (simbolo . simbolo)) -> booleano
(define (aula-adecuada? cursada aula ocupadas)
  ...)

; firma: (lista-de cursada) (lista-de aula) -> (lista-de (lista-de (simbolo . simbolo)))
(define (distribuciones cursadas aulas)
  ...)

; firma: (lista-de cursada) (lista-de aula) -> (o-falso (lista-de (simbolo . simbolo)))
(define (distribucion-ajustada cursadas aulas)
  ...)
;;; solucion
; firma: simbolo natural simbolo -> cursada
(define (crea-cursada nombre inscriptos modulo)
  (list nombre inscriptos modulo))

; firma: cursada -> simbolo
(define (cursada-nombre c)
  (car c))

; firma: cursada -> natural
(define (cursada-inscriptos c)
  (cadr c))

; firma: cursada -> simbolo
(define (cursada-modulo c)
  (caddr c))

; firma: simbolo natural -> aula
(define (crea-aula nombre capacidad)
  (list nombre capacidad))

; firma: aula -> simbolo
(define (aula-nombre a)
  (car a))

; firma: aula -> natural
(define (aula-capacidad a)
  (cadr a))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define aulas
  (list (crea-aula 'a101 40) (crea-aula 'a102 25) (crea-aula 'lab 15)))

(define cursadas
  (list (crea-cursada 'algebra 35 'mod1)
        (crea-cursada 'fisica 20 'mod1)
        (crea-cursada 'quimica 12 'mod2)
        (crea-cursada 'sistemas 22 'mod2)))

; Las dos condiciones de la cátedra: capacidad y módulo.
; firma: cursada aula (lista-de (simbolo . simbolo)) -> booleano
(define (aula-adecuada? cursada aula ocupadas)
  (and (>= (aula-capacidad aula) (cursada-inscriptos cursada))
       (not (member (cons (cursada-modulo cursada) (aula-nombre aula)) ocupadas))))

; Como las colocaciones de las reinas: se asigna una cursada por vez, y
; solo se siguen las distribuciones que todavía son válidas. desde lleva
; las cursadas que faltan y las aulas ya ocupadas en cada módulo.
; firma: (lista-de cursada) (lista-de aula) -> (lista-de (lista-de (simbolo . simbolo)))
(define (distribuciones cursadas aulas)
  (let desde ((faltan cursadas) (ocupadas '()))
    (if (null? faltan)
        '(())
        (let ((cursada (car faltan)))
          (mapeo-aplanado
           (lambda (aula)
             (map (lambda (resto)
                    (cons (cons (cursada-nombre cursada) (aula-nombre aula)) resto))
                  (desde (cdr faltan)
                         (cons (cons (cursada-modulo cursada) (aula-nombre aula))
                               ocupadas))))
           (filtrar (lambda (aula) (aula-adecuada? cursada aula ocupadas))
                    aulas))))))

; Los inscriptos no dependen de la distribución: tener menos asientos
; vacíos es sumar menos capacidad.
; firma: (lista-de cursada) (lista-de aula) -> (o-falso (lista-de (simbolo . simbolo)))
(define (distribucion-ajustada cursadas aulas)
  (let ((todas (distribuciones cursadas aulas))
        (capacidad-de (lambda (nombre)
                        (aula-capacidad
                         (car (filtrar (lambda (a) (eq? (aula-nombre a) nombre))
                                       aulas))))))
    (if (null? todas)
        #f
        (argumento-minimo (lambda (d)
                            (apply + (map (lambda (par) (capacidad-de (cdr par))) d)))
                          todas))))
;;; alternativa generar-y-filtrar
; Sin podar: todas las maneras de dar un aula a cada cursada (3 aulas y 4
; cursadas son 81), y después se quedan las válidas: que cada aula
; alcance, y que no haya dos cursadas del mismo módulo en la misma aula.
; Los asientos vacíos se suman de verdad.
; firma: simbolo natural simbolo -> cursada
(define (crea-cursada nombre inscriptos modulo)
  (list nombre inscriptos modulo))

; firma: cursada -> simbolo
(define (cursada-nombre c)
  (car c))

; firma: cursada -> natural
(define (cursada-inscriptos c)
  (cadr c))

; firma: cursada -> simbolo
(define (cursada-modulo c)
  (caddr c))

; firma: simbolo natural -> aula
(define (crea-aula nombre capacidad)
  (list nombre capacidad))

; firma: aula -> simbolo
(define (aula-nombre a)
  (car a))

; firma: aula -> natural
(define (aula-capacidad a)
  (cadr a))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define aulas
  (list (crea-aula 'a101 40) (crea-aula 'a102 25) (crea-aula 'lab 15)))

(define cursadas
  (list (crea-cursada 'algebra 35 'mod1)
        (crea-cursada 'fisica 20 'mod1)
        (crea-cursada 'quimica 12 'mod2)
        (crea-cursada 'sistemas 22 'mod2)))

; firma: cursada aula (lista-de (simbolo . simbolo)) -> booleano
(define (aula-adecuada? cursada aula ocupadas)
  (and (>= (aula-capacidad aula) (cursada-inscriptos cursada))
       (not (member (cons (cursada-modulo cursada) (aula-nombre aula)) ocupadas))))

; elecciones: cada manera de elegir un aula para cada cursada, como
; lista de aulas en el orden de las cursadas.
; firma: natural (lista-de aula) -> (lista-de (lista-de aula))
(define (elecciones n aulas)
  (if (= n 0)
      '(())
      (mapeo-aplanado (lambda (aula)
                        (map (lambda (resto) (cons aula resto))
                             (elecciones (- n 1) aulas)))
                      aulas)))

; valida?: se revisa cada cursada contra las ocupadas por las anteriores.
; firma: (lista-de cursada) (lista-de aula) (lista-de (simbolo . simbolo)) -> booleano
(define (valida? cursadas elegidas ocupadas)
  (or (null? cursadas)
      (and (aula-adecuada? (car cursadas) (car elegidas) ocupadas)
           (valida? (cdr cursadas)
                    (cdr elegidas)
                    (cons (cons (cursada-modulo (car cursadas)) (aula-nombre (car elegidas)))
                          ocupadas)))))

; firma: (lista-de cursada) (lista-de aula) -> (lista-de (lista-de (simbolo . simbolo)))
(define (distribuciones cursadas aulas)
  (map (lambda (elegidas)
         (map (lambda (c a) (cons (cursada-nombre c) (aula-nombre a))) cursadas elegidas))
       (filtrar (lambda (elegidas) (valida? cursadas elegidas '()))
                (elecciones (length cursadas) aulas))))

; firma: (lista-de cursada) (lista-de aula) -> (o-falso (lista-de (simbolo . simbolo)))
(define (distribucion-ajustada cursadas aulas)
  (let ((validas (filtrar (lambda (elegidas) (valida? cursadas elegidas '()))
                          (elecciones (length cursadas) aulas))))
    (if (null? validas)
        #f
        (let ((mejor (argumento-minimo
                      (lambda (elegidas)
                        (apply + (map (lambda (c a)
                                        (- (aula-capacidad a) (cursada-inscriptos c)))
                                      cursadas
                                      elegidas)))
                      validas)))
          (map (lambda (c a) (cons (cursada-nombre c) (aula-nombre a))) cursadas mejor)))))
;;; pruebas
(probar "adecuada: alcanza y está libre"
        (aula-adecuada? (crea-cursada 'fisica 20 'mod1) (crea-aula 'a102 25) '())
        #t)
(probar "adecuada: no alcanza"
        (aula-adecuada? (crea-cursada 'algebra 35 'mod1) (crea-aula 'a102 25) '())
        #f)
(probar "adecuada: justo"
        (aula-adecuada? (crea-cursada 'taller 15 'mod3) (crea-aula 'lab 15) '())
        #t)
(probar "adecuada: ocupada en su módulo"
        (aula-adecuada? (crea-cursada 'fisica 20 'mod1) (crea-aula 'a101 40)
                        '((mod1 . a101)))
        #f)
(probar "adecuada: ocupada en otro módulo"
        (aula-adecuada? (crea-cursada 'fisica 20 'mod1) (crea-aula 'a101 40)
                        '((mod2 . a101)))
        #t)
(probar "distribuciones: las cuatro, en orden"
        (distribuciones cursadas aulas)
        '(((algebra . a101) (fisica . a102) (quimica . a101) (sistemas . a102))
          ((algebra . a101) (fisica . a102) (quimica . a102) (sistemas . a101))
          ((algebra . a101) (fisica . a102) (quimica . lab) (sistemas . a101))
          ((algebra . a101) (fisica . a102) (quimica . lab) (sistemas . a102))))
(probar "distribuciones: sin cursadas, una vacía"
        (distribuciones '() aulas)
        '(()))
(probar "distribuciones: una sola cursada"
        (distribuciones (list (crea-cursada 'fisica 20 'mod1))
                        (list (crea-aula 'a101 40) (crea-aula 'lab 15)))
        '(((fisica . a101))))
(probar "distribuciones: tres grandes en el mismo módulo, ninguna"
        (distribuciones (list (crea-cursada 'algebra 30 'mod1)
                              (crea-cursada 'fisica 20 'mod1)
                              (crea-cursada 'analisis 18 'mod1))
                        aulas)
        '())
(probar "distribuciones: módulos distintos comparten aula"
        (length (distribuciones (list (crea-cursada 'ingles 10 'mod1)
                                      (crea-cursada 'etica 10 'mod2)
                                      (crea-cursada 'logica 10 'mod3))
                                aulas))
        27)
(probar "distribuciones: un aula para nadie"
        (distribuciones (list (crea-cursada 'masiva 50 'mod1)) aulas)
        '())
(probar "ajustada: el laboratorio y el aula chica"
        (distribucion-ajustada cursadas aulas)
        '((algebra . a101) (fisica . a102) (quimica . lab) (sistemas . a102)))
(probar "ajustada: con un empate, la primera"
        (distribucion-ajustada (list (crea-cursada 'ingles 10 'mod1))
                               (list (crea-aula 'b1 20) (crea-aula 'b2 20)))
        '((ingles . b1)))
(probar "ajustada: sin solución" (distribucion-ajustada (list (crea-cursada 'masiva 50 'mod1)) aulas) #f)
