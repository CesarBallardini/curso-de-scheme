; fuentes: HtDP2e-ej-427, HtDP2e-ej-442, COMP210-S03-Lab09
;;; propuesto
; ordenada-hibrida: l ordenada de menor a mayor como en el ordenamiento
; rápido, salvo que una lista de menos de umbral elementos se ordena por
; inserción. umbral es un natural mayor que 0; con umbral 1 no se usa
; nunca la inserción.
; comparaciones-de-ordenada-hibrida: cuántas comparaciones hace
; (ordenada-hibrida umbral l): las de la inserción con una lista corta, y
; las de partir y ordenar cada parte con una larga.
; llamadas-de-ordenada-hibrida: cuántas veces se llama ordenada-hibrida,
; contando la primera; una llamada que pasa a la inserción cuenta 1.
; (ordenada-hibrida 4 '(5 2 8 1 9 3 7)) ; ⇒ (1 2 3 5 7 8 9)
; (comparaciones-de-ordenada-hibrida 4 '(5 2 8 1 9 3 7)) ; ⇒ 12
; (llamadas-de-ordenada-hibrida 4 '(5 2 8 1 9 3 7)) ; ⇒ 3

; Ya están escritas, de la sección 3.10: la inserción, la mezcla y el
; ordenamiento rápido, con sus cuentas de comparaciones; intervalo (3.6)
; y numeros-al-azar (3.7), que devuelve el par
; (lista . semilla-siguiente).
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-insertado-en-orden x l)
  (cond ((null? l) 0)
        ((<= x (car l)) 1)
        (else (+ 1 (comparaciones-de-insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-insercion l)
  (if (null? l)
      0
      (+ (comparaciones-de-ordenada-por-insercion (cdr l))
         (comparaciones-de-insertado-en-orden
          (car l) (ordenada-por-insercion (cdr l))))))


; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (list (en-posiciones-impares l) (en-posiciones-pares l)))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((mitades (repartidas l)))
        (mezcla (ordenada-por-mezcla (car mitades))
                (ordenada-por-mezcla (car (cdr mitades)))))))

; firma: (lista-de numero) (lista-de numero) -> natural
(define (comparaciones-de-mezcla a b)
  (cond ((null? a) 0)
        ((null? b) 0)
        ((<= (car a) (car b)) (+ 1 (comparaciones-de-mezcla (cdr a) b)))
        (else (+ 1 (comparaciones-de-mezcla a (cdr b))))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      0
      (let ((mitades (repartidas l)))
        (+ (comparaciones-de-ordenada-por-mezcla (car mitades))
           (comparaciones-de-ordenada-por-mezcla (car (cdr mitades)))
           (comparaciones-de-mezcla
            (ordenada-por-mezcla (car mitades))
            (ordenada-por-mezcla (car (cdr mitades))))))))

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

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-particion x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-particion x (cdr l)))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-particion l)
  (if (null? l)
      0
      (let ((partes (particion (car l) (cdr l))))
        (+ (comparaciones-de-particion (car l) (cdr l))
           (comparaciones-de-ordenada-por-particion (car partes))
           (comparaciones-de-ordenada-por-particion (cdr partes))))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural natural entero -> (par-de (lista-de natural) entero)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural (lista-de numero) -> (lista-de numero)
(define (ordenada-hibrida umbral l)
  ...)

; firma: natural (lista-de numero) -> natural
(define (comparaciones-de-ordenada-hibrida umbral l)
  ...)

; firma: natural (lista-de numero) -> natural
(define (llamadas-de-ordenada-hibrida umbral l)
  ...)

; Tres listas de 64 números para comparar.
(define al-azar (car (numeros-al-azar 64 1000 2026)))
(define ordenadas (intervalo 1 64))
(define al-reves (reverse (intervalo 1 64)))
;;; solucion
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-insertado-en-orden x l)
  (cond ((null? l) 0)
        ((<= x (car l)) 1)
        (else (+ 1 (comparaciones-de-insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-insercion l)
  (if (null? l)
      0
      (+ (comparaciones-de-ordenada-por-insercion (cdr l))
         (comparaciones-de-insertado-en-orden
          (car l) (ordenada-por-insercion (cdr l))))))


; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (list (en-posiciones-impares l) (en-posiciones-pares l)))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((mitades (repartidas l)))
        (mezcla (ordenada-por-mezcla (car mitades))
                (ordenada-por-mezcla (car (cdr mitades)))))))

; firma: (lista-de numero) (lista-de numero) -> natural
(define (comparaciones-de-mezcla a b)
  (cond ((null? a) 0)
        ((null? b) 0)
        ((<= (car a) (car b)) (+ 1 (comparaciones-de-mezcla (cdr a) b)))
        (else (+ 1 (comparaciones-de-mezcla a (cdr b))))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      0
      (let ((mitades (repartidas l)))
        (+ (comparaciones-de-ordenada-por-mezcla (car mitades))
           (comparaciones-de-ordenada-por-mezcla (car (cdr mitades)))
           (comparaciones-de-mezcla
            (ordenada-por-mezcla (car mitades))
            (ordenada-por-mezcla (car (cdr mitades))))))))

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

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-particion x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-particion x (cdr l)))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-particion l)
  (if (null? l)
      0
      (let ((partes (particion (car l) (cdr l))))
        (+ (comparaciones-de-particion (car l) (cdr l))
           (comparaciones-de-ordenada-por-particion (car partes))
           (comparaciones-de-ordenada-por-particion (cdr partes))))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural natural entero -> (par-de (lista-de natural) entero)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; Una lista corta va a la inserción; una larga se parte alrededor del
; primero, como en ordenada-por-particion, y cada parte se ordena con el
; mismo umbral.
; firma: natural (lista-de numero) -> (lista-de numero)
(define (ordenada-hibrida umbral l)
  (if (< (length l) umbral)
      (ordenada-por-insercion l)
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-hibrida umbral (car partes))
                (cons (car l) (ordenada-hibrida umbral (cdr partes)))))))

; Los mismos dos casos: las de la inserción, o las de partir más las de
; ordenar cada parte.
; firma: natural (lista-de numero) -> natural
(define (comparaciones-de-ordenada-hibrida umbral l)
  (if (< (length l) umbral)
      (comparaciones-de-ordenada-por-insercion l)
      (let ((partes (particion (car l) (cdr l))))
        (+ (comparaciones-de-particion (car l) (cdr l))
           (comparaciones-de-ordenada-hibrida umbral (car partes))
           (comparaciones-de-ordenada-hibrida umbral (cdr partes))))))

; Esta llamada, más las de ordenar cada parte.
; firma: natural (lista-de numero) -> natural
(define (llamadas-de-ordenada-hibrida umbral l)
  (if (< (length l) umbral)
      1
      (let ((partes (particion (car l) (cdr l))))
        (+ 1
           (llamadas-de-ordenada-hibrida umbral (car partes))
           (llamadas-de-ordenada-hibrida umbral (cdr partes))))))
;;; alternativa contada
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-insertado-en-orden x l)
  (cond ((null? l) 0)
        ((<= x (car l)) 1)
        (else (+ 1 (comparaciones-de-insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-insercion l)
  (if (null? l)
      0
      (+ (comparaciones-de-ordenada-por-insercion (cdr l))
         (comparaciones-de-insertado-en-orden
          (car l) (ordenada-por-insercion (cdr l))))))


; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (list (en-posiciones-impares l) (en-posiciones-pares l)))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((mitades (repartidas l)))
        (mezcla (ordenada-por-mezcla (car mitades))
                (ordenada-por-mezcla (car (cdr mitades)))))))

; firma: (lista-de numero) (lista-de numero) -> natural
(define (comparaciones-de-mezcla a b)
  (cond ((null? a) 0)
        ((null? b) 0)
        ((<= (car a) (car b)) (+ 1 (comparaciones-de-mezcla (cdr a) b)))
        (else (+ 1 (comparaciones-de-mezcla a (cdr b))))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      0
      (let ((mitades (repartidas l)))
        (+ (comparaciones-de-ordenada-por-mezcla (car mitades))
           (comparaciones-de-ordenada-por-mezcla (car (cdr mitades)))
           (comparaciones-de-mezcla
            (ordenada-por-mezcla (car mitades))
            (ordenada-por-mezcla (car (cdr mitades))))))))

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

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-particion x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-particion x (cdr l)))))

; firma: (lista-de numero) -> natural
(define (comparaciones-de-ordenada-por-particion l)
  (if (null? l)
      0
      (let ((partes (particion (car l) (cdr l))))
        (+ (comparaciones-de-particion (car l) (cdr l))
           (comparaciones-de-ordenada-por-particion (car partes))
           (comparaciones-de-ordenada-por-particion (cdr partes))))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural natural entero -> (par-de (lista-de natural) entero)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; hibrida-contada: el par (lista-ordenada . comparaciones), en una sola
; recursión; con una lista corta, la cuenta es la de la inserción.
; firma: natural (lista-de numero) -> (par-de (lista-de numero) natural)
(define (hibrida-contada umbral l)
  (if (< (length l) umbral)
      (cons (ordenada-por-insercion l)
            (comparaciones-de-ordenada-por-insercion l))
      (let* ((partes (particion (car l) (cdr l)))
             (menores (hibrida-contada umbral (car partes)))
             (mayores (hibrida-contada umbral (cdr partes))))
        (cons (append (car menores) (cons (car l) (car mayores)))
              (+ (length (cdr l)) (cdr menores) (cdr mayores))))))

; firma: natural (lista-de numero) -> (lista-de numero)
(define (ordenada-hibrida umbral l)
  (car (hibrida-contada umbral l)))

; firma: natural (lista-de numero) -> natural
(define (comparaciones-de-ordenada-hibrida umbral l)
  (cdr (hibrida-contada umbral l)))

; firma: natural (lista-de numero) -> natural
(define (llamadas-de-ordenada-hibrida umbral l)
  (if (< (length l) umbral)
      1
      (let ((partes (particion (car l) (cdr l))))
        (+ 1
           (llamadas-de-ordenada-hibrida umbral (car partes))
           (llamadas-de-ordenada-hibrida umbral (cdr partes))))))
;;; pruebas
(define al-azar (car (numeros-al-azar 64 1000 2026)))
(define ordenadas (intervalo 1 64))
(define al-reves (reverse (intervalo 1 64)))
(define siete '(5 2 8 1 9 3 7))
(probar "ordenada-hibrida: siete números"
        (ordenada-hibrida 4 siete)
        '(1 2 3 5 7 8 9))
(probar "ordenada-hibrida: con repetidos"
        (ordenada-hibrida 3 '(4 4 1 4 9 0 4))
        '(0 1 4 4 4 4 9))
(probar "ordenada-hibrida: la vacía" (ordenada-hibrida 1 '()) '())
(probar "ordenada-hibrida: al azar, con cualquier umbral"
        (map (lambda (u) (equal? (ordenada-hibrida u al-azar) (sort al-azar <)))
             '(1 2 8 16 65))
        '(#t #t #t #t #t))
(probar "comparaciones: siete números, umbral 4"
        (comparaciones-de-ordenada-hibrida 4 siete)
        12)
(probar "comparaciones: con umbral 1 es el rápido"
        (map (lambda (l) (= (comparaciones-de-ordenada-hibrida 1 l)
                            (comparaciones-de-ordenada-por-particion l)))
             (list siete al-azar ordenadas))
        '(#t #t #t))
(probar "comparaciones: con un umbral mayor que el largo es la inserción"
        (map (lambda (l) (= (comparaciones-de-ordenada-hibrida 65 l)
                            (comparaciones-de-ordenada-por-insercion l)))
             (list siete al-azar al-reves))
        '(#t #t #t))
(probar "comparaciones: al azar, umbrales 1, 8, 16 y 32"
        (map (lambda (u) (comparaciones-de-ordenada-hibrida u al-azar)) '(1 8 16 32))
        '(351 353 432 457))
(probar "comparaciones: ya ordenada, sigue siendo cuadrática"
        (comparaciones-de-ordenada-hibrida 8 ordenadas)
        2001)
(probar "llamadas: siete números, umbral 4"
        (llamadas-de-ordenada-hibrida 4 siete)
        3)
(probar "llamadas: con umbral 1, dos por elemento más una"
        (map (lambda (l) (llamadas-de-ordenada-hibrida 1 l)) (list '() siete al-azar ordenadas))
        '(1 15 129 129))
(probar "llamadas: al azar, umbrales 8, 16 y 65"
        (map (lambda (u) (llamadas-de-ordenada-hibrida u al-azar)) '(8 16 65))
        '(29 13 1))
;;; clasificar
; opciones: inserción, mezcla, rápido, empate
"Con los 64 números de ordenadas, ¿cuál hace menos comparaciones?" ; ⇒ inserción
; La inserción hace 63: cada elemento se compara una vez con el primero del resto ordenado. La mezcla hace 321, y el rápido, 2016: con la lista ordenada, cada pivote es el menor.
"Con los 64 números de al-reves, ¿cuál hace menos comparaciones?" ; ⇒ mezcla
; La mezcla hace 321, las mismas que con la lista ordenada. La inserción y el rápido hacen 2016.
"Con los 64 números de al-reves, ¿cuál hace más comparaciones?" ; ⇒ empate
; La inserción y el rápido hacen 2016 cada uno, 63 · 64 / 2. Con la lista al revés, cada pivote del rápido es el mayor, y la parte de los menores es todo el resto, otra vez al revés.
"Con los 64 números de al-azar, ¿cuál hace menos comparaciones?" ; ⇒ mezcla
; La mezcla hace 302, el rápido 351 y la inserción 919. Con datos al azar, el rápido parte más o menos por la mitad, y queda cerca de la mezcla.
"¿Cuál hace siempre del orden de n log n comparaciones, sea cual sea el orden de la lista?" ; ⇒ mezcla
; La mezcla parte por posiciones, no por valores: las mitades miden lo mismo con cualquier orden. La inserción va de 63 a 2016, y el rápido, de 351 a 2016.
