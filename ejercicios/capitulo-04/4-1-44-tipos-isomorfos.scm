; fuentes: ML-5.13, ML-5.14, ML-5.16, ML-5.17, DP-3.1-1, DP-3.1-2, MIC-9.5
;;; propuesto
; Parte A. La luz de un semáforo es un tipo enumerado: uno de los
; símbolos verde, amarillo o rojo.
; - color-de-semaforo?: si x es uno de esos tres símbolos (#t o #f);
; - luz-siguiente: la luz que se prende después (verde, amarillo, rojo
;   y otra vez verde), con un case que tenga una cláusula por color.
; Ya están escritos, con la convención de la sección 4.1:
; - el producto: un par (a b), con crea-par, primero y segundo;
; - la suma: (izquierda v) o (derecha v), con crea-izquierda,
;   crea-derecha, izquierda?, derecha? y suma-valor;
; - el tipo 1, que tiene un solo valor: unidad, la lista vacía.
; Dos tipos son isomorfos si hay una función de ida y otra de vuelta que
; se deshacen una a la otra. Escribir, para cada pareja de tipos:
; Parte B. El tipo 2 = 1 + 1 y los booleanos: booleano-de-dos, que manda
; la izquierda a #t, y dos-de-booleano, su inversa.
; Parte C. T x (U + V) y (T x U) + (T x V): distribuido, que pasa del
; primero al segundo, y factorizado, que vuelve.
; Parte D. T y T x 1: con-unidad, que agrega la unidad como segundo
; componente, y sin-unidad, que la quita.
; (luz-siguiente 'rojo) ; ⇒ verde
; (dos-de-booleano #f) ; ⇒ (derecha ())
; (distribuido (crea-par 'x (crea-izquierda 1))) ; ⇒ (izquierda (x 1))
; (con-unidad 7) ; ⇒ (7 ())

; firma: a b -> (par-de a b)
(define (crea-par a b)
  (list a b))

; firma: (par-de a b) -> a
(define (primero p)
  (car p))

; firma: (par-de a b) -> b
(define (segundo p)
  (cadr p))

; firma: a -> (suma-de a b)
(define (crea-izquierda v)
  (list 'izquierda v))

; firma: b -> (suma-de a b)
(define (crea-derecha v)
  (list 'derecha v))

; firma: (suma-de a b) -> booleano
(define (izquierda? s)
  (eq? (car s) 'izquierda))

; firma: (suma-de a b) -> booleano
(define (derecha? s)
  (eq? (car s) 'derecha))

; suma-valor: el valor de una suma, de cualquiera de los dos lados.
; firma: (suma-de a b) -> a o b
(define (suma-valor s)
  (cadr s))

; firma: unidad
(define unidad '())

; firma: a -> booleano
(define (color-de-semaforo? x)
  ...)

; firma: luz -> luz
(define (luz-siguiente c)
  ...)

; firma: dos -> booleano
(define (booleano-de-dos d)
  ...)

; firma: booleano -> dos
(define (dos-de-booleano b)
  ...)

; firma: (par-de t (suma-de u v)) -> (suma-de (par-de t u) (par-de t v))
(define (distribuido p)
  ...)

; firma: (suma-de (par-de t u) (par-de t v)) -> (par-de t (suma-de u v))
(define (factorizado s)
  ...)

; firma: t -> (par-de t unidad)
(define (con-unidad x)
  ...)

; firma: (par-de t unidad) -> t
(define (sin-unidad p)
  ...)
;;; solucion
; firma: a b -> (par-de a b)
(define (crea-par a b)
  (list a b))

; firma: (par-de a b) -> a
(define (primero p)
  (car p))

; firma: (par-de a b) -> b
(define (segundo p)
  (cadr p))

; firma: a -> (suma-de a b)
(define (crea-izquierda v)
  (list 'izquierda v))

; firma: b -> (suma-de a b)
(define (crea-derecha v)
  (list 'derecha v))

; firma: (suma-de a b) -> booleano
(define (izquierda? s)
  (eq? (car s) 'izquierda))

; firma: (suma-de a b) -> booleano
(define (derecha? s)
  (eq? (car s) 'derecha))

; firma: (suma-de a b) -> a o b
(define (suma-valor s)
  (cadr s))

; firma: unidad
(define unidad '())

; Parte A. Una pregunta por valor del tipo.
; firma: a -> booleano
(define (color-de-semaforo? x)
  (or (eq? x 'verde) (eq? x 'amarillo) (eq? x 'rojo)))

; firma: luz -> luz
(define (luz-siguiente c)
  (case c
    ((verde) 'amarillo)
    ((amarillo) 'rojo)
    ((rojo) 'verde)))

; Parte B. Una cláusula por variante de 1 + 1.
; firma: dos -> booleano
(define (booleano-de-dos d)
  (if (izquierda? d) #t #f))

; firma: booleano -> dos
(define (dos-de-booleano b)
  (if b
      (crea-izquierda unidad)
      (crea-derecha unidad)))

; Parte C. La variante de la suma del segundo componente decide la
; variante del resultado; el primer componente va a los dos lados.
; firma: (par-de t (suma-de u v)) -> (suma-de (par-de t u) (par-de t v))
(define (distribuido p)
  (let ((x (primero p))
        (s (segundo p)))
    (if (izquierda? s)
        (crea-izquierda (crea-par x (suma-valor s)))
        (crea-derecha (crea-par x (suma-valor s))))))

; firma: (suma-de (par-de t u) (par-de t v)) -> (par-de t (suma-de u v))
(define (factorizado s)
  (let ((p (suma-valor s)))
    (crea-par (primero p)
              (if (izquierda? s)
                  (crea-izquierda (segundo p))
                  (crea-derecha (segundo p))))))

; Parte D. El segundo componente de un par de T x 1 no dice nada: es
; siempre la unidad.
; firma: t -> (par-de t unidad)
(define (con-unidad x)
  (crea-par x unidad))

; firma: (par-de t unidad) -> t
(define (sin-unidad p)
  (primero p))
;;; alternativa con-memq
; firma: a b -> (par-de a b)
(define (crea-par a b)
  (list a b))

; firma: (par-de a b) -> a
(define (primero p)
  (car p))

; firma: (par-de a b) -> b
(define (segundo p)
  (cadr p))

; firma: a -> (suma-de a b)
(define (crea-izquierda v)
  (list 'izquierda v))

; firma: b -> (suma-de a b)
(define (crea-derecha v)
  (list 'derecha v))

; firma: (suma-de a b) -> booleano
(define (izquierda? s)
  (eq? (car s) 'izquierda))

; firma: (suma-de a b) -> booleano
(define (derecha? s)
  (eq? (car s) 'derecha))

; firma: (suma-de a b) -> a o b
(define (suma-valor s)
  (cadr s))

; firma: unidad
(define unidad '())

; Parte A. memq devuelve la cola que empieza en x, o #f; el if la pasa a
; un booleano.
; firma: a -> booleano
(define (color-de-semaforo? x)
  (if (memq x '(verde amarillo rojo)) #t #f))

; firma: luz -> luz
(define (luz-siguiente c)
  (case c
    ((verde) 'amarillo)
    ((amarillo) 'rojo)
    ((rojo) 'verde)))

; Parte B. izquierda? ya responde #t o #f: es la ida.
; firma: dos -> booleano
(define (booleano-de-dos d)
  (izquierda? d))

; firma: booleano -> dos
(define (dos-de-booleano b)
  (if b
      (crea-izquierda unidad)
      (crea-derecha unidad)))

; Parte C. La variante de la suma del segundo componente decide la
; variante del resultado; el primer componente va a los dos lados.
; firma: (par-de t (suma-de u v)) -> (suma-de (par-de t u) (par-de t v))
(define (distribuido p)
  (let ((x (primero p))
        (s (segundo p)))
    (if (izquierda? s)
        (crea-izquierda (crea-par x (suma-valor s)))
        (crea-derecha (crea-par x (suma-valor s))))))

; firma: (suma-de (par-de t u) (par-de t v)) -> (par-de t (suma-de u v))
(define (factorizado s)
  (let ((p (suma-valor s)))
    (crea-par (primero p)
              (if (izquierda? s)
                  (crea-izquierda (segundo p))
                  (crea-derecha (segundo p))))))

; Parte D. El segundo componente de un par de T x 1 no dice nada: es
; siempre la unidad.
; firma: t -> (par-de t unidad)
(define (con-unidad x)
  (crea-par x unidad))

; firma: (par-de t unidad) -> t
(define (sin-unidad p)
  (primero p))
;;; pruebas
(probar "la luz después del verde" (luz-siguiente 'verde) 'amarillo)
(probar "la luz después del amarillo" (luz-siguiente 'amarillo) 'rojo)
(probar "la luz después del rojo" (luz-siguiente 'rojo) 'verde)
(probar "tres cambios vuelven al principio"
        (luz-siguiente (luz-siguiente (luz-siguiente 'amarillo)))
        'amarillo)
(probar "el rojo es un color de semáforo" (color-de-semaforo? 'rojo) #t)
(probar "el azul no es un color de semáforo" (color-de-semaforo? 'azul) #f)
(probar "una cadena no es un color de semáforo" (color-de-semaforo? "rojo") #f)
(probar "un número no es un color de semáforo" (color-de-semaforo? 3) #f)
(probar "la siguiente es una luz" (color-de-semaforo? (luz-siguiente 'verde)) #t)

(probar "2: el verdadero" (dos-de-booleano #t) (crea-izquierda unidad))
(probar "2: el falso" (dos-de-booleano #f) (crea-derecha unidad))
(probar "2: la izquierda" (booleano-de-dos (crea-izquierda unidad)) #t)
(probar "2: la derecha" (booleano-de-dos (crea-derecha unidad)) #f)
(probar "2: ida y vuelta desde los booleanos"
        (list (booleano-de-dos (dos-de-booleano #t)) (booleano-de-dos (dos-de-booleano #f)))
        '(#t #f))
(probar "2: ida y vuelta desde 1 + 1"
        (list (dos-de-booleano (booleano-de-dos (crea-izquierda unidad)))
              (dos-de-booleano (booleano-de-dos (crea-derecha unidad))))
        (list (crea-izquierda unidad) (crea-derecha unidad)))

(define con-izquierda (crea-par 'tarde (crea-izquierda 15)))
(define con-derecha (crea-par 'noche (crea-derecha "veintiuno")))

(probar "T x (U + V): a la izquierda"
        (distribuido con-izquierda)
        (crea-izquierda (crea-par 'tarde 15)))
(probar "T x (U + V): a la derecha"
        (distribuido con-derecha)
        (crea-derecha (crea-par 'noche "veintiuno")))
(probar "T x (U + V): factorizado a la izquierda"
        (factorizado (crea-izquierda (crea-par 'tarde 15)))
        con-izquierda)
(probar "T x (U + V): factorizado a la derecha"
        (factorizado (crea-derecha (crea-par 'noche "veintiuno")))
        con-derecha)
(probar "T x (U + V): ida y vuelta"
        (list (factorizado (distribuido con-izquierda)) (factorizado (distribuido con-derecha)))
        (list con-izquierda con-derecha))
(probar "T x (U + V): vuelta e ida"
        (distribuido (factorizado (crea-derecha (crea-par '(1 2) 'b))))
        (crea-derecha (crea-par '(1 2) 'b)))

(probar "T x 1: con la unidad" (con-unidad 7) (crea-par 7 unidad))
(probar "T x 1: sin la unidad" (sin-unidad (crea-par 'rojo unidad)) 'rojo)
(probar "T x 1: ida y vuelta"
        (list (sin-unidad (con-unidad 7)) (sin-unidad (con-unidad '(a b))))
        '(7 (a b)))
(probar "T x 1: vuelta e ida" (con-unidad (sin-unidad (crea-par "sol" unidad))) (crea-par "sol" unidad))
;;; contexto
; firma: a -> (suma-de a b)
(define (crea-izquierda v)
  (list 'izquierda v))

; firma: b -> (suma-de a b)
(define (crea-derecha v)
  (list 'derecha v))

; firma: unidad
(define unidad '())
;;; predecir
(eq? 'rojo 'rojo)                              ; ⇒ #t
; Un valor de un tipo enumerado es igual a sí mismo.
(eq? 'rojo 'verde)                             ; ⇒ #f
; Y distinto de los demás valores del tipo.
(crea-derecha unidad)                          ; ⇒ (derecha ())
; El valor de 1 + 1 que corresponde a #f: una lista con la etiqueta y la unidad.
(if (crea-derecha unidad) 'pasa 'frena)        ; ⇒ pasa
; Para if, todo lo que no es #f es verdadero, también ese valor.
(not (crea-derecha unidad))                    ; ⇒ #f
(equal? (crea-izquierda unidad) (crea-izquierda unidad)) ; ⇒ #t
; Dos valores construidos igual son iguales para equal?, que compara su contenido.
(eq? (crea-izquierda unidad) (crea-izquierda unidad)) ; ⇒ #f
; Pero no son el mismo par: list arma pares nuevos en cada llamada.
