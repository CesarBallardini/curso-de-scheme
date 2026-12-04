; fuentes: ST98-PS4-C1, ST98-PS4-T4
;;; propuesto
; Los colonos de una estación espacial dicen cómo prefieren su vivienda.
; La base es una tabla: a cada nombre le asigna sus preferencias, que son
; otra tabla, de atributos a valores. Una consulta también es una tabla
; de atributos a valores, y el valor * es un comodín: acepta cualquier
; valor, aunque el colono no tenga ese atributo.
; cumple?: si las preferencias cumplen todas las condiciones de la
; consulta.
; que-cumplen: los nombres de los colonos que cumplen la consulta, en el
; orden de la base.
; consulta-canonica: la consulta sin las condiciones con comodín, y con
; las demás ordenadas por el nombre del atributo.
; equivalentes?: si dos consultas tienen la misma forma canónica.
; (que-cumplen colonos '((clima . frio) (luz . *))) ; ⇒ (zorg krak)
; (consulta-canonica '((luz . tenue) (clima . *) (gravedad . baja)))
; ; ⇒ ((gravedad . baja) (luz . tenue))

; valor-de, del texto, ya está escrita.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define colonos
  '((zorg (clima . frio) (gravedad . baja) (luz . tenue))
    (blib (clima . calido) (gravedad . alta) (luz . tenue))
    (krak (clima . frio) (gravedad . alta) (luz . intensa))
    (mup (clima . templado) (gravedad . baja))))

; firma: (tabla-de simbolo simbolo) (tabla-de simbolo simbolo) -> booleano
(define (cumple? preferencias consulta)
  ...)

; firma: (tabla-de simbolo (tabla-de simbolo simbolo)) (tabla-de simbolo simbolo) -> (lista-de simbolo)
(define (que-cumplen base consulta)
  ...)

; firma: (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (consulta-canonica consulta)
  ...)

; firma: (tabla-de simbolo simbolo) (tabla-de simbolo simbolo) -> booleano
(define (equivalentes? c1 c2)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define colonos
  '((zorg (clima . frio) (gravedad . baja) (luz . tenue))
    (blib (clima . calido) (gravedad . alta) (luz . tenue))
    (krak (clima . frio) (gravedad . alta) (luz . intensa))
    (mup (clima . templado) (gravedad . baja))))

; condicion-cumplida?: si la condición (atributo . valor) tiene comodín,
; o si el valor del atributo en las preferencias es el pedido.
; firma: (tabla-de simbolo simbolo) (par-de simbolo simbolo) -> booleano
(define (condicion-cumplida? preferencias condicion)
  (or (eq? (cdr condicion) '*)
      (equal? (valor-de (car condicion) preferencias #f)
              (cdr condicion))))

; El molde «todos cumplen»: la consulta vacía la cumple cualquiera.
; firma: (tabla-de simbolo simbolo) (tabla-de simbolo simbolo) -> booleano
(define (cumple? preferencias consulta)
  (or (null? consulta)
      (and (condicion-cumplida? preferencias (car consulta))
           (cumple? preferencias (cdr consulta)))))

; El molde «filtrar»: cada par de la base es (nombre . preferencias).
; firma: (tabla-de simbolo (tabla-de simbolo simbolo)) (tabla-de simbolo simbolo) -> (lista-de simbolo)
(define (que-cumplen base consulta)
  (cond ((null? base) '())
        ((cumple? (cdr (car base)) consulta)
         (cons (car (car base)) (que-cumplen (cdr base) consulta)))
        (else (que-cumplen (cdr base) consulta))))

; sin-comodines: las condiciones que no tienen comodín.
; firma: (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (sin-comodines consulta)
  (cond ((null? consulta) '())
        ((eq? (cdr (car consulta)) '*) (sin-comodines (cdr consulta)))
        (else (cons (car consulta) (sin-comodines (cdr consulta))))))

; condicion-anterior?: por el nombre del atributo. En una consulta cada
; atributo está una vez, así que no hay empates.
; firma: (par-de simbolo simbolo) (par-de simbolo simbolo) -> booleano
(define (condicion-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; firma: (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (consulta-canonica consulta)
  (sort (sin-comodines consulta) condicion-anterior?))

; Dos consultas son equivalentes si piden lo mismo: con la forma
; canónica, basta equal?.
; firma: (tabla-de simbolo simbolo) (tabla-de simbolo simbolo) -> booleano
(define (equivalentes? c1 c2)
  (equal? (consulta-canonica c1) (consulta-canonica c2)))
;;; alternativa con-insercion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define colonos
  '((zorg (clima . frio) (gravedad . baja) (luz . tenue))
    (blib (clima . calido) (gravedad . alta) (luz . tenue))
    (krak (clima . frio) (gravedad . alta) (luz . intensa))
    (mup (clima . templado) (gravedad . baja))))

; Con assoc: un atributo que el colono no tiene no cumple nada, salvo el
; comodín.
; firma: (tabla-de simbolo simbolo) (tabla-de simbolo simbolo) -> booleano
(define (cumple? preferencias consulta)
  (cond ((null? consulta) #t)
        ((eq? (cdr (car consulta)) '*) (cumple? preferencias (cdr consulta)))
        ((assoc (car (car consulta)) preferencias)
         => (lambda (par)
              (and (equal? (cdr par) (cdr (car consulta)))
                   (cumple? preferencias (cdr consulta)))))
        (else #f)))

; firma: (tabla-de simbolo (tabla-de simbolo simbolo)) (tabla-de simbolo simbolo) -> (lista-de simbolo)
(define (que-cumplen base consulta)
  (cond ((null? base) '())
        ((cumple? (cdr (car base)) consulta)
         (cons (car (car base)) (que-cumplen (cdr base) consulta)))
        (else (que-cumplen (cdr base) consulta))))

; firma: (par-de simbolo simbolo) (par-de simbolo simbolo) -> booleano
(define (condicion-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

; insertada: la condición en su lugar en una consulta ordenada, como
; insertado-en-orden de la sección 3.6.
; firma: (par-de simbolo simbolo) (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (insertada condicion ordenada)
  (cond ((null? ordenada) (list condicion))
        ((condicion-anterior? condicion (car ordenada)) (cons condicion ordenada))
        (else (cons (car ordenada) (insertada condicion (cdr ordenada))))))

; Ordenar por inserción, y saltear los comodines en el mismo recorrido.
; firma: (tabla-de simbolo simbolo) -> (tabla-de simbolo simbolo)
(define (consulta-canonica consulta)
  (cond ((null? consulta) '())
        ((eq? (cdr (car consulta)) '*) (consulta-canonica (cdr consulta)))
        (else (insertada (car consulta) (consulta-canonica (cdr consulta))))))

; firma: (tabla-de simbolo simbolo) (tabla-de simbolo simbolo) -> booleano
(define (equivalentes? c1 c2)
  (equal? (consulta-canonica c1) (consulta-canonica c2)))
;;; pruebas
(define zorg '((clima . frio) (gravedad . baja) (luz . tenue)))
(probar "una condición" (cumple? zorg '((clima . frio))) #t)
(probar "una condición que falla" (cumple? zorg '((clima . frio) (luz . intensa))) #f)
(probar "con comodín" (cumple? zorg '((clima . frio) (luz . *))) #t)
(probar "un atributo que no tiene" (cumple? zorg '((agua . salada))) #f)
(probar "el comodín, en un atributo que no tiene" (cumple? zorg '((agua . *))) #t)
(probar "la consulta vacía" (cumple? zorg '()) #t)
(probar "los del frío" (que-cumplen colonos '((clima . frio) (luz . *))) '(zorg krak))
(probar "dos condiciones" (que-cumplen colonos '((luz . tenue) (gravedad . alta))) '(blib))
(probar "mup no dice nada de la luz" (que-cumplen colonos '((gravedad . baja) (luz . *))) '(zorg mup))
(probar "nadie" (que-cumplen colonos '((clima . desertico))) '())
(probar "todos" (que-cumplen colonos '()) '(zorg blib krak mup))
(probar "canónica"
        (consulta-canonica '((luz . tenue) (clima . *) (gravedad . baja)))
        '((gravedad . baja) (luz . tenue)))
(probar "canónica, sin comodines"
        (consulta-canonica '((luz . intensa) (clima . frio)))
        '((clima . frio) (luz . intensa)))
(probar "canónica, solo comodines" (consulta-canonica '((luz . *) (clima . *))) '())
(probar "equivalentes"
        (equivalentes? '((luz . tenue) (clima . frio))
                       '((clima . frio) (gravedad . *) (luz . tenue)))
        #t)
(probar "no equivalentes"
        (equivalentes? '((luz . tenue) (clima . frio)) '((luz . tenue) (clima . calido)))
        #f)
(probar "la canónica es equivalente"
        (equivalentes? '((luz . *) (gravedad . alta))
                       (consulta-canonica '((luz . *) (gravedad . alta))))
        #t)
