; fuentes: HtDP2e-ej-323, CHI-EJ-4.2, CS2500-F14-Ex2-2
;;; propuesto
; A. Un árbol binario de entradas, sin ningún orden entre las claves.
; Escribir nombre-de, el nombre de la entrada con esa clave, o #f si no
; hay ninguna.
; (nombre-de 87 (crea-hoja (crea-entrada 87 "Tomás")))   ; ⇒ "Tomás"
; B. Un árbol numérico es un número (una hoja) o una rama con un número
; y dos árboles numéricos. Usando solo crea-rama, rama?, rama-valor,
; rama-izq y rama-der, escribir valor-de-la-raiz, contiene-valor? y
; los valores de los nodos que están más a la izquierda y más a la
; derecha: valor-del-extremo-izquierdo y valor-del-extremo-derecho.
; (valor-del-extremo-derecho (crea-rama 7 2 (crea-rama 4 1 9)))   ; ⇒ 9
; C. Escribir cantidad-hojas-pares, cuántas hojas de un árbol numérico
; son números pares.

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

; Una entrada de la agenda: una clave numérica y un nombre.
; firma: numero cadena -> entrada
(define (crea-entrada clave nombre)
  (list 'entrada clave nombre))

; firma: entrada -> numero
(define (entrada-clave e)
  (cadr e))

; firma: entrada -> cadena
(define (entrada-nombre e)
  (caddr e))

; Un árbol numérico: un número solo (una hoja), o una rama con un valor
; y dos árboles numéricos.
; firma: numero arbol-numerico arbol-numerico -> arbol-numerico
(define (crea-rama v i d)
  (list v i d))

; firma: arbol-numerico -> booleano
(define (rama? t)
  (pair? t))

; firma: arbol-numerico -> numero
(define (rama-valor t)
  (car t))

; firma: arbol-numerico -> arbol-numerico
(define (rama-izq t)
  (cadr t))

; firma: arbol-numerico -> arbol-numerico
(define (rama-der t)
  (caddr t))

; firma: numero (arbol-de entrada) -> cadena o #f
(define (nombre-de clave a)
  ...)

; firma: arbol-numerico -> numero
(define (valor-de-la-raiz t)
  ...)

; firma: arbol-numerico -> numero
(define (valor-del-extremo-izquierdo t)
  ...)

; firma: arbol-numerico -> numero
(define (valor-del-extremo-derecho t)
  ...)

; firma: arbol-numerico numero -> booleano
(define (contiene-valor? t v)
  ...)

; firma: arbol-numerico -> natural
(define (cantidad-hojas-pares t)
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

; Una entrada de la agenda: una clave numérica y un nombre.
; firma: numero cadena -> entrada
(define (crea-entrada clave nombre)
  (list 'entrada clave nombre))

; firma: entrada -> numero
(define (entrada-clave e)
  (cadr e))

; firma: entrada -> cadena
(define (entrada-nombre e)
  (caddr e))

; Un árbol numérico: un número solo (una hoja), o una rama con un valor
; y dos árboles numéricos.
; firma: numero arbol-numerico arbol-numerico -> arbol-numerico
(define (crea-rama v i d)
  (list v i d))

; firma: arbol-numerico -> booleano
(define (rama? t)
  (pair? t))

; firma: arbol-numerico -> numero
(define (rama-valor t)
  (car t))

; firma: arbol-numerico -> arbol-numerico
(define (rama-izq t)
  (cadr t))

; firma: arbol-numerico -> arbol-numerico
(define (rama-der t)
  (caddr t))

; nombre-de: sin orden, hay que buscar en los dos lados. or devuelve el
; primer valor que no es #f: el nombre, si está en el izquierdo.
; firma: numero (arbol-de entrada) -> cadena o #f
(define (nombre-de clave a)
  (cond ((arbol-vacio? a) #f)
        ((= (entrada-clave (arbol-raiz a)) clave)
         (entrada-nombre (arbol-raiz a)))
        (else (or (nombre-de clave (arbol-izq a))
                  (nombre-de clave (arbol-der a))))))

; Una hoja es el número mismo: su raíz y sus dos extremos son ella.
; firma: arbol-numerico -> numero
(define (valor-de-la-raiz t)
  (if (rama? t)
      (rama-valor t)
      t))

; El extremo izquierdo: bajar siempre por la izquierda hasta una hoja.
; firma: arbol-numerico -> numero
(define (valor-del-extremo-izquierdo t)
  (if (rama? t)
      (valor-del-extremo-izquierdo (rama-izq t))
      t))

; firma: arbol-numerico -> numero
(define (valor-del-extremo-derecho t)
  (if (rama? t)
      (valor-del-extremo-derecho (rama-der t))
      t))

; firma: arbol-numerico numero -> booleano
(define (contiene-valor? t v)
  (if (rama? t)
      (or (= (rama-valor t) v)
          (contiene-valor? (rama-izq t) v)
          (contiene-valor? (rama-der t) v))
      (= t v)))

; Solo cuentan las hojas: el valor de una rama no.
; firma: arbol-numerico -> natural
(define (cantidad-hojas-pares t)
  (cond ((rama? t) (+ (cantidad-hojas-pares (rama-izq t))
                      (cantidad-hojas-pares (rama-der t))))
        ((even? t) 1)
        (else 0)))
;;; alternativa con-contiene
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

; Una entrada de la agenda: una clave numérica y un nombre.
; firma: numero cadena -> entrada
(define (crea-entrada clave nombre)
  (list 'entrada clave nombre))

; firma: entrada -> numero
(define (entrada-clave e)
  (cadr e))

; firma: entrada -> cadena
(define (entrada-nombre e)
  (caddr e))

; Un árbol numérico: un número solo (una hoja), o una rama con un valor
; y dos árboles numéricos.
; firma: numero arbol-numerico arbol-numerico -> arbol-numerico
(define (crea-rama v i d)
  (list v i d))

; firma: arbol-numerico -> booleano
(define (rama? t)
  (pair? t))

; firma: arbol-numerico -> numero
(define (rama-valor t)
  (car t))

; firma: arbol-numerico -> arbol-numerico
(define (rama-izq t)
  (cadr t))

; firma: arbol-numerico -> arbol-numerico
(define (rama-der t)
  (caddr t))

; contiene-clave?: si alguna entrada del árbol tiene esa clave.
; firma: numero (arbol-de entrada) -> booleano
(define (contiene-clave? clave a)
  (and (not (arbol-vacio? a))
       (or (= (entrada-clave (arbol-raiz a)) clave)
           (contiene-clave? clave (arbol-izq a))
           (contiene-clave? clave (arbol-der a)))))

; nombre-de: se pregunta primero de qué lado está la clave.
; firma: numero (arbol-de entrada) -> cadena o #f
(define (nombre-de clave a)
  (cond ((arbol-vacio? a) #f)
        ((= (entrada-clave (arbol-raiz a)) clave)
         (entrada-nombre (arbol-raiz a)))
        ((contiene-clave? clave (arbol-izq a))
         (nombre-de clave (arbol-izq a)))
        (else (nombre-de clave (arbol-der a)))))

; Una hoja es el número mismo: su raíz y sus dos extremos son ella.
; firma: arbol-numerico -> numero
(define (valor-de-la-raiz t)
  (if (rama? t)
      (rama-valor t)
      t))

; El extremo izquierdo: bajar siempre por la izquierda hasta una hoja.
; firma: arbol-numerico -> numero
(define (valor-del-extremo-izquierdo t)
  (if (rama? t)
      (valor-del-extremo-izquierdo (rama-izq t))
      t))

; firma: arbol-numerico -> numero
(define (valor-del-extremo-derecho t)
  (if (rama? t)
      (valor-del-extremo-derecho (rama-der t))
      t))

; firma: arbol-numerico numero -> booleano
(define (contiene-valor? t v)
  (if (rama? t)
      (or (= (rama-valor t) v)
          (contiene-valor? (rama-izq t) v)
          (contiene-valor? (rama-der t) v))
      (= t v)))

; Solo cuentan las hojas: el valor de una rama no.
; firma: arbol-numerico -> natural
(define (cantidad-hojas-pares t)
  (cond ((rama? t) (+ (cantidad-hojas-pares (rama-izq t))
                      (cantidad-hojas-pares (rama-der t))))
        ((even? t) 1)
        (else 0)))
;;; pruebas
; Los árboles de las pruebas se arman al llamar a agenda y a numerico,
; con las definiciones que estén vigentes en ese momento.
(define (agenda)
  (crea-arbol (crea-entrada 431 "Lucía")
              (crea-arbol (crea-entrada 87 "Tomás")
                          (crea-hoja (crea-entrada 902 "Irene"))
                          arbol-vacio)
              (crea-arbol (crea-entrada 15 "Bruno")
                          (crea-hoja (crea-entrada 560 "Ana"))
                          (crea-hoja (crea-entrada 233 "Ramiro")))))
(define (numerico)
  (crea-rama 7
             (crea-rama 4 2 9)
             (crea-rama 12 (crea-rama 3 8 6) 5)))
(probar "la clave de la raíz"
        (nombre-de 431 (agenda)) "Lucía")
(probar "una clave en lo hondo del izquierdo"
        (nombre-de 902 (agenda)) "Irene")
(probar "una clave en el derecho"
        (nombre-de 233 (agenda)) "Ramiro")
(probar "una clave que no está"
        (nombre-de 100 (agenda)) #f)
(probar "el árbol vacío no tiene ninguna"
        (nombre-de 431 arbol-vacio) #f)
(probar "la raíz de una rama"
        (valor-de-la-raiz (numerico)) 7)
(probar "la raíz de una hoja"
        (valor-de-la-raiz 6) 6)
(probar "el extremo izquierdo"
        (valor-del-extremo-izquierdo (numerico)) 2)
(probar "el extremo derecho"
        (valor-del-extremo-derecho (numerico)) 5)
(probar "los extremos de una hoja"
        (list (valor-del-extremo-izquierdo 6) (valor-del-extremo-derecho 6))
        '(6 6))
(probar "contiene el valor de una rama"
        (contiene-valor? (numerico) 3) #t)
(probar "contiene el valor de una hoja"
        (contiene-valor? (numerico) 8) #t)
(probar "no contiene"
        (contiene-valor? (numerico) 11) #f)
(probar "una hoja sola"
        (contiene-valor? 6 6) #t)
(probar "tres hojas pares: 2, 8 y 6"
        (cantidad-hojas-pares (numerico)) 3)
(probar "el 4 y el 12 son ramas, no hojas"
        (cantidad-hojas-pares (crea-rama 4 1 (crea-rama 12 3 5))) 0)
(probar "una hoja par"
        (cantidad-hojas-pares 10) 1)
(probar "una hoja impar"
        (cantidad-hojas-pares 7) 0)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: una clave en lo hondo del izquierdo"
        (nombre-de 902 (agenda)) "Irene")
(probar "con nil: una clave que no está"
        (nombre-de 100 (agenda)) #f)
; Otra representación del árbol numérico: la rama lleva una etiqueta.
(define (crea-rama v i d)
  (list 'rama v i d))
(define (rama? t)
  (pair? t))
(define (rama-valor t)
  (cadr t))
(define (rama-izq t)
  (caddr t))
(define (rama-der t)
  (cadddr t))
(probar "con ramas etiquetadas: la raíz"
        (valor-de-la-raiz (numerico)) 7)
(probar "con ramas etiquetadas: los extremos"
        (list (valor-del-extremo-izquierdo (numerico))
              (valor-del-extremo-derecho (numerico)))
        '(2 5))
(probar "con ramas etiquetadas: contiene"
        (contiene-valor? (numerico) 12) #t)
(probar "con ramas etiquetadas: hojas pares"
        (cantidad-hojas-pares (numerico)) 3)
