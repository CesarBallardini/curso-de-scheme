; fuentes: PRE-4.3.2
;;; propuesto
; Otra representación de un árbol binario, sin árbol vacío: un árbol es
; una hoja, que es el valor mismo, o un nodo, la lista de tres
; (valor izq der). Los constructores, los selectores y es-hoja? ya
; están escritos; en las firmas, (arbol-h a) es un árbol de esta clase
; con valores de tipo a. Usando solo esos nombres, escribir:
; - aparece?: si un valor aparece en el árbol, en una hoja o en un nodo;
; - suma-total: la suma de todos los valores de un árbol de números;
; - valor-maximo: el mayor valor de un árbol de números.
; (aparece? 3 ejemplo)           ; ⇒ #t
; (suma-total ejemplo)           ; ⇒ 25
; (valor-maximo ejemplo)         ; ⇒ 11

; firma: a (arbol-h a) (arbol-h a) -> (arbol-h a)
(define (crea-nodo v i d)
  (list v i d))

; firma: (arbol-h a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-h a) -> (arbol-h a)
(define (nodo-izq a)
  (cadr a))

; firma: (arbol-h a) -> (arbol-h a)
(define (nodo-der a)
  (caddr a))

; Una hoja es el valor mismo.
; firma: a -> (arbol-h a)
(define (crea-hoja-valor x)
  x)

; firma: (arbol-h a) -> a
(define (hoja-valor h)
  h)

; Si el árbol es una hoja: todo lo que no es un nodo, una lista de tres.
; firma: (arbol-h a) -> booleano
(define (es-hoja? a)
  (not (pair? a)))

(define ejemplo
  (crea-nodo 5
             (crea-nodo 8 (crea-hoja-valor 3) (crea-hoja-valor -2))
             (crea-hoja-valor 11)))

; firma: a (arbol-h a) -> booleano
(define (aparece? x a)
  ...)

; firma: (arbol-h numero) -> numero
(define (suma-total a)
  ...)

; firma: (arbol-h numero) -> numero
(define (valor-maximo a)
  ...)
;;; solucion
; firma: a (arbol-h a) (arbol-h a) -> (arbol-h a)
(define (crea-nodo v i d)
  (list v i d))

; firma: (arbol-h a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-h a) -> (arbol-h a)
(define (nodo-izq a)
  (cadr a))

; firma: (arbol-h a) -> (arbol-h a)
(define (nodo-der a)
  (caddr a))

; Una hoja es el valor mismo.
; firma: a -> (arbol-h a)
(define (crea-hoja-valor x)
  x)

; firma: (arbol-h a) -> a
(define (hoja-valor h)
  h)

; Si el árbol es una hoja: todo lo que no es un nodo, una lista de tres.
; firma: (arbol-h a) -> booleano
(define (es-hoja? a)
  (not (pair? a)))

(define ejemplo
  (crea-nodo 5
             (crea-nodo 8 (crea-hoja-valor 3) (crea-hoja-valor -2))
             (crea-hoja-valor 11)))

; firma: a (arbol-h a) -> booleano
(define (aparece? x a)
  (if (es-hoja? a)
      (equal? x (hoja-valor a))
      (or (equal? x (nodo-valor a))
          (aparece? x (nodo-izq a))
          (aparece? x (nodo-der a)))))

; firma: (arbol-h numero) -> numero
(define (suma-total a)
  (if (es-hoja? a)
      (hoja-valor a)
      (+ (nodo-valor a)
         (suma-total (nodo-izq a))
         (suma-total (nodo-der a)))))

; firma: (arbol-h numero) -> numero
(define (valor-maximo a)
  (if (es-hoja? a)
      (hoja-valor a)
      (max (nodo-valor a)
           (valor-maximo (nodo-izq a))
           (valor-maximo (nodo-der a)))))
;;; alternativa con-acumulador
; firma: a (arbol-h a) (arbol-h a) -> (arbol-h a)
(define (crea-nodo v i d)
  (list v i d))

; firma: (arbol-h a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-h a) -> (arbol-h a)
(define (nodo-izq a)
  (cadr a))

; firma: (arbol-h a) -> (arbol-h a)
(define (nodo-der a)
  (caddr a))

; Una hoja es el valor mismo.
; firma: a -> (arbol-h a)
(define (crea-hoja-valor x)
  x)

; firma: (arbol-h a) -> a
(define (hoja-valor h)
  h)

; Si el árbol es una hoja: todo lo que no es un nodo, una lista de tres.
; firma: (arbol-h a) -> booleano
(define (es-hoja? a)
  (not (pair? a)))

(define ejemplo
  (crea-nodo 5
             (crea-nodo 8 (crea-hoja-valor 3) (crea-hoja-valor -2))
             (crea-hoja-valor 11)))

; firma: a (arbol-h a) -> booleano
(define (aparece? x a)
  (if (es-hoja? a)
      (equal? x (hoja-valor a))
      (or (equal? x (nodo-valor a))
          (aparece? x (nodo-izq a))
          (aparece? x (nodo-der a)))))

; La suma del árbol más lo ya sumado.
; firma: (arbol-h numero) numero -> numero
(define (suma-sobre a sumado)
  (if (es-hoja? a)
      (+ sumado (hoja-valor a))
      (suma-sobre (nodo-der a)
                  (suma-sobre (nodo-izq a)
                              (+ sumado (nodo-valor a))))))

; firma: (arbol-h numero) -> numero
(define (suma-total a)
  (suma-sobre a 0))

; El mayor entre los valores del árbol y el mayor visto hasta ahora.
; firma: (arbol-h numero) numero -> numero
(define (maximo-sobre a mayor)
  (if (es-hoja? a)
      (max mayor (hoja-valor a))
      (maximo-sobre (nodo-der a)
                    (maximo-sobre (nodo-izq a)
                                  (max mayor (nodo-valor a))))))

; No hace falta un valor inicial que sea menor que todos: el primero
; visto es el de la raíz.
; firma: (arbol-h numero) -> numero
(define (valor-maximo a)
  (if (es-hoja? a)
      (hoja-valor a)
      (maximo-sobre a (nodo-valor a))))
;;; pruebas
(define ejemplo
  (crea-nodo 5
             (crea-nodo 8 (crea-hoja-valor 3) (crea-hoja-valor -2))
             (crea-hoja-valor 11)))
(define negativos
  (crea-nodo -7 (crea-hoja-valor -3) (crea-hoja-valor -9)))
(probar "aparece: en una hoja"
        (aparece? 3 ejemplo) #t)
(probar "aparece: en un nodo que no es la raíz"
        (aparece? 8 ejemplo) #t)
(probar "aparece: en la raíz"
        (aparece? 5 ejemplo) #t)
(probar "aparece: no está"
        (aparece? 4 ejemplo) #f)
(probar "aparece: un árbol que es una hoja sola"
        (list (aparece? 6 (crea-hoja-valor 6)) (aparece? 7 (crea-hoja-valor 6)))
        '(#t #f))
(probar "aparece: con símbolos"
        (aparece? 'b (crea-nodo 'a (crea-hoja-valor 'b) (crea-hoja-valor 'c)))
        #t)
(probar "suma: una hoja sola"
        (suma-total (crea-hoja-valor 6)) 6)
(probar "suma: el ejemplo"
        (suma-total ejemplo) 25)
(probar "suma: con negativos"
        (suma-total negativos) -19)
(probar "suma: racionales exactos"
        (suma-total (crea-nodo 1/2 (crea-hoja-valor 1/3) (crea-hoja-valor 1/6)))
        1)
(probar "máximo: una hoja sola"
        (valor-maximo (crea-hoja-valor 6)) 6)
(probar "máximo: en una hoja"
        (valor-maximo ejemplo) 11)
(probar "máximo: en la raíz"
        (valor-maximo (crea-nodo 20 ejemplo (crea-hoja-valor 1))) 20)
(probar "máximo: todos negativos"
        (valor-maximo negativos) -3)
(define (crea-hoja-valor x)
  (list 'hoja x))
(define (hoja-valor h)
  (cadr h))
(define (es-hoja? a)
  (eq? (car a) 'hoja))
(define ejemplo
  (crea-nodo 5
             (crea-nodo 8 (crea-hoja-valor 3) (crea-hoja-valor -2))
             (crea-hoja-valor 11)))
(probar "con hojas etiquetadas: el árbol se escribe distinto"
        ejemplo
        '(5 (8 (hoja 3) (hoja -2)) (hoja 11)))
(probar "con hojas etiquetadas: aparece"
        (list (aparece? 3 ejemplo) (aparece? 4 ejemplo))
        '(#t #f))
(probar "con hojas etiquetadas: suma y máximo"
        (list (suma-total ejemplo) (valor-maximo ejemplo))
        '(25 11))
