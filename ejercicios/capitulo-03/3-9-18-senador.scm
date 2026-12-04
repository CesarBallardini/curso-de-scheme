; fuentes: UCO-P5-E1
;;; propuesto
; Un senador es una tabla con cuatro claves: nombre (una cadena),
; provincia y partido (símbolos) y mandatos (cuántos períodos lleva).
; senador: el constructor. senador-nombre, senador-provincia,
; senador-partido, senador-mandatos: los selectores.
; reelegido?: si lleva más de un mandato.
; con-partido: el mismo senador, con otro partido.
; con-otro-mandato: el mismo senador, con un mandato más.
; nombres-del-partido: los nombres de los senadores de una lista que son
; de un partido, en el orden de la lista.
; (senador-provincia (senador "Ana Paz" 'chaco 'verde 1)) ; ⇒ chaco
; (senador-partido (con-partido (senador "Ana Paz" 'chaco 'verde 1) 'azul)) ; ⇒ azul

; valor-de y sobrescrita, del texto, ya están escritas.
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

; firma: cadena simbolo simbolo natural -> senador
(define (senador nombre provincia partido mandatos)
  ...)

; firma: senador -> cadena
(define (senador-nombre s)
  ...)

; firma: senador -> simbolo
(define (senador-provincia s)
  ...)

; firma: senador -> simbolo
(define (senador-partido s)
  ...)

; firma: senador -> natural
(define (senador-mandatos s)
  ...)

; firma: senador -> booleano
(define (reelegido? s)
  ...)

; firma: senador simbolo -> senador
(define (con-partido s partido)
  ...)

; firma: senador -> senador
(define (con-otro-mandato s)
  ...)

; firma: simbolo (lista-de senador) -> (lista-de cadena)
(define (nombres-del-partido partido senadores)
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

; El constructor arma la tabla con un par por campo.
; firma: cadena simbolo simbolo natural -> senador
(define (senador nombre provincia partido mandatos)
  (list (cons 'nombre nombre)
        (cons 'provincia provincia)
        (cons 'partido partido)
        (cons 'mandatos mandatos)))

; Cada selector busca su clave. El constructor pone las cuatro, así que
; el valor por omisión no se usa nunca.
; firma: senador -> cadena
(define (senador-nombre s)
  (valor-de 'nombre s #f))

; firma: senador -> simbolo
(define (senador-provincia s)
  (valor-de 'provincia s #f))

; firma: senador -> simbolo
(define (senador-partido s)
  (valor-de 'partido s #f))

; firma: senador -> natural
(define (senador-mandatos s)
  (valor-de 'mandatos s #f))

; firma: senador -> booleano
(define (reelegido? s)
  (> (senador-mandatos s) 1))

; «Modificar» es devolver una tabla nueva: la vieja sigue igual.
; firma: senador simbolo -> senador
(define (con-partido s partido)
  (sobrescrita 'partido partido s))

; firma: senador -> senador
(define (con-otro-mandato s)
  (sobrescrita 'mandatos (+ 1 (senador-mandatos s)) s))

; El molde «filtrar» y «transformar» a la vez: de los del partido, el
; nombre.
; firma: simbolo (lista-de senador) -> (lista-de cadena)
(define (nombres-del-partido partido senadores)
  (cond ((null? senadores) '())
        ((eq? (senador-partido (car senadores)) partido)
         (cons (senador-nombre (car senadores))
               (nombres-del-partido partido (cdr senadores))))
        (else (nombres-del-partido partido (cdr senadores)))))
;;; alternativa con-assq
; Los selectores con assq y el par que devuelve: como las claves son
; símbolos, eq? alcanza. El campo siempre está, así que el cdr nunca se
; aplica a #f.
; firma: cadena simbolo simbolo natural -> senador
(define (senador nombre provincia partido mandatos)
  (list (cons 'nombre nombre)
        (cons 'provincia provincia)
        (cons 'partido partido)
        (cons 'mandatos mandatos)))

; firma: senador -> cadena
(define (senador-nombre s)
  (cdr (assq 'nombre s)))

; firma: senador -> simbolo
(define (senador-provincia s)
  (cdr (assq 'provincia s)))

; firma: senador -> simbolo
(define (senador-partido s)
  (cdr (assq 'partido s)))

; firma: senador -> natural
(define (senador-mandatos s)
  (cdr (assq 'mandatos s)))

; firma: senador -> booleano
(define (reelegido? s)
  (> (senador-mandatos s) 1))

; Sin sobrescrita: el constructor rearma el senador con un campo
; cambiado, y los otros tres se copian con sus selectores.
; firma: senador simbolo -> senador
(define (con-partido s partido)
  (senador (senador-nombre s) (senador-provincia s) partido (senador-mandatos s)))

; firma: senador -> senador
(define (con-otro-mandato s)
  (senador (senador-nombre s) (senador-provincia s) (senador-partido s)
           (+ 1 (senador-mandatos s))))

; firma: simbolo (lista-de senador) -> (lista-de cadena)
(define (nombres-del-partido partido senadores)
  (cond ((null? senadores) '())
        ((eq? (senador-partido (car senadores)) partido)
         (cons (senador-nombre (car senadores))
               (nombres-del-partido partido (cdr senadores))))
        (else (nombres-del-partido partido (cdr senadores)))))
;;; pruebas
(define ana (senador "Ana Paz" 'chaco 'verde 1))
(define luis (senador "Luis Ferro" 'salta 'azul 3))
(define rita (senador "Rita Sosa" 'jujuy 'verde 2))
(probar "el nombre" (senador-nombre ana) "Ana Paz")
(probar "la provincia" (senador-provincia luis) 'salta)
(probar "el partido" (senador-partido rita) 'verde)
(probar "los mandatos" (senador-mandatos luis) 3)
(probar "es una tabla" (assq 'provincia ana) '(provincia . chaco))
(probar "es una tabla de cuatro pares" (length luis) 4)
(probar "reelegido" (reelegido? luis) #t)
(probar "en su primer mandato" (reelegido? ana) #f)
(probar "cambia de partido" (senador-partido (con-partido ana 'azul)) 'azul)
(probar "lo demás sigue igual"
        (let ((nueva (con-partido ana 'azul)))
          (list (senador-nombre nueva) (senador-provincia nueva) (senador-mandatos nueva)))
        '("Ana Paz" chaco 1))
(probar "sigue con cuatro pares" (length (con-partido ana 'azul)) 4)
(probar "el senador viejo no cambia"
        (let ((nueva (con-partido ana 'azul)))
          (list (senador-partido nueva) (senador-partido ana)))
        '(azul verde))
(probar "un mandato más" (senador-mandatos (con-otro-mandato ana)) 2)
(probar "reelegido después de un mandato más" (reelegido? (con-otro-mandato ana)) #t)
(probar "los del partido verde" (nombres-del-partido 'verde (list ana luis rita))
        '("Ana Paz" "Rita Sosa"))
(probar "un partido sin senadores" (nombres-del-partido 'rojo (list ana luis rita)) '())
(probar "después de cambiar de partido"
        (nombres-del-partido 'azul (list (con-partido ana 'azul) luis rita))
        '("Ana Paz" "Luis Ferro"))
