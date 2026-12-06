; fuentes: ML-5-ej3, ML-5.20, 61A-LIB-resist, DP-Q3.1-3, DP-Q3.3-1, PLLC-ej-condicionales-y-pares-tipados, PLLC-ej-tipos-recursivos
; Un tipo recursivo tiene una variante que contiene otro valor del mismo
; tipo. La lista ya era uno: es la vacía, o un par con un elemento y otra
; lista. La función sigue a la definición: una cláusula por variante, y
; una llamada recursiva por cada parte que es del mismo tipo.

; Una lista de números es '(), o (cons n l) con n un número y l una
; lista de números. Dos variantes; la segunda contiene una lista.
; firma: (lista-de numero) -> numero
(define (suma l)
  (cond ((null? l) 0)
        ((pair? l) (+ (car l) (suma (cdr l))))))

(suma '(4 5 6))                                ; ⇒ 15

; Un envuelto es un número, o una caja que contiene un envuelto.
; firma: envuelto -> envuelto
(define (crea-caja contenido)
  (list 'caja contenido))

; firma: a -> booleano
(define (caja? x)
  (and (pair? x) (eq? (car x) 'caja)))

; firma: envuelto -> envuelto
(define (caja-contenido c)
  (cadr c))

; Valores típicos del tipo: uno por cada manera de construirlo.
7                                              ; ⇒ 7
(crea-caja 7)                                  ; ⇒ (caja 7)
(crea-caja (crea-caja 7))                      ; ⇒ (caja (caja 7))

; capas: cuántas cajas hay que abrir para llegar al número.
; firma: envuelto -> natural
(define (capas e)
  (cond ((number? e) 0)
        ((caja? e) (+ 1 (capas (caja-contenido e))))))

; desenvuelto: el número del fondo.
; firma: envuelto -> numero
(define (desenvuelto e)
  (cond ((number? e) e)
        ((caja? e) (desenvuelto (caja-contenido e)))))

(capas (crea-caja (crea-caja (crea-caja 7))))  ; ⇒ 3
(desenvuelto (crea-caja (crea-caja 7)))        ; ⇒ 7
(capas 7)                                      ; ⇒ 0

; Un circuito es una resistencia (su valor en ohmios, un número), dos
; circuitos en serie, o dos circuitos en paralelo. Las dos últimas
; variantes contienen dos circuitos cada una.
; firma: circuito circuito -> circuito
(define (crea-serie a b)
  (list 'serie a b))

; firma: circuito circuito -> circuito
(define (crea-paralelo a b)
  (list 'paralelo a b))

; firma: a -> booleano
(define (serie? x)
  (and (pair? x) (eq? (car x) 'serie)))

; firma: a -> booleano
(define (paralelo? x)
  (and (pair? x) (eq? (car x) 'paralelo)))

; Las dos variantes compuestas tienen la misma forma, y comparten los
; selectores.
; firma: circuito -> circuito
(define (primera-parte c)
  (cadr c))

; firma: circuito -> circuito
(define (segunda-parte c)
  (caddr c))

; resistencia-total: en serie se suman; en paralelo, el producto sobre
; la suma. Dos llamadas recursivas, una por cada parte.
; firma: circuito -> numero
(define (resistencia-total c)
  (cond ((number? c) c)
        ((serie? c)
         (+ (resistencia-total (primera-parte c))
            (resistencia-total (segunda-parte c))))
        ((paralelo? c)
         (let ((r1 (resistencia-total (primera-parte c)))
               (r2 (resistencia-total (segunda-parte c))))
           (/ (* r1 r2) (+ r1 r2))))))

; resistores: cuántas resistencias tiene el circuito.
; firma: circuito -> natural
(define (resistores c)
  (cond ((number? c) 1)
        (else (+ (resistores (primera-parte c))
                 (resistores (segunda-parte c))))))

(define placa (crea-serie 10 (crea-paralelo 6 3)))

placa                                          ; ⇒ (serie 10 (paralelo 6 3))
(resistencia-total (crea-paralelo 6 3))        ; ⇒ 2
(resistencia-total placa)                      ; ⇒ 12
(resistores placa)                             ; ⇒ 3
(resistencia-total (crea-paralelo placa (crea-serie 4 8))) ; ⇒ 6
(resistores (crea-paralelo placa (crea-serie 4 8)))        ; ⇒ 5
