; fuentes: ML-4-ej6, ML-4.41, ML-4.42, ML-4.43, ML-4.44, ML-4.46, ML-4.47, ML-4.48, ML-4.49
;;; propuesto
; Una comparación es mirar un elemento contra otro, aunque el código
; pregunte dos cosas (= y después <): mirar el primero de b contra x es
; una comparación, sea cual sea la respuesta.
; comparaciones-de-pertenece-ordenada: las de (pertenece-ordenada? x l).
; comparaciones-de-interseccion: las de (interseccion a b).
; comparaciones-de-interseccion-ordenada: las de
; (interseccion-ordenada a b).
; comparaciones-de-todos-distintos: las de (todos-distintos? l).
; (comparaciones-de-pertenece-ordenada 5 '(1 3 7 9)) ; ⇒ 3
; (comparaciones-de-interseccion '(1 2 3) '(4 5 6 7)) ; ⇒ 12
; (comparaciones-de-interseccion-ordenada '(1 3 5 7) '(3 4 5)) ; ⇒ 4
; (comparaciones-de-todos-distintos '(1 2 3 4)) ; ⇒ 6

; Ya están escritas: pertenece? (3.2) y su cuenta, como modelo;
; pertenece-ordenada? (3-2-20), interseccion e interseccion-ordenada
; (3.8), todos-distintos? (3-8-03) e intervalo (3.6).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; comparaciones-de-pertenece: un equal? por cada elemento que se mira,
; hasta encontrar x o llegar al final.
; firma: a (lista-de a) -> natural
(define (comparaciones-de-pertenece x l)
  (cond ((null? l) 0)
        ((equal? (car l) x) 1)
        (else (+ 1 (comparaciones-de-pertenece x (cdr l))))))

; pertenece-ordenada? (3-2-20).
; firma: numero (lista-de numero) -> booleano
(define (pertenece-ordenada? x l)
  (cond ((null? l) #f)
        ((= (car l) x) #t)
        ((> (car l) x) #f)
        (else (pertenece-ordenada? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero)
;        -> (conjunto-ordenado-de numero)
(define (interseccion-ordenada a b)
  (cond ((or (null? a) (null? b)) '())
        ((= (car a) (car b))
         (cons (car a) (interseccion-ordenada (cdr a) (cdr b))))
        ((< (car a) (car b)) (interseccion-ordenada (cdr a) b))
        (else (interseccion-ordenada a (cdr b)))))

; todos-distintos? (3-8-03).
; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (todos-distintos? (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-pertenece-ordenada x l)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> natural
(define (comparaciones-de-interseccion a b)
  ...)

; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero) -> natural
(define (comparaciones-de-interseccion-ordenada a b)
  ...)

; firma: (lista-de a) -> natural
(define (comparaciones-de-todos-distintos l)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; comparaciones-de-pertenece: un equal? por cada elemento que se mira,
; hasta encontrar x o llegar al final.
; firma: a (lista-de a) -> natural
(define (comparaciones-de-pertenece x l)
  (cond ((null? l) 0)
        ((equal? (car l) x) 1)
        (else (+ 1 (comparaciones-de-pertenece x (cdr l))))))

; pertenece-ordenada? (3-2-20).
; firma: numero (lista-de numero) -> booleano
(define (pertenece-ordenada? x l)
  (cond ((null? l) #f)
        ((= (car l) x) #t)
        ((> (car l) x) #f)
        (else (pertenece-ordenada? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero)
;        -> (conjunto-ordenado-de numero)
(define (interseccion-ordenada a b)
  (cond ((or (null? a) (null? b)) '())
        ((= (car a) (car b))
         (cons (car a) (interseccion-ordenada (cdr a) (cdr b))))
        ((< (car a) (car b)) (interseccion-ordenada (cdr a) b))
        (else (interseccion-ordenada a (cdr b)))))

; todos-distintos? (3-8-03).
; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (todos-distintos? (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Mirar un elemento es una comparación, aunque pregunte = y después >.
; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-pertenece-ordenada x l)
  (cond ((null? l) 0)
        ((= (car l) x) 1)
        ((> (car l) x) 1)
        (else (+ 1 (comparaciones-de-pertenece-ordenada x (cdr l))))))

; Cada elemento de a se busca en b: sus dos casos recursivos cuentan lo
; mismo, y se juntan en uno.
; firma: (conjunto-de a) (conjunto-de a) -> natural
(define (comparaciones-de-interseccion a b)
  (if (null? a)
      0
      (+ (comparaciones-de-pertenece (car a) b)
         (comparaciones-de-interseccion (cdr a) b))))

; Una comparación por paso, y cada paso avanza al menos una lista.
; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero) -> natural
(define (comparaciones-de-interseccion-ordenada a b)
  (cond ((or (null? a) (null? b)) 0)
        ((= (car a) (car b))
         (+ 1 (comparaciones-de-interseccion-ordenada (cdr a) (cdr b))))
        ((< (car a) (car b))
         (+ 1 (comparaciones-de-interseccion-ordenada (cdr a) b)))
        (else (+ 1 (comparaciones-de-interseccion-ordenada a (cdr b))))))

; Las de buscar el primero en el resto; si estaba, la respuesta ya está.
; firma: (lista-de a) -> natural
(define (comparaciones-de-todos-distintos l)
  (cond ((null? l) 0)
        ((pertenece? (car l) (cdr l))
         (comparaciones-de-pertenece (car l) (cdr l)))
        (else (+ (comparaciones-de-pertenece (car l) (cdr l))
                 (comparaciones-de-todos-distintos (cdr l))))))
;;; alternativa con-pares
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; comparaciones-de-pertenece: un equal? por cada elemento que se mira,
; hasta encontrar x o llegar al final.
; firma: a (lista-de a) -> natural
(define (comparaciones-de-pertenece x l)
  (cond ((null? l) 0)
        ((equal? (car l) x) 1)
        (else (+ 1 (comparaciones-de-pertenece x (cdr l))))))

; pertenece-ordenada? (3-2-20).
; firma: numero (lista-de numero) -> booleano
(define (pertenece-ordenada? x l)
  (cond ((null? l) #f)
        ((= (car l) x) #t)
        ((> (car l) x) #f)
        (else (pertenece-ordenada? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero)
;        -> (conjunto-ordenado-de numero)
(define (interseccion-ordenada a b)
  (cond ((or (null? a) (null? b)) '())
        ((= (car a) (car b))
         (cons (car a) (interseccion-ordenada (cdr a) (cdr b))))
        ((< (car a) (car b)) (interseccion-ordenada (cdr a) b))
        (else (interseccion-ordenada a (cdr b)))))

; todos-distintos? (3-8-03).
; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (todos-distintos? (cdr l)))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; pertenece-contado: el par (respuesta . comparaciones), en una sola
; búsqueda.
; firma: a (lista-de a) -> (par-de booleano natural)
(define (pertenece-contado x l)
  (cond ((null? l) (cons #f 0))
        ((equal? (car l) x) (cons #t 1))
        (else (let ((del-resto (pertenece-contado x (cdr l))))
                (cons (car del-resto) (+ 1 (cdr del-resto)))))))

; firma: numero (lista-de numero) -> natural
(define (comparaciones-de-pertenece-ordenada x l)
  (cond ((null? l) 0)
        ((= (car l) x) 1)
        ((> (car l) x) 1)
        (else (+ 1 (comparaciones-de-pertenece-ordenada x (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> natural
(define (comparaciones-de-interseccion a b)
  (if (null? a)
      0
      (+ (cdr (pertenece-contado (car a) b))
         (comparaciones-de-interseccion (cdr a) b))))

; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero) -> natural
(define (comparaciones-de-interseccion-ordenada a b)
  (cond ((or (null? a) (null? b)) 0)
        ((= (car a) (car b))
         (+ 1 (comparaciones-de-interseccion-ordenada (cdr a) (cdr b))))
        ((< (car a) (car b))
         (+ 1 (comparaciones-de-interseccion-ordenada (cdr a) b)))
        (else (+ 1 (comparaciones-de-interseccion-ordenada a (cdr b))))))

; Una sola búsqueda por elemento da la respuesta y la cuenta.
; firma: (lista-de a) -> natural
(define (comparaciones-de-todos-distintos l)
  (if (null? l)
      0
      (let ((busqueda (pertenece-contado (car l) (cdr l))))
        (if (car busqueda)
            (cdr busqueda)
            (+ (cdr busqueda) (comparaciones-de-todos-distintos (cdr l)))))))
;;; pruebas
(define pares (map (lambda (k) (* 2 k)) (intervalo 1 100)))
(define impares (map (lambda (k) (- (* 2 k) 1)) (intervalo 1 100)))
(probar "comparaciones-de-pertenece-ordenada: se detiene en el primero mayor"
        (comparaciones-de-pertenece-ordenada 5 '(1 3 7 9 11 13))
        3)
(probar "comparaciones-de-pertenece-ordenada: lo encuentra"
        (comparaciones-de-pertenece-ordenada 9 '(1 3 7 9 11 13))
        4)
(probar "comparaciones-de-pertenece-ordenada: uno que no está, frente a pertenece?"
        (list (comparaciones-de-pertenece-ordenada 98 impares)
              (comparaciones-de-pertenece 98 impares))
        '(50 100))
(probar "comparaciones-de-pertenece-ordenada: la vacía" (comparaciones-de-pertenece-ordenada 4 '()) 0)
(probar "comparaciones-de-pertenece-ordenada: mayor que todos, como pertenece?"
        (list (comparaciones-de-pertenece-ordenada 500 impares)
              (comparaciones-de-pertenece 500 impares))
        '(100 100))
(probar "comparaciones-de-interseccion: disjuntos, n · m"
        (list (comparaciones-de-interseccion '(1 2 3) '(4 5 6 7))
              (comparaciones-de-interseccion pares impares))
        '(12 10000))
(probar "comparaciones-de-interseccion: iguales, 1 + 2 + ... + n"
        (comparaciones-de-interseccion (intervalo 1 10) (reverse (intervalo 1 10)))
        55)
(probar "comparaciones-de-interseccion: a más largo que b, en su mejor caso"
        (comparaciones-de-interseccion '(1 2 3 4 5 6) '(1 2 3))
        15)
(probar "comparaciones-de-interseccion: con el vacío" (comparaciones-de-interseccion '() '(1 2)) 0)
(probar "comparaciones-de-interseccion-ordenada: un paso por elemento que avanza"
        (comparaciones-de-interseccion-ordenada '(1 3 5 7) '(3 4 5))
        4)
(probar "comparaciones-de-interseccion-ordenada: cien pares y cien impares"
        (comparaciones-de-interseccion-ordenada pares impares)
        199)
(probar "comparaciones-de-interseccion-ordenada: nunca más que n + m"
        (map (lambda (par) (<= (comparaciones-de-interseccion-ordenada (car par) (cdr par))
                               (+ (length (car par)) (length (cdr par)))))
             (list (cons pares impares) (cons impares pares) (cons pares pares)
                   (cons '(1 50 99) impares)))
        '(#t #t #t #t))
(probar "comparaciones-de-interseccion-ordenada: iguales, n"
        (comparaciones-de-interseccion-ordenada (intervalo 1 10) (intervalo 1 10))
        10)
(probar "comparaciones-de-todos-distintos: sin repetidos, n(n - 1)/2"
        (map (lambda (n) (comparaciones-de-todos-distintos (intervalo 1 n))) '(0 1 2 10 40))
        '(0 0 1 45 780))
(probar "comparaciones-de-todos-distintos: los dos primeros iguales"
        (comparaciones-de-todos-distintos (cons 7 (cons 7 (intervalo 1 40))))
        1)
(probar "comparaciones-de-todos-distintos: el repetido al final"
        (comparaciones-de-todos-distintos '(1 2 3 4 5 5))
        15)
(probar "la conjetura de la sección 3.8, con cien elementos"
        (list (comparaciones-de-interseccion pares impares)
              (comparaciones-de-interseccion-ordenada pares impares))
        '(10000 199))
;;; contexto
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> natural
(define (comparaciones-de-pertenece x l)
  (cond ((null? l) 0)
        ((equal? (car l) x) 1)
        (else (+ 1 (comparaciones-de-pertenece x (cdr l))))))

; subconjunto? y subconjunto-ordenado? (3-8-07): sus cuentas. La de
; subconjunto? termina con el primero que no pertenece.
; firma: (conjunto-de a) (conjunto-de a) -> natural
(define (comparaciones-de-subconjunto a b)
  (cond ((null? a) 0)
        ((pertenece? (car a) b)
         (+ (comparaciones-de-pertenece (car a) b)
            (comparaciones-de-subconjunto (cdr a) b)))
        (else (comparaciones-de-pertenece (car a) b))))

; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero) -> natural
(define (comparaciones-de-subconjunto-ordenado a b)
  (cond ((null? a) 0)
        ((null? b) 0)
        ((= (car a) (car b))
         (+ 1 (comparaciones-de-subconjunto-ordenado (cdr a) (cdr b))))
        ((< (car a) (car b)) 1)
        (else (+ 1 (comparaciones-de-subconjunto-ordenado a (cdr b))))))

; union-sin-recursion (3-8-06) junta las dos listas y quita los
; repetidos: sin-todos compara x con cada elemento de l.
; firma: a (lista-de a) -> natural
(define (comparaciones-de-sin-todos x l)
  (if (null? l)
      0
      (+ 1 (comparaciones-de-sin-todos x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> natural
(define (comparaciones-de-sin-repetidos l)
  (if (null? l)
      0
      (+ (comparaciones-de-sin-todos (car l) (cdr l))
         (comparaciones-de-sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> natural
(define (comparaciones-de-union-sin-recursion a b)
  (comparaciones-de-sin-repetidos (append a b)))

; union-por-agregado (3-8-06) agrega cada elemento de b a a, que crece.
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: (conjunto-de a) (conjunto-de a) -> natural
(define (comparaciones-de-union-por-agregado a b)
  (if (null? b)
      0
      (+ (comparaciones-de-pertenece (car b) a)
         (comparaciones-de-union-por-agregado (agregado (car b) a) (cdr b)))))
;;; predecir
; Las tres uniones del ejercicio 3-8-06, y las dos maneras de preguntar si un conjunto está incluido en otro (3-8-07).
(comparaciones-de-union-sin-recursion '(1 2 3) '(4 5 6 7)) ; ⇒ 21
; sin-repetidos recorre la lista de siete con sin-todos: el 1 contra los otros seis, el 2 contra cinco, y así: 6 + 5 + 4 + 3 + 2 + 1.
(comparaciones-de-union-por-agregado '(1 2 3) '(4 5 6 7)) ; ⇒ 18
; Cada elemento de b se busca en a, que crece: 3 + 4 + 5 + 6.
(comparaciones-de-union-sin-recursion '(1 2 3) '(1 2 3)) ; ⇒ 9
; El 1 contra cinco; quitados los dos 1, el 2 contra tres; después, el 3 contra uno: 5 + 3 + 1.
(comparaciones-de-union-por-agregado '(1 2 3) '(1 2 3)) ; ⇒ 6
; Cada elemento de b ya está en a: se encuentra en la posición 1, 2 y 3, y a no crece.
(comparaciones-de-subconjunto '(9 1 2) '(1 2 3 4 5)) ; ⇒ 5
; El 9 se busca en todo b y no está: la respuesta ya es #f, y el resto de a no se mira.
(comparaciones-de-subconjunto '(1 2 9) '(1 2 3 4 5)) ; ⇒ 8
; El 1 en la posición 1, el 2 en la 2, y el 9 recorre los cinco: 1 + 2 + 5.
(comparaciones-de-subconjunto-ordenado '(1 2 9) '(1 2 3 4 5)) ; ⇒ 5
; Una comparación por paso: 1 con 1, 2 con 2, y el 9 contra el 3, el 4 y el 5. b se acaba: #f.
(comparaciones-de-subconjunto-ordenado '(0 1 2) '(1 2 3 4 5)) ; ⇒ 1
; El 0 es menor que el primero de b: no puede estar más adelante, y basta una comparación.
(comparaciones-de-subconjunto '(5 4 3) '(1 2 3 4 5)) ; ⇒ 12
; Incluido, pero buscado desde el principio cada vez: 5 + 4 + 3.
(comparaciones-de-subconjunto-ordenado '(3 4 5) '(1 2 3 4 5)) ; ⇒ 5
; Las dos listas se recorren una vez, juntas.
;;; escribir
; ? Las comparaciones de (union '(1 2 3) '(4 5 6 7)), la unión del texto de la sección 3.8: un número o una cuenta.
(* 3 4)
; union busca cada elemento de a en todo b, como interseccion: con conjuntos disjuntos, 3 · 4 = 12, la menor de las tres uniones.
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"pertenece?, en el peor caso, con un conjunto de n elementos" ; ⇒ lineal
; El buscado no está: n comparaciones.
"pertenece?, en el mejor caso" ; ⇒ constante
; El buscado es el primero: una comparación, sea cual sea n.
"pertenece-ordenada?, en el peor caso" ; ⇒ lineal
; El buscado es mayor que todos: n comparaciones. Detenerse antes ayuda en otros casos, no en este.
"interseccion, en el peor caso, con dos conjuntos de n elementos" ; ⇒ cuadrático
; Disjuntos: cada uno de los n se busca en los n del otro, n · n.
"interseccion, en el mejor caso, con dos conjuntos de n elementos" ; ⇒ cuadrático
; Aun iguales, los n elementos de a se encuentran en n posiciones distintas de b: 1 + 2 + ... + n. Sin repetidos, no hay mejor caso que eso.
"interseccion-ordenada, en el peor caso, con dos conjuntos de n elementos" ; ⇒ lineal
; Cada comparación avanza al menos una lista: no más de 2n.
"union, la del texto, en el peor caso" ; ⇒ cuadrático
; Recorre a buscando cada elemento en b, como interseccion.
"diferencia, en el peor caso" ; ⇒ cuadrático
; También busca cada elemento de a en todo b.
"subconjunto?, en el peor caso" ; ⇒ cuadrático
; Con a incluido en b, cada elemento de a se encuentra en una posición distinta de b: con n elementos cada uno, 1 + 2 + ... + n. Si falta el último, se suma una búsqueda entera más.
"conjuntos-iguales?, en el peor caso" ; ⇒ cuadrático
; Dos subconjunto?, uno en cada sentido.
"todos-distintos?, en el peor caso" ; ⇒ cuadrático
; Sin repetidos: n(n - 1)/2.
"agregado, en la representación sin repetidos" ; ⇒ lineal
; Antes de poner x adelante, pregunta si ya está.
"agregado-con-repetidos, en la representación que admite repetidos" ; ⇒ constante
; Un cons, sin preguntar. El precio se paga después: la lista crece con cada repetido, y pertenece? recorre una lista más larga que el conjunto.
