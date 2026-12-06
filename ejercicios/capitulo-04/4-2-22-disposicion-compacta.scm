; fuentes: L99-P66
;;; propuesto
; La disposición compacta pone cada nodo a la misma distancia de sus
; dos hijos, como la espaciada de 4-2-21, pero elige esa distancia en
; cada nodo: la menor que deja, en cada nivel, al nodo de más a la
; derecha del subárbol izquierdo por lo menos 1 a la izquierda del nodo
; de más a la izquierda del subárbol derecho, y que nunca es menor que 1.
; La raíz está en y = 1 y el nodo de más a la izquierda en x = 1. El
; resultado es un árbol de valores ubicados (valor (x . y)), como en
; 4-2-21.
;
; El contorno de un árbol es una lista con un par (izq . der) por
; nivel, desde la raíz hacia abajo: cuánto se corren respecto de la raíz
; el nodo de más a la izquierda y el de más a la derecha de ese nivel.
; El de una hoja es ((0 . 0)), y el del vacío, ().
; A. separacion: recibe el contorno del subárbol izquierdo y el del
;    derecho, y devuelve la distancia s de la raíz a cada hijo.
; B. contorno: el contorno de un árbol.
; C. disposicion-compacta.
; (separacion '((0 . 0) (-1 . 1)) '((0 . 0) (-1 . 1)))   ; ⇒ 2
; (contorno (crea-arbol 6 (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
;                       (crea-hoja 9)))
; ; ⇒ ((0 . 0) (-1 . 1) (-2 . 0))

(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; Un valor ubicado: el valor del nodo y su par de coordenadas (x . y).
; firma: a entero entero -> ubicado
(define (crea-ubicado v x y)
  (list v (cons x y)))

; firma: ubicado -> a
(define (ubicado-valor u)
  (car u))

; firma: ubicado -> entero
(define (ubicado-x u)
  (car (cadr u)))

; firma: ubicado -> entero
(define (ubicado-y u)
  (cdr (cadr u)))

; firma: (lista-de (par-de entero entero)) (lista-de (par-de entero entero)) -> natural
(define (separacion ci cd)
  ...)

; firma: (arbol-de a) -> (lista-de (par-de entero entero))
(define (contorno a)
  ...)

; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-compacta a)
  ...)
;;; solucion
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; Un valor ubicado: el valor del nodo y su par de coordenadas (x . y).
; firma: a entero entero -> ubicado
(define (crea-ubicado v x y)
  (list v (cons x y)))

; firma: ubicado -> a
(define (ubicado-valor u)
  (car u))

; firma: ubicado -> entero
(define (ubicado-x u)
  (car (cadr u)))

; firma: ubicado -> entero
(define (ubicado-y u)
  (cdr (cadr u)))

; La mayor diferencia, en los niveles que tienen los dos contornos, entre
; el borde derecho del izquierdo y el borde izquierdo del derecho, o 0.
; firma: (lista-de (par-de entero entero)) (lista-de (par-de entero entero)) -> natural
(define (mayor-diferencia ci cd)
  (if (or (null? ci) (null? cd))
      0
      (max (- (cdr (car ci)) (car (car cd)))
           (mayor-diferencia (cdr ci) (cdr cd)))))

; Con los hijos en -s y en s, el nodo derecho de cada nivel del
; izquierdo queda en (der - s), y el izquierdo del derecho, en (izq + s):
; hace falta 2s > der - izq. El menor s es la mitad de la mayor
; diferencia, más 1.
; firma: (lista-de (par-de entero entero)) (lista-de (par-de entero entero)) -> natural
(define (separacion ci cd)
  (+ 1 (quotient (mayor-diferencia ci cd) 2)))

; El contorno c, con cada borde corrido en k.
; firma: (lista-de (par-de entero entero)) entero -> (lista-de (par-de entero entero))
(define (desplazado c k)
  (if (null? c)
      '()
      (cons (cons (+ (car (car c)) k) (+ (cdr (car c)) k))
            (desplazado (cdr c) k))))

; Los contornos de los dos hijos, ya corridos, juntos: en un nivel que
; tienen los dos, el borde izquierdo es el del izquierdo y el derecho,
; el del derecho; en los demás, queda el que hay.
; firma: (lista-de (par-de entero entero)) (lista-de (par-de entero entero)) -> (lista-de (par-de entero entero))
(define (contornos-juntados ci cd)
  (cond ((null? ci) cd)
        ((null? cd) ci)
        (else (cons (cons (car (car ci)) (cdr (car cd)))
                    (contornos-juntados (cdr ci) (cdr cd))))))

; El menor borde izquierdo de un contorno no vacío.
; firma: (lista-de (par-de entero entero)) -> entero
(define (menor-izquierdo c)
  (if (null? (cdr c))
      (car (car c))
      (min (car (car c)) (menor-izquierdo (cdr c)))))

; firma: (arbol-de a) -> (lista-de (par-de entero entero))
(define (contorno a)
  (if (arbol-vacio? a)
      '()
      (let* ((ci (contorno (arbol-izq a)))
             (cd (contorno (arbol-der a)))
             (s (separacion ci cd)))
        (cons (cons 0 0)
              (contornos-juntados (desplazado ci (- s)) (desplazado cd s))))))

; El árbol a, con su raíz en (x . y).
; firma: (arbol-de a) entero entero -> (arbol-de ubicado)
(define (ubicado-compacto a x y)
  (if (arbol-vacio? a)
      arbol-vacio
      (let ((s (separacion (contorno (arbol-izq a)) (contorno (arbol-der a)))))
        (crea-arbol (crea-ubicado (arbol-raiz a) x y)
                    (ubicado-compacto (arbol-izq a) (- x s) (+ y 1))
                    (ubicado-compacto (arbol-der a) (+ x s) (+ y 1))))))

; La raíz va tan a la derecha como lo más a la izquierda del contorno.
; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-compacta a)
  (if (arbol-vacio? a)
      arbol-vacio
      (ubicado-compacto a (- 1 (menor-izquierdo (contorno a))) 1)))
;;; alternativa una-pasada
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; Un valor ubicado: el valor del nodo y su par de coordenadas (x . y).
; firma: a entero entero -> ubicado
(define (crea-ubicado v x y)
  (list v (cons x y)))

; firma: ubicado -> a
(define (ubicado-valor u)
  (car u))

; firma: ubicado -> entero
(define (ubicado-x u)
  (car (cadr u)))

; firma: ubicado -> entero
(define (ubicado-y u)
  (cdr (cadr u)))

; La mayor diferencia, en los niveles que tienen los dos contornos, entre
; el borde derecho del izquierdo y el borde izquierdo del derecho, o 0.
; firma: (lista-de (par-de entero entero)) (lista-de (par-de entero entero)) -> natural
(define (mayor-diferencia ci cd)
  (if (or (null? ci) (null? cd))
      0
      (max (- (cdr (car ci)) (car (car cd)))
           (mayor-diferencia (cdr ci) (cdr cd)))))

; Con los hijos en -s y en s, el nodo derecho de cada nivel del
; izquierdo queda en (der - s), y el izquierdo del derecho, en (izq + s):
; hace falta 2s > der - izq. El menor s es la mitad de la mayor
; diferencia, más 1.
; firma: (lista-de (par-de entero entero)) (lista-de (par-de entero entero)) -> natural
(define (separacion ci cd)
  (+ 1 (quotient (mayor-diferencia ci cd) 2)))

; El contorno c, con cada borde corrido en k.
; firma: (lista-de (par-de entero entero)) entero -> (lista-de (par-de entero entero))
(define (desplazado c k)
  (if (null? c)
      '()
      (cons (cons (+ (car (car c)) k) (+ (cdr (car c)) k))
            (desplazado (cdr c) k))))

; Los contornos de los dos hijos, ya corridos, juntos: en un nivel que
; tienen los dos, el borde izquierdo es el del izquierdo y el derecho,
; el del derecho; en los demás, queda el que hay.
; firma: (lista-de (par-de entero entero)) (lista-de (par-de entero entero)) -> (lista-de (par-de entero entero))
(define (contornos-juntados ci cd)
  (cond ((null? ci) cd)
        ((null? cd) ci)
        (else (cons (cons (car (car ci)) (cdr (car cd)))
                    (contornos-juntados (cdr ci) (cdr cd))))))

; El menor borde izquierdo de un contorno no vacío.
; firma: (lista-de (par-de entero entero)) -> entero
(define (menor-izquierdo c)
  (if (null? (cdr c))
      (car (car c))
      (min (car (car c)) (menor-izquierdo (cdr c)))))

; Una sola pasada de abajo hacia arriba: el árbol con la separación de
; cada nodo junto a su valor, (valor . s), y el contorno, en un par
; (arbol-con-separaciones . contorno).
; firma: (arbol-de a) -> (par-de (arbol-de (par-de a natural)) (lista-de (par-de entero entero)))
(define (con-separaciones a)
  (if (arbol-vacio? a)
      (cons arbol-vacio '())
      (let* ((i (con-separaciones (arbol-izq a)))
             (d (con-separaciones (arbol-der a)))
             (s (separacion (cdr i) (cdr d))))
        (cons (crea-arbol (cons (arbol-raiz a) s) (car i) (car d))
              (cons (cons 0 0)
                    (contornos-juntados (desplazado (cdr i) (- s))
                                        (desplazado (cdr d) s)))))))

; firma: (arbol-de a) -> (lista-de (par-de entero entero))
(define (contorno a)
  (cdr (con-separaciones a)))

; De arriba hacia abajo, con la separación ya guardada en cada nodo.
; firma: (arbol-de (par-de a natural)) entero entero -> (arbol-de ubicado)
(define (ubicado-con-separaciones t x y)
  (if (arbol-vacio? t)
      arbol-vacio
      (let ((s (cdr (arbol-raiz t))))
        (crea-arbol (crea-ubicado (car (arbol-raiz t)) x y)
                    (ubicado-con-separaciones (arbol-izq t) (- x s) (+ y 1))
                    (ubicado-con-separaciones (arbol-der t) (+ x s) (+ y 1))))))

; firma: (arbol-de a) -> (arbol-de ubicado)
(define (disposicion-compacta a)
  (if (arbol-vacio? a)
      arbol-vacio
      (let ((p (con-separaciones a)))
        (ubicado-con-separaciones (car p) (- 1 (menor-izquierdo (cdr p))) 1))))
;;; pruebas
(define ejemplo
  (crea-arbol 6
              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
              (crea-hoja 9)))
(define irregular
  (crea-arbol 8
              (crea-arbol 3 (crea-hoja 1)
                          (crea-arbol 6 (crea-hoja 4) arbol-vacio))
              (crea-arbol 10 arbol-vacio
                          (crea-arbol 14 (crea-hoja 13) arbol-vacio))))
(define lleno
  (crea-arbol 4
              (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
              (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))
(define cadena
  (crea-arbol 'a arbol-vacio
              (crea-arbol 'b arbol-vacio (crea-hoja 'c))))
(define (u v x y) (crea-ubicado v x y))
(define (h v x y) (crea-hoja (crea-ubicado v x y)))

(probar "separación: dos hojas"
        (separacion '((0 . 0)) '((0 . 0))) 1)
(probar "separación: un solo hijo"
        (separacion '() '((0 . 0) (1 . 1))) 1)
(probar "separación: dos árboles de tres nodos"
        (separacion '((0 . 0) (-1 . 1)) '((0 . 0) (-1 . 1))) 2)
(probar "separación: dos cadenas que se acercan"
        (separacion '((0 . 0) (1 . 1) (2 . 2)) '((0 . 0) (-1 . -1) (-2 . -2))) 3)
(probar "separación: dos cadenas que se alejan"
        (separacion '((0 . 0) (-1 . -1) (-2 . -2)) '((0 . 0) (1 . 1) (2 . 2))) 1)
(probar "contorno: el árbol vacío" (contorno arbol-vacio) '())
(probar "contorno: una hoja" (contorno (crea-hoja 'k)) '((0 . 0)))
(probar "contorno: el árbol de la sección"
        (contorno ejemplo) '((0 . 0) (-1 . 1) (-2 . 0)))
(probar "contorno: el árbol lleno"
        (contorno lleno) '((0 . 0) (-2 . 2) (-3 . 3)))
(probar "contorno: un árbol irregular"
        (contorno irregular) '((0 . 0) (-1 . 1) (-2 . 2) (-1 . 1)))
(probar "compacta: el árbol vacío"
        (disposicion-compacta arbol-vacio) arbol-vacio)
(probar "compacta: una hoja"
        (disposicion-compacta (crea-hoja 'k)) (h 'k 1 1))
(probar "compacta: el árbol de la sección"
        (disposicion-compacta ejemplo)
        (crea-arbol (u 6 3 1)
                    (crea-arbol (u 2 2 2) (h 7 1 3) (h 4 3 3))
                    (h 9 4 2)))
(probar "compacta: el árbol lleno"
        (disposicion-compacta lleno)
        (crea-arbol (u 4 4 1)
                    (crea-arbol (u 2 2 2) (h 1 1 3) (h 3 3 3))
                    (crea-arbol (u 6 6 2) (h 5 5 3) (h 7 7 3))))
(probar "compacta: una cadena a la derecha"
        (disposicion-compacta cadena)
        (crea-arbol (u 'a 1 1) arbol-vacio
                    (crea-arbol (u 'b 2 2) arbol-vacio (h 'c 3 3))))
(probar "compacta: un árbol irregular"
        (disposicion-compacta irregular)
        (crea-arbol (u 8 3 1)
                    (crea-arbol (u 3 2 2) (h 1 1 3)
                                (crea-arbol (u 6 3 3) (h 4 2 4) arbol-vacio))
                    (crea-arbol (u 10 4 2) arbol-vacio
                                (crea-arbol (u 14 5 3) (h 13 4 4) arbol-vacio))))
(probar "compacta: dos cadenas que se acercan"
        (disposicion-compacta
         (crea-arbol 0
                     (crea-arbol 1 arbol-vacio (crea-arbol 2 arbol-vacio (crea-hoja 3)))
                     (crea-arbol 4 (crea-arbol 5 (crea-hoja 6) arbol-vacio) arbol-vacio)))
        (crea-arbol (u 0 4 1)
                    (crea-arbol (u 1 1 2) arbol-vacio
                                (crea-arbol (u 2 2 3) arbol-vacio (h 3 3 4)))
                    (crea-arbol (u 4 7 2)
                                (crea-arbol (u 5 6 3) (h 6 5 4) arbol-vacio)
                                arbol-vacio)))
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: contorno del árbol de la sección"
        (contorno (crea-arbol 6
                              (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                              (crea-hoja 9)))
        '((0 . 0) (-1 . 1) (-2 . 0)))
(probar "con nil: compacta, el árbol de la sección"
        (disposicion-compacta (crea-arbol 6
                                          (crea-arbol 2 (crea-hoja 7) (crea-hoja 4))
                                          (crea-hoja 9)))
        (crea-arbol (u 6 3 1)
                    (crea-arbol (u 2 2 2) (h 7 1 3) (h 4 3 3))
                    (h 9 4 2)))
(probar "con nil: compacta, una cadena a la derecha"
        (disposicion-compacta (crea-arbol 'a arbol-vacio
                                          (crea-arbol 'b arbol-vacio (crea-hoja 'c))))
        '((a (1 . 1)) nil ((b (2 . 2)) nil ((c (3 . 3)) nil nil))))
