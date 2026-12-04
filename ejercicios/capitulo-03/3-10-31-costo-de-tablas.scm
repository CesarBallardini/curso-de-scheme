; fuentes: ML-4.81, ML-4.82, ML-4.88, ML-4.90
;;; propuesto
; Se cuentan las comparaciones con equal?: una por cada par de la tabla
; que se mira. comparaciones-de-sin-clave ya está escrita, como modelo.
; comparaciones-de-valor-de: cuántas hace (valor-de clave tabla por-omision).
; comparaciones-de-sobrescrita: cuántas hace (sobrescrita clave valor tabla).
; comparaciones-de-frecuencias: cuántas hace (frecuencias l).
; comparaciones-de-frecuencias-por-conteo: cuántas hace (frecuencias-por-conteo l).
; pares-mirados-de-figura: cuántos pares de la libreta mira (figura? persona libreta).
; (comparaciones-de-valor-de 'c '((a . 1) (b . 2) (c . 3)) 0) ; ⇒ 3
; (comparaciones-de-frecuencias '(a b a)) ; ⇒ 4
; (comparaciones-de-frecuencias-por-conteo '(a b a)) ; ⇒ 8
; (pares-mirados-de-figura 'carla libreta) ; ⇒ 3

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; El modelo: los mismos casos que sin-clave. La tabla vacía no compara
; nada; cada par mirado es una comparación, y en el de la clave termina.
; firma: c (tabla-de c v) -> natural
(define (comparaciones-de-sin-clave clave tabla)
  (cond ((null? tabla) 0)
        ((equal? (car (car tabla)) clave) 1)
        (else (+ 1 (comparaciones-de-sin-clave clave (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (lista-de a) -> (tabla-de a natural)
(define (cuentas distintos l)
  (if (null? distintos)
      '()
      (cons (cons (car distintos) (apariciones (car distintos) l))
            (cuentas (cdr distintos) l))))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias-por-conteo l)
  (cuentas (sin-repetidos l) l))

; La libreta del ejercicio 3-9-14, ordenada por nombre.
(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  (cond ((null? libreta) #f)
        ((equal? (car (car libreta)) persona) #t)
        ((nombre-anterior? persona (car (car libreta))) #f)
        (else (figura? persona (cdr libreta)))))

; firma: c (tabla-de c v) v -> natural
(define (comparaciones-de-valor-de clave tabla por-omision)
  ...)

; firma: c v (tabla-de c v) -> natural
(define (comparaciones-de-sobrescrita clave valor tabla)
  ...)

; firma: (lista-de a) -> natural
(define (comparaciones-de-frecuencias l)
  ...)

; firma: (lista-de a) -> natural
(define (comparaciones-de-frecuencias-por-conteo l)
  ...)

; firma: simbolo (tabla-de simbolo cadena) -> natural
(define (pares-mirados-de-figura persona libreta)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c (tabla-de c v) -> natural
(define (comparaciones-de-sin-clave clave tabla)
  (cond ((null? tabla) 0)
        ((equal? (car (car tabla)) clave) 1)
        (else (+ 1 (comparaciones-de-sin-clave clave (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (lista-de a) -> (tabla-de a natural)
(define (cuentas distintos l)
  (if (null? distintos)
      '()
      (cons (cons (car distintos) (apariciones (car distintos) l))
            (cuentas (cdr distintos) l))))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias-por-conteo l)
  (cuentas (sin-repetidos l) l))

(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  (cond ((null? libreta) #f)
        ((equal? (car (car libreta)) persona) #t)
        ((nombre-anterior? persona (car (car libreta))) #f)
        (else (figura? persona (cdr libreta)))))

; Los mismos casos que valor-de: la vacía no compara; el par de la clave
; es la última comparación; los demás, una y siguen.
; firma: c (tabla-de c v) v -> natural
(define (comparaciones-de-valor-de clave tabla por-omision)
  (cond ((null? tabla) 0)
        ((equal? (car (car tabla)) clave) 1)
        (else (+ 1 (comparaciones-de-valor-de clave (cdr tabla) por-omision)))))

; sobrescrita mira los mismos pares que valor-de: se detiene en el de la
; clave, o recorre la tabla entera si no está.
; firma: c v (tabla-de c v) -> natural
(define (comparaciones-de-sobrescrita clave valor tabla)
  (cond ((null? tabla) 0)
        ((equal? (car (car tabla)) clave) 1)
        (else (+ 1 (comparaciones-de-sobrescrita clave valor (cdr tabla))))))

; anotada busca y después sobrescribe en la misma tabla.
; firma: a (tabla-de a natural) -> natural
(define (comparaciones-de-anotada x tabla)
  (+ (comparaciones-de-valor-de x tabla 0)
     (comparaciones-de-sobrescrita x (+ 1 (valor-de x tabla 0)) tabla)))

; Las del resto, más las de anotar el primero en la tabla del resto, que
; se calcula con frecuencias.
; firma: (lista-de a) -> natural
(define (comparaciones-de-frecuencias l)
  (if (null? l)
      0
      (+ (comparaciones-de-frecuencias (cdr l))
         (comparaciones-de-anotada (car l) (frecuencias (cdr l))))))

; sin-todos y apariciones comparan cada elemento de l una vez.
; firma: a (lista-de a) -> natural
(define (comparaciones-de-sin-todos x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-sin-todos x (cdr l)))))

; firma: a (lista-de a) -> natural
(define (comparaciones-de-apariciones x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-apariciones x (cdr l)))))

; firma: (lista-de a) -> natural
(define (comparaciones-de-sin-repetidos l)
  (if (null? l)
      0
      (+ (comparaciones-de-sin-todos (car l) (cdr l))
         (comparaciones-de-sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (lista-de a) -> natural
(define (comparaciones-de-cuentas distintos l)
  (if (null? distintos)
      0
      (+ (comparaciones-de-apariciones (car distintos) l)
         (comparaciones-de-cuentas (cdr distintos) l))))

; firma: (lista-de a) -> natural
(define (comparaciones-de-frecuencias-por-conteo l)
  (+ (comparaciones-de-sin-repetidos l)
     (comparaciones-de-cuentas (sin-repetidos l) l)))

; Los mismos cuatro casos que figura?: la vacía no mira ningún par; los
; casos que terminan miran uno, y el que sigue mira uno más los del
; resto.
; firma: simbolo (tabla-de simbolo cadena) -> natural
(define (pares-mirados-de-figura persona libreta)
  (cond ((null? libreta) 0)
        ((equal? (car (car libreta)) persona) 1)
        ((nombre-anterior? persona (car (car libreta))) 1)
        (else (+ 1 (pares-mirados-de-figura persona (cdr libreta))))))
;;; alternativa contadas
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c (tabla-de c v) -> natural
(define (comparaciones-de-sin-clave clave tabla)
  (cond ((null? tabla) 0)
        ((equal? (car (car tabla)) clave) 1)
        (else (+ 1 (comparaciones-de-sin-clave clave (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (lista-de a) -> (tabla-de a natural)
(define (cuentas distintos l)
  (if (null? distintos)
      '()
      (cons (cons (car distintos) (apariciones (car distintos) l))
            (cuentas (cdr distintos) l))))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias-por-conteo l)
  (cuentas (sin-repetidos l) l))

(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  (cond ((null? libreta) #f)
        ((equal? (car (car libreta)) persona) #t)
        ((nombre-anterior? persona (car (car libreta))) #f)
        (else (figura? persona (cdr libreta)))))

; firma: c (tabla-de c v) v -> natural
(define (comparaciones-de-valor-de clave tabla por-omision)
  (cond ((null? tabla) 0)
        ((equal? (car (car tabla)) clave) 1)
        (else (+ 1 (comparaciones-de-valor-de clave (cdr tabla) por-omision)))))

; firma: c v (tabla-de c v) -> natural
(define (comparaciones-de-sobrescrita clave valor tabla)
  (comparaciones-de-valor-de clave tabla valor))

; frecuencias-contada: el par (tabla . comparaciones), en una sola
; recursión: la tabla del resto ya está en el car, y no se vuelve a
; calcular con frecuencias.
; firma: (lista-de a) -> (par-de (tabla-de a natural) natural)
(define (frecuencias-contada l)
  (if (null? l)
      (cons '() 0)
      (let ((del-resto (frecuencias-contada (cdr l))))
        (cons (anotada (car l) (car del-resto))
              (+ (cdr del-resto)
                 (* 2 (comparaciones-de-valor-de (car l) (car del-resto) 0)))))))

; firma: (lista-de a) -> natural
(define (comparaciones-de-frecuencias l)
  (cdr (frecuencias-contada l)))

; sin-todos compara cada elemento del resto; en cuentas, cada palabra
; distinta recorre l entera.
; firma: (lista-de a) -> natural
(define (comparaciones-de-sin-repetidos l)
  (if (null? l)
      0
      (+ (length (cdr l))
         (comparaciones-de-sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (lista-de a) -> natural
(define (comparaciones-de-frecuencias-por-conteo l)
  (+ (comparaciones-de-sin-repetidos l)
     (* (length (sin-repetidos l)) (length l))))

; firma: simbolo (tabla-de simbolo cadena) -> natural
(define (pares-mirados-de-figura persona libreta)
  (cond ((null? libreta) 0)
        ((equal? (car (car libreta)) persona) 1)
        ((nombre-anterior? persona (car (car libreta))) 1)
        (else (+ 1 (pares-mirados-de-figura persona (cdr libreta))))))
;;; pruebas
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; copias: una lista de n veces x.
; firma: natural a -> (lista-de a)
(define (copias n x)
  (if (= n 0)
      '()
      (cons x (copias (- n 1) x))))

; parejas: la tabla ((1 . 1) (2 . 2) ... (n . n)).
; firma: natural -> (tabla-de entero entero)
(define (parejas n)
  (map (lambda (k) (cons k k)) (intervalo 1 n)))

; Un texto de 60 palabras de un vocabulario de 6, en ciclos.
(define texto-ciclico
  (map (lambda (k) (remainder k 6)) (intervalo 1 60)))

; Diez nombres en orden alfabético, para buscar los que no están.
(define libreta-larga
  (map (lambda (nombre) (cons nombre "000"))
       '(b d f h j l n p r t)))

(probar "valor-de: una clave que no está mira todos los pares"
        (map (lambda (n) (comparaciones-de-valor-de 0 (parejas n) 'no)) '(0 1 5 40))
        '(0 1 5 40))
(probar "valor-de: la clave en la posición p hace p comparaciones"
        (map (lambda (p) (comparaciones-de-valor-de p (parejas 30) 'no)) '(1 7 30))
        '(1 7 30))
(probar "sobrescrita: lo mismo que valor-de"
        (list (comparaciones-de-sobrescrita 0 'x (parejas 25))
              (comparaciones-de-sobrescrita 9 'x (parejas 25))
              (comparaciones-de-sobrescrita 'a 'x '()))
        '(25 9 0))
(probar "frecuencias, del ejemplo" (comparaciones-de-frecuencias '(a b a)) 4)
(probar "frecuencias: n palabras distintas, n(n - 1)"
        (map (lambda (n) (comparaciones-de-frecuencias (intervalo 1 n))) '(0 1 2 10 40))
        (map (lambda (n) (* n (- n 1))) '(0 1 2 10 40)))
(probar "frecuencias: n veces la misma palabra, 2(n - 1)"
        (map (lambda (n) (comparaciones-de-frecuencias (copias n 'el))) '(1 2 10 50))
        (map (lambda (n) (* 2 (- n 1))) '(1 2 10 50)))
(probar "frecuencias: a lo sumo 2 × palabras × distintas"
        (<= (comparaciones-de-frecuencias texto-ciclico) (* 2 60 6))
        #t)
(probar "frecuencias: un vocabulario de 6, en ciclos"
        (comparaciones-de-frecuencias texto-ciclico)
        408)
(probar "por conteo, del ejemplo" (comparaciones-de-frecuencias-por-conteo '(a b a)) 8)
(probar "por conteo: n palabras distintas, n(n - 1)/2 + n²"
        (map (lambda (n) (comparaciones-de-frecuencias-por-conteo (intervalo 1 n))) '(0 1 2 10 40))
        (map (lambda (n) (+ (/ (* n (- n 1)) 2) (* n n))) '(0 1 2 10 40)))
(probar "por conteo: n veces la misma palabra, 2n - 1"
        (map (lambda (n) (comparaciones-de-frecuencias-por-conteo (copias n 'el))) '(1 2 10 50))
        (map (lambda (n) (- (* 2 n) 1)) '(1 2 10 50)))
(probar "por conteo: un vocabulario de 6, en ciclos"
        (comparaciones-de-frecuencias-por-conteo texto-ciclico)
        564)
(probar "figura?: corta en el primer nombre mayor"
        (map (lambda (p) (pares-mirados-de-figura p libreta-larga))
             '(a c e g i k m o q s u))
        '(1 2 3 4 5 6 7 8 9 10 10))
(probar "figura?: un nombre que está"
        (map (lambda (p) (pares-mirados-de-figura p libreta-larga)) '(b j t))
        '(1 5 10))
(probar "figura?: la libreta del ejercicio 3-9-14"
        (list (pares-mirados-de-figura 'carla libreta)
              (pares-mirados-de-figura 'abel libreta)
              (pares-mirados-de-figura 'zoe libreta)
              (pares-mirados-de-figura 'ana '()))
        '(3 1 4 0))
(probar "figura?: once nombres que no están, 65 pares; sin cortar, 110"
        (list (apply + (map (lambda (p) (pares-mirados-de-figura p libreta-larga))
                            '(a c e g i k m o q s u)))
              (apply + (map (lambda (p) (comparaciones-de-valor-de p libreta-larga #f))
                            '(a c e g i k m o q s u))))
        '(65 110))
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"valor-de, con una tabla de n pares y una clave que no está." ; ⇒ lineal
; Mira los n pares, una comparación cada uno: es la primera fila de la tabla de la sección.
"Una valor-de que primero pregunta si la clave está en el dominio, con dominio y pertenece?, y después la busca." ; ⇒ lineal
; De MacLennan (4.81): dominio recorre la tabla, pertenece? la recorre otra vez y la búsqueda una tercera. Tres pasadas de n pasos son 3n: el triple de trabajo, del mismo orden.
"sin-clave, con una tabla de n pares." ; ⇒ lineal
; Como valor-de: hasta n comparaciones, y además copia los pares que saltea (MacLennan 4.88).
"extendida usada como sobrescritura: agrega el par adelante y tapa el viejo, con una tabla de n pares." ; ⇒ constante
; Un cons, sin ninguna comparación (MacLennan 4.90). valor-de sigue encontrando el valor nuevo, porque se detiene en el primer par; el precio es una tabla que crece con los pares tapados.
"frecuencias, con un texto de n palabras todas distintas." ; ⇒ cuadrático
; n(n - 1) comparaciones: cada palabra se busca y se sobrescribe en la tabla de las que siguen, que tiene una entrada por palabra.
"frecuencias con extendida en lugar de sobrescrita, con un texto de n palabras todas distintas." ; ⇒ cuadrático
; Sobrescribir pasa a no costar nada (MacLennan 4.82), pero valor-de sigue buscando cada palabra en una tabla que crece: n(n - 1)/2, la mitad, del mismo orden.
"frecuencias, con un texto de n palabras de un vocabulario de diez." ; ⇒ lineal
; La tabla nunca pasa de diez pares: cada palabra cuesta a lo sumo 20 comparaciones.
"frecuencias-por-conteo, con un texto de n palabras todas distintas." ; ⇒ cuadrático
; n(n - 1)/2 para quitar los repetidos y n² para contar cada palabra distinta en el texto entero.
"lluvia-de-meses (3-9-05), cualquiera de las dos versiones, con la tabla de los doce meses y k meses pedidos." ; ⇒ lineal
; Con la tabla fija, cada mes pedido cuesta a lo sumo doce comparaciones en las dos: a lo sumo 12k.
"Agregar una media al cajón de 3-9-10 representado como lista de colores, con n medias." ; ⇒ constante
; Un cons.
"Agregar una media al cajón de 3-9-10 representado como tabla color-cantidad, con n colores distintos." ; ⇒ lineal
; Es anotada: busca el color y lo sobrescribe, hasta 2n comparaciones.
"figura? de 3-9-14, que corta en la libreta ordenada, con n nombres y un nombre que no está." ; ⇒ lineal
; Mira en promedio la mitad de la libreta: la mitad de n sigue creciendo como n.
"fusionados de 3-9-15, con dos resúmenes ordenados de n palabras cada uno." ; ⇒ lineal
; Cada paso descarta al menos un par: a lo sumo 2n pasos.
"La alternativa por-insercion de 3-9-15, con dos resúmenes de n palabras, en el peor caso." ; ⇒ cuadrático
; Cada par de b vuelve a recorrer a desde el principio, y a crece hasta 2n pares.
"salarios de 3-9-23, con n empleados y n tarjetas." ; ⇒ cuadrático
; Cada empleado busca su tarjeta entre las n: hasta n × n comparaciones.
"superpuesta de 3-9-28, con dos tablas de n pares sin claves en común." ; ⇒ cuadrático
; Cada par de f se sobrescribe en una tabla de n a 2n pares sin encontrar su clave.
"superpuesta-con-append de 3-9-28, con dos tablas de n pares: los cons de append." ; ⇒ lineal
; No compara nada: copia los n pares de f, y g queda compartida.
