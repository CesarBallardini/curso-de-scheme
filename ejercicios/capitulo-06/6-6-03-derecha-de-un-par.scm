; fuentes: ML-8.14, ML-8.15, ML-8.19, PLLC-4.5
;;; propuesto
; Dos pares son iguales si sus izquierdas son iguales y sus derechas
; también. Escribir pares-iguales?, que recibe, de a uno, la igualdad de
; las izquierdas, la igualdad de las derechas y los dos pares, y
; devuelve un booleano codificado. Cada igualdad es una función
; currificada que devuelve un booleano codificado, como numeros-iguales?.
;    (como-booleano ((((pares-iguales? numeros-iguales?) numeros-iguales?)
;                     ((par 1) 2))
;                    ((par 1) 2)))                ; ⇒ #t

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

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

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

; La igualdad de los números, con el resultado codificado.
; firma: numero -> (numero -> booleano-codificado)
(define numeros-iguales?
  (lambda (a) (lambda (b) (if (= a b) verdadero falso))))

; firma: (a -> (a -> booleano-codificado)) -> ((b -> (b -> booleano-codificado)) -> ((par-codificado-de a b) -> ((par-codificado-de a b) -> booleano-codificado)))
(define pares-iguales?
  ...)
;;; solucion
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: numero -> (numero -> booleano-codificado)
(define numeros-iguales?
  (lambda (a) (lambda (b) (if (= a b) verdadero falso))))

; La conjunción de las dos igualdades: la de las izquierdas y la de las
; derechas.
; firma: (a -> (a -> booleano-codificado)) -> ((b -> (b -> booleano-codificado)) -> ((par-codificado-de a b) -> ((par-codificado-de a b) -> booleano-codificado)))
(define pares-iguales?
  (lambda (igual-izquierda)
    (lambda (igual-derecha)
      (lambda (p)
        (lambda (q)
          ((y ((igual-izquierda (izquierda p)) (izquierda q)))
           ((igual-derecha (derecha p)) (derecha q))))))))
;;; alternativa la-izquierda-elige
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: numero -> (numero -> booleano-codificado)
(define numeros-iguales?
  (lambda (a) (lambda (b) (if (= a b) verdadero falso))))

; La igualdad de las izquierdas es un booleano, y elige: si son iguales,
; el resultado es la igualdad de las derechas; si no, falso.
; firma: (a -> (a -> booleano-codificado)) -> ((b -> (b -> booleano-codificado)) -> ((par-codificado-de a b) -> ((par-codificado-de a b) -> booleano-codificado)))
(define pares-iguales?
  (lambda (igual-izquierda)
    (lambda (igual-derecha)
      (lambda (p)
        (lambda (q)
          ((((igual-izquierda (izquierda p)) (izquierda q))
            ((igual-derecha (derecha p)) (derecha q)))
           falso))))))
;;; alternativa con-selectores
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: numero -> (numero -> booleano-codificado)
(define numeros-iguales?
  (lambda (a) (lambda (b) (if (= a b) verdadero falso))))

; Cada par recibe un selector que nombra sus dos componentes, sin
; izquierda ni derecha.
; firma: (a -> (a -> booleano-codificado)) -> ((b -> (b -> booleano-codificado)) -> ((par-codificado-de a b) -> ((par-codificado-de a b) -> booleano-codificado)))
(define pares-iguales?
  (lambda (igual-izquierda)
    (lambda (igual-derecha)
      (lambda (p)
        (lambda (q)
          (p (lambda (a1)
               (lambda (b1)
                 (q (lambda (a2)
                      (lambda (b2)
                        ((y ((igual-izquierda a1) a2))
                         ((igual-derecha b1) b2)))))))))))))
;;; pruebas
(probar "dos pares de números iguales"
        (let ((igual (lambda (a) (lambda (b) (if (= a b) verdadero falso)))))
          (como-booleano ((((pares-iguales? igual) igual) ((par 1) 2))
                          ((par 1) 2))))
        #t)
(probar "las derechas son distintas"
        (let ((igual (lambda (a) (lambda (b) (if (= a b) verdadero falso)))))
          (como-booleano ((((pares-iguales? igual) igual) ((par 1) 2))
                          ((par 1) 3))))
        #f)
(probar "las izquierdas son distintas"
        (let ((igual (lambda (a) (lambda (b) (if (= a b) verdadero falso)))))
          (como-booleano ((((pares-iguales? igual) igual) ((par 1) 2))
                          ((par 0) 2))))
        #f)
(probar "las mismas componentes, en otro orden"
        (let ((igual (lambda (a) (lambda (b) (if (= a b) verdadero falso)))))
          (como-booleano ((((pares-iguales? igual) igual) ((par 1) 2))
                          ((par 2) 1))))
        #f)
(probar "componentes de dos tipos: un símbolo y un número"
        (let ((igual-simbolo
               (lambda (a) (lambda (b) (if (eq? a b) verdadero falso))))
              (igual-numero
               (lambda (a) (lambda (b) (if (= a b) verdadero falso)))))
          (como-booleano ((((pares-iguales? igual-simbolo) igual-numero)
                           ((par 'pan) 3))
                          ((par 'pan) 3))))
        #t)
(probar "pares de booleanos codificados"
        (let ((igual-booleano
               (lambda (p) (lambda (q) ((p q) ((q falso) verdadero))))))
          (map (lambda (q)
                 (como-booleano
                  ((((pares-iguales? igual-booleano) igual-booleano)
                    ((par verdadero) falso))
                   q)))
               (list ((par verdadero) falso)
                     ((par verdadero) verdadero)
                     ((par falso) falso))))
        '(#t #f #f))
(probar "pares de pares: la igualdad de la derecha también es de pares"
        (let ((igual (lambda (a) (lambda (b) (if (= a b) verdadero falso)))))
          (map (lambda (q)
                 (como-booleano
                  ((((pares-iguales? igual) ((pares-iguales? igual) igual))
                    ((par 1) ((par 2) 3)))
                   q)))
               (list ((par 1) ((par 2) 3))
                     ((par 1) ((par 2) 4)))))
        '(#t #f))
(probar "el resultado es un booleano que elige"
        (let ((igual (lambda (a) (lambda (b) (if (= a b) verdadero falso)))))
          ((((((pares-iguales? igual) igual) ((par 5) 5)) ((par 5) 6))
            'mismos)
           'distintos))
        'distintos)
;;; contexto
(define verdadero (lambda (a) (lambda (b) a)))
(define falso (lambda (a) (lambda (b) b)))
(define par (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))
(define izquierda (lambda (p) (p verdadero)))
(define derecha (lambda (p) (p falso)))
; Una función de un par, escrita dos veces: con izquierda y derecha, y
; pasándole al par un selector que nombra sus componentes.
(define diferencia-con-selectores
  (lambda (p) (- (izquierda p) (derecha p))))
(define diferencia-con-un-selector
  (lambda (p) (p (lambda (a) (lambda (b) (- a b))))))
; Una función de tres componentes, la cantidad, el precio y el envío,
; guardadas en el par anidado ((par cantidad) ((par precio) envio)).
(define total-con-selectores
  (lambda (t)
    (+ (* (izquierda t) (izquierda (derecha t)))
       (derecha (derecha t)))))
(define total-con-un-selector
  (lambda (t)
    (t (lambda (cantidad)
         (lambda (resto)
           (resto (lambda (precio)
                    (lambda (envio)
                      (+ (* cantidad precio) envio)))))))))
;;; escribir
; comparar: alfa
; La reducción de (DERECHA ((PAR m) n)) en orden normal, con
; PAR = λa.λb.λs.((s a) b) y DERECHA = λp.(p FALSO): el término que queda
; después de cada paso β, como lista, uno por fila. FALSO es λx.λy.y, y m
; y n son variables libres.
; ? Después del paso 1.
'((((λ a (λ b (λ s ((s a) b)))) m) n) (λ x (λ y y)))
; El término entero es un redex: DERECHA aplicada al par. El par entero, sin reducir, entra en lugar de p.
; ? Después del paso 2.
'(((λ b (λ s ((s m) b))) n) (λ x (λ y y)))
; El término entero ya no es un redex: su operador es una aplicación. El redex de más afuera a la izquierda es (PAR m), que pone m en lugar de a.
; ? Después del paso 3.
'((λ s ((s m) n)) (λ x (λ y y)))
; n entra en lugar de b. El operador ya es el par armado, λs.((s m) n).
; ? Después del paso 4.
'(((λ x (λ y y)) m) n)
; El par le aplica el selector, FALSO, a sus dos componentes.
; ? Después del paso 5.
'((λ y y) n)
; FALSO descarta su primer argumento, m.
; ? Después del paso 6: la forma normal.
'n
; La identidad devuelve n: la segunda componente. Es la segunda ley de los pares.
;;; predecir
(diferencia-con-selectores ((par 10) 4))                ; ⇒ 6
; izquierda saca el 10 y derecha el 4.
(diferencia-con-un-selector ((par 10) 4))               ; ⇒ 6
; El par le aplica el selector a sus componentes: a es 10 y b es 4. La misma resta, sin preguntar dos veces.
(diferencia-con-un-selector ((par 4) 10))               ; ⇒ -6
; El orden de las componentes importa en las dos: la resta no es conmutativa.
(total-con-selectores ((par 3) ((par 4) 5)))             ; ⇒ 17
; 3 por 4, más 5. El precio es la izquierda de la derecha, y el envío, la derecha de la derecha.
(total-con-un-selector ((par 3) ((par 4) 5)))            ; ⇒ 17
; El primer selector nombra cantidad y resto; el resto es otro par, que recibe el segundo selector y nombra precio y envío.
(total-con-un-selector (lambda (s) ((s 2) (lambda (r) ((r 5) 1)))))  ; ⇒ 11
; No hace falta par: cualquier función que le aplique el selector a dos componentes se comporta como un par.
(total-con-selectores ((par 3) 4))                       ; ⇒ error
; La derecha es 4, que no es un par: (izquierda 4) aplica el número 4 a verdadero. Las dos definiciones fallan con un dato que no tiene la forma pedida.
