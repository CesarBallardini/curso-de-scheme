; fuentes: C211-24-ps11a
;;; propuesto
; Un torneo de eliminación se juega con un cuadro: un árbol binario con
; los equipos en las hojas y un partido en cada nodo interno (su valor es
; el símbolo partido). Los equipos llegan en una lista ordenada por
; ranking, el mejor primero, y el cuadro se arma así: con un solo equipo,
; es su hoja; con más, es un partido entre el cuadro de los equipos de
; las posiciones impares y el de las posiciones pares (las posiciones se
; cuentan desde 1). Así el primero y el segundo solo se pueden cruzar en
; la final.
; Escribir:
; - en-posiciones-impares y en-posiciones-pares, que se llaman una a la
;   otra: lo que está en una posición impar de una lista está en una
;   posición par de su cdr;
; - cuadro, que recibe una lista de al menos un equipo;
; - primera-ronda, la lista de los partidos que se pueden jugar ya,
;   porque sus dos equipos están en el cuadro: los nodos cuyos dos hijos
;   son hojas, cada uno como la lista de los dos equipos, de izquierda a
;   derecha.
; (cuadro '(a b c)) ; ⇒ (partido (partido (a () ()) (c () ())) (b () ()))
; (primera-ronda (cuadro '(a b c d))) ; ⇒ ((a c) (b d))

(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  ...)

; firma: (lista-de simbolo) -> (arbol-de simbolo)
(define (cuadro equipos)
  ...)

; firma: (arbol-de simbolo) -> (lista-de (lista-de simbolo))
(define (primera-ronda c)
  ...)
;;; solucion
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; El primero está en la posición 1; los demás impares son los pares del
; resto.
; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; Los pares de l son los impares del resto.
; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de simbolo) -> (arbol-de simbolo)
(define (cuadro equipos)
  (if (null? (cdr equipos))
      (crea-hoja (car equipos))
      (crea-arbol 'partido
                  (cuadro (en-posiciones-impares equipos))
                  (cuadro (en-posiciones-pares equipos)))))

; firma: (arbol-de simbolo) -> (lista-de (lista-de simbolo))
(define (primera-ronda c)
  (cond ((hoja? c) '())
        ((and (hoja? (arbol-izq c)) (hoja? (arbol-der c)))
         (list (list (arbol-raiz (arbol-izq c))
                     (arbol-raiz (arbol-der c)))))
        (else (append (primera-ronda (arbol-izq c))
                      (primera-ronda (arbol-der c))))))
;;; alternativa en-una-pasada
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> booleano
(define (hoja? a)
  (and (arbol-vacio? (arbol-izq a))
       (arbol-vacio? (arbol-der a))))

; Las dos listas en un solo recorrido: los impares de l son el primero
; más los pares del resto, y los pares de l, los impares del resto.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (if (null? l)
      (list '() '())
      (let ((del-resto (repartidas (cdr l))))
        (list (cons (car l) (cadr del-resto))
              (car del-resto)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (car (repartidas l)))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (cadr (repartidas l)))

; firma: (lista-de simbolo) -> (arbol-de simbolo)
(define (cuadro equipos)
  (if (null? (cdr equipos))
      (crea-hoja (car equipos))
      (let ((mitades (repartidas equipos)))
        (crea-arbol 'partido
                    (cuadro (car mitades))
                    (cuadro (cadr mitades))))))

; firma: (arbol-de simbolo) -> (lista-de (lista-de simbolo))
(define (primera-ronda c)
  (cond ((hoja? c) '())
        ((and (hoja? (arbol-izq c)) (hoja? (arbol-der c)))
         (list (list (arbol-raiz (arbol-izq c))
                     (arbol-raiz (arbol-der c)))))
        (else (append (primera-ronda (arbol-izq c))
                      (primera-ronda (arbol-der c))))))
;;; pruebas
(probar "impares de cinco" (en-posiciones-impares '(a b c d e)) '(a c e))
(probar "impares de la vacía" (en-posiciones-impares '()) '())
(probar "pares de cinco" (en-posiciones-pares '(a b c d e)) '(b d))
(probar "pares de uno" (en-posiciones-pares '(a)) '())
(probar "un solo equipo: su hoja" (cuadro '(a)) (crea-hoja 'a))
(probar "dos equipos: la final"
        (cuadro '(a b))
        '(partido (a () ()) (b () ())))
(probar "cuatro equipos"
        (cuadro '(a b c d))
        (crea-arbol 'partido
                    (crea-arbol 'partido (crea-hoja 'a) (crea-hoja 'c))
                    (crea-arbol 'partido (crea-hoja 'b) (crea-hoja 'd))))
(probar "tres equipos: el segundo pasa libre"
        (cuadro '(a b c))
        (crea-arbol 'partido
                    (crea-arbol 'partido (crea-hoja 'a) (crea-hoja 'c))
                    (crea-hoja 'b)))
(probar "ocho equipos: el primero y el segundo, en mitades distintas"
        (cuadro '(a b c d e f g h))
        (crea-arbol 'partido
                    (crea-arbol 'partido
                                (crea-arbol 'partido (crea-hoja 'a) (crea-hoja 'e))
                                (crea-arbol 'partido (crea-hoja 'c) (crea-hoja 'g)))
                    (crea-arbol 'partido
                                (crea-arbol 'partido (crea-hoja 'b) (crea-hoja 'f))
                                (crea-arbol 'partido (crea-hoja 'd) (crea-hoja 'h)))))
(probar "primera ronda de ocho"
        (primera-ronda (cuadro '(a b c d e f g h)))
        '((a e) (c g) (b f) (d h)))
(probar "primera ronda de cuatro"
        (primera-ronda (cuadro '(a b c d)))
        '((a c) (b d)))
(probar "primera ronda de tres"
        (primera-ronda (cuadro '(a b c)))
        '((a c)))
(probar "primera ronda de seis: dos pasan libres"
        (primera-ronda (cuadro '(a b c d e f)))
        '((a e) (b f)))
(probar "un solo equipo no juega"
        (primera-ronda (cuadro '(a)))
        '())
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el cuadro se escribe distinto"
        (cuadro '(a b))
        '(partido (a nil nil) (b nil nil)))
(probar "con nil: tres equipos"
        (cuadro '(a b c))
        (crea-arbol 'partido
                    (crea-arbol 'partido (crea-hoja 'a) (crea-hoja 'c))
                    (crea-hoja 'b)))
(probar "con nil: primera ronda de ocho"
        (primera-ronda (cuadro '(a b c d e f g h)))
        '((a e) (c g) (b f) (d h)))
