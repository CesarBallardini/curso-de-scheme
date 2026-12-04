; fuentes: FRSF-guia2-ej31, ST98-PS4-T3, COMP210-S03-HW4-2, MIC-ej-cadenas
;;; propuesto
; Una base de hechos es una lista de ternas (objeto atributo valor).
; valor-de-atributo: el valor del atributo de un objeto en la base, o #f
; si la base no tiene esa terna.
; sin-terna: la base sin las ternas de ese objeto y ese atributo.
; base-con-valor: una base nueva con la terna (objeto atributo valor)
; adelante y sin la terna vieja de ese objeto y ese atributo, si había.
; (valor-de-atributo planetas 'marte 'lunas) ; ⇒ 2
; (base-con-valor planetas 'venus 'lunas 0)
; ; ⇒ ((venus lunas 0) (marte lunas 2) (marte color rojo) (saturno anillos #t) (tierra lunas 1))

; El constructor y los selectores de una terna ya están escritos.
; firma: simbolo simbolo a -> terna
(define (terna objeto atributo valor)
  (list objeto atributo valor))

; firma: terna -> simbolo
(define (terna-objeto t)
  (car t))

; firma: terna -> simbolo
(define (terna-atributo t)
  (car (cdr t)))

; firma: terna -> a
(define (terna-valor t)
  (car (cdr (cdr t))))

(define planetas
  (list (terna 'marte 'lunas 2)
        (terna 'marte 'color 'rojo)
        (terna 'saturno 'anillos #t)
        (terna 'tierra 'lunas 1)))

; firma: (lista-de terna) simbolo simbolo -> a
(define (valor-de-atributo base objeto atributo)
  ...)

; firma: (lista-de terna) simbolo simbolo -> (lista-de terna)
(define (sin-terna base objeto atributo)
  ...)

; firma: (lista-de terna) simbolo simbolo a -> (lista-de terna)
(define (base-con-valor base objeto atributo valor)
  ...)
;;; solucion
; firma: simbolo simbolo a -> terna
(define (terna objeto atributo valor)
  (list objeto atributo valor))

; firma: terna -> simbolo
(define (terna-objeto t)
  (car t))

; firma: terna -> simbolo
(define (terna-atributo t)
  (car (cdr t)))

; firma: terna -> a
(define (terna-valor t)
  (car (cdr (cdr t))))

(define planetas
  (list (terna 'marte 'lunas 2)
        (terna 'marte 'color 'rojo)
        (terna 'saturno 'anillos #t)
        (terna 'tierra 'lunas 1)))

; es-de?: si la terna t es la de ese objeto y ese atributo.
; firma: terna simbolo simbolo -> booleano
(define (es-de? t objeto atributo)
  (and (equal? (terna-objeto t) objeto)
       (equal? (terna-atributo t) atributo)))

; El molde «buscar»: la primera terna del objeto y el atributo da el
; valor.
; firma: (lista-de terna) simbolo simbolo -> a
(define (valor-de-atributo base objeto atributo)
  (cond ((null? base) #f)
        ((es-de? (car base) objeto atributo) (terna-valor (car base)))
        (else (valor-de-atributo (cdr base) objeto atributo))))

; El molde «filtrar»: se quedan las ternas que no son de ese objeto y
; ese atributo.
; firma: (lista-de terna) simbolo simbolo -> (lista-de terna)
(define (sin-terna base objeto atributo)
  (cond ((null? base) '())
        ((es-de? (car base) objeto atributo)
         (sin-terna (cdr base) objeto atributo))
        (else (cons (car base) (sin-terna (cdr base) objeto atributo)))))

; Se quita la terna vieja y se pone la nueva adelante.
; firma: (lista-de terna) simbolo simbolo a -> (lista-de terna)
(define (base-con-valor base objeto atributo valor)
  (cons (terna objeto atributo valor)
        (sin-terna base objeto atributo)))
;;; alternativa solo-la-primera
; firma: simbolo simbolo a -> terna
(define (terna objeto atributo valor)
  (list objeto atributo valor))

; firma: terna -> simbolo
(define (terna-objeto t)
  (car t))

; firma: terna -> simbolo
(define (terna-atributo t)
  (car (cdr t)))

; firma: terna -> a
(define (terna-valor t)
  (car (cdr (cdr t))))

(define planetas
  (list (terna 'marte 'lunas 2)
        (terna 'marte 'color 'rojo)
        (terna 'saturno 'anillos #t)
        (terna 'tierra 'lunas 1)))

; firma: terna simbolo simbolo -> booleano
(define (es-de? t objeto atributo)
  (and (equal? (terna-objeto t) objeto)
       (equal? (terna-atributo t) atributo)))

; firma: (lista-de terna) simbolo simbolo -> a
(define (valor-de-atributo base objeto atributo)
  (cond ((null? base) #f)
        ((es-de? (car base) objeto atributo) (terna-valor (car base)))
        (else (valor-de-atributo (cdr base) objeto atributo))))

; Como sin-clave del texto: se detiene en la primera terna del objeto y
; el atributo, y devuelve el resto sin mirarlo. Alcanza mientras la base
; no tenga dos ternas de lo mismo, y base-con-valor nunca deja dos.
; firma: (lista-de terna) simbolo simbolo -> (lista-de terna)
(define (sin-terna base objeto atributo)
  (cond ((null? base) '())
        ((es-de? (car base) objeto atributo) (cdr base))
        (else (cons (car base) (sin-terna (cdr base) objeto atributo)))))

; firma: (lista-de terna) simbolo simbolo a -> (lista-de terna)
(define (base-con-valor base objeto atributo valor)
  (cons (terna objeto atributo valor)
        (sin-terna base objeto atributo)))
;;; pruebas
(probar "un valor" (valor-de-atributo planetas 'marte 'lunas) 2)
(probar "otro atributo del mismo objeto" (valor-de-atributo planetas 'marte 'color) 'rojo)
(probar "el mismo atributo de otro objeto" (valor-de-atributo planetas 'tierra 'lunas) 1)
(probar "un atributo que falta" (valor-de-atributo planetas 'saturno 'color) #f)
(probar "un objeto que falta" (valor-de-atributo planetas 'venus 'lunas) #f)
(probar "la base vacía" (valor-de-atributo '() 'marte 'lunas) #f)
(probar "sin una terna"
        (sin-terna planetas 'marte 'color)
        '((marte lunas 2) (saturno anillos #t) (tierra lunas 1)))
(probar "sin una terna que no está" (sin-terna planetas 'venus 'lunas) planetas)
(probar "una terna nueva va adelante"
        (base-con-valor planetas 'venus 'lunas 0)
        '((venus lunas 0) (marte lunas 2) (marte color rojo) (saturno anillos #t) (tierra lunas 1)))
(probar "reemplazar una terna"
        (base-con-valor planetas 'marte 'color 'ocre)
        '((marte color ocre) (marte lunas 2) (saturno anillos #t) (tierra lunas 1)))
(probar "sin repetir"
        (length (base-con-valor (base-con-valor planetas 'tierra 'lunas 1) 'tierra 'lunas 1))
        4)
(probar "leer lo que se escribió"
        (valor-de-atributo (base-con-valor planetas 'saturno 'anillos 'muchos) 'saturno 'anillos)
        'muchos)
(probar "la base vieja no cambia"
        (let ((nueva (base-con-valor planetas 'marte 'lunas 3)))
          (list (valor-de-atributo nueva 'marte 'lunas)
                (valor-de-atributo planetas 'marte 'lunas)))
        '(3 2))
(probar "en la base vacía" (base-con-valor '() 'luna 'color 'gris) '((luna color gris)))
;;; contexto
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

(define precios '((yerba . 3000) (azucar . 1200)))
;;; predecir
(define precios-2 (sobrescrita 'yerba 3300 precios))
(valor-de 'yerba precios-2 0)                  ; ⇒ 3300
; sobrescrita reemplaza el par de la yerba en su lugar.
(valor-de 'yerba precios 0)                    ; ⇒ 3000
; precios no cambió: sobrescrita devolvió una tabla nueva.
(define precios-3 (extendida 'cafe 5000 precios-2))
precios-3                                      ; ⇒ ((cafe . 5000) (yerba . 3300) (azucar . 1200))
; extendida pone el par nuevo adelante de precios-2.
precios                                        ; ⇒ ((yerba . 3000) (azucar . 1200))
; Ninguna de las dos operaciones tocó la tabla del principio.
(define precios-4 (extendida 'yerba 2900 precios-3))
(valor-de 'yerba precios-4 0)                  ; ⇒ 2900
; El par nuevo de la yerba tapa al de precios-3, que sigue en la lista.
(length precios-4)                             ; ⇒ 4
; Cuatro pares: el de la yerba está dos veces, uno tapado.
(valor-de 'yerba precios-3 0)                  ; ⇒ 3300
; precios-3 sigue con su propio par de la yerba.
(valor-de 'te precios-4 0)                     ; ⇒ 0
; El té no está en ninguna tabla: vale el valor por omisión.
