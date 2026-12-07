; fuentes: L99-P67
;;; propuesto
; Un árbol binario de símbolos de una letra se escribe como cadena así:
; el árbol vacío, como la cadena vacía; una hoja, como su valor; y otro
; nodo, como su valor seguido de "(", el izquierdo, ",", el derecho y ")".
; (cadena-del-arbol
;   (crea-arbol 'a (crea-hoja 'b) (crea-arbol 'c arbol-vacio (crea-hoja 'd))))
; ; ⇒ "a(b,c(,d))"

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

; A. La cadena de un árbol.
; firma: (arbol-de simbolo) -> cadena
(define (cadena-del-arbol a)
  ...)

; B. El árbol que empieza al principio de una lista de caracteres, y lo
; que sigue después de él, como un par.
; (arbol-y-resto (string->list "b,c)")) ; ⇒ ((b () ()) #\, #\c #\))
; firma: (lista-de caracter) -> (par-de (arbol-de simbolo) (lista-de caracter))
(define (arbol-y-resto cs)
  ...)

; El árbol escrito en una cadena.
; firma: cadena -> (arbol-de simbolo)
(define (arbol-de-cadena s)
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

; Tres casos, uno por cada forma de escribir.
; firma: (arbol-de simbolo) -> cadena
(define (cadena-del-arbol a)
  (cond ((arbol-vacio? a) "")
        ((hoja? a) (symbol->string (arbol-raiz a)))
        (else (string-append (symbol->string (arbol-raiz a))
                             "("
                             (cadena-del-arbol (arbol-izq a))
                             ","
                             (cadena-del-arbol (arbol-der a))
                             ")"))))

; firma: caracter -> simbolo
(define (simbolo-del-caracter c)
  (string->symbol (string c)))

; Si no hay nada, o lo que sigue es una coma o un paréntesis que cierra,
; el árbol es vacío y no consume nada. Si después de la letra viene un
; paréntesis que abre, se leen el izquierdo, la coma, el derecho y el
; paréntesis que cierra. Si no, la letra sola es una hoja.
; firma: (lista-de caracter) -> (par-de (arbol-de simbolo) (lista-de caracter))
(define (arbol-y-resto cs)
  (cond ((or (null? cs)
             (char=? (car cs) #\,)
             (char=? (car cs) #\)))
         (cons arbol-vacio cs))
        ((and (pair? (cdr cs)) (char=? (cadr cs) #\())
         (let* ((izq (arbol-y-resto (cddr cs)))
                (der (arbol-y-resto (cdr (cdr izq)))))
           (cons (crea-arbol (simbolo-del-caracter (car cs)) (car izq) (car der))
                 (cdr (cdr der)))))
        (else (cons (crea-hoja (simbolo-del-caracter (car cs)))
                    (cdr cs)))))

; firma: cadena -> (arbol-de simbolo)
(define (arbol-de-cadena s)
  (car (arbol-y-resto (string->list s))))
;;; alternativa con-lista-de-caracteres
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

; firma: simbolo -> caracter
(define (caracter-del-simbolo x)
  (string-ref (symbol->string x) 0))

; Los caracteres de a, puestos delante de resto, sin string-append: se
; escriben de atrás hacia adelante, como en preorden-sobre.
; firma: (arbol-de simbolo) (lista-de caracter) -> (lista-de caracter)
(define (caracteres-del-arbol-sobre a resto)
  (cond ((arbol-vacio? a) resto)
        ((hoja? a) (cons (caracter-del-simbolo (arbol-raiz a)) resto))
        (else (cons (caracter-del-simbolo (arbol-raiz a))
                    (cons #\(
                          (caracteres-del-arbol-sobre
                           (arbol-izq a)
                           (cons #\,
                                 (caracteres-del-arbol-sobre
                                  (arbol-der a)
                                  (cons #\) resto)))))))))

; firma: (arbol-de simbolo) -> cadena
(define (cadena-del-arbol a)
  (list->string (caracteres-del-arbol-sobre a '())))

; firma: caracter -> simbolo
(define (simbolo-del-caracter c)
  (string->symbol (string c)))

; firma: (lista-de caracter) -> (par-de (arbol-de simbolo) (lista-de caracter))
(define (arbol-y-resto cs)
  (cond ((or (null? cs)
             (char=? (car cs) #\,)
             (char=? (car cs) #\)))
         (cons arbol-vacio cs))
        ((and (pair? (cdr cs)) (char=? (cadr cs) #\())
         (let* ((izq (arbol-y-resto (cddr cs)))
                (der (arbol-y-resto (cdr (cdr izq)))))
           (cons (crea-arbol (simbolo-del-caracter (car cs)) (car izq) (car der))
                 (cdr (cdr der)))))
        (else (cons (crea-hoja (simbolo-del-caracter (car cs)))
                    (cdr cs)))))

; firma: cadena -> (arbol-de simbolo)
(define (arbol-de-cadena s)
  (car (arbol-y-resto (string->list s))))
;;; pruebas
(define arbol-l99
  (crea-arbol 'a
              (crea-arbol 'b (crea-hoja 'd) (crea-hoja 'e))
              (crea-arbol 'c
                          arbol-vacio
                          (crea-arbol 'f (crea-hoja 'g) arbol-vacio))))
(probar "el árbol de L-99, como cadena"
        (cadena-del-arbol arbol-l99)
        "a(b(d,e),c(,f(g,)))")
(probar "el árbol de L-99, leído"
        (arbol-de-cadena "a(b(d,e),c(,f(g,)))")
        arbol-l99)
(probar "el árbol vacío es la cadena vacía" (cadena-del-arbol arbol-vacio) "")
(probar "la cadena vacía es el árbol vacío" (arbol-de-cadena "") arbol-vacio)
(probar "una hoja" (cadena-del-arbol (crea-hoja 'x)) "x")
(probar "una hoja, leída" (arbol-de-cadena "x") (crea-hoja 'x))
(probar "solo el izquierdo"
        (cadena-del-arbol (crea-arbol 'a (crea-hoja 'b) arbol-vacio))
        "a(b,)")
(probar "solo el derecho, leído"
        (arbol-de-cadena "a(,b)")
        (crea-arbol 'a arbol-vacio (crea-hoja 'b)))
(probar "una hoja escrita con sus dos vacíos"
        (arbol-de-cadena "x(,)")
        (crea-hoja 'x))
(probar "ida y vuelta"
        (cadena-del-arbol (arbol-de-cadena "m(n(o,),p(,q(r,s)))"))
        "m(n(o,),p(,q(r,s)))")
(probar "arbol-y-resto deja lo que sigue"
        (arbol-y-resto (string->list "b,c)"))
        (cons (crea-hoja 'b) (string->list ",c)")))
(probar "arbol-y-resto con un subárbol"
        (arbol-y-resto (string->list "b(c,d),e)"))
        (cons (crea-arbol 'b (crea-hoja 'c) (crea-hoja 'd)) (string->list ",e)")))
(probar "arbol-y-resto de un vacío no consume nada"
        (arbol-y-resto (string->list ",e)"))
        (cons arbol-vacio (string->list ",e)")))
