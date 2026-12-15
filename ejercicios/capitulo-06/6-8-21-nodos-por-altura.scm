; fuentes: CA-ej-nodos-por-altura, CA-8.10, CA-8.11
; Demostrar:
;   A. por inducción estructural sobre el árbol binario a,
;      (cantidad-nodos a) ≤ 2^((altura a) + 1) − 1;
;   B. por inducción sobre h, desde −1, que el árbol completo de altura h
;      tiene exactamente 2^(h + 1) − 1 nodos.
; Después, escribir las fórmulas de las hojas y de los nodos, también para
; árboles m-arios.
;;; contexto
; Los árboles binarios de la sección 4.2, cantidad-nodos y altura (el
; vacío tiene altura -1), y el árbol de búsqueda de una lista, de la
; sección 4.3.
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

; firma: (arbol-de a) -> natural
(define (cantidad-nodos a)
  (if (arbol-vacio? a)
      0
      (+ 1
         (cantidad-nodos (arbol-izq a))
         (cantidad-nodos (arbol-der a)))))

; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a))
                (altura (arbol-der a))))))

; firma: numero (arbol-de numero) -> (arbol-de numero)
(define (insertado x a)
  (cond ((arbol-vacio? a) (crea-hoja x))
        ((= x (arbol-raiz a)) a)
        ((< x (arbol-raiz a))
         (crea-arbol (arbol-raiz a)
                     (insertado x (arbol-izq a))
                     (arbol-der a)))
        (else
         (crea-arbol (arbol-raiz a)
                     (arbol-izq a)
                     (insertado x (arbol-der a))))))

; firma: (lista-de numero) (arbol-de numero) -> (arbol-de numero)
(define (insertados lista a)
  (if (null? lista)
      a
      (insertados (cdr lista) (insertado (car lista) a))))

; firma: (lista-de numero) -> (arbol-de numero)
(define (lista->abb lista)
  (insertados lista arbol-vacio))

; arbol-completo-de-altura: el árbol completo de altura h, con x en cada
; nodo: todas las hojas a profundidad h, y cada nodo interno con dos
; hijos. Con h = -1, el vacío.
; firma: entero a -> (arbol-de a)
(define (arbol-completo-de-altura h x)
  (if (= h -1)
      arbol-vacio
      (crea-arbol x
                  (arbol-completo-de-altura (- h 1) x)
                  (arbol-completo-de-altura (- h 1) x))))

; Los testigos de las filas «escribir»: la altura h y la aridad m.
(define h 3)
(define m 3)

; vale-hasta?, del ejemplo 6-8-naturales, y listas-al-azar, del ejemplo
; 6-8-listas, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))

; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))
;;; clasificar
; A, paso: a no vacío, con raíz r e hijos i y d, y una hipótesis
; inductiva por cada hijo:
;   (cantidad-nodos i) ≤ 2^((altura i) + 1) − 1 y
;   (cantidad-nodos d) ≤ 2^((altura d) + 1) − 1.
; Elegir lo que justifica cada igualdad o desigualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cantidad-nodos, definición de altura, definición de arbol-completo-de-altura, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cantidad-nodos a) = (+ 1 (cantidad-nodos i) (cantidad-nodos d))"     ; ⇒ definición de cantidad-nodos
; La segunda rama del if: la raíz más los nodos de los dos hijos.
"(+ 1 (cantidad-nodos i) (cantidad-nodos d)) ≤ 1 + (2^((altura i) + 1) − 1) + (2^((altura d) + 1) − 1)" ; ⇒ hipótesis inductiva
; Las dos hipótesis, una por hijo.
"(altura a) = (+ 1 (altura i) (altura d))"                                ; ⇒ no vale
; La altura es uno más que la del hijo más alto, no que la suma: con dos hojas como hijos, la altura es 1, y la suma daría 1 + 0 + 0 = 1 por casualidad; con dos hijos de altura 1, 2 y no 3.
"1 + (2^((altura i) + 1) − 1) + (2^((altura d) + 1) − 1) ≤ 1 + (2^(altura a) − 1) + (2^(altura a) − 1)" ; ⇒ definición de altura
; Por la definición, (altura a) es 1 más que el máximo de las alturas de los hijos: cada hijo tiene altura menor o igual que (altura a) − 1, y 2 elevado a algo más chico es más chico.
"1 + (2^(altura a) − 1) + (2^(altura a) − 1) = 2^((altura a) + 1) − 1"   ; ⇒ aritmética
; 1 − 1 − 1 = −1, y dos veces 2^(altura a) es 2^((altura a) + 1).
;;; clasificar
; B, paso: h mayor o igual que 0, y la hipótesis inductiva para h − 1,
;   (cantidad-nodos (arbol-completo-de-altura (- h 1) x)) = 2^h − 1.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cantidad-nodos, definición de altura, definición de arbol-completo-de-altura, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cantidad-nodos (arbol-completo-de-altura h x)) = (cantidad-nodos (crea-arbol x (arbol-completo-de-altura (- h 1) x) (arbol-completo-de-altura (- h 1) x)))" ; ⇒ definición de arbol-completo-de-altura
; La segunda rama del if, porque h no es -1.
"(cantidad-nodos (crea-arbol x (arbol-completo-de-altura (- h 1) x) (arbol-completo-de-altura (- h 1) x))) = (+ 1 (cantidad-nodos (arbol-completo-de-altura (- h 1) x)) (cantidad-nodos (arbol-completo-de-altura (- h 1) x)))" ; ⇒ definición de cantidad-nodos
; La segunda rama del if de cantidad-nodos; los selectores devuelven las partes con que se armó el árbol.
"(+ 1 (cantidad-nodos (arbol-completo-de-altura (- h 1) x)) (cantidad-nodos (arbol-completo-de-altura (- h 1) x))) = 1 + (2^h − 1) + (2^h − 1)" ; ⇒ hipótesis inductiva
; La misma hipótesis, usada dos veces: los dos hijos son el mismo árbol completo de altura h − 1.
"1 + (2^h − 1) + (2^h − 1) = 2^(h + 1) − 2"                               ; ⇒ no vale
; Se olvidó la raíz: 1 + 2^h − 1 + 2^h − 1 es 2^(h + 1) − 1. Con h = 3, 15 y no 14.
"1 + (2^h − 1) + (2^h − 1) = 2^(h + 1) − 1"                               ; ⇒ aritmética
; Dos veces 2^h, y 1 − 1 − 1 = −1.
;;; escribir
; Con los testigos del contexto: h = 3 y m = 3.
; ? La cantidad de hojas del árbol binario completo de altura h, escrita
;   con expt.
(expt 2 h)
; Cada nivel duplica las hojas del anterior: 2³ = 8. Es el máximo de hojas de un árbol binario de altura h.
; ? La recurrencia de CA, nodos(h) = hojas(h) + nodos(h − 1): la cantidad
;   de nodos del completo de altura h, como las hojas de altura h más la
;   fórmula de B para h − 1.
(+ (expt 2 h) (- (expt 2 h) 1))
; 8 + 7 = 15 = 2⁴ − 1: un árbol completo es sus hojas más el completo de una altura menos.
; ? La cantidad máxima de hojas de un árbol m-ario de altura h.
(expt m h)
; Cada nivel multiplica por m: 3³ = 27.
; ? La cantidad máxima de nodos de un árbol m-ario de altura h, escrita
;   con expt y una división.
(/ (- (expt m (+ h 1)) 1) (- m 1))
; La suma de las potencias de m de 0 a h, que el ejercicio 6-8-15 demostró igual a (m^(h + 1) − 1)/(m − 1): (81 − 1)/2 = 40. Con m = 2 es la fórmula de B, 2^(h + 1) − 1.
;;; predecir
; A, en 200 árboles de búsqueda armados con listas al azar, y B, en las
; alturas de -1 a 10.
(define arboles (map lista->abb (listas-al-azar 200 21)))
(not (memv #f (map (lambda (a) (<= (cantidad-nodos a) (- (expt 2 (+ (altura a) 1)) 1))) arboles))) ; ⇒ #t
; Ningún árbol tiene más nodos que la cota; los que la alcanzan son completos. Doscientos árboles no son todos.
(vale-hasta? (lambda (k) (= (cantidad-nodos (arbol-completo-de-altura (- k 1) 'x)) (- (expt 2 k) 1))) 11) ; ⇒ #t
; Con k = h + 1, de 0 a 11: las alturas de -1 a 10. La de 10 tiene 2047 nodos.
