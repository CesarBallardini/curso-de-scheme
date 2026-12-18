; fuentes: MIC-ej-secuencias-de-registros, MIC-9.3.vi, FRSF-recup-2C2024-almacenes
;;; propuesto
; Las barreras de la existencia y de la entrada (dadas).
; Una existencia: (articulo cantidad punto-de-pedido). Cuando la cantidad
; baja del punto de pedido, hay que reponer el artículo.
; firma: simbolo natural natural -> existencia
(define (crea-existencia articulo cantidad punto-de-pedido)
  (list articulo cantidad punto-de-pedido))

; firma: existencia -> simbolo
(define (existencia-articulo e) (car e))
; firma: existencia -> natural
(define (existencia-cantidad e) (cadr e))
; firma: existencia -> natural
(define (existencia-punto-de-pedido e) (caddr e))

; Una entrada de mercadería: (articulo cantidad).
; firma: simbolo natural -> entrada
(define (crea-entrada articulo cantidad)
  (list articulo cantidad))

; firma: entrada -> simbolo
(define (entrada-articulo e) (car e))
; firma: entrada -> natural
(define (entrada-cantidad e) (cadr e))

; Las existencias de una despensa y las entradas de un lunes.
(define despensa
  (list (crea-existencia 'yerba 12 10)
        (crea-existencia 'polenta 4 8)
        (crea-existencia 'harina 20 15)
        (crea-existencia 'fideos 6 6)
        (crea-existencia 'aceite 3 5)
        (crea-existencia 'arroz 9 4)))

(define entradas-del-lunes
  (list (crea-entrada 'aceite 6)
        (crea-entrada 'polenta 10)
        (crea-entrada 'aceite 2)
        (crea-entrada 'sal 5)))

; A. a-reponer: los artículos cuya cantidad es menor que su punto de
;    pedido, en el orden de la lista.
;    (a-reponer despensa) ; ⇒ (polenta aceite)
; firma: (lista-de existencia) -> (lista-de simbolo)
(define (a-reponer existencias)
  ...)

; B. existencia-de: la cantidad de un artículo, o #f si no está.
;    (existencia-de 'harina despensa) ; ⇒ 20
; firma: simbolo (lista-de existencia) -> (o-falso natural)
(define (existencia-de articulo existencias)
  ...)

; C. con-cantidad: las existencias con otra cantidad para un artículo; si
;    el artículo no está, las mismas existencias.
;    (con-cantidad 'fideos 30 despensa)
;    ; ⇒ ((yerba 12 10) (polenta 4 8) (harina 20 15) (fideos 30 6)
;    ;    (aceite 3 5) (arroz 9 4))
; firma: simbolo natural (lista-de existencia) -> (lista-de existencia)
(define (con-cantidad articulo cantidad existencias)
  ...)

; D. con-entradas: las existencias después de sumar cada entrada a su
;    artículo. Las entradas vienen en cualquier orden, un artículo puede
;    tener varias o ninguna, y la entrada de un artículo que no está en
;    las existencias se descarta.
;    (con-entradas entradas-del-lunes despensa)
;    ; ⇒ ((yerba 12 10) (polenta 14 8) (harina 20 15) (fideos 6 6)
;    ;    (aceite 11 5) (arroz 9 4))
; firma: (lista-de entrada) (lista-de existencia) -> (lista-de existencia)
(define (con-entradas entradas existencias)
  ...)
;;; solucion
; Las barreras de la existencia y de la entrada (dadas).
; Una existencia: (articulo cantidad punto-de-pedido). Cuando la cantidad
; baja del punto de pedido, hay que reponer el artículo.
; firma: simbolo natural natural -> existencia
(define (crea-existencia articulo cantidad punto-de-pedido)
  (list articulo cantidad punto-de-pedido))

; firma: existencia -> simbolo
(define (existencia-articulo e) (car e))
; firma: existencia -> natural
(define (existencia-cantidad e) (cadr e))
; firma: existencia -> natural
(define (existencia-punto-de-pedido e) (caddr e))

; Una entrada de mercadería: (articulo cantidad).
; firma: simbolo natural -> entrada
(define (crea-entrada articulo cantidad)
  (list articulo cantidad))

; firma: entrada -> simbolo
(define (entrada-articulo e) (car e))
; firma: entrada -> natural
(define (entrada-cantidad e) (cadr e))

; firma: (lista-de existencia) -> (lista-de simbolo)
(define (a-reponer existencias)
  (cond ((null? existencias) '())
        ((< (existencia-cantidad (car existencias))
            (existencia-punto-de-pedido (car existencias)))
         (cons (existencia-articulo (car existencias))
               (a-reponer (cdr existencias))))
        (else (a-reponer (cdr existencias)))))

; firma: simbolo (lista-de existencia) -> (o-falso natural)
(define (existencia-de articulo existencias)
  (cond ((null? existencias) #f)
        ((eq? (existencia-articulo (car existencias)) articulo)
         (existencia-cantidad (car existencias)))
        (else (existencia-de articulo (cdr existencias)))))

; Un registro no se cambia: el de ese artículo se reemplaza por otro,
; armado con el constructor, y los demás se copian (sección 4.1).
; firma: simbolo natural (lista-de existencia) -> (lista-de existencia)
(define (con-cantidad articulo cantidad existencias)
  (cond ((null? existencias) '())
        ((eq? (existencia-articulo (car existencias)) articulo)
         (cons (crea-existencia articulo
                                cantidad
                                (existencia-punto-de-pedido (car existencias)))
               (cdr existencias)))
        (else (cons (car existencias)
                    (con-cantidad articulo cantidad (cdr existencias))))))

; con-entrada: las existencias después de una sola entrada.
; firma: entrada (lista-de existencia) -> (lista-de existencia)
(define (con-entrada e existencias)
  (let ((actual (existencia-de (entrada-articulo e) existencias)))
    (if actual
        (con-cantidad (entrada-articulo e)
                      (+ actual (entrada-cantidad e))
                      existencias)
        existencias)))

; firma: (lista-de entrada) (lista-de existencia) -> (lista-de existencia)
(define (con-entradas entradas existencias)
  (if (null? entradas)
      existencias
      (con-entradas (cdr entradas) (con-entrada (car entradas) existencias))))
;;; alternativa con-plegado
; Las barreras de la existencia y de la entrada (dadas).
; Una existencia: (articulo cantidad punto-de-pedido). Cuando la cantidad
; baja del punto de pedido, hay que reponer el artículo.
; firma: simbolo natural natural -> existencia
(define (crea-existencia articulo cantidad punto-de-pedido)
  (list articulo cantidad punto-de-pedido))

; firma: existencia -> simbolo
(define (existencia-articulo e) (car e))
; firma: existencia -> natural
(define (existencia-cantidad e) (cadr e))
; firma: existencia -> natural
(define (existencia-punto-de-pedido e) (caddr e))

; Una entrada de mercadería: (articulo cantidad).
; firma: simbolo natural -> entrada
(define (crea-entrada articulo cantidad)
  (list articulo cantidad))

; firma: entrada -> simbolo
(define (entrada-articulo e) (car e))
; firma: entrada -> natural
(define (entrada-cantidad e) (cadr e))

; firma: (lista-de existencia) -> (lista-de simbolo)
(define (a-reponer existencias)
  (cond ((null? existencias) '())
        ((< (existencia-cantidad (car existencias))
            (existencia-punto-de-pedido (car existencias)))
         (cons (existencia-articulo (car existencias))
               (a-reponer (cdr existencias))))
        (else (a-reponer (cdr existencias)))))

; firma: simbolo (lista-de existencia) -> (o-falso natural)
(define (existencia-de articulo existencias)
  (cond ((null? existencias) #f)
        ((eq? (existencia-articulo (car existencias)) articulo)
         (existencia-cantidad (car existencias)))
        (else (existencia-de articulo (cdr existencias)))))

; Un registro no se cambia: el de ese artículo se reemplaza por otro,
; armado con el constructor, y los demás se copian (sección 4.1).
; firma: simbolo natural (lista-de existencia) -> (lista-de existencia)
(define (con-cantidad articulo cantidad existencias)
  (cond ((null? existencias) '())
        ((eq? (existencia-articulo (car existencias)) articulo)
         (cons (crea-existencia articulo
                                cantidad
                                (existencia-punto-de-pedido (car existencias)))
               (cdr existencias)))
        (else (cons (car existencias)
                    (con-cantidad articulo cantidad (cdr existencias))))))

; con-entrada: las existencias después de una sola entrada.
; firma: entrada (lista-de existencia) -> (lista-de existencia)
(define (con-entrada e existencias)
  (let ((actual (existencia-de (entrada-articulo e) existencias)))
    (if actual
        (con-cantidad (entrada-articulo e)
                      (+ actual (entrada-cantidad e))
                      existencias)
        existencias)))

; plegar-izquierda, de la sección 5.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; Las existencias son el acumulador: cada entrada las deja al día.
; firma: (lista-de entrada) (lista-de existencia) -> (lista-de existencia)
(define (con-entradas entradas existencias)
  (plegar-izquierda (lambda (ex e) (con-entrada e ex)) existencias entradas))
;;; alternativa por-articulo
; Las barreras de la existencia y de la entrada (dadas).
; Una existencia: (articulo cantidad punto-de-pedido). Cuando la cantidad
; baja del punto de pedido, hay que reponer el artículo.
; firma: simbolo natural natural -> existencia
(define (crea-existencia articulo cantidad punto-de-pedido)
  (list articulo cantidad punto-de-pedido))

; firma: existencia -> simbolo
(define (existencia-articulo e) (car e))
; firma: existencia -> natural
(define (existencia-cantidad e) (cadr e))
; firma: existencia -> natural
(define (existencia-punto-de-pedido e) (caddr e))

; Una entrada de mercadería: (articulo cantidad).
; firma: simbolo natural -> entrada
(define (crea-entrada articulo cantidad)
  (list articulo cantidad))

; firma: entrada -> simbolo
(define (entrada-articulo e) (car e))
; firma: entrada -> natural
(define (entrada-cantidad e) (cadr e))

; firma: (lista-de existencia) -> (lista-de simbolo)
(define (a-reponer existencias)
  (cond ((null? existencias) '())
        ((< (existencia-cantidad (car existencias))
            (existencia-punto-de-pedido (car existencias)))
         (cons (existencia-articulo (car existencias))
               (a-reponer (cdr existencias))))
        (else (a-reponer (cdr existencias)))))

; firma: simbolo (lista-de existencia) -> (o-falso natural)
(define (existencia-de articulo existencias)
  (cond ((null? existencias) #f)
        ((eq? (existencia-articulo (car existencias)) articulo)
         (existencia-cantidad (car existencias)))
        (else (existencia-de articulo (cdr existencias)))))

; Un registro no se cambia: el de ese artículo se reemplaza por otro,
; armado con el constructor, y los demás se copian (sección 4.1).
; firma: simbolo natural (lista-de existencia) -> (lista-de existencia)
(define (con-cantidad articulo cantidad existencias)
  (cond ((null? existencias) '())
        ((eq? (existencia-articulo (car existencias)) articulo)
         (cons (crea-existencia articulo
                                cantidad
                                (existencia-punto-de-pedido (car existencias)))
               (cdr existencias)))
        (else (cons (car existencias)
                    (con-cantidad articulo cantidad (cdr existencias))))))

; total-de-entradas: lo que llega de un artículo, sumando todas sus
; entradas.
; firma: simbolo (lista-de entrada) -> natural
(define (total-de-entradas articulo entradas)
  (cond ((null? entradas) 0)
        ((eq? (entrada-articulo (car entradas)) articulo)
         (+ (entrada-cantidad (car entradas))
            (total-de-entradas articulo (cdr entradas))))
        (else (total-de-entradas articulo (cdr entradas)))))

; Se recorren las existencias, no las entradas: cada artículo suma todo
; lo que le llega, y las entradas de artículos que no están nunca se
; miran.
; firma: (lista-de entrada) (lista-de existencia) -> (lista-de existencia)
(define (con-entradas entradas existencias)
  (if (null? existencias)
      '()
      (cons (crea-existencia
             (existencia-articulo (car existencias))
             (+ (existencia-cantidad (car existencias))
                (total-de-entradas (existencia-articulo (car existencias)) entradas))
             (existencia-punto-de-pedido (car existencias)))
            (con-entradas entradas (cdr existencias)))))
;;; pruebas
(define despensa
  (list (crea-existencia 'yerba 12 10)
        (crea-existencia 'polenta 4 8)
        (crea-existencia 'harina 20 15)
        (crea-existencia 'fideos 6 6)
        (crea-existencia 'aceite 3 5)
        (crea-existencia 'arroz 9 4)))
(define entradas-del-lunes
  (list (crea-entrada 'aceite 6)
        (crea-entrada 'polenta 10)
        (crea-entrada 'aceite 2)
        (crea-entrada 'sal 5)))
(define taller
  (list (crea-existencia 'clavos 300 500)
        (crea-existencia 'tornillos 800 400)
        (crea-existencia 'bisagras 12 20)
        (crea-existencia 'candados 2 3)
        (crea-existencia 'cola 15 10)))
(define kiosco
  (list (crea-existencia 'alfajores 0 24)
        (crea-existencia 'caramelos 150 100)))
(probar "a-reponer en despensa" (a-reponer despensa) '(polenta aceite))
(probar "a-reponer en taller" (a-reponer taller) '(clavos bisagras candados))
(probar "a-reponer en kiosco" (a-reponer kiosco) '(alfajores))
(probar "a-reponer sin existencias" (a-reponer '()) '())
(probar "a-reponer en el punto de pedido justo no repone" (a-reponer (list (crea-existencia 'mate 5 5) (crea-existencia 'cacao 4 5))) '(cacao))
(probar "existencia-de harina en despensa" (existencia-de 'harina despensa) 20)
(probar "existencia-de yerba en despensa" (existencia-de 'yerba despensa) 12)
(probar "existencia-de arroz en despensa" (existencia-de 'arroz despensa) 9)
(probar "existencia-de candados en taller" (existencia-de 'candados taller) 2)
(probar "existencia-de alfajores en kiosco" (existencia-de 'alfajores kiosco) 0)
(probar "existencia-de sal en despensa" (existencia-de 'sal despensa) #f)
(probar "existencia-de yerba en taller" (existencia-de 'yerba taller) #f)
(probar "existencia-de sin existencias" (existencia-de 'yerba '()) #f)
(probar "con-cantidad fideos en despensa" (con-cantidad 'fideos 30 despensa) (list (crea-existencia 'yerba 12 10) (crea-existencia 'polenta 4 8) (crea-existencia 'harina 20 15) (crea-existencia 'fideos 30 6) (crea-existencia 'aceite 3 5) (crea-existencia 'arroz 9 4)))
(probar "con-cantidad yerba en despensa" (con-cantidad 'yerba 0 despensa) (list (crea-existencia 'yerba 0 10) (crea-existencia 'polenta 4 8) (crea-existencia 'harina 20 15) (crea-existencia 'fideos 6 6) (crea-existencia 'aceite 3 5) (crea-existencia 'arroz 9 4)))
(probar "con-cantidad arroz en despensa" (con-cantidad 'arroz 1 despensa) (list (crea-existencia 'yerba 12 10) (crea-existencia 'polenta 4 8) (crea-existencia 'harina 20 15) (crea-existencia 'fideos 6 6) (crea-existencia 'aceite 3 5) (crea-existencia 'arroz 1 4)))
(probar "con-cantidad cola en taller" (con-cantidad 'cola 40 taller) (list (crea-existencia 'clavos 300 500) (crea-existencia 'tornillos 800 400) (crea-existencia 'bisagras 12 20) (crea-existencia 'candados 2 3) (crea-existencia 'cola 40 10)))
(probar "con-cantidad sal en despensa" (con-cantidad 'sal 7 despensa) (list (crea-existencia 'yerba 12 10) (crea-existencia 'polenta 4 8) (crea-existencia 'harina 20 15) (crea-existencia 'fideos 6 6) (crea-existencia 'aceite 3 5) (crea-existencia 'arroz 9 4)))
(probar "con-cantidad sin existencias" (con-cantidad 'yerba 3 '()) '())
(probar "con-cantidad no cambia la lista original" (let ((nueva (con-cantidad 'polenta 40 despensa))) (existencia-de 'polenta despensa)) 4)
(probar "con-entradas las entradas del lunes" (con-entradas entradas-del-lunes despensa) (list (crea-existencia 'yerba 12 10) (crea-existencia 'polenta 14 8) (crea-existencia 'harina 20 15) (crea-existencia 'fideos 6 6) (crea-existencia 'aceite 11 5) (crea-existencia 'arroz 9 4)))
(probar "con-entradas sin entradas" (con-entradas '() despensa) (list (crea-existencia 'yerba 12 10) (crea-existencia 'polenta 4 8) (crea-existencia 'harina 20 15) (crea-existencia 'fideos 6 6) (crea-existencia 'aceite 3 5) (crea-existencia 'arroz 9 4)))
(probar "con-entradas tres entradas del mismo artículo" (con-entradas (list (crea-entrada 'arroz 3) (crea-entrada 'yerba 1) (crea-entrada 'arroz 3) (crea-entrada 'arroz 3)) despensa) (list (crea-existencia 'yerba 13 10) (crea-existencia 'polenta 4 8) (crea-existencia 'harina 20 15) (crea-existencia 'fideos 6 6) (crea-existencia 'aceite 3 5) (crea-existencia 'arroz 18 4)))
(probar "con-entradas en el taller" (con-entradas (list (crea-entrada 'candados 5) (crea-entrada 'clavos 250) (crea-entrada 'tuercas 100) (crea-entrada 'bisagras 8)) taller) (list (crea-existencia 'clavos 550 500) (crea-existencia 'tornillos 800 400) (crea-existencia 'bisagras 20 20) (crea-existencia 'candados 7 3) (crea-existencia 'cola 15 10)))
(probar "con-entradas en el kiosco" (con-entradas (list (crea-entrada 'alfajores 24) (crea-entrada 'chicles 50) (crea-entrada 'alfajores 12)) kiosco) (list (crea-existencia 'alfajores 36 24) (crea-existencia 'caramelos 150 100)))
(probar "con-entradas solo artículos que no están" (con-entradas (list (crea-entrada 'chicles 50)) kiosco) (list (crea-existencia 'alfajores 0 24) (crea-existencia 'caramelos 150 100)))
(probar "con-entradas sin existencias" (con-entradas entradas-del-lunes '()) '())
(probar "a-reponer después de las entradas del lunes" (a-reponer (con-entradas entradas-del-lunes despensa)) '())
