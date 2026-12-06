; fuentes: UNAM-P3-E6, L12-ej6, UCO13-P5-E4..E5, TSPL-2.9.2, TSPL-2.9.3, CA-13.6
;;; propuesto
; Una pila guarda elementos uno encima del otro, y solo se ve el de
; arriba, la cima: el último que se apiló es el primero que sale. Aquí
; es el registro (pila elementos), con la cima primero en la lista; el
; constructor, el selector y pila-vacia ya están escritos. Apilar o
; desapilar no cambia la pila: da otra.
; Parte A. Escribir:
; - apilada: la pila con x encima;
; - desapilada: la pila sin la cima (de una pila no vacía);
; - cima: el elemento de arriba (de una pila no vacía);
; - pila-vacia?: si la pila no tiene elementos;
; - altura: cuántos elementos tiene;
; - elemento-en: el elemento i-ésimo desde la cima, que es el 0;
; - reemplazada: la pila con el elemento i-ésimo cambiado por x.
; Parte B. valor-del-mensaje recibe una pila, un mensaje (un símbolo) y
; la lista de sus argumentos, y responde con case:
;   vacia? o sin-elementos?  (pila-vacia? pila)
;   cima                     (cima pila)
;   altura                   (altura pila)
;   apilada, con x           (apilada x pila)
;   desapilada               (desapilada pila)
;   elemento, con i          (elemento-en pila i)
;   reemplazada, con i y x   (reemplazada pila i x)
; (cima (apilada 'b (apilada 'a pila-vacia))) ; ⇒ b
; (valor-del-mensaje (apilada 'a pila-vacia) 'apilada '(b)) ; ⇒ (pila (b a))

; firma: (lista-de a) -> (pila-de a)
(define (crea-pila elementos)
  (list 'pila elementos))

; firma: (pila-de a) -> (lista-de a)
(define (pila-elementos p)
  (cadr p))

; firma: (pila-de a)
(define pila-vacia (crea-pila '()))

; firma: a (pila-de a) -> (pila-de a)
(define (apilada x p)
  ...)

; firma: (pila-de a) -> (pila-de a)
(define (desapilada p)
  ...)

; firma: (pila-de a) -> a
(define (cima p)
  ...)

; firma: (pila-de a) -> booleano
(define (pila-vacia? p)
  ...)

; firma: (pila-de a) -> natural
(define (altura p)
  ...)

; firma: (pila-de a) natural -> a
(define (elemento-en p i)
  ...)

; firma: (pila-de a) natural a -> (pila-de a)
(define (reemplazada p i x)
  ...)

; firma: (pila-de a) simbolo (lista-de b) -> c
(define (valor-del-mensaje p mensaje argumentos)
  ...)
;;; solucion
; firma: (lista-de a) -> (pila-de a)
(define (crea-pila elementos)
  (list 'pila elementos))

; firma: (pila-de a) -> (lista-de a)
(define (pila-elementos p)
  (cadr p))

; firma: (pila-de a)
(define pila-vacia (crea-pila '()))

; Cada operación es la de una lista sobre los elementos, y las que
; devuelven una pila la arman con el constructor.
; firma: a (pila-de a) -> (pila-de a)
(define (apilada x p)
  (crea-pila (cons x (pila-elementos p))))

; firma: (pila-de a) -> (pila-de a)
(define (desapilada p)
  (crea-pila (cdr (pila-elementos p))))

; firma: (pila-de a) -> a
(define (cima p)
  (car (pila-elementos p)))

; firma: (pila-de a) -> booleano
(define (pila-vacia? p)
  (null? (pila-elementos p)))

; firma: (pila-de a) -> natural
(define (altura p)
  (length (pila-elementos p)))

; firma: (pila-de a) natural -> a
(define (elemento-en p i)
  (list-ref (pila-elementos p) i))

; lista-reemplazada: la lista con el elemento i-ésimo cambiado por x.
; firma: (lista-de a) natural a -> (lista-de a)
(define (lista-reemplazada l i x)
  (if (= i 0)
      (cons x (cdr l))
      (cons (car l) (lista-reemplazada (cdr l) (- i 1) x))))

; firma: (pila-de a) natural a -> (pila-de a)
(define (reemplazada p i x)
  (crea-pila (lista-reemplazada (pila-elementos p) i x)))

; Una cláusula por mensaje; los dos nombres de la pregunta por la vacía
; van en la misma cláusula.
; firma: (pila-de a) simbolo (lista-de b) -> c
(define (valor-del-mensaje p mensaje argumentos)
  (case mensaje
    ((vacia? sin-elementos?) (pila-vacia? p))
    ((cima) (cima p))
    ((altura) (altura p))
    ((apilada) (apilada (car argumentos) p))
    ((desapilada) (desapilada p))
    ((elemento) (elemento-en p (car argumentos)))
    ((reemplazada) (reemplazada p (car argumentos) (cadr argumentos)))))
;;; alternativa por-la-interfaz
; firma: (lista-de a) -> (pila-de a)
(define (crea-pila elementos)
  (list 'pila elementos))

; firma: (pila-de a) -> (lista-de a)
(define (pila-elementos p)
  (cadr p))

; firma: (pila-de a)
(define pila-vacia (crea-pila '()))

; Solo estas cuatro miran los elementos.
; firma: a (pila-de a) -> (pila-de a)
(define (apilada x p)
  (crea-pila (cons x (pila-elementos p))))

; firma: (pila-de a) -> (pila-de a)
(define (desapilada p)
  (crea-pila (cdr (pila-elementos p))))

; firma: (pila-de a) -> a
(define (cima p)
  (car (pila-elementos p)))

; firma: (pila-de a) -> booleano
(define (pila-vacia? p)
  (null? (pila-elementos p)))

; Las demás se escriben con las cuatro primeras, como recursiones sobre
; una pila: vacía, o una cima encima de otra pila.
; firma: (pila-de a) -> natural
(define (altura p)
  (if (pila-vacia? p)
      0
      (+ 1 (altura (desapilada p)))))

; firma: (pila-de a) natural -> a
(define (elemento-en p i)
  (if (= i 0)
      (cima p)
      (elemento-en (desapilada p) (- i 1))))

; firma: (pila-de a) natural a -> (pila-de a)
(define (reemplazada p i x)
  (if (= i 0)
      (apilada x (desapilada p))
      (apilada (cima p) (reemplazada (desapilada p) (- i 1) x))))

; firma: (pila-de a) simbolo (lista-de b) -> c
(define (valor-del-mensaje p mensaje argumentos)
  (case mensaje
    ((vacia? sin-elementos?) (pila-vacia? p))
    ((cima) (cima p))
    ((altura) (altura p))
    ((apilada) (apilada (car argumentos) p))
    ((desapilada) (desapilada p))
    ((elemento) (elemento-en p (car argumentos)))
    ((reemplazada) (reemplazada p (car argumentos) (cadr argumentos)))))
;;; pruebas
(define abc (apilada 'c (apilada 'b (apilada 'a pila-vacia))))
(define numeros (apilada 30 (apilada 20 (apilada 10 pila-vacia))))

; El contrato LIFO: lo último que entra es lo primero que sale.
(probar "apilar en la vacía" (apilada 'a pila-vacia) '(pila (a)))
(probar "la cima es el último apilado" (cima abc) 'c)
(probar "desapilar deja ver el anterior" (cima (desapilada abc)) 'b)
(probar "desapilar tres veces vacía la pila" (pila-vacia? (desapilada (desapilada (desapilada abc)))) #t)
(probar "salen al revés de como entraron"
        (list (cima numeros) (cima (desapilada numeros)) (cima (desapilada (desapilada numeros))))
        '(30 20 10))
(probar "la vacía está vacía" (pila-vacia? pila-vacia) #t)
(probar "una pila con elementos no está vacía" (pila-vacia? abc) #f)
(probar-error "la vacía no tiene cima" (cima pila-vacia))
(probar "la pila original no cambia"
        (list (altura (apilada 'd abc)) (altura (desapilada abc)) (altura abc) (cima abc))
        '(4 2 3 c))

; Las ecuaciones de la pila.
(probar "la altura de la vacía es 0" (altura pila-vacia) 0)
(probar "apilar suma uno a la altura" (altura (apilada 'z abc)) (+ 1 (altura abc)))
(probar "desapilar lo apilado devuelve la pila" (desapilada (apilada 'z abc)) abc)
(probar "la cima de lo apilado es lo apilado" (cima (apilada 'z numeros)) 'z)
(probar "lo apilado no está vacío" (pila-vacia? (apilada 'z pila-vacia)) #f)
(probar "vacía si y solo si la altura es 0"
        (list (pila-vacia? numeros) (= (altura numeros) 0) (pila-vacia? pila-vacia) (= (altura pila-vacia) 0))
        '(#f #f #t #t))

(probar "el elemento 0 es la cima" (elemento-en abc 0) 'c)
(probar "el elemento 2 es el del fondo" (elemento-en abc 2) 'a)
(probar "el elemento 1" (elemento-en numeros 1) 20)
(probar "reemplazar la cima" (reemplazada abc 0 'x) (apilada 'x (apilada 'b (apilada 'a pila-vacia))))
(probar "reemplazar el fondo" (reemplazada numeros 2 15) (apilada 30 (apilada 20 (apilada 15 pila-vacia))))
(probar "reemplazar no cambia la original"
        (list (elemento-en (reemplazada abc 1 'y) 1) (elemento-en abc 1))
        '(y b))

(probar "mensaje vacia?" (valor-del-mensaje pila-vacia 'vacia? '()) #t)
(probar "mensaje sin-elementos?" (valor-del-mensaje abc 'sin-elementos? '()) #f)
(probar "mensaje cima" (valor-del-mensaje abc 'cima '()) 'c)
(probar "mensaje altura" (valor-del-mensaje numeros 'altura '()) 3)
(probar "mensaje apilada" (valor-del-mensaje (apilada 'a pila-vacia) 'apilada '(b)) '(pila (b a)))
(probar "mensaje desapilada" (valor-del-mensaje abc 'desapilada '()) (desapilada abc))
(probar "mensaje elemento" (valor-del-mensaje numeros 'elemento '(2)) 10)
(probar "mensaje reemplazada" (valor-del-mensaje numeros 'reemplazada '(1 25)) (reemplazada numeros 1 25))
(probar "mensajes encadenados"
        (valor-del-mensaje (valor-del-mensaje abc 'desapilada '()) 'cima '())
        'b)
