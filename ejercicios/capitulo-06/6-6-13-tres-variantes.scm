; fuentes: ML-8.24
;;; propuesto
; Un árbol de tres variantes: una hoja guarda un número; un nodo unario,
; una etiqueta (un número) y un hijo; un nodo binario, dos ramas. Se
; codifica como dos sumas anidadas: una hoja es la primera variante, y
; un nodo, la segunda, cuyo valor es otra suma, unario o binario. Cada
; variante es un par cuya izquierda es la etiqueta, verdadero o falso.
; Escribir:
; - los constructores crea-hoja, crea-unario y crea-binario,
;   currificados;
; - hoja?, unario? y binario?, que devuelven un booleano codificado;
; - los selectores valor-de (de una hoja), etiqueta-de e hijo-de (de un
;   nodo unario), rama-izquierda-de y rama-derecha-de (de uno binario);
; - suma-de-hojas, la suma de los números de las hojas, con si y las
;   ramas demoradas en lambda sin parámetros, como en el ejemplo
;   6-6-booleanos: Scheme calcula las dos ramas de si.
;    (como-arbol ((crea-unario 5) (crea-hoja 3)))  ; ⇒ (unario 5 (hoja 3))
;    (suma-de-hojas ((crea-binario (crea-hoja 2)) (crea-hoja 4)))  ; ⇒ 6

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

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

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

; firma: natural -> arbol-de-tres-variantes
(define crea-hoja
  ...)

; firma: natural -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-unario
  ...)

; firma: arbol-de-tres-variantes -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-binario
  ...)

; firma: arbol-de-tres-variantes -> booleano-codificado
(define hoja?
  ...)

; firma: arbol-de-tres-variantes -> booleano-codificado
(define unario?
  ...)

; firma: arbol-de-tres-variantes -> booleano-codificado
(define binario?
  ...)

; firma: arbol-de-tres-variantes -> natural
(define valor-de
  ...)

; firma: arbol-de-tres-variantes -> natural
(define etiqueta-de
  ...)

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define hijo-de
  ...)

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-izquierda-de
  ...)

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-derecha-de
  ...)

; firma: arbol-de-tres-variantes -> natural
(define (suma-de-hojas a)
  ...)

; Para ver un árbol: una lista etiquetada de Scheme.
; firma: arbol-de-tres-variantes -> s-expresion
(define (como-arbol a)
  (cond ((como-booleano (hoja? a))
         (list 'hoja (valor-de a)))
        ((como-booleano (unario? a))
         (list 'unario (etiqueta-de a) (como-arbol (hijo-de a))))
        (else
         (list 'binario
               (como-arbol (rama-izquierda-de a))
               (como-arbol (rama-derecha-de a))))))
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

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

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

; La hoja es la primera variante: etiqueta verdadero, y el número.
; firma: natural -> arbol-de-tres-variantes
(define crea-hoja
  (lambda (n) ((par verdadero) n)))

; Un nodo es la segunda variante, y su valor es otra suma: el unario es
; su primera variante, con el par de la etiqueta y el hijo.
; firma: natural -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-unario
  (lambda (e) (lambda (h) ((par falso) ((par verdadero) ((par e) h))))))

; El binario, la segunda variante de la suma de adentro.
; firma: arbol-de-tres-variantes -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-binario
  (lambda (i) (lambda (d) ((par falso) ((par falso) ((par i) d))))))

; firma: arbol-de-tres-variantes -> booleano-codificado
(define hoja?
  (lambda (a) (izquierda a)))

; Si es una hoja, falso; si no, la etiqueta de la suma de adentro. La
; derecha de una hoja es un número, que no tiene etiqueta: la segunda
; rama se demora, y solo se calcula si el árbol no es una hoja.
; firma: arbol-de-tres-variantes -> booleano-codificado
(define unario?
  (lambda (a)
    ((((si (hoja? a))
       (lambda () falso))
      (lambda () (izquierda (derecha a)))))))

; firma: arbol-de-tres-variantes -> booleano-codificado
(define binario?
  (lambda (a)
    ((((si (hoja? a))
       (lambda () falso))
      (lambda () (no (izquierda (derecha a))))))))

; firma: arbol-de-tres-variantes -> natural
(define valor-de
  (lambda (a) (derecha a)))

; Un nodo unario: la derecha es la suma de adentro, su derecha es el
; par de la etiqueta y el hijo.
; firma: arbol-de-tres-variantes -> natural
(define etiqueta-de
  (lambda (a) (izquierda (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define hijo-de
  (lambda (a) (derecha (derecha (derecha a)))))

; Un nodo binario tiene la misma forma: dos derechas llevan al par de
; sus ramas.
; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-izquierda-de
  (lambda (a) (izquierda (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-derecha-de
  (lambda (a) (derecha (derecha (derecha a)))))

; Tres casos, con dos si anidados: hoja, unario o, si no, binario. Las
; ramas van demoradas, y se llama solo a la elegida.
; firma: arbol-de-tres-variantes -> natural
(define (suma-de-hojas a)
  ((((si (hoja? a))
     (lambda () (valor-de a)))
    (lambda ()
      ((((si (unario? a))
         (lambda () (suma-de-hojas (hijo-de a))))
        (lambda () (+ (suma-de-hojas (rama-izquierda-de a))
                      (suma-de-hojas (rama-derecha-de a))))))))))

; firma: arbol-de-tres-variantes -> s-expresion
(define (como-arbol a)
  (cond ((como-booleano (hoja? a))
         (list 'hoja (valor-de a)))
        ((como-booleano (unario? a))
         (list 'unario (etiqueta-de a) (como-arbol (hijo-de a))))
        (else
         (list 'binario
               (como-arbol (rama-izquierda-de a))
               (como-arbol (rama-derecha-de a))))))
;;; alternativa dos-etiquetas
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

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

; Cada árbol lleva dos etiquetas, «¿es hoja?» y «¿es unario?», y
; después su contenido. Como todas las variantes tienen las dos, las
; preguntas no necesitan elegir antes de mirar.
; firma: natural -> arbol-de-tres-variantes
(define crea-hoja
  (lambda (n) ((par verdadero) ((par falso) n))))

; firma: natural -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-unario
  (lambda (e) (lambda (h) ((par falso) ((par verdadero) ((par e) h))))))

; firma: arbol-de-tres-variantes -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-binario
  (lambda (i) (lambda (d) ((par falso) ((par falso) ((par i) d))))))

; firma: arbol-de-tres-variantes -> booleano-codificado
(define hoja?
  (lambda (a) (izquierda a)))

; firma: arbol-de-tres-variantes -> booleano-codificado
(define unario?
  (lambda (a) (izquierda (derecha a))))

; Ni hoja ni unario.
; firma: arbol-de-tres-variantes -> booleano-codificado
(define binario?
  (lambda (a) ((y (no (hoja? a))) (no (unario? a)))))

; firma: arbol-de-tres-variantes -> natural
(define valor-de
  (lambda (a) (derecha (derecha a))))

; firma: arbol-de-tres-variantes -> natural
(define etiqueta-de
  (lambda (a) (izquierda (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define hijo-de
  (lambda (a) (derecha (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-izquierda-de
  (lambda (a) (izquierda (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-derecha-de
  (lambda (a) (derecha (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> natural
(define (suma-de-hojas a)
  ((((si (hoja? a))
     (lambda () (valor-de a)))
    (lambda ()
      ((((si (unario? a))
         (lambda () (suma-de-hojas (hijo-de a))))
        (lambda () (+ (suma-de-hojas (rama-izquierda-de a))
                      (suma-de-hojas (rama-derecha-de a))))))))))

; firma: arbol-de-tres-variantes -> s-expresion
(define (como-arbol a)
  (cond ((como-booleano (hoja? a))
         (list 'hoja (valor-de a)))
        ((como-booleano (unario? a))
         (list 'unario (etiqueta-de a) (como-arbol (hijo-de a))))
        (else
         (list 'binario
               (como-arbol (rama-izquierda-de a))
               (como-arbol (rama-derecha-de a))))))
;;; alternativa suma-con-cond
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: natural -> arbol-de-tres-variantes
(define crea-hoja
  (lambda (n) ((par verdadero) n)))

; firma: natural -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-unario
  (lambda (e) (lambda (h) ((par falso) ((par verdadero) ((par e) h))))))

; firma: arbol-de-tres-variantes -> (arbol-de-tres-variantes -> arbol-de-tres-variantes)
(define crea-binario
  (lambda (i) (lambda (d) ((par falso) ((par falso) ((par i) d))))))

; firma: arbol-de-tres-variantes -> booleano-codificado
(define hoja?
  (lambda (a) (izquierda a)))

; El booleano codificado elige él mismo entre las dos ramas demoradas,
; sin pasar por si.
; firma: arbol-de-tres-variantes -> booleano-codificado
(define unario?
  (lambda (a)
    ((((hoja? a) (lambda () falso))
      (lambda () (izquierda (derecha a)))))))

; firma: arbol-de-tres-variantes -> booleano-codificado
(define binario?
  (lambda (a)
    ((((hoja? a) (lambda () falso))
      (lambda () (no (izquierda (derecha a))))))))

; firma: arbol-de-tres-variantes -> natural
(define valor-de
  (lambda (a) (derecha a)))

; firma: arbol-de-tres-variantes -> natural
(define etiqueta-de
  (lambda (a) (izquierda (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define hijo-de
  (lambda (a) (derecha (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-izquierda-de
  (lambda (a) (izquierda (derecha (derecha a)))))

; firma: arbol-de-tres-variantes -> arbol-de-tres-variantes
(define rama-derecha-de
  (lambda (a) (derecha (derecha (derecha a)))))

; Con las preguntas convertidas a booleanos de Scheme, cond calcula solo
; la rama elegida, y no hace falta demorar nada.
; firma: arbol-de-tres-variantes -> natural
(define (suma-de-hojas a)
  (cond ((como-booleano (hoja? a)) (valor-de a))
        ((como-booleano (unario? a)) (suma-de-hojas (hijo-de a)))
        (else (+ (suma-de-hojas (rama-izquierda-de a))
                 (suma-de-hojas (rama-derecha-de a))))))

; firma: arbol-de-tres-variantes -> s-expresion
(define (como-arbol a)
  (cond ((como-booleano (hoja? a))
         (list 'hoja (valor-de a)))
        ((como-booleano (unario? a))
         (list 'unario (etiqueta-de a) (como-arbol (hijo-de a))))
        (else
         (list 'binario
               (como-arbol (rama-izquierda-de a))
               (como-arbol (rama-derecha-de a))))))
;;; pruebas
(probar "una hoja"
        (como-arbol (crea-hoja 2))
        '(hoja 2))
(probar "un nodo unario con una hoja"
        (como-arbol ((crea-unario 5) (crea-hoja 3)))
        '(unario 5 (hoja 3)))
(probar "un árbol con las tres variantes"
        (como-arbol ((crea-binario ((crea-unario 5) (crea-hoja 3)))
                     ((crea-binario (crea-hoja 0)) (crea-hoja 1))))
        '(binario (unario 5 (hoja 3)) (binario (hoja 0) (hoja 1))))
(probar "hoja? en cada variante"
        (map (lambda (a) (como-booleano (hoja? a)))
             (list (crea-hoja 2)
                   ((crea-unario 5) (crea-hoja 3))
                   ((crea-binario (crea-hoja 0)) (crea-hoja 1))))
        '(#t #f #f))
(probar "unario? en cada variante"
        (map (lambda (a) (como-booleano (unario? a)))
             (list (crea-hoja 2)
                   ((crea-unario 5) (crea-hoja 3))
                   ((crea-binario (crea-hoja 0)) (crea-hoja 1))))
        '(#f #t #f))
(probar "binario? en cada variante"
        (map (lambda (a) (como-booleano (binario? a)))
             (list (crea-hoja 2)
                   ((crea-unario 5) (crea-hoja 3))
                   ((crea-binario (crea-hoja 0)) (crea-hoja 1))))
        '(#f #f #t))
(probar "el valor de una hoja"
        (valor-de (crea-hoja 7))
        7)
(probar "la etiqueta de un nodo unario"
        (etiqueta-de ((crea-unario 5) (crea-hoja 3)))
        5)
(probar "el hijo de un nodo unario"
        (como-arbol (hijo-de ((crea-unario 5) (crea-hoja 3))))
        '(hoja 3))
(probar "la etiqueta del hijo de un nodo unario"
        (etiqueta-de (hijo-de ((crea-unario 7) ((crea-unario 8) (crea-hoja 9)))))
        8)
(probar "la rama izquierda de un nodo binario"
        (como-arbol (rama-izquierda-de ((crea-binario ((crea-unario 5) (crea-hoja 3)))
                                        ((crea-binario (crea-hoja 0)) (crea-hoja 1)))))
        '(unario 5 (hoja 3)))
(probar "la rama derecha de un nodo binario"
        (como-arbol (rama-derecha-de ((crea-binario ((crea-unario 5) (crea-hoja 3)))
                                      ((crea-binario (crea-hoja 0)) (crea-hoja 1)))))
        '(binario (hoja 0) (hoja 1)))
(probar "el valor de la rama derecha"
        (valor-de (rama-derecha-de ((crea-binario (crea-hoja 2)) (crea-hoja 4))))
        4)
(probar "la suma de las hojas de una hoja"
        (suma-de-hojas (crea-hoja 4))
        4)
(probar "las etiquetas de los nodos unarios no se suman"
        (suma-de-hojas ((crea-unario 100) ((crea-unario 200) (crea-hoja 6))))
        6)
(probar "la suma de las hojas de un árbol con las tres variantes"
        (suma-de-hojas ((crea-binario ((crea-unario 5) (crea-hoja 3)))
                        ((crea-binario (crea-hoja 2)) (crea-hoja 1))))
        6)
