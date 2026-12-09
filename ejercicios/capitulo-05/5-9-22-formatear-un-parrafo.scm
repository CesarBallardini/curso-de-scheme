; fuentes: CA-ej-format-paragraph, CA-12.25
;;; propuesto
; Un párrafo es una lista de palabras (cadenas). Se parte en líneas de
; ancho a lo sumo ancho: en una línea, las palabras van separadas por un
; espacio. El espacio sobrante de una línea es ancho menos lo que ocupa,
; y su costo, el cubo del sobrante. El costo de un formateo es la suma de
; los costos de sus líneas, salvo la última, que no cuenta.
; A. largo-de-linea: cuánto ocupa una línea con esas palabras (no vacía);
;    costo-de-linea: el cubo de su espacio sobrante.
; B. cuantas-entran: cuántas palabras, desde la primera, entran en una
;    línea de ese ancho.
; C. mejor-formateo: el formateo de menor costo, como registro con
;    crea-formateo (la lista de cuántas palabras lleva cada línea, y el
;    costo). Si todas las palabras entran en una línea, esa es la mejor,
;    de costo 0. Si no, se prueba poner en la primera línea k palabras,
;    con k de 1 a cuantas-entran, cada una seguida del mejor formateo de
;    las que quedan, y se elige la de menor costo con argumento-minimo
;    (en un empate, la de menor k). Precondición: todas las palabras
;    entran en una línea, y hay al menos una.
; D. parrafo-formateado: la lista de las líneas, cada una la lista de
;    sus palabras, repartidas con en-lineas. Sin palabras, ninguna línea;
;    si alguna palabra es más ancha que la línea, el símbolo imposible.
; E. llamadas-de-mejor-formateo: cuántas veces se llama a mejor-formateo
;    para formatear las palabras, contando la primera llamada.
; (largo-de-linea '("el" "mate" "frio")) ; ⇒ 12
; (parrafo-formateado '("aaa" "bb" "cc" "ddddd") 6) ; ⇒ (("aaa") ("bb" "cc") ("ddddd"))

; Del ejercicio 3-3-20.
; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))

; firma: (lista-de a) (lista-de numero) -> (lista-de (lista-de a))
(define (en-lineas l cantidades)
  (if (null? cantidades)
      '()
      (let ((partes (partida-en-dos l (car cantidades))))
        (cons (car partes) (en-lineas (cdr partes) (cdr cantidades))))))

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Del ejercicio 5-2-08: en un empate, el primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; Un formateo, con la barrera de la sección 4.1.
; firma: (lista-de natural-positivo) natural -> formateo
(define (crea-formateo cantidades costo)
  (list cantidades costo))

; firma: formateo -> (lista-de natural-positivo)
(define (formateo-cantidades f) (car f))

; firma: formateo -> natural
(define (formateo-costo f) (cadr f))

; firma: (lista-no-vacia-de cadena) -> natural
(define (largo-de-linea palabras)
  ...)

; firma: (lista-no-vacia-de cadena) natural -> natural
(define (costo-de-linea palabras ancho)
  ...)

; firma: (lista-de cadena) natural -> natural
(define (cuantas-entran palabras ancho)
  ...)

; firma: (lista-no-vacia-de cadena) natural -> formateo
(define (mejor-formateo palabras ancho)
  ...)

; firma: (lista-de cadena) natural -> ((lista-de (lista-de cadena)) o simbolo)
(define (parrafo-formateado palabras ancho)
  ...)

; firma: (lista-no-vacia-de cadena) natural -> natural-positivo
(define (llamadas-de-mejor-formateo palabras ancho)
  ...)
;;; solucion
; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))

; firma: (lista-de a) (lista-de numero) -> (lista-de (lista-de a))
(define (en-lineas l cantidades)
  (if (null? cantidades)
      '()
      (let ((partes (partida-en-dos l (car cantidades))))
        (cons (car partes) (en-lineas (cdr partes) (cdr cantidades))))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; firma: (lista-de natural-positivo) natural -> formateo
(define (crea-formateo cantidades costo)
  (list cantidades costo))

; firma: formateo -> (lista-de natural-positivo)
(define (formateo-cantidades f) (car f))

; firma: formateo -> natural
(define (formateo-costo f) (cadr f))

; Las letras de todas las palabras, más un espacio entre cada dos.
; firma: (lista-no-vacia-de cadena) -> natural
(define (largo-de-linea palabras)
  (+ (apply + (map string-length palabras))
     (- (length palabras) 1)))

; firma: (lista-no-vacia-de cadena) natural -> natural
(define (costo-de-linea palabras ancho)
  (let ((sobrante (- ancho (largo-de-linea palabras))))
    (* sobrante sobrante sobrante)))

; Se agregan palabras mientras la línea no pase del ancho. lugar es lo
; que queda libre; cada palabra después de la primera gasta, además, su
; espacio.
; firma: (lista-de cadena) natural -> natural
(define (cuantas-entran palabras ancho)
  (let contar ((resto palabras) (lugar ancho) (cuantas 0))
    (if (null? resto)
        cuantas
        (let ((necesita (+ (string-length (car resto))
                           (if (= cuantas 0) 0 1))))
          (if (> necesita lugar)
              cuantas
              (contar (cdr resto) (- lugar necesita) (+ cuantas 1)))))))

; Si todas entran, una sola línea, de costo 0. Si no, cada k posible:
; k palabras en la primera línea, y el mejor formateo de las que
; quedan, que list-tail separa.
; firma: (lista-no-vacia-de cadena) natural -> formateo
(define (mejor-formateo palabras ancho)
  (if (<= (largo-de-linea palabras) ancho)
      (crea-formateo (list (length palabras)) 0)
      (argumento-minimo
       formateo-costo
       (map (lambda (k)
              (let ((resto (mejor-formateo (list-tail palabras k) ancho)))
                (crea-formateo
                 (cons k (formateo-cantidades resto))
                 (+ (costo-de-linea (car (partida-en-dos palabras k)) ancho)
                    (formateo-costo resto)))))
            (intervalo 1 (cuantas-entran palabras ancho))))))

; firma: (lista-de cadena) natural -> ((lista-de (lista-de cadena)) o simbolo)
(define (parrafo-formateado palabras ancho)
  (cond ((null? palabras) '())
        ((alguno? (lambda (p) (> (string-length p) ancho)) palabras)
         'imposible)
        (else (en-lineas palabras
                         (formateo-cantidades (mejor-formateo palabras ancho))))))

; Los dos casos de mejor-formateo: una llamada si todas entran; si no,
; la propia y las de cada k.
; firma: (lista-no-vacia-de cadena) natural -> natural-positivo
(define (llamadas-de-mejor-formateo palabras ancho)
  (if (<= (largo-de-linea palabras) ancho)
      1
      (+ 1 (apply + (map (lambda (k)
                           (llamadas-de-mejor-formateo (list-tail palabras k) ancho))
                         (intervalo 1 (cuantas-entran palabras ancho)))))))
;;; alternativa con-anchos
; Como Concrete Abstractions: la búsqueda trabaja con la lista de los
; anchos de las palabras, que se calcula una vez, y no con las cadenas.
; firma: (lista-de a) numero -> (par-de (lista-de a) (lista-de a))
(define (partida-en-dos l n)
  (if (or (= n 0) (null? l))
      (cons '() l)
      (let ((partes (partida-en-dos (cdr l) (- n 1))))
        (cons (cons (car l) (car partes)) (cdr partes)))))

; firma: (lista-de a) (lista-de numero) -> (lista-de (lista-de a))
(define (en-lineas l cantidades)
  (if (null? cantidades)
      '()
      (let ((partes (partida-en-dos l (car cantidades))))
        (cons (car partes) (en-lineas (cdr partes) (cdr cantidades))))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-minimo f l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (argumento-minimo f (cdr l))))
        (if (<= (f (car l)) (f del-resto))
            (car l)
            del-resto))))

; firma: (lista-de natural-positivo) natural -> formateo
(define (crea-formateo cantidades costo)
  (list cantidades costo))

; firma: formateo -> (lista-de natural-positivo)
(define (formateo-cantidades f) (car f))

; firma: formateo -> natural
(define (formateo-costo f) (cadr f))

; Lo que ocupa una línea de palabras con esos anchos.
; firma: (lista-no-vacia-de natural) -> natural
(define (largo-con-anchos anchos)
  (+ (apply + anchos) (- (length anchos) 1)))

; firma: (lista-no-vacia-de cadena) -> natural
(define (largo-de-linea palabras)
  (largo-con-anchos (map string-length palabras)))

; firma: (lista-no-vacia-de natural) natural -> natural
(define (costo-con-anchos anchos ancho)
  (let ((sobrante (- ancho (largo-con-anchos anchos))))
    (* sobrante sobrante sobrante)))

; firma: (lista-no-vacia-de cadena) natural -> natural
(define (costo-de-linea palabras ancho)
  (costo-con-anchos (map string-length palabras) ancho))

; La k más grande cuyas primeras k palabras entran.
; firma: (lista-de natural) natural -> natural
(define (cuantos-entran anchos ancho)
  (let probar-con ((k 0))
    (if (and (< k (length anchos))
             (<= (largo-con-anchos (car (partida-en-dos anchos (+ k 1)))) ancho))
        (probar-con (+ k 1))
        k)))

; firma: (lista-de cadena) natural -> natural
(define (cuantas-entran palabras ancho)
  (cuantos-entran (map string-length palabras) ancho))

; firma: (lista-no-vacia-de natural) natural -> formateo
(define (formateo-de-anchos anchos ancho)
  (if (<= (largo-con-anchos anchos) ancho)
      (crea-formateo (list (length anchos)) 0)
      (argumento-minimo
       formateo-costo
       (map (lambda (k)
              (let ((resto (formateo-de-anchos (list-tail anchos k) ancho)))
                (crea-formateo
                 (cons k (formateo-cantidades resto))
                 (+ (costo-con-anchos (car (partida-en-dos anchos k)) ancho)
                    (formateo-costo resto)))))
            (intervalo 1 (cuantos-entran anchos ancho))))))

; firma: (lista-no-vacia-de cadena) natural -> formateo
(define (mejor-formateo palabras ancho)
  (formateo-de-anchos (map string-length palabras) ancho))

; firma: (lista-de cadena) natural -> ((lista-de (lista-de cadena)) o simbolo)
(define (parrafo-formateado palabras ancho)
  (cond ((null? palabras) '())
        ((alguno? (lambda (p) (> (string-length p) ancho)) palabras)
         'imposible)
        (else (en-lineas palabras
                         (formateo-cantidades (mejor-formateo palabras ancho))))))

; firma: (lista-de natural) natural -> natural-positivo
(define (llamadas-con-anchos anchos ancho)
  (if (<= (largo-con-anchos anchos) ancho)
      1
      (+ 1 (apply + (map (lambda (k) (llamadas-con-anchos (list-tail anchos k) ancho))
                         (intervalo 1 (cuantos-entran anchos ancho)))))))

; firma: (lista-no-vacia-de cadena) natural -> natural-positivo
(define (llamadas-de-mejor-formateo palabras ancho)
  (llamadas-con-anchos (map string-length palabras) ancho))
;;; pruebas
(probar "A: largo de una línea" (largo-de-linea '("el" "mate" "frio")) 12)
(probar "A: una sola palabra, sin espacios" (largo-de-linea '("sol")) 3)
(probar "A: costo: el cubo del sobrante"
        (list (costo-de-linea '("el" "mate") 10) (costo-de-linea '("el" "mate") 7))
        '(27 0))
(probar "B: cuántas entran"
        (list (cuantas-entran '("aaa" "bb" "cc" "ddddd") 6)
              (cuantas-entran '("aaa" "bb" "cc" "ddddd") 5)
              (cuantas-entran '("aaa" "bb" "cc" "ddddd") 30)
              (cuantas-entran '() 6))
        '(2 1 4 0))
(probar "C: llenar la primera línea no es lo mejor"
        (mejor-formateo '("aaa" "bb" "cc" "ddddd") 6)
        '((1 2 1) 28))
(probar "C: todas en una línea, costo 0"
        (mejor-formateo '("el" "mate" "frio") 20)
        '((3) 0))
(probar "C: una palabra por línea"
        (mejor-formateo '("abc" "de" "fgh") 3)
        '((1 1 1) 1))
(probar "D: el ejemplo"
        (parrafo-formateado '("aaa" "bb" "cc" "ddddd") 6)
        '(("aaa") ("bb" "cc") ("ddddd")))
(probar "D: imposible" (parrafo-formateado '("el" "otorrinolaringologo") 10) 'imposible)
(probar "D: sin palabras" (parrafo-formateado '() 10) '())
(probar "D: diez palabras en líneas de 14"
        (parrafo-formateado
         '("la" "lluvia" "de" "anoche" "dejo" "charcos" "en" "toda" "la" "vereda")
         14)
        '(("la" "lluvia" "de") ("anoche" "dejo") ("charcos" "en") ("toda" "la" "vereda")))
(probar "D: ninguna línea pasa del ancho"
        (map (lambda (linea)
               (<= (+ (apply + (map string-length linea)) (- (length linea) 1)) 12))
             (parrafo-formateado
              '("cada" "tarde" "el" "viento" "trae" "olor" "a" "pan" "y" "a" "rio")
              12))
        '(#t #t #t #t))
(probar "E: todas en una línea, una llamada"
        (llamadas-de-mejor-formateo '("el" "mate" "frio") 20)
        1)
(probar "E: el ejemplo" (llamadas-de-mejor-formateo '("aaa" "bb" "cc" "ddddd") 6) 7)
(probar "E: al crecer el párrafo"
        (map (lambda (n)
               (llamadas-de-mejor-formateo
                (list-tail '("la" "lluvia" "de" "anoche" "dejo" "charcos" "en" "toda" "la" "vereda")
                           (- 10 n))
                14))
             '(4 6 8 10))
        '(4 11 36 110))
