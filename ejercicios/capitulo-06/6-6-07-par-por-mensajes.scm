; fuentes: 61A-F3.P8
;;; propuesto
; Un par por paso de mensajes es un procedimiento: recibe un símbolo, el
; mensaje, y responde con una de sus componentes. Si el resto de cada
; par es otro par, y el último termina en (), los pares forman una lista.
;    (define dos-letras (par-por-mensajes 'a (par-por-mensajes 'b '())))
;    (dos-letras 'primero)                      ; ⇒ a
;    ((dos-letras 'resto) 'primero)             ; ⇒ b
; A. Agregar a par-por-mensajes el mensaje segundo, que responde el
;    primero del resto:
;    (dos-letras 'segundo)                      ; ⇒ b
; B. Escribir lista-por-mensajes, que recibe una lista de Scheme y
;    devuelve la misma lista, hecha con pares por mensajes.
;    ((lista-por-mensajes '(7 8 9)) 'segundo)   ; ⇒ 8

; firma: a b -> (par-por-mensajes-de a b)
(define (par-por-mensajes x y)
  (lambda (mensaje)
    (case mensaje
      ((primero) x)
      ((resto) y)
      ; ... aquí, el mensaje segundo
      (else 'mensaje-desconocido))))

; firma: (lista-de a) -> (lista-por-mensajes-de a)
(define (lista-por-mensajes l)
  ...)
;;; solucion
; El segundo es el primero del resto: el par le pasa el mensaje primero
; a su resto, que es otro par.
; firma: a b -> (par-por-mensajes-de a b)
(define (par-por-mensajes x y)
  (lambda (mensaje)
    (case mensaje
      ((primero) x)
      ((resto) y)
      ((segundo) (y 'primero))
      (else 'mensaje-desconocido))))

; La recursión de la sección 1.8 sobre la lista de Scheme: la lista
; vacía queda vacía, y cada elemento se junta con el resto ya armado.
; firma: (lista-de a) -> (lista-por-mensajes-de a)
(define (lista-por-mensajes l)
  (if (null? l)
      '()
      (par-por-mensajes (car l) (lista-por-mensajes (cdr l)))))
;;; alternativa con-cond
; La forma de la fuente: un cond que compara el mensaje con eq?.
; firma: a b -> (par-por-mensajes-de a b)
(define (par-por-mensajes x y)
  (lambda (mensaje)
    (cond ((eq? mensaje 'primero) x)
          ((eq? mensaje 'resto) y)
          ((eq? mensaje 'segundo) (y 'primero))
          (else 'mensaje-desconocido))))

; firma: (lista-de a) -> (lista-por-mensajes-de a)
(define (lista-por-mensajes l)
  (if (null? l)
      '()
      (par-por-mensajes (car l) (lista-por-mensajes (cdr l)))))
;;; alternativa preguntandose-a-si-mismo
; El par tiene nombre adentro de letrec, y el mensaje segundo se arma
; con los otros dos: el par se pide su propio resto, y al resto, su
; primero. Así se escribiría cualquier combinación, como tercero.
; firma: a b -> (par-por-mensajes-de a b)
(define (par-por-mensajes x y)
  (letrec ((este-par
            (lambda (mensaje)
              (case mensaje
                ((primero) x)
                ((resto) y)
                ((segundo) ((este-par 'resto) 'primero))
                (else 'mensaje-desconocido)))))
    este-par))

; firma: (lista-de a) -> (lista-por-mensajes-de a)
(define (lista-por-mensajes l)
  (if (null? l)
      '()
      (par-por-mensajes (car l) (lista-por-mensajes (cdr l)))))
;;; pruebas
(probar "el primero sigue respondiendo"
        ((par-por-mensajes 'a (par-por-mensajes 'b '())) 'primero)
        'a)
(probar "el resto de un par de un solo elemento"
        ((par-por-mensajes 'a '()) 'resto)
        '())
(probar "el segundo de una lista de dos"
        ((par-por-mensajes 'a (par-por-mensajes 'b '())) 'segundo)
        'b)
(probar "el segundo del resto es el tercero"
        (((par-por-mensajes 1 (par-por-mensajes 2 (par-por-mensajes 3 '()))) 'resto) 'segundo)
        3)
(probar "un mensaje que el par no conoce"
        ((par-por-mensajes 1 '()) 'tercero)
        'mensaje-desconocido)
(probar-error "el segundo de una lista de un solo elemento"
              ((par-por-mensajes 1 '()) 'segundo))
(probar "la lista vacía queda vacía"
        (lista-por-mensajes '())
        '())
(probar "el primero de una lista por mensajes"
        ((lista-por-mensajes '(7 8 9)) 'primero)
        7)
(probar "el segundo de una lista por mensajes"
        ((lista-por-mensajes '(rojo verde)) 'segundo)
        'verde)
(probar "el tercero, de resto en resto"
        ((((lista-por-mensajes '(7 8 9)) 'resto) 'resto) 'primero)
        9)
(probar "después del último viene la lista vacía"
        ((((lista-por-mensajes '(7 8 9)) 'resto) 'resto) 'resto)
        '())
