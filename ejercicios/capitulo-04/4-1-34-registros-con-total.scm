; fuentes: CA-ej-chocolate-box, CA-12.9, CA-12.22, CA-12.23, CS3-fa00-f-P2a, CS3-fa00-f-P2b, CA-12.8
;;; propuesto
; Parte A. Un bombón es el registro (bombon relleno cobertura peso
; preferencia), con el peso en gramos y la preferencia de 0 a 10. Un
; surtido de bombones guarda la lista de sus bombones y también su peso
; y su preferencia totales, para no recalcularlos: (surtido peso
; preferencia bombones). Los dos registros ya están escritos. Escribir:
; - surtido-con-bombon: el surtido con un bombón más, adelante;
; - surtido-desde-bombones: el surtido de una lista de bombones, en el
;   mismo orden;
; - mejor-surtido: de dos surtidos, el de mayor preferencia total, o el
;   primero si empatan.
; Parte B. Un conjunto etiquetado guarda su cardinal: (conjunto cardinal
; elementos). conjunto? tiene un error: corregirlo. Escribir
; conjunto-con: el conjunto con un elemento más, si no estaba.
; Parte C. Un plan de cortes de una varilla tiene la lista de los largos
; de sus cortes y su costo. Escribir su constructor crea-plan, sus
; selectores plan-cortes y plan-costo, y mejor-plan: de dos planes, el
; de menor costo, o el primero si empatan.
; (surtido-desde-bombones (list (crea-bombon 'menta 'chocolate-negro 9 4)))
; ; ⇒ (surtido 9 4 ((bombon menta chocolate-negro 9 4)))
; (conjunto-con 'b (conjunto-con 'a conjunto-vacio)) ; ⇒ (conjunto 2 (b a))

; firma: simbolo simbolo natural natural -> bombon
(define (crea-bombon relleno cobertura peso preferencia)
  (list 'bombon relleno cobertura peso preferencia))

; firma: bombon -> simbolo
(define (bombon-relleno b)
  (cadr b))

; firma: bombon -> simbolo
(define (bombon-cobertura b)
  (caddr b))

; firma: bombon -> natural
(define (bombon-peso b)
  (cadddr b))

; firma: bombon -> natural
(define (bombon-preferencia b)
  (car (cddddr b)))

; firma: natural natural (lista-de bombon) -> surtido
(define (crea-surtido peso preferencia bombones)
  (list 'surtido peso preferencia bombones))

; firma: surtido -> natural
(define (surtido-peso s)
  (cadr s))

; firma: surtido -> natural
(define (surtido-preferencia s)
  (caddr s))

; firma: surtido -> (lista-de bombon)
(define (surtido-bombones s)
  (cadddr s))

; firma: surtido
(define surtido-vacio (crea-surtido 0 0 '()))

; firma: bombon surtido -> surtido
(define (surtido-con-bombon b s)
  ...)

; firma: (lista-de bombon) -> surtido
(define (surtido-desde-bombones bombones)
  ...)

; firma: surtido surtido -> surtido
(define (mejor-surtido s1 s2)
  ...)

; firma: natural (lista-de a) -> conjunto
(define (crea-conjunto cardinal elementos)
  (list 'conjunto cardinal elementos))

; firma: conjunto -> natural
(define (conjunto-cardinal c)
  (cadr c))

; firma: conjunto -> (lista-de a)
(define (conjunto-elementos c)
  (caddr c))

; firma: conjunto
(define conjunto-vacio (crea-conjunto 0 '()))

; conjunto?: si x es un conjunto etiquetado. Tiene un error.
; firma: a -> booleano
(define (conjunto? x)
  (eq? (car x) 'conjunto))

; firma: a conjunto -> conjunto
(define (conjunto-con x c)
  ...)

; firma: (lista-de natural) natural -> plan
(define (crea-plan cortes costo)
  ...)

; firma: plan -> (lista-de natural)
(define (plan-cortes p)
  ...)

; firma: plan -> natural
(define (plan-costo p)
  ...)

; firma: plan plan -> plan
(define (mejor-plan p1 p2)
  ...)
;;; solucion
; firma: simbolo simbolo natural natural -> bombon
(define (crea-bombon relleno cobertura peso preferencia)
  (list 'bombon relleno cobertura peso preferencia))

; firma: bombon -> simbolo
(define (bombon-relleno b)
  (cadr b))

; firma: bombon -> simbolo
(define (bombon-cobertura b)
  (caddr b))

; firma: bombon -> natural
(define (bombon-peso b)
  (cadddr b))

; firma: bombon -> natural
(define (bombon-preferencia b)
  (car (cddddr b)))

; firma: natural natural (lista-de bombon) -> surtido
(define (crea-surtido peso preferencia bombones)
  (list 'surtido peso preferencia bombones))

; firma: surtido -> natural
(define (surtido-peso s)
  (cadr s))

; firma: surtido -> natural
(define (surtido-preferencia s)
  (caddr s))

; firma: surtido -> (lista-de bombon)
(define (surtido-bombones s)
  (cadddr s))

; firma: surtido
(define surtido-vacio (crea-surtido 0 0 '()))

; El invariante: los totales guardados son los de la lista. Un bombón
; más suma su peso y su preferencia a los totales.
; firma: bombon surtido -> surtido
(define (surtido-con-bombon b s)
  (crea-surtido (+ (bombon-peso b) (surtido-peso s))
                (+ (bombon-preferencia b) (surtido-preferencia s))
                (cons b (surtido-bombones s))))

; firma: (lista-de bombon) -> surtido
(define (surtido-desde-bombones bombones)
  (if (null? bombones)
      surtido-vacio
      (surtido-con-bombon (car bombones) (surtido-desde-bombones (cdr bombones)))))

; firma: surtido surtido -> surtido
(define (mejor-surtido s1 s2)
  (if (>= (surtido-preferencia s1) (surtido-preferencia s2)) s1 s2))

; firma: natural (lista-de a) -> conjunto
(define (crea-conjunto cardinal elementos)
  (list 'conjunto cardinal elementos))

; firma: conjunto -> natural
(define (conjunto-cardinal c)
  (cadr c))

; firma: conjunto -> (lista-de a)
(define (conjunto-elementos c)
  (caddr c))

; firma: conjunto
(define conjunto-vacio (crea-conjunto 0 '()))

; Recibe un dato cualquiera: antes del car, pregunta si es un par.
; firma: a -> booleano
(define (conjunto? x)
  (and (pair? x) (eq? (car x) 'conjunto)))

; Si ya estaba, el mismo conjunto; si no, uno nuevo con un elemento más
; y el cardinal más uno.
; firma: a conjunto -> conjunto
(define (conjunto-con x c)
  (if (member x (conjunto-elementos c))
      c
      (crea-conjunto (+ 1 (conjunto-cardinal c)) (cons x (conjunto-elementos c)))))

; firma: (lista-de natural) natural -> plan
(define (crea-plan cortes costo)
  (list 'plan cortes costo))

; firma: plan -> (lista-de natural)
(define (plan-cortes p)
  (cadr p))

; firma: plan -> natural
(define (plan-costo p)
  (caddr p))

; firma: plan plan -> plan
(define (mejor-plan p1 p2)
  (if (<= (plan-costo p1) (plan-costo p2)) p1 p2))
;;; alternativa con-pertenece
; firma: simbolo simbolo natural natural -> bombon
(define (crea-bombon relleno cobertura peso preferencia)
  (list 'bombon relleno cobertura peso preferencia))

; firma: bombon -> simbolo
(define (bombon-relleno b)
  (cadr b))

; firma: bombon -> simbolo
(define (bombon-cobertura b)
  (caddr b))

; firma: bombon -> natural
(define (bombon-peso b)
  (cadddr b))

; firma: bombon -> natural
(define (bombon-preferencia b)
  (car (cddddr b)))

; firma: natural natural (lista-de bombon) -> surtido
(define (crea-surtido peso preferencia bombones)
  (list 'surtido peso preferencia bombones))

; firma: surtido -> natural
(define (surtido-peso s)
  (cadr s))

; firma: surtido -> natural
(define (surtido-preferencia s)
  (caddr s))

; firma: surtido -> (lista-de bombon)
(define (surtido-bombones s)
  (cadddr s))

; firma: surtido
(define surtido-vacio (crea-surtido 0 0 '()))

; firma: bombon surtido -> surtido
(define (surtido-con-bombon b s)
  (crea-surtido (+ (bombon-peso b) (surtido-peso s))
                (+ (bombon-preferencia b) (surtido-preferencia s))
                (cons b (surtido-bombones s))))

; firma: (lista-de bombon) -> surtido
(define (surtido-desde-bombones bombones)
  (if (null? bombones)
      surtido-vacio
      (surtido-con-bombon (car bombones) (surtido-desde-bombones (cdr bombones)))))

; firma: surtido surtido -> surtido
(define (mejor-surtido s1 s2)
  (if (< (surtido-preferencia s1) (surtido-preferencia s2)) s2 s1))

; firma: natural (lista-de a) -> conjunto
(define (crea-conjunto cardinal elementos)
  (list 'conjunto cardinal elementos))

; firma: conjunto -> natural
(define (conjunto-cardinal c)
  (cadr c))

; firma: conjunto -> (lista-de a)
(define (conjunto-elementos c)
  (caddr c))

; firma: conjunto
(define conjunto-vacio (crea-conjunto 0 '()))

; firma: a -> booleano
(define (conjunto? x)
  (and (pair? x) (eq? (car x) 'conjunto)))

; pertenece?, de la sección 3.2.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a conjunto -> conjunto
(define (conjunto-con x c)
  (cond ((pertenece? x (conjunto-elementos c)) c)
        (else (crea-conjunto (+ 1 (conjunto-cardinal c))
                             (cons x (conjunto-elementos c))))))

; Otra representación del plan: un par con el costo en el car.
; firma: (lista-de natural) natural -> plan
(define (crea-plan cortes costo)
  (cons costo cortes))

; firma: plan -> (lista-de natural)
(define (plan-cortes p)
  (cdr p))

; firma: plan -> natural
(define (plan-costo p)
  (car p))

; firma: plan plan -> plan
(define (mejor-plan p1 p2)
  (if (> (plan-costo p1) (plan-costo p2)) p2 p1))
;;; pruebas
(define negro (crea-bombon 'dulce-de-leche 'chocolate-negro 12 8))
(define blanco (crea-bombon 'frutilla 'chocolate-blanco 10 3))
(define menta (crea-bombon 'menta 'chocolate-negro 9 0))
(define almendra (crea-bombon 'almendra 'chocolate-con-leche 15 6))

(probar "un bombón en el surtido vacío"
        (surtido-con-bombon menta surtido-vacio)
        '(surtido 9 0 ((bombon menta chocolate-negro 9 0))))
(probar "un bombón más suma su peso"
        (surtido-peso (surtido-con-bombon almendra (surtido-desde-bombones (list negro blanco))))
        37)
(probar "un bombón más suma su preferencia"
        (surtido-preferencia (surtido-con-bombon almendra (surtido-desde-bombones (list negro blanco))))
        17)
(probar "desde la lista vacía" (surtido-desde-bombones '()) surtido-vacio)
(probar "desde una lista, en el mismo orden"
        (surtido-bombones (surtido-desde-bombones (list negro blanco menta)))
        (list negro blanco menta))
(probar "los totales de tres bombones"
        (let ((s (surtido-desde-bombones (list negro blanco menta))))
          (list (surtido-peso s) (surtido-preferencia s)))
        '(31 11))
(probar "el surtido original no cambia"
        (let ((s (surtido-desde-bombones (list blanco))))
          (list (surtido-peso (surtido-con-bombon negro s)) (surtido-peso s)))
        '(22 10))
(probar "el mejor es el segundo"
        (mejor-surtido (surtido-desde-bombones (list blanco menta))
                       (surtido-desde-bombones (list almendra)))
        (surtido-desde-bombones (list almendra)))
(probar "el mejor es el primero"
        (mejor-surtido (surtido-desde-bombones (list negro))
                       (surtido-desde-bombones (list blanco menta)))
        (surtido-desde-bombones (list negro)))
(probar "si empatan, el primero"
        (mejor-surtido (surtido-desde-bombones (list blanco almendra))
                       (surtido-desde-bombones (list almendra blanco menta)))
        (surtido-desde-bombones (list blanco almendra)))

(probar "el conjunto vacío es un conjunto" (conjunto? conjunto-vacio) #t)
(probar "un conjunto con elementos" (conjunto? (crea-conjunto 2 '(a b))) #t)
(probar "la lista vacía no es un conjunto" (conjunto? '()) #f)
(probar "un número no es un conjunto" (conjunto? 7) #f)
(probar "una lista sin etiqueta no es un conjunto" (conjunto? '(2 (a b))) #f)
(probar "un elemento nuevo" (conjunto-con 'a conjunto-vacio) '(conjunto 1 (a)))
(probar "dos elementos nuevos" (conjunto-con 'b (conjunto-con 'a conjunto-vacio)) '(conjunto 2 (b a)))
(probar "un elemento repetido no cambia el cardinal"
        (conjunto-con 'a (conjunto-con 'b (conjunto-con 'a conjunto-vacio)))
        '(conjunto 2 (b a)))
(probar "elementos que son listas"
        (conjunto-cardinal (conjunto-con '(1 2) (conjunto-con '(1 2) conjunto-vacio)))
        1)

(probar "el costo de un plan" (plan-costo (crea-plan '(3 3 2) 17)) 17)
(probar "los cortes de un plan" (plan-cortes (crea-plan '(3 3 2) 17)) '(3 3 2))
(probar "un plan sin cortes" (plan-cortes (crea-plan '() 0)) '())
(probar "el mejor plan es el más barato"
        (plan-cortes (mejor-plan (crea-plan '(4 4) 20) (crea-plan '(5 3) 18)))
        '(5 3))
(probar "el mejor plan es el primero"
        (plan-cortes (mejor-plan (crea-plan '(2 2 2 2) 12) (crea-plan '(8) 15)))
        '(2 2 2 2))
(probar "planes de igual costo: el primero"
        (plan-cortes (mejor-plan (crea-plan '(6 2) 14) (crea-plan '(4 4) 14)))
        '(6 2))
;;; contexto
; Una tabla de dos filas y tres columnas, como un vector de filas, cada
; fila un vector.
(define t (vector (vector 4 0 7) (vector 2 9 5)))
;;; escribir
; ? El alto de t (cuántas filas tiene), solo con vector-length.
(vector-length t)
; ? El ancho de t (cuántos elementos tiene cada fila), con vector-length y vector-ref.
(vector-length (vector-ref t 0))
; ? El elemento de la fila 1 y la columna 2 (las dos se cuentan desde 0).
(vector-ref (vector-ref t 1) 2)
