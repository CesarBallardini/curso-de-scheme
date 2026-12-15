; fuentes: 61A-H4.X2, C311-a3-6, ROJ-2.2-producto, TAPL-5.2.4, PLLC-ej-numerales-de-church, PLLC-4.9
;;; propuesto
; Los numerales de Church del ejemplo 6-6-numerales y del ejercicio
; 6-6-01 repiten una función. Escribir, currificadas como suma:
; - producto, que recibe m y n y devuelve el numeral de m por n;
; - potencia, que recibe la base m y el exponente n y devuelve el
;   numeral de m elevado a n;
; - como desafío, predecesor, que recibe un numeral y devuelve el
;   anterior (el predecesor de cero es cero), y resta, que recibe m y n
;   y devuelve m menos n, o cero si n es mayor que m.
; Ninguna usa como-natural ni como-numeral: esas dos son para probar.
;    (como-natural ((producto dos) tres))       ; ⇒ 6
;    (como-natural ((potencia dos) tres))       ; ⇒ 8
;    (como-natural (predecesor tres))           ; ⇒ 2
;    (como-natural ((resta tres) uno))          ; ⇒ 2

; Del ejercicio 6-6-01.
; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; Del ejemplo 6-6-numerales.
; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define tres
  (lambda (f) (lambda (x) (f (f (f x))))))

; Del ejercicio 6-6-01.
; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f ((n f) x))))))

; Del ejemplo 6-6-numerales.
; firma: numeral -> (numeral -> numeral)
(define suma
  (lambda (m)
    (lambda (n)
      (lambda (f) (lambda (x) ((m f) ((n f) x)))))))

; Del ejercicio 6-6-01.
; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; firma: natural -> numeral
(define (como-numeral k)
  (if (= k 0)
      cero
      (sucesor (como-numeral (- k 1)))))

; Del ejemplo 6-6-pares, para el predecesor.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: numeral -> (numeral -> numeral)
(define producto
  ...)

; firma: numeral -> (numeral -> numeral)
(define potencia
  ...)

; firma: numeral -> numeral
(define predecesor
  ...)

; firma: numeral -> (numeral -> numeral)
(define resta
  ...)
;;; solucion
; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define tres
  (lambda (f) (lambda (x) (f (f (f x))))))

; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f ((n f) x))))))

; firma: numeral -> (numeral -> numeral)
(define suma
  (lambda (m)
    (lambda (n)
      (lambda (f) (lambda (x) ((m f) ((n f) x)))))))

; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; firma: natural -> numeral
(define (como-numeral k)
  (if (= k 0)
      cero
      (sucesor (como-numeral (- k 1)))))

; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Repetir f m veces, n veces: (n f) repite f n veces, y m repite eso.
; firma: numeral -> (numeral -> numeral)
(define producto
  (lambda (m)
    (lambda (n)
      (lambda (f) (m (n f))))))

; El exponente n repite n veces la base m, que es «repetir m veces»:
; (dos tres) repite tres veces, dos veces, y da el nueve.
; firma: numeral -> (numeral -> numeral)
(define potencia
  (lambda (m)
    (lambda (n) (n m))))

; Se cuenta de nuevo desde cero con un par (anterior, actual): cada paso
; corre el actual a la izquierda y le suma uno. Después de n pasos, la
; izquierda es n - 1.
; firma: numeral -> numeral
(define predecesor
  (lambda (n)
    (izquierda
     ((n (lambda (p) ((par (derecha p)) (sucesor (derecha p)))))
      ((par cero) cero)))))

; Restar n es tomar el predecesor n veces, empezando por m.
; firma: numeral -> (numeral -> numeral)
(define resta
  (lambda (m)
    (lambda (n) ((n predecesor) m))))
;;; alternativa catedra
; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define tres
  (lambda (f) (lambda (x) (f (f (f x))))))

; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f ((n f) x))))))

; firma: numeral -> (numeral -> numeral)
(define suma
  (lambda (m)
    (lambda (n)
      (lambda (f) (lambda (x) ((m f) ((n f) x)))))))

; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; firma: natural -> numeral
(define (como-numeral k)
  (if (= k 0)
      cero
      (sucesor (como-numeral (- k 1)))))

; firma: numeral -> (numeral -> numeral)
(define producto
  (lambda (m)
    (lambda (n)
      (lambda (f) (m (n f))))))

; firma: numeral -> (numeral -> numeral)
(define potencia
  (lambda (m)
    (lambda (n) (n m))))

; El predecesor de la cátedra, sin pares: n repite una función que
; envuelve el resultado, la primera vuelta descarta f con (lambda (u) x),
; y la identidad del final desenvuelve.
; firma: numeral -> numeral
(define predecesor
  (lambda (n)
    (lambda (f)
      (lambda (x)
        (((n (lambda (g) (lambda (h) (h (g f)))))
          (lambda (u) x))
         (lambda (u) u))))))

; firma: numeral -> (numeral -> numeral)
(define resta
  (lambda (m)
    (lambda (n) ((n predecesor) m))))
;;; alternativa repitiendo
; firma: numeral
(define cero
  (lambda (f) (lambda (x) x)))

; firma: numeral
(define uno
  (lambda (f) (lambda (x) (f x))))

; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define tres
  (lambda (f) (lambda (x) (f (f (f x))))))

; firma: numeral -> numeral
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f ((n f) x))))))

; firma: numeral -> (numeral -> numeral)
(define suma
  (lambda (m)
    (lambda (n)
      (lambda (f) (lambda (x) ((m f) ((n f) x)))))))

; firma: numeral -> natural
(define (como-natural n)
  ((n (lambda (k) (+ k 1))) 0))

; firma: natural -> numeral
(define (como-numeral k)
  (if (= k 0)
      cero
      (sucesor (como-numeral (- k 1)))))

; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Cada operación repite la anterior: el producto suma m, n veces, a
; partir de cero; la potencia multiplica por m, n veces, a partir de uno.
; firma: numeral -> (numeral -> numeral)
(define producto
  (lambda (m)
    (lambda (n) ((n (suma m)) cero))))

; firma: numeral -> (numeral -> numeral)
(define potencia
  (lambda (m)
    (lambda (n) ((n (producto m)) uno))))

; firma: numeral -> numeral
(define predecesor
  (lambda (n)
    (izquierda
     ((n (lambda (p) ((par (derecha p)) (sucesor (derecha p)))))
      ((par cero) cero)))))

; firma: numeral -> (numeral -> numeral)
(define resta
  (lambda (m)
    (lambda (n) ((n predecesor) m))))
;;; pruebas
(probar "el producto de dos y tres"
        (como-natural ((producto dos) tres))
        6)
(probar "el producto por cero"
        (como-natural ((producto tres) cero))
        0)
(probar "el producto de cuatro por cuatro"
        (como-natural ((producto (como-numeral 4)) (como-numeral 4)))
        16)
(probar "el producto repite cualquier función"
        ((((producto dos) (como-numeral 2)) (lambda (l) (cons 'eco l))) '())
        '(eco eco eco eco))
(probar "dos elevado a tres"
        (como-natural ((potencia dos) tres))
        8)
(probar "tres elevado a dos"
        (como-natural ((potencia tres) dos))
        9)
(probar "dos elevado a cuatro"
        (como-natural ((potencia dos) (como-numeral 4)))
        16)
(probar "una base elevada a cero da uno"
        (como-natural ((potencia tres) cero))
        1)
(probar "cero elevado a dos da cero"
        (como-natural ((potencia cero) dos))
        0)
(probar "el predecesor de tres"
        (como-natural (predecesor tres))
        2)
(probar "el predecesor de cero es cero"
        (como-natural (predecesor cero))
        0)
(probar "el predecesor de diez repite cualquier función nueve veces"
        (length (((predecesor (como-numeral 10)) (lambda (l) (cons 'eco l))) '()))
        9)
(probar "siete menos tres"
        (como-natural ((resta (como-numeral 7)) tres))
        4)
(probar "la resta se trunca en cero"
        (como-natural ((resta tres) (como-numeral 7)))
        0)
(probar "dieciséis menos dieciséis"
        (como-natural ((resta (como-numeral 16)) (como-numeral 16)))
        0)
(probar "restar cero deja el número"
        (como-natural ((resta (como-numeral 12)) cero))
        12)
;;; escribir
; comparar: beta
; Un término, como lista, que valga el numeral pedido, armado con la
; operación que se nombra. Los términos se escriben enteros: DOS es
; λf.λx.(f (f x)), no la palabra DOS.
; ? El SEIS, como el PRODUCTO del DOS y el TRES, con PRODUCTO = λm.λn.λf.(m (n f)).
'(((λ m (λ n (λ f (m (n f))))) (λ f (λ x (f (f x))))) (λ f (λ x (f (f (f x))))))
; PRODUCTO recibe primero m y después n. También vale ((PRODUCTO TRES) DOS), con la misma forma normal, y escribir el SEIS directamente, que Verificar no distingue.
; ? El NUEVE, como un numeral aplicado a otro.
'((λ f (λ x (f (f x)))) (λ f (λ x (f (f (f x))))))
; (DOS TRES) repite dos veces «repetir tres veces»: tres por tres. Su forma normal es λf.λx.(f … (f x)) con nueve f.
; ? El DOS, como el predecesor de la cátedra, λn.λf.λx.(((n λg.λh.(h (g f))) λu.x) λu.u), aplicado al TRES.
'((λ n (λ f (λ x (((n (λ g (λ h (h (g f))))) (λ u x)) (λ u u))))) (λ f (λ x (f (f (f x))))))
; La reducción en orden normal tarda once pasos: el TRES repite tres veces la función que envuelve, la primera vuelta descarta f, y la identidad del final desenvuelve.
