; fuentes: CA-12.10
;;; propuesto
; llamadas-de-mejor-caja: cuántas veces se llama a mejor-caja, la del
; ejemplo 5-9-mochila, para calcular (mejor-caja bombones limite),
; contando la primera llamada. mejor-caja y todo lo que usa ya están
; escritos.
; (llamadas-de-mejor-caja surtido 10) ; ⇒ 20

; Del ejemplo 5-9-mochila.
; firma: simbolo natural-positivo natural -> bombon
(define (crea-bombon nombre peso puntaje)
  (list nombre peso puntaje))

; firma: bombon -> simbolo
(define (bombon-nombre b) (car b))

; firma: bombon -> natural-positivo
(define (bombon-peso b) (cadr b))

; firma: bombon -> natural
(define (bombon-puntaje b) (caddr b))

(define surtido
  (list (crea-bombon 'trufa 13 10)
        (crea-bombon 'menta 7 3)
        (crea-bombon 'almendra 8 6)
        (crea-bombon 'licor 21 3)
        (crea-bombon 'coco 14 1)
        (crea-bombon 'dulce-de-leche 10 7)))

; firma: (lista-de bombon) -> natural
(define (puntaje-de-caja caja)
  (apply + (map bombon-puntaje caja)))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: (lista-de bombon) natural -> (lista-de bombon)
(define (mejor-caja bombones limite)
  (cond ((null? bombones) '())
        ((> (bombon-peso (car bombones)) limite)
         (mejor-caja (cdr bombones) limite))
        (else
         (argumento-maximo
          puntaje-de-caja
          (list (mejor-caja (cdr bombones) limite)
                (cons (car bombones)
                      (mejor-caja bombones
                                  (- limite (bombon-peso (car bombones))))))))))

; firma: (lista-de bombon) natural -> natural-positivo
(define (llamadas-de-mejor-caja bombones limite)
  ...)
;;; solucion
; firma: simbolo natural-positivo natural -> bombon
(define (crea-bombon nombre peso puntaje)
  (list nombre peso puntaje))

; firma: bombon -> simbolo
(define (bombon-nombre b) (car b))

; firma: bombon -> natural-positivo
(define (bombon-peso b) (cadr b))

; firma: bombon -> natural
(define (bombon-puntaje b) (caddr b))

(define surtido
  (list (crea-bombon 'trufa 13 10)
        (crea-bombon 'menta 7 3)
        (crea-bombon 'almendra 8 6)
        (crea-bombon 'licor 21 3)
        (crea-bombon 'coco 14 1)
        (crea-bombon 'dulce-de-leche 10 7)))

; firma: (lista-de bombon) -> natural
(define (puntaje-de-caja caja)
  (apply + (map bombon-puntaje caja)))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: (lista-de bombon) natural -> (lista-de bombon)
(define (mejor-caja bombones limite)
  (cond ((null? bombones) '())
        ((> (bombon-peso (car bombones)) limite)
         (mejor-caja (cdr bombones) limite))
        (else
         (argumento-maximo
          puntaje-de-caja
          (list (mejor-caja (cdr bombones) limite)
                (cons (car bombones)
                      (mejor-caja bombones
                                  (- limite (bombon-peso (car bombones))))))))))

; Los mismos tres casos que mejor-caja. Cada caso cuenta su propia
; llamada, el 1, y suma las llamadas que hace: ninguna, una o dos.
; firma: (lista-de bombon) natural -> natural-positivo
(define (llamadas-de-mejor-caja bombones limite)
  (cond ((null? bombones) 1)
        ((> (bombon-peso (car bombones)) limite)
         (+ 1 (llamadas-de-mejor-caja (cdr bombones) limite)))
        (else
         (+ 1
            (llamadas-de-mejor-caja (cdr bombones) limite)
            (llamadas-de-mejor-caja bombones
                                    (- limite (bombon-peso (car bombones))))))))
;;; pruebas
(probar "sin bombones, solo la primera" (llamadas-de-mejor-caja '() 30) 1)
(probar "ninguno entra: una por bombón y la de la lista vacía"
        (llamadas-de-mejor-caja surtido 0)
        7)
(probar "un solo bombón que entra dos veces"
        (llamadas-de-mejor-caja (list (crea-bombon 'nuez 5 2)) 12)
        6)
(probar "10 gramos" (llamadas-de-mejor-caja surtido 10) 20)
(probar "20 gramos" (llamadas-de-mejor-caja surtido 20) 58)
(probar "40 gramos" (llamadas-de-mejor-caja surtido 40) 368)
(probar "60 gramos" (llamadas-de-mejor-caja surtido 60) 1425)
;;; contexto
; Del ejemplo 5-9-mochila.
; firma: simbolo natural-positivo natural -> bombon
(define (crea-bombon nombre peso puntaje)
  (list nombre peso puntaje))

; firma: bombon -> simbolo
(define (bombon-nombre b) (car b))

; firma: bombon -> natural-positivo
(define (bombon-peso b) (cadr b))

; firma: bombon -> natural
(define (bombon-puntaje b) (caddr b))

(define surtido
  (list (crea-bombon 'trufa 13 10)
        (crea-bombon 'menta 7 3)
        (crea-bombon 'almendra 8 6)
        (crea-bombon 'licor 21 3)
        (crea-bombon 'coco 14 1)
        (crea-bombon 'dulce-de-leche 10 7)))

; firma: (lista-de bombon) -> natural
(define (peso-de-caja caja)
  (apply + (map bombon-peso caja)))

; firma: (lista-de bombon) -> natural
(define (puntaje-de-caja caja)
  (apply + (map bombon-puntaje caja)))
;;; clasificar
; opciones: en cajas óptimas de muchos límites, solo en la caja óptima de 7 gramos, en ninguna caja óptima
"La trufa: 13 gramos, 10 puntos." ; ⇒ en cajas óptimas de muchos límites
; Es la de más puntaje, y la de más puntaje por gramo: 10/13, algo más de 0,76. Desde 13 gramos aparece en muchas cajas óptimas, por ejemplo la de 30 (trufa y dos almendras, 22 puntos) y la de 40 (tres trufas, 30 puntos).
"La menta: 7 gramos, 3 puntos." ; ⇒ solo en la caja óptima de 7 gramos
; Con 7 gramos es lo único que entra, y la caja (menta) es la óptima. Desde 8 gramos entra una almendra, que da el doble por un gramo más, y la menta no vuelve a estar en ninguna caja óptima: mejor-caja lo confirma de 0 a 60 gramos, y una cuenta más larga, hasta 400.
"La almendra: 8 gramos, 6 puntos." ; ⇒ en cajas óptimas de muchos límites
; Da 0,75 puntos por gramo, casi lo mismo que la trufa, y pesa poco: completa bien los huecos. La caja óptima de 25 gramos lleva tres.
"El licor: 21 gramos, 3 puntos." ; ⇒ en ninguna caja óptima
; La menta lo domina: pesa menos (7 contra 21) y da lo mismo (3). En cualquier caja con un licor, cambiarlo por una menta deja el mismo puntaje con 14 gramos menos, y en esos 14 gramos entra al menos una almendra más: ninguna caja con licor es óptima.
"El coco: 14 gramos, 1 punto." ; ⇒ en ninguna caja óptima
; También lo domina la menta, que pesa la mitad y da el triple: cambiar el coco por una menta sube el puntaje y libera 7 gramos.
"El dulce de leche: 10 gramos, 7 puntos." ; ⇒ en cajas óptimas de muchos límites
; 0,7 puntos por gramo. La caja óptima de 20 gramos lleva dos, y la de 10, uno.
;;; escribir
; ? Los nombres de los bombones de la caja óptima de 20 gramos, armada a mano, como una lista de símbolos.
'(dulce-de-leche dulce-de-leche)
; Dos de dulce de leche pesan justo 20 gramos y dan 14 puntos. Una trufa (13 gramos, 10 puntos) deja 7 gramos, donde solo entra una menta: 13 puntos. Dos almendras dan 12. Ninguna otra combinación pasa de 14.
; ? El puntaje de la caja óptima de 20 gramos.
14
; ? Los nombres de los bombones de la caja óptima de 25 gramos, armada a mano.
'(almendra almendra almendra)
; Tres almendras pesan 24 gramos y dan 18 puntos. Una trufa con una almendra pesa 21 y da 16; dos de dulce de leche, 14; una trufa con un dulce de leche pesa 23 y da 17.
; ? El puntaje de la caja óptima de 25 gramos.
18
