; fuentes: TSPL-12.4-ej1, TSPL-12.4.1, TSPL-12.4.5
;;; propuesto
; Un árbol de búsqueda de entradas (palabra . cuenta), ordenado por la
; palabra con string<?, cuenta cuántas veces aparece cada palabra.
; A. contada: el árbol a con la palabra contada una vez más; si no
;    estaba, entra con cuenta 1. Devuelve un árbol nuevo.
; B. cuentas: la lista de las entradas de una lista de palabras, en
;    orden alfabético. Las palabras se insertan en el orden de la lista:
;    la primera queda en la raíz.
; C. contada-sin-mayusculas y cuentas-sin-mayusculas: lo mismo, pero
;    "Sol" y "sol" son la misma palabra; la entrada conserva la forma
;    en que apareció la primera vez.
; (cuentas '("la" "casa" "de" "la" "abuela"))
; ⇒ (("abuela" . 1) ("casa" . 1) ("de" . 1) ("la" . 2))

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

; firma: cadena natural -> entrada
(define (crea-entrada palabra cuenta)
  (cons palabra cuenta))

; firma: entrada -> cadena
(define (entrada-palabra e)
  (car e))

; firma: entrada -> natural
(define (entrada-cuenta e)
  (cdr e))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; firma: cadena (arbol-de entrada) -> (arbol-de entrada)
(define (contada palabra a)
  ...)

; firma: (lista-de cadena) -> (lista-de entrada)
(define (cuentas palabras)
  ...)

; firma: cadena (arbol-de entrada) -> (arbol-de entrada)
(define (contada-sin-mayusculas palabra a)
  ...)

; firma: (lista-de cadena) -> (lista-de entrada)
(define (cuentas-sin-mayusculas palabras)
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

; firma: cadena natural -> entrada
(define (crea-entrada palabra cuenta)
  (cons palabra cuenta))

; firma: entrada -> cadena
(define (entrada-palabra e)
  (car e))

; firma: entrada -> natural
(define (entrada-cuenta e)
  (cdr e))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; firma: cadena (arbol-de entrada) -> (arbol-de entrada)
(define (contada palabra a)
  (cond ((arbol-vacio? a) (crea-hoja (crea-entrada palabra 1)))
        ((string=? palabra (entrada-palabra (arbol-raiz a)))
         (crea-arbol (crea-entrada (entrada-palabra (arbol-raiz a))
                                   (+ 1 (entrada-cuenta (arbol-raiz a))))
                     (arbol-izq a)
                     (arbol-der a)))
        ((string<? palabra (entrada-palabra (arbol-raiz a)))
         (crea-arbol (arbol-raiz a)
                     (contada palabra (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (contada palabra (arbol-der a))))))

; El árbol a con las palabras de la lista contadas, en orden.
; firma: (lista-de cadena) (arbol-de entrada) -> (arbol-de entrada)
(define (contadas palabras a)
  (if (null? palabras)
      a
      (contadas (cdr palabras) (contada (car palabras) a))))

; firma: (lista-de cadena) -> (lista-de entrada)
(define (cuentas palabras)
  (inorden (contadas palabras arbol-vacio)))

; firma: cadena (arbol-de entrada) -> (arbol-de entrada)
(define (contada-sin-mayusculas palabra a)
  (cond ((arbol-vacio? a) (crea-hoja (crea-entrada palabra 1)))
        ((string-ci=? palabra (entrada-palabra (arbol-raiz a)))
         (crea-arbol (crea-entrada (entrada-palabra (arbol-raiz a))
                                   (+ 1 (entrada-cuenta (arbol-raiz a))))
                     (arbol-izq a)
                     (arbol-der a)))
        ((string-ci<? palabra (entrada-palabra (arbol-raiz a)))
         (crea-arbol (arbol-raiz a)
                     (contada-sin-mayusculas palabra (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (contada-sin-mayusculas palabra (arbol-der a))))))

; firma: (lista-de cadena) (arbol-de entrada) -> (arbol-de entrada)
(define (contadas-sin-mayusculas palabras a)
  (if (null? palabras)
      a
      (contadas-sin-mayusculas (cdr palabras)
                               (contada-sin-mayusculas (car palabras) a))))

; firma: (lista-de cadena) -> (lista-de entrada)
(define (cuentas-sin-mayusculas palabras)
  (inorden (contadas-sin-mayusculas palabras arbol-vacio)))
;;; alternativa con-comparacion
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

; firma: cadena natural -> entrada
(define (crea-entrada palabra cuenta)
  (cons palabra cuenta))

; firma: entrada -> cadena
(define (entrada-palabra e)
  (car e))

; firma: entrada -> natural
(define (entrada-cuenta e)
  (cdr e))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; La entrada e con una aparición más.
; firma: entrada -> entrada
(define (incrementada e)
  (crea-entrada (entrada-palabra e) (+ 1 (entrada-cuenta e))))

; Dónde va una palabra respecto de otra: uno de los símbolos <, = o >.
; Las dos comparaciones son lo único que distingue las dos versiones.
; firma: cadena cadena -> simbolo
(define (comparacion p q)
  (cond ((string=? p q) '=)
        ((string<? p q) '<)
        (else '>)))

; firma: cadena cadena -> simbolo
(define (comparacion-sin-mayusculas p q)
  (cond ((string-ci=? p q) '=)
        ((string-ci<? p q) '<)
        (else '>)))

; firma: cadena (arbol-de entrada) -> (arbol-de entrada)
(define (contada palabra a)
  (if (arbol-vacio? a)
      (crea-hoja (crea-entrada palabra 1))
      (case (comparacion palabra (entrada-palabra (arbol-raiz a)))
        ((=) (crea-arbol (incrementada (arbol-raiz a)) (arbol-izq a) (arbol-der a)))
        ((<) (crea-arbol (arbol-raiz a) (contada palabra (arbol-izq a)) (arbol-der a)))
        (else (crea-arbol (arbol-raiz a) (arbol-izq a) (contada palabra (arbol-der a)))))))

; La misma función, con la otra comparación.
; firma: cadena (arbol-de entrada) -> (arbol-de entrada)
(define (contada-sin-mayusculas palabra a)
  (if (arbol-vacio? a)
      (crea-hoja (crea-entrada palabra 1))
      (case (comparacion-sin-mayusculas palabra (entrada-palabra (arbol-raiz a)))
        ((=) (crea-arbol (incrementada (arbol-raiz a)) (arbol-izq a) (arbol-der a)))
        ((<) (crea-arbol (arbol-raiz a)
                         (contada-sin-mayusculas palabra (arbol-izq a))
                         (arbol-der a)))
        (else (crea-arbol (arbol-raiz a)
                          (arbol-izq a)
                          (contada-sin-mayusculas palabra (arbol-der a)))))))

; firma: (lista-de cadena) (arbol-de entrada) -> (arbol-de entrada)
(define (contadas palabras a)
  (if (null? palabras)
      a
      (contadas (cdr palabras) (contada (car palabras) a))))

; firma: (lista-de cadena) (arbol-de entrada) -> (arbol-de entrada)
(define (contadas-sin-mayusculas palabras a)
  (if (null? palabras)
      a
      (contadas-sin-mayusculas (cdr palabras)
                               (contada-sin-mayusculas (car palabras) a))))

; firma: (lista-de cadena) -> (lista-de entrada)
(define (cuentas palabras)
  (inorden (contadas palabras arbol-vacio)))

; firma: (lista-de cadena) -> (lista-de entrada)
(define (cuentas-sin-mayusculas palabras)
  (inorden (contadas-sin-mayusculas palabras arbol-vacio)))
;;; pruebas
(probar "A: la primera palabra en un árbol vacío"
        (contada "sol" arbol-vacio)
        (crea-hoja (crea-entrada "sol" 1)))
(probar "A: una palabra que ya está suma uno, en el mismo lugar"
        (contada "sol" (crea-arbol (crea-entrada "sol" 2)
                                   (crea-hoja (crea-entrada "luna" 1))
                                   arbol-vacio))
        (crea-arbol (crea-entrada "sol" 3)
                    (crea-hoja (crea-entrada "luna" 1))
                    arbol-vacio))
(probar "A: una palabra nueva baja a su lugar"
        (contada "tierra" (crea-arbol (crea-entrada "sol" 2)
                                      (crea-hoja (crea-entrada "luna" 1))
                                      arbol-vacio))
        (crea-arbol (crea-entrada "sol" 2)
                    (crea-hoja (crea-entrada "luna" 1))
                    (crea-hoja (crea-entrada "tierra" 1))))
(probar "B: una frase"
        (cuentas '("la" "casa" "de" "la" "abuela"))
        '(("abuela" . 1) ("casa" . 1) ("de" . 1) ("la" . 2)))
(probar "B: ninguna palabra"
        (cuentas '())
        '())
(probar "B: una palabra repetida muchas veces"
        (cuentas '("b" "a" "b" "b"))
        '(("a" . 1) ("b" . 3)))
(probar "B: con mayúsculas distintas son palabras distintas"
        (cuentas '("Sol" "sol" "luna"))
        '(("Sol" . 1) ("luna" . 1) ("sol" . 1)))
(probar "C: sin distinguir mayúsculas, con la forma de la primera vez"
        (cuentas-sin-mayusculas '("Sol" "sol" "luna" "SOL"))
        '(("luna" . 1) ("Sol" . 3)))
(probar "C: el orden tampoco distingue mayúsculas"
        (cuentas-sin-mayusculas '("b" "A" "c" "B"))
        '(("A" . 1) ("b" . 2) ("c" . 1)))
(probar "C: contada-sin-mayusculas sobre un árbol"
        (contada-sin-mayusculas "LUNA" (crea-hoja (crea-entrada "luna" 4)))
        (crea-hoja (crea-entrada "luna" 5)))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: una frase"
        (cuentas '("el" "mar" "y" "el" "cielo"))
        '(("cielo" . 1) ("el" . 2) ("mar" . 1) ("y" . 1)))
(probar "con nil: la primera palabra en un árbol vacío"
        (contada "sol" arbol-vacio)
        '(("sol" . 1) nil nil))
