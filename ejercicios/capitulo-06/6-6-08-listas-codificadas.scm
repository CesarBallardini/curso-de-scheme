; fuentes: ML-8-ej9, ML-8.20, ML-8.21, ML-8.22, ML-8.23, ROJ-P8, ROJ-P9, TAPL-5.2.8, PLLC-4.13, MIC-ej-representacion-de-listas
;;; propuesto
; Una lista codificada es una suma de dos variantes: un par cuya
; izquierda es una etiqueta y cuya derecha es un valor. La lista vacía
; lleva la etiqueta verdadero (el valor no importa); una lista no vacía
; lleva la etiqueta falso, y su valor es el par de su primero y su resto.
; Escribir lista-vacia, vacia?, con-primero, primero y resto, con par,
; izquierda y derecha, y lambda de un solo parámetro.
;    (como-lista ((con-primero 'a) ((con-primero 'b) lista-vacia)))
;                                               ; ⇒ (a b)

; Del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; Del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: (lista-codificada-de a)
(define lista-vacia
  ...)

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  ...)

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  ...)

; firma: (lista-codificada-de a) -> a
(define primero
  ...)

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  ...)

; Para ver una lista codificada: la lista de Scheme con sus elementos.
; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))
;;; solucion
; Del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; Del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; La etiqueta verdadero dice «vacía»; a la derecha va cualquier cosa, y
; MacLennan pone otra vez verdadero.
; firma: (lista-codificada-de a)
(define lista-vacia
  ((par verdadero) verdadero))

; Preguntar si está vacía es leer la etiqueta.
; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (izquierda l)))

; La etiqueta falso, y como valor el par del primero y el resto.
; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par falso) ((par x) l)))))

; El valor está a la derecha, y el primero es su izquierda.
; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (derecha l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (derecha l))))

; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))
;;; alternativa con-sumas
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Primero, la suma de dos variantes, como MacLennan: cada variante es un
; par con su etiqueta. Las listas se escriben después, solo con estas
; cuatro operaciones.
; firma: a -> (par-codificado-de booleano-codificado a)
(define primera-variante
  (lambda (x) ((par verdadero) x)))

; firma: a -> (par-codificado-de booleano-codificado a)
(define segunda-variante
  (lambda (x) ((par falso) x)))

; firma: (par-codificado-de booleano-codificado a) -> booleano-codificado
(define primera-variante?
  (lambda (v) (izquierda v)))

; firma: (par-codificado-de booleano-codificado a) -> a
(define valor-de-variante
  (lambda (v) (derecha v)))

; firma: (lista-codificada-de a)
(define lista-vacia
  (primera-variante verdadero))

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (primera-variante? l)))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) (segunda-variante ((par x) l)))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (valor-de-variante l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (valor-de-variante l))))

; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))
;;; alternativa sin-etiqueta
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Otra codificación, sin etiqueta: una lista no vacía es el par de su
; primero y su resto, y la vacía es una función que, reciba el selector
; que reciba, responde verdadero.
; firma: (lista-codificada-de a)
(define lista-vacia
  (lambda (s) verdadero))

; vacia? le pasa a la lista un selector que responde falso. Un par se
; lo aplica a sus componentes y da falso; la vacía lo ignora y da
; verdadero.
; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (l (lambda (a) (lambda (b) falso)))))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par x) l))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda l)))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha l)))

; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))
;;; pruebas
(probar "la lista vacía no tiene elementos"
        (como-lista lista-vacia)
        '())
(probar "la lista vacía está vacía"
        (como-booleano (vacia? lista-vacia))
        #t)
(probar "una lista de un elemento no está vacía"
        (como-booleano (vacia? ((con-primero 'a) lista-vacia)))
        #f)
(probar "una lista de un elemento"
        (como-lista ((con-primero 'a) lista-vacia))
        '(a))
(probar "una lista de tres elementos, en orden"
        (como-lista ((con-primero 1) ((con-primero 2) ((con-primero 3) lista-vacia))))
        '(1 2 3))
(probar "el primero de una lista de dos"
        (primero ((con-primero 'a) ((con-primero 'b) lista-vacia)))
        'a)
(probar "el primero de una lista de cadenas"
        (primero ((con-primero "uno") lista-vacia))
        "uno")
(probar "el resto de una lista de dos"
        (como-lista (resto ((con-primero 1) ((con-primero 2) lista-vacia))))
        '(2))
(probar "el resto de una lista de un elemento está vacío"
        (como-booleano (vacia? (resto ((con-primero 1) lista-vacia))))
        #t)
(probar "el segundo es el primero del resto"
        (primero (resto ((con-primero 1) ((con-primero 2) ((con-primero 3) lista-vacia)))))
        2)
(probar "una lista cuyo primero es otra lista"
        (como-lista (primero ((con-primero ((con-primero 'x) lista-vacia)) lista-vacia)))
        '(x))
;;; escribir
; comparar: alfa
; La forma normal de cada término, como lista. VACIA es ((PAR VERDADERO)
; VERDADERO), CON-PRIMERO es λx.λl.((PAR FALSO) ((PAR x) l)), PRIMERO es
; λl.(IZQUIERDA (DERECHA l)), RESTO es λl.(DERECHA (DERECHA l)), VACIA?
; es λl.(IZQUIERDA l), y ⟨a, b⟩ es ((CON-PRIMERO a) ((CON-PRIMERO b)
; VACIA)). Los términos se escriben enteros: VERDADERO es λx.λy.x.
; ? VACIA
'(λ s ((s (λ x (λ y x))) (λ x (λ y x))))
; El par de VERDADERO y VERDADERO, λs.((s VERDADERO) VERDADERO): dos pasos β, uno por cada componente que recibe PAR.
; ? ((CON-PRIMERO a) VACIA)
'(λ s ((s (λ x (λ y y))) (λ s ((s a) (λ s ((s (λ x (λ y x))) (λ x (λ y x))))))))
; Un par cuya izquierda es la etiqueta FALSO y cuya derecha es el par de a y VACIA. La variable s se repite, pero cada λs liga la suya: no hay captura.
; ? (PRIMERO ⟨a, b⟩)
'a
; DERECHA saca el par (a, ⟨b⟩), e IZQUIERDA, su primera componente: es la propiedad a del ejercicio 8.21 de MacLennan.
; ? (RESTO ⟨a, b⟩)
'(λ s ((s (λ x (λ y y))) (λ s ((s b) (λ s ((s (λ x (λ y x))) (λ x (λ y x))))))))
; La segunda componente del par (a, ⟨b⟩): la lista ⟨b⟩, con su etiqueta FALSO adelante.
; ? (PRIMERO (RESTO ⟨a, b⟩))
'b
; El segundo elemento es el primero del resto: la propiedad c del ejercicio 8.21 de MacLennan.
; ? (VACIA? (RESTO ⟨a⟩))
'(λ x (λ y x))
; El resto de una lista de un elemento es VACIA, y su etiqueta es VERDADERO.
;;; clasificar
; MacLennan no da la igualdad de dos listas codificadas. Decidir si cada
; frase es verdadera o falsa.
; opciones: verdadera, falsa
"Para comparar dos listas hay que comparar sus elementos de a uno, hasta llegar al final de alguna: la cantidad de pasos depende del largo." ; ⇒ verdadera
; Con listas de cualquier largo, ningún término fijo hace la cantidad de comparaciones que haga falta, salvo que se repita a sí mismo.
"La igualdad de listas pide una función que se aplique a sí misma sobre los restos, y en el cálculo lambda una función no tiene nombre para llamarse." ; ⇒ verdadera
; Es la razón de MacLennan: la igualdad de listas es recursiva, y la recursión en el cálculo lambda llega en la sección 6.7, con el combinador Y.
"Con una cantidad fija de selectores, como (PRIMERO (RESTO l)), se pueden comparar dos listas cualesquiera." ; ⇒ falsa
; Una cantidad fija de selectores llega hasta una posición fija. Alcanza para listas de hasta ese largo, no para todas.
"La igualdad de pares no tuvo este problema porque un par tiene siempre dos componentes." ; ⇒ verdadera
; La igualdad de dos pares (ejercicio 6-6-03) hace dos comparaciones, siempre las mismas: no necesita recursión.
"La igualdad de listas no se puede escribir nunca, porque las listas codificadas son funciones, y dos funciones no se pueden comparar." ; ⇒ falsa
; No se comparan las funciones, sino sus elementos, de a uno, con la igualdad de los elementos. El ejercicio 6-7-05 la escribe, con recursión.
"Para comparar dos listas alcanza con comparar sus etiquetas." ; ⇒ falsa
; Las etiquetas solo dicen si cada lista está vacía. ⟨a⟩ y ⟨b⟩ tienen las mismas etiquetas y no son iguales.
