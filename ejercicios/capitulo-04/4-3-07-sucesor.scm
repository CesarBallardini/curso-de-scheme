; fuentes: CA-8.30
;;; propuesto
; El sucesor de x en un árbol de búsqueda es el menor de sus valores que
; es mayor que x; x no tiene por qué estar en el árbol. Si ningún valor
; es mayor que x, sucesor devuelve defecto. Completar los tres huecos.
; En el árbol (8 (3 () ()) (12 () ())):
; (sucesor 5 arbol 'ninguno)    ; ⇒ 8
; (sucesor 12 arbol 'ninguno)   ; ⇒ ninguno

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

; firma: numero (arbol-de numero) a -> numero o a
(define (sucesor x a defecto)
  (cond ((arbol-vacio? a) ...)
        ((> (arbol-raiz a) x)
         (sucesor x (arbol-izq a) ...))
        (else
         (sucesor x ... defecto))))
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

; Si la raíz es mayor que x, es un candidato: el sucesor es ella o uno
; menor, en el izquierdo. Si no, el sucesor está en el derecho o no hay.
; firma: numero (arbol-de numero) a -> numero o a
(define (sucesor x a defecto)
  (cond ((arbol-vacio? a) defecto)
        ((> (arbol-raiz a) x)
         (sucesor x (arbol-izq a) (arbol-raiz a)))
        (else
         (sucesor x (arbol-der a) defecto))))
;;; alternativa por-el-inorden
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

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; El primer elemento de una lista ordenada que es mayor que x, o defecto.
; firma: (lista-de numero) numero a -> numero o a
(define (primero-mayor lista x defecto)
  (cond ((null? lista) defecto)
        ((> (car lista) x) (car lista))
        (else (primero-mayor (cdr lista) x defecto))))

; Recorre el árbol entero, aunque el sucesor esté cerca de la raíz.
; firma: numero (arbol-de numero) a -> numero o a
(define (sucesor x a defecto)
  (primero-mayor (inorden a) x defecto))
;;; pruebas
(define (abb)
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 12 (crea-hoja 10) (crea-hoja 15))))
(probar "el sucesor de una hoja es un antepasado" (sucesor 6 (abb) 'ninguno) 8)
(probar "un valor que no está" (sucesor 7 (abb) 'ninguno) 8)
(probar "el sucesor está más abajo, a la derecha" (sucesor 3 (abb) 'ninguno) 4)
(probar "el sucesor de la raíz" (sucesor 8 (abb) 'ninguno) 10)
(probar "menor que todos: el menor" (sucesor 0 (abb) 'ninguno) 1)
(probar "el mayor no tiene sucesor" (sucesor 15 (abb) 'ninguno) 'ninguno)
(probar "mayor que todos" (sucesor 100 (abb) -1) -1)
(probar "entre dos valores de la derecha" (sucesor 13 (abb) 'ninguno) 15)
(probar "el árbol vacío" (sucesor 5 arbol-vacio 0) 0)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: el sucesor de una hoja" (sucesor 4 (abb) 'ninguno) 6)
(probar "con nil: sin sucesor" (sucesor 20 (abb) 'ninguno) 'ninguno)
