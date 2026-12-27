; fuentes: HtDP2e-ej-426, HtDP2e-ej-428, HtDP2e-ej-434, HtDP2e-ej-435, HtDP2e-ej-441
;;; propuesto
; llamadas-de-ordenada-por-particion: cuántas llamadas hace
; ordenada-por-particion, contando la primera.
; ordenada-con-caso-de-uno: como ordenada-por-particion, pero una lista
; de un elemento ya está ordenada, sin partirla.
; llamadas-de-ordenada-con-caso-de-uno: sus llamadas.
; (llamadas-de-ordenada-por-particion '(3 1 2))  ; ⇒ 7
; (llamadas-de-ordenada-con-caso-de-uno '(3 1 2)) ; ⇒ 3

; Ya están escritas, del ejemplo 3-10-rapido.
; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (particion x (cdr l))))
        (if (< (car l) x)
            (cons (cons (car l) (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (cons (car l) (cdr del-resto)))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-particion l)
  (if (null? l)
      '()
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-por-particion (car partes))
                (cons (car l) (ordenada-por-particion (cdr partes)))))))

; firma: (lista-de numero) -> natural
(define (llamadas-de-ordenada-por-particion l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-con-caso-de-uno l)
  ...)

; firma: (lista-de numero) -> natural
(define (llamadas-de-ordenada-con-caso-de-uno l)
  ...)
;;; solucion
; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (particion x (cdr l))))
        (if (< (car l) x)
            (cons (cons (car l) (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (cons (car l) (cdr del-resto)))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-particion l)
  (if (null? l)
      '()
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-por-particion (car partes))
                (cons (car l) (ordenada-por-particion (cdr partes)))))))

; La gemela: la vacía es una llamada; las demás, una más las de las dos
; partes.
; firma: (lista-de numero) -> natural
(define (llamadas-de-ordenada-por-particion l)
  (if (null? l)
      1
      (let ((partes (particion (car l) (cdr l))))
        (+ 1
           (llamadas-de-ordenada-por-particion (car partes))
           (llamadas-de-ordenada-por-particion (cdr partes))))))

; Un caso trivial más: la lista de un elemento.
; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-con-caso-de-uno l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-con-caso-de-uno (car partes))
                (cons (car l) (ordenada-con-caso-de-uno (cdr partes)))))))

; firma: (lista-de numero) -> natural
(define (llamadas-de-ordenada-con-caso-de-uno l)
  (if (or (null? l) (null? (cdr l)))
      1
      (let ((partes (particion (car l) (cdr l))))
        (+ 1
           (llamadas-de-ordenada-con-caso-de-uno (car partes))
           (llamadas-de-ordenada-con-caso-de-uno (cdr partes))))))
;;; alternativa por-el-largo
; Cada elemento es el pivote de una sola llamada, y cada llamada con
; pivote abre dos: 2n + 1 llamadas, sea cual sea el orden. Con el caso de
; uno no hay fórmula por el largo: depende de la forma del árbol.
; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (particion x (cdr l))))
        (if (< (car l) x)
            (cons (cons (car l) (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (cons (car l) (cdr del-resto)))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-particion l)
  (if (null? l)
      '()
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-por-particion (car partes))
                (cons (car l) (ordenada-por-particion (cdr partes)))))))

; firma: (lista-de numero) -> natural
(define (llamadas-de-ordenada-por-particion l)
  (+ (* 2 (length l)) 1))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-con-caso-de-uno l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-con-caso-de-uno (car partes))
                (cons (car l) (ordenada-con-caso-de-uno (cdr partes)))))))

; firma: (lista-de numero) -> natural
(define (llamadas-de-ordenada-con-caso-de-uno l)
  (if (or (null? l) (null? (cdr l)))
      1
      (let ((partes (particion (car l) (cdr l))))
        (+ 1
           (llamadas-de-ordenada-con-caso-de-uno (car partes))
           (llamadas-de-ordenada-con-caso-de-uno (cdr partes))))))
;;; pruebas
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))
(define mezclada '(5 2 8 1 9 3 7))
(probar "llamadas: la vacía" (llamadas-de-ordenada-por-particion '()) 1)
(probar "llamadas: un elemento" (llamadas-de-ordenada-por-particion '(6)) 3)
(probar "llamadas: mezclada" (llamadas-de-ordenada-por-particion mezclada) 15)
(probar "llamadas: ordenada" (llamadas-de-ordenada-por-particion (intervalo 1 10)) 21)
(probar "llamadas: con repetidos" (llamadas-de-ordenada-por-particion '(4 4 1 4)) 9)
(probar "con caso de uno: ordena" (ordenada-con-caso-de-uno mezclada) '(1 2 3 5 7 8 9))
(probar "con caso de uno: la vacía" (ordenada-con-caso-de-uno '()) '())
(probar "con caso de uno: un elemento" (ordenada-con-caso-de-uno '(6)) '(6))
(probar "con caso de uno: con repetidos" (ordenada-con-caso-de-uno '(4 4 1 4)) '(1 4 4 4))
(probar "con caso de uno: al revés"
        (ordenada-con-caso-de-uno '(9 8 7 6 5 4 3 2 1))
        (intervalo 1 9))
(probar "con caso de uno: lo mismo que sin él"
        (ordenada-con-caso-de-uno '(16 4 25 9 30 1 12 20 6 28 14 2 22 10 18 27))
        (ordenada-por-particion '(16 4 25 9 30 1 12 20 6 28 14 2 22 10 18 27)))
(probar "llamadas con caso de uno: la vacía" (llamadas-de-ordenada-con-caso-de-uno '()) 1)
(probar "llamadas con caso de uno: un elemento" (llamadas-de-ordenada-con-caso-de-uno '(6)) 1)
(probar "llamadas con caso de uno: mezclada" (llamadas-de-ordenada-con-caso-de-uno mezclada) 7)
(probar "llamadas con caso de uno: ordenada"
        (llamadas-de-ordenada-con-caso-de-uno (intervalo 1 10))
        19)
(probar "llamadas con caso de uno: con repetidos"
        (llamadas-de-ordenada-con-caso-de-uno '(4 4 1 4))
        5)
;;; contexto
(define (particion x l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (particion x (cdr l))))
        (if (< (car l) x)
            (cons (cons (car l) (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (cons (car l) (cdr del-resto)))))))

(define (ordenada-por-particion l)
  (if (null? l)
      '()
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-por-particion (car partes))
                (cons (car l) (ordenada-por-particion (cdr partes)))))))

; Los menores que x, los mayores que x, y los menores o iguales, de toda l.
(define (menores x l)
  (cond ((null? l) '())
        ((< (car l) x) (cons (car l) (menores x (cdr l))))
        (else (menores x (cdr l)))))

(define (mayores x l)
  (cond ((null? l) '())
        ((> (car l) x) (cons (car l) (mayores x (cdr l))))
        (else (mayores x (cdr l)))))

(define (menores-o-iguales x l)
  (cond ((null? l) '())
        ((<= (car l) x) (cons (car l) (menores-o-iguales x (cdr l))))
        (else (menores-o-iguales x (cdr l)))))

; Dos versiones que parten la lista entera, sin sacar el pivote.
(define (ordenada-que-pierde l)
  (if (null? l)
      '()
      (append (ordenada-que-pierde (menores (car l) l))
              (list (car l))
              (ordenada-que-pierde (mayores (car l) l)))))

(define (ordenada-que-no-termina l)
  (if (null? l)
      '()
      (append (ordenada-que-no-termina (menores-o-iguales (car l) l))
              (list (car l))
              (ordenada-que-no-termina (mayores (car l) l)))))
;;; predecir
(particion 3 '(1 4 2))                         ; ⇒ ((1 2) 4)
; El primer paso de (ordenada-por-particion '(3 1 4 2)): el pivote 3 parte el resto en (1 2) y (4).
(particion 1 '(2))                             ; ⇒ (() 2)
; El paso de (1 2): nada es menor que 1. El par de () y (2) se escribe (() 2).
(ordenada-por-particion '(3 1 4 2))            ; ⇒ (1 2 3 4)
; Cuatro llamadas con pivote (3, 1, 2 y 4) y cinco con la vacía: nueve llamadas y cuatro append.
(ordenada-que-pierde '(5 2 8 1))               ; ⇒ (1 2 5 8)
; Sin repetidos, partir la lista entera con < y con > funciona: el pivote no es menor ni mayor que sí mismo.
(ordenada-que-pierde '(4 4 1 4))               ; ⇒ (1 4)
; Los otros dos 4 no son menores ni mayores que el pivote: no van a ninguna parte, y se pierden.
(ordenada-que-pierde '(3 1 3 2 1))             ; ⇒ (1 2 3)
; El 1 repetido también se pierde, en la llamada con (1 2 1), donde 1 es el pivote.
(ordenada-por-particion '(4 4 1 4))            ; ⇒ (1 4 4 4)
; ordenada-por-particion parte el resto: los repetidos del pivote van con los mayores o iguales.
(ordenada-que-no-termina '())                  ; ⇒ ()
; La vacía es el caso trivial.
(ordenada-que-no-termina '(7))                 ; ⇒ no-termina
; El pivote 7 es menor o igual que sí mismo: la parte de los menores o iguales es (7), la misma lista, y la llamada se repite para siempre.
;;; clasificar
; ¿Cómo crece cada cantidad, con listas sin repetidos de n elementos?
; opciones: constante, lineal, n log n, cuadrático
"Las llamadas de ordenada-por-particion, con cualquier orden." ; ⇒ lineal
; 2n + 1: cada elemento es pivote una vez, y cada pivote abre dos llamadas.
"Los append de ordenada-por-particion." ; ⇒ lineal
; Uno por llamada con pivote: n.
"Las comparaciones, con la lista ya ordenada." ; ⇒ cuadrático
; n(n - 1)/2, como dice el texto de la sección.
"Las comparaciones, con listas mezcladas al azar, en promedio." ; ⇒ n log n
; Cada pivote parte más o menos por la mitad.
"Las llamadas que ahorra el caso de un elemento, con la lista ya ordenada." ; ⇒ constante
; 2: la cadena tiene una sola hoja, y solo ahí se ahorran sus dos llamadas con la vacía.
