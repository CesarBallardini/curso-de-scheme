; fuentes: 61A-N4, CA-7.12, CA-7.16
;;; propuesto
; Una carta de la baraja española tiene un rango, de 1 a 12, y un palo:
; oro, copa, espada o basto. Es el registro (carta rango palo), ya
; escrito. Una mano es una lista de cartas.
; Parte A. Escribir, usando solo el constructor y los selectores:
; - puntos-de-mano: la suma de los rangos de las cartas de la mano;
; - flor?: si todas las cartas de una mano no vacía son del mismo palo.
; Parte B. Un mazo guarda su lista de cartas y su largo, para no tener
; que contarlas: el registro (mazo largo cartas), ya escrito, con
; mazo-vacio. Escribir, sin usar length:
; - mazo-con-carta: el mazo con la carta agregada arriba;
; - tope: la carta de arriba de un mazo no vacío;
; - mazo-sin-tope: el mazo sin la carta de arriba;
; - mazo-desde-cartas: el mazo con las cartas de una lista, en el mismo
;   orden, armado con mazo-con-carta;
; - mitad-de-arriba: el mazo con las primeras (quotient largo 2) cartas.
; (puntos-de-mano (list (crea-carta 7 'oro) (crea-carta 12 'copa))) ; ⇒ 19
; (mazo-con-carta (crea-carta 1 'espada) mazo-vacio)
; ; ⇒ (mazo 1 ((carta 1 espada)))

; firma: natural simbolo -> carta
(define (crea-carta rango palo)
  (list 'carta rango palo))

; firma: carta -> natural
(define (carta-rango c)
  (cadr c))

; firma: carta -> simbolo
(define (carta-palo c)
  (caddr c))

; firma: a -> booleano
(define (carta? x)
  (and (pair? x) (eq? (car x) 'carta)))

; firma: (lista-de carta) -> natural
(define (puntos-de-mano mano)
  ...)

; firma: (lista-de carta) -> booleano
(define (flor? mano)
  ...)

; firma: natural (lista-de carta) -> mazo
(define (crea-mazo largo cartas)
  (list 'mazo largo cartas))

; firma: mazo -> natural
(define (mazo-largo m)
  (cadr m))

; firma: mazo -> (lista-de carta)
(define (mazo-cartas m)
  (caddr m))

; firma: mazo
(define mazo-vacio (crea-mazo 0 '()))

; firma: carta mazo -> mazo
(define (mazo-con-carta carta m)
  ...)

; firma: mazo -> carta
(define (tope m)
  ...)

; firma: mazo -> mazo
(define (mazo-sin-tope m)
  ...)

; firma: (lista-de carta) -> mazo
(define (mazo-desde-cartas cartas)
  ...)

; firma: mazo -> mazo
(define (mitad-de-arriba m)
  ...)
;;; solucion
; firma: natural simbolo -> carta
(define (crea-carta rango palo)
  (list 'carta rango palo))

; firma: carta -> natural
(define (carta-rango c)
  (cadr c))

; firma: carta -> simbolo
(define (carta-palo c)
  (caddr c))

; firma: a -> booleano
(define (carta? x)
  (and (pair? x) (eq? (car x) 'carta)))

; El molde «acumular»: car y cdr recorren la mano, que es una lista; el
; rango de cada carta sale de su selector.
; firma: (lista-de carta) -> natural
(define (puntos-de-mano mano)
  (if (null? mano)
      0
      (+ (carta-rango (car mano)) (puntos-de-mano (cdr mano)))))

; Con una carta sola hay flor; con más, la primera y la segunda tienen
; que ser del mismo palo, y el resto también.
; firma: (lista-de carta) -> booleano
(define (flor? mano)
  (cond ((null? (cdr mano)) #t)
        ((eq? (carta-palo (car mano)) (carta-palo (cadr mano)))
         (flor? (cdr mano)))
        (else #f)))

; firma: natural (lista-de carta) -> mazo
(define (crea-mazo largo cartas)
  (list 'mazo largo cartas))

; firma: mazo -> natural
(define (mazo-largo m)
  (cadr m))

; firma: mazo -> (lista-de carta)
(define (mazo-cartas m)
  (caddr m))

; firma: mazo
(define mazo-vacio (crea-mazo 0 '()))

; Cada operación que arma un mazo mantiene la cuenta: una carta más,
; uno más.
; firma: carta mazo -> mazo
(define (mazo-con-carta carta m)
  (crea-mazo (+ 1 (mazo-largo m)) (cons carta (mazo-cartas m))))

; firma: mazo -> carta
(define (tope m)
  (car (mazo-cartas m)))

; firma: mazo -> mazo
(define (mazo-sin-tope m)
  (crea-mazo (- (mazo-largo m) 1) (cdr (mazo-cartas m))))

; firma: (lista-de carta) -> mazo
(define (mazo-desde-cartas cartas)
  (if (null? cartas)
      mazo-vacio
      (mazo-con-carta (car cartas) (mazo-desde-cartas (cdr cartas)))))

; primeras: los k primeros elementos de una lista de al menos k.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeras k lista)
  (if (= k 0)
      '()
      (cons (car lista) (primeras (- k 1) (cdr lista)))))

; La mitad sale del largo guardado: no hay que contar las cartas.
; firma: mazo -> mazo
(define (mitad-de-arriba m)
  (let ((mitad (quotient (mazo-largo m) 2)))
    (crea-mazo mitad (primeras mitad (mazo-cartas m)))))
;;; alternativa por-la-interfaz
; firma: natural simbolo -> carta
(define (crea-carta rango palo)
  (list 'carta rango palo))

; firma: carta -> natural
(define (carta-rango c)
  (cadr c))

; firma: carta -> simbolo
(define (carta-palo c)
  (caddr c))

; firma: a -> booleano
(define (carta? x)
  (and (pair? x) (eq? (car x) 'carta)))

; firma: (lista-de carta) -> natural
(define (puntos-de-mano mano)
  (if (null? mano)
      0
      (+ (carta-rango (car mano)) (puntos-de-mano (cdr mano)))))

; Todas del palo de la primera.
; firma: (lista-de carta) simbolo -> booleano
(define (todas-de-palo? mano palo)
  (or (null? mano)
      (and (eq? (carta-palo (car mano)) palo)
           (todas-de-palo? (cdr mano) palo))))

; firma: (lista-de carta) -> booleano
(define (flor? mano)
  (todas-de-palo? mano (carta-palo (car mano))))

; firma: natural (lista-de carta) -> mazo
(define (crea-mazo largo cartas)
  (list 'mazo largo cartas))

; firma: mazo -> natural
(define (mazo-largo m)
  (cadr m))

; firma: mazo -> (lista-de carta)
(define (mazo-cartas m)
  (caddr m))

; firma: mazo
(define mazo-vacio (crea-mazo 0 '()))

; firma: carta mazo -> mazo
(define (mazo-con-carta carta m)
  (crea-mazo (+ 1 (mazo-largo m)) (cons carta (mazo-cartas m))))

; firma: mazo -> carta
(define (tope m)
  (car (mazo-cartas m)))

; firma: mazo -> mazo
(define (mazo-sin-tope m)
  (crea-mazo (- (mazo-largo m) 1) (cdr (mazo-cartas m))))

; firma: (lista-de carta) -> mazo
(define (mazo-desde-cartas cartas)
  (if (null? cartas)
      mazo-vacio
      (mazo-con-carta (car cartas) (mazo-desde-cartas (cdr cartas)))))

; mazo-de-arriba: el mazo con las k cartas de arriba, armado solo con
; tope, mazo-sin-tope y mazo-con-carta: no mira la lista de cartas.
; firma: natural mazo -> mazo
(define (mazo-de-arriba k m)
  (if (= k 0)
      mazo-vacio
      (mazo-con-carta (tope m) (mazo-de-arriba (- k 1) (mazo-sin-tope m)))))

; firma: mazo -> mazo
(define (mitad-de-arriba m)
  (mazo-de-arriba (quotient (mazo-largo m) 2) m))
;;; pruebas
(define siete-de-oro (crea-carta 7 'oro))
(define tres-de-oro (crea-carta 3 'oro))
(define rey-de-oro (crea-carta 12 'oro))
(define as-de-espada (crea-carta 1 'espada))
(define cinco-de-copa (crea-carta 5 'copa))

; Un palo entero, del rango n al 1: en la baraja de 40, sin 8 ni 9.
(define (palo-desde n palo)
  (cond ((= n 0) '())
        ((or (= n 8) (= n 9)) (palo-desde (- n 1) palo))
        (else (cons (crea-carta n palo) (palo-desde (- n 1) palo)))))

(define baraja
  (mazo-desde-cartas
   (append (palo-desde 12 'oro) (palo-desde 12 'copa)
           (palo-desde 12 'espada) (palo-desde 12 'basto))))

(probar "puntos de una mano de tres" (puntos-de-mano (list siete-de-oro as-de-espada rey-de-oro)) 20)
(probar "puntos de una mano vacía" (puntos-de-mano '()) 0)
(probar "puntos de una carta" (puntos-de-mano (list cinco-de-copa)) 5)
(probar "flor de tres oros" (flor? (list siete-de-oro tres-de-oro rey-de-oro)) #t)
(probar "sin flor: la última es de otro palo" (flor? (list siete-de-oro tres-de-oro as-de-espada)) #f)
(probar "sin flor: la primera es de otro palo" (flor? (list cinco-de-copa tres-de-oro rey-de-oro)) #f)
(probar "una carta sola" (flor? (list as-de-espada)) #t)

(probar "mazo con una carta" (mazo-con-carta as-de-espada mazo-vacio) '(mazo 1 ((carta 1 espada))))
(probar "la carta va arriba" (tope (mazo-con-carta siete-de-oro (mazo-con-carta as-de-espada mazo-vacio))) siete-de-oro)
(probar "mazo-con-carta suma uno"
        (mazo-largo (mazo-con-carta cinco-de-copa (mazo-desde-cartas (list siete-de-oro tres-de-oro))))
        3)
(probar "sin tope" (mazo-sin-tope (mazo-desde-cartas (list siete-de-oro as-de-espada)))
        (mazo-desde-cartas (list as-de-espada)))
(probar "sin tope resta uno" (mazo-largo (mazo-sin-tope baraja)) 39)
(probar "el tope de la baraja" (tope baraja) rey-de-oro)
(probar "desde la lista vacía" (mazo-desde-cartas '()) mazo-vacio)
(probar "desde una lista, en el mismo orden"
        (mazo-desde-cartas (list siete-de-oro as-de-espada))
        '(mazo 2 ((carta 7 oro) (carta 1 espada))))
(probar "el largo de la baraja" (mazo-largo baraja) 40)
(probar "la mitad de arriba de cinco"
        (mitad-de-arriba (mazo-desde-cartas (list siete-de-oro tres-de-oro rey-de-oro as-de-espada cinco-de-copa)))
        (mazo-desde-cartas (list siete-de-oro tres-de-oro)))
(probar "la mitad de la baraja"
        (let ((mitad (mitad-de-arriba baraja)))
          (list (mazo-largo mitad) (tope mitad) (puntos-de-mano (mazo-cartas mitad))))
        (list 20 rey-de-oro 122))
(probar "la mitad de una carta" (mitad-de-arriba (mazo-desde-cartas (list siete-de-oro))) mazo-vacio)
(probar "el mazo original no cambia"
        (let ((dos (mazo-desde-cartas (list siete-de-oro as-de-espada))))
          (list (mazo-largo (mazo-sin-tope dos)) (mazo-largo (mitad-de-arriba dos)) (mazo-largo dos)))
        '(1 1 2))
;;; contexto
(define (crea-carta rango palo)
  (list 'carta rango palo))
(define (carta? x)
  (and (pair? x) (eq? (car x) 'carta)))
; Una mano como palabras sueltas: el rango y el palo de cada carta, uno
; detrás del otro.
(define (puntos-de-mano-suelta mano)
  (if (null? mano)
      0
      (+ (car mano) (puntos-de-mano-suelta (cddr mano)))))
;;; predecir
(puntos-de-mano-suelta '(7 oro 3 copa 12 espada)) ; ⇒ 22
; Salta de a dos: suma 7, 3 y 12.
(puntos-de-mano-suelta '(7 oro 3)) ; ⇒ error
; Con el 3, el cddr de (3) es el cdr de la lista vacía: un palo de menos y la cuenta se pierde.
(puntos-de-mano-suelta '(oro 7 copa 3)) ; ⇒ error
; Con el palo primero, + recibe el símbolo oro.
(carta? (crea-carta 7 'oro)) ; ⇒ #t
(carta? '(7 oro)) ; ⇒ #f
; Las mismas dos palabras, sin la etiqueta, no son una carta.
