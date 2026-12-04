; fuentes: TEC-T1-2.5, HtDP2e-ej-424, HtDP2e-ej-425, HtDP2e-ej-431, C211-24-Lec23, CS017-F07-Lab06, CS017-F17-Lab10
; El ordenamiento rápido: el primero es el pivote, el resto se parte en
; los menores y los mayores o iguales, cada parte se ordena, y se pegan
; con el pivote en el medio. La recursión no va sobre el cdr sino sobre
; listas que arma la partición: es una recursión generativa.

; particion, del ejercicio 3-5-32: el par (menores . mayores-o-iguales)
; de los elementos de l, comparados con x.
; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (particion x (cdr l))))
        (if (< (car l) x)
            (cons (cons (car l) (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (cons (car l) (cdr del-resto)))))))

(particion 5 '(2 8 1 9 3 7))                   ; ⇒ ((2 1 3) 8 9 7)

; ordenada-por-particion: la lista vacía ya está ordenada. Si no, los
; menores que el primero, ordenados, delante del primero, y detrás los
; mayores o iguales, ordenados.
; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-particion l)
  (if (null? l)
      '()
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-por-particion (car partes))
                (cons (car l) (ordenada-por-particion (cdr partes)))))))

(ordenada-por-particion '(5 2 8 1 9 3 7))      ; ⇒ (1 2 3 5 7 8 9)
(ordenada-por-particion '(4 4 1 4))            ; ⇒ (1 4 4 4)
(ordenada-por-particion '())                   ; ⇒ ()

; Los pasos de la primera llamada: partir, ordenar cada parte y pegar.
(ordenada-por-particion '(2 1 3))              ; ⇒ (1 2 3)
(ordenada-por-particion '(8 9 7))              ; ⇒ (7 8 9)
(append '(1 2 3) (cons 5 '(7 8 9)))            ; ⇒ (1 2 3 5 7 8 9)

; comparaciones-de-particion: un < por cada elemento de l.
; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-particion x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-particion x (cdr l)))))

; Las de partir el resto, más las de ordenar cada parte.
; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-particion l)
  (if (null? l)
      0
      (let ((partes (particion (car l) (cdr l))))
        (+ (comparaciones-de-particion (car l) (cdr l))
           (comparaciones-de-ordenada-por-particion (car partes))
           (comparaciones-de-ordenada-por-particion (cdr partes))))))

(comparaciones-de-ordenada-por-particion '(5 2 8 1 9 3 7)) ; ⇒ 10

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Mezclada, cada pivote parte más o menos por la mitad; ordenada, el
; pivote es el menor, y la parte de los menores queda vacía.
(comparaciones-de-ordenada-por-particion '(5 2 7 1 8 3 6 4)) ; ⇒ 13
(comparaciones-de-ordenada-por-particion (intervalo 1 8))    ; ⇒ 28
(define treinta-y-dos-mezcladas
  '(16 4 25 9 30 1 12 20 6 28 14 2 22 10 18 27
    8 31 3 24 13 29 5 17 11 26 7 21 15 32 19 23))
(comparaciones-de-ordenada-por-particion treinta-y-dos-mezcladas) ; ⇒ 109
(comparaciones-de-ordenada-por-particion (intervalo 1 32))        ; ⇒ 496
