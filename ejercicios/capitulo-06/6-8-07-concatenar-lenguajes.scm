; fuentes: ML-7.10, ML-7.11
; Un lenguaje finito es un conjunto de cadenas: una lista de cadenas sin
; repetidos (sección 3.8). Demostrar, por inducción sobre el lenguaje s,
; que para todos los lenguajes s, t y u:
; A. (lenguaje-concatenado s '("")) = s: el lenguaje de la cadena vacía es
;    neutro por la derecha;
; B. (lenguaje-concatenado s (union t u)) es el mismo conjunto que
;    (union (lenguaje-concatenado s t) (lenguaje-concatenado s u)).
;;; contexto
; mapeo, de la sección 5.1.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; pertenece?, union, subconjunto? y conjuntos-iguales?, del ejemplo
; 3-8-interseccion.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

; prefijadas: las cadenas de t, cada una con p adelante.
; firma: cadena (lista-de cadena) -> (lista-de cadena)
(define (prefijadas p t)
  (mapeo (lambda (c) (string-append p c)) t))

; lenguaje-concatenado: las cadenas que empiezan con una de s y siguen con
; una de t, sin repetidos.
; firma: (conjunto-de cadena) (conjunto-de cadena) -> (conjunto-de cadena)
(define (lenguaje-concatenado s t)
  (if (null? s)
      '()
      (union (prefijadas (car s) t)
             (lenguaje-concatenado (cdr s) t))))

; Los testigos de las filas «escribir»: en el paso, s es (cons p r).
(define p "a")
(define r '("ab"))
(define s (cons p r))
(define t '("b" ""))
(define u '("c" "b"))

; listas-al-azar, del ejemplo 6-8-listas, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))

; como-lenguaje: el lenguaje de las cadenas de los restos módulo 12 de los
; números de l, sin repetidos, para la última tabla.
; firma: (lista-de natural) -> (conjunto-de cadena)
(define (como-lenguaje l)
  (if (null? l)
      '()
      (union (list (number->string (remainder (car l) 12)))
             (como-lenguaje (cdr l)))))
;;; clasificar
; A. El neutro, por inducción sobre s: el caso base, s = '(), y el paso,
; s = (cons p r), con la hipótesis inductiva
;   (lenguaje-concatenado r '("")) = r.
; s es un conjunto: p no pertenece a r.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; «aritmética» incluye las cuentas con cadenas, como (string-append "ab" "c").
; opciones: definición de lenguaje-concatenado, definición de prefijadas, definición de mapeo, definición de union, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(lenguaje-concatenado '() '(\"\")) = '()"               ; ⇒ definición de lenguaje-concatenado
; La primera rama del if: el caso base termina aquí.
"(lenguaje-concatenado (cons p r) '(\"\")) = (union (prefijadas p '(\"\")) (lenguaje-concatenado r '(\"\")))" ; ⇒ definición de lenguaje-concatenado
; El paso: la segunda rama del if, con car p y cdr r.
"(prefijadas p '(\"\")) = (mapeo (lambda (c) (string-append p c)) '(\"\"))" ; ⇒ definición de prefijadas
; prefijadas es un mapeo.
"(mapeo (lambda (c) (string-append p c)) '(\"\")) = (list (string-append p \"\"))" ; ⇒ definición de mapeo
; Una lista de un elemento: la función aplicada a la cadena vacía.
"(list (string-append p \"\")) = (list p \"\")"          ; ⇒ no vale
; Pegar la cadena vacía no agrega un elemento: la lista sigue teniendo uno, la cadena p sin cambios.
"(list (string-append p \"\")) = (list p)"               ; ⇒ aritmética
; Pegar "" a una cadena la deja igual.
"(union (list p) (lenguaje-concatenado r '(\"\"))) = (union (list p) r)" ; ⇒ hipótesis inductiva
; La llamada sobre el resto r, reemplazada por lo que la hipótesis dice que vale.
"(union (list p) r) = (cons p (union '() r))"            ; ⇒ definición de union
; La tercera cláusula del cond, porque p no pertenece a r: s es un conjunto.
"(cons p (union '() r)) = (cons p r)"                    ; ⇒ definición de union
; La primera cláusula: la unión con la vacía a la izquierda es la otra.
"(lenguaje-concatenado (cons p r) '(\"\")) = (cons p r)" ; ⇒ no vale
; Como paso no vale: es lo que se quiere demostrar para (cons p r), y la hipótesis solo lo da para r. Es circular.
;;; clasificar
; B. La concatenación distribuye sobre la unión, por inducción sobre s.
; Aquí = es igualdad de conjuntos: los mismos elementos, en cualquier
; orden, como dice conjuntos-iguales?. La hipótesis inductiva:
;   (lenguaje-concatenado r (union t u))
;     = (union (lenguaje-concatenado r t) (lenguaje-concatenado r u)).
; Las propiedades ya probadas son dos: la unión es asociativa y
; conmutativa (ejercicio 6-8-37), y anteponer una cadena distribuye sobre
; la unión: (prefijadas p (union t u)) = (union (prefijadas p t) (prefijadas p u)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de lenguaje-concatenado, definición de prefijadas, definición de mapeo, definición de union, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(lenguaje-concatenado '() (union t u)) = '()"           ; ⇒ definición de lenguaje-concatenado
; El caso base, del lado izquierdo.
"(union (lenguaje-concatenado '() t) (lenguaje-concatenado '() u)) = (union '() '())" ; ⇒ definición de lenguaje-concatenado
; El lado derecho del caso base.
"(union '() '()) = '()"                                  ; ⇒ definición de union
; La primera cláusula. Los dos lados del caso base son '().
"(lenguaje-concatenado (cons p r) (union t u)) = (union (prefijadas p (union t u)) (lenguaje-concatenado r (union t u)))" ; ⇒ definición de lenguaje-concatenado
; El paso: la segunda rama del if.
"(union (prefijadas p (union t u)) (lenguaje-concatenado r (union t u))) = (union (prefijadas p (union t u)) (union (lenguaje-concatenado r t) (lenguaje-concatenado r u)))" ; ⇒ hipótesis inductiva
; La llamada sobre r, reemplazada por lo que la hipótesis dice que vale (como conjunto: la unión no cambia si un argumento cambia por un conjunto igual).
"(prefijadas p (union t u)) = (union (prefijadas p t) (prefijadas p u))" ; ⇒ propiedad ya probada
; El lema de anteponer, que vale porque p·x = p·y solo si x = y: anteponer no junta dos cadenas distintas.
"(union (union (prefijadas p t) (prefijadas p u)) (union (lenguaje-concatenado r t) (lenguaje-concatenado r u))) = (union (union (prefijadas p t) (lenguaje-concatenado r t)) (union (prefijadas p u) (lenguaje-concatenado r u)))" ; ⇒ propiedad ya probada
; Reacomodar cuatro conjuntos unidos: asociatividad y conmutatividad de la unión.
"(union (union (prefijadas p t) (lenguaje-concatenado r t)) (union (prefijadas p u) (lenguaje-concatenado r u))) = (union (lenguaje-concatenado (cons p r) t) (lenguaje-concatenado (cons p r) u))" ; ⇒ definición de lenguaje-concatenado
; La definición, de derecha a izquierda, dos veces: una con t y otra con u.
"(lenguaje-concatenado s t) = (lenguaje-concatenado t s)" ; ⇒ no vale
; La concatenación no es conmutativa: con los testigos, "ba" está en (lenguaje-concatenado t s) y no en (lenguaje-concatenado s t).
;;; escribir
; Con los testigos del contexto: p es "a", r es ("ab"), s es ("a" "ab"),
; t es ("b" "") y u es ("c" "b").
; ? La cantidad de cadenas de (lenguaje-concatenado s t).
(length (lenguaje-concatenado s t))
; Las combinaciones son cuatro, "ab", "a", "abb" y "ab", pero "ab" sale dos veces: "a" con "b" y "ab" con "". El lenguaje tiene 3. Una respuesta de 4, el producto de los tamaños, cuenta el repetido.
; ? Lo que queda de (lenguaje-concatenado s (union t u)) después de aplicar
;   la definición de lenguaje-concatenado una vez, con p y r.
(union (prefijadas p (union t u)) (lenguaje-concatenado r (union t u)))
; Es el primer renglón del paso: ("a" "ac" "ab" "abc" "abb").
; ? (prefijadas p '("")), como lista citada.
'("a")
; Una sola cadena, "a". La respuesta ("a" "") confunde pegar la cadena vacía con agregarla al lenguaje.
;;; predecir
; Las dos propiedades en 40 ternas de lenguajes al azar: cadenas de
; números de 0 a 11, que a veces se pegan en la misma ("1" y "10", "11" y
; "0"), armados con como-lenguaje, del contexto.
(define ss (map como-lenguaje (listas-al-azar 40 21)))
(define ts (map como-lenguaje (listas-al-azar 40 22)))
(define us (map como-lenguaje (listas-al-azar 40 23)))
(equal? (map (lambda (s) (lenguaje-concatenado s '(""))) ss) ss) ; ⇒ #t
; A: en los 40 lenguajes, concatenar con el de la cadena vacía dio la misma lista.
(equal? (map (lambda (s t u) (conjuntos-iguales? (lenguaje-concatenado s (union t u))
                                                 (union (lenguaje-concatenado s t) (lenguaje-concatenado s u))))
             ss ts us)
        (map (lambda (s) #t) ss))                        ; ⇒ #t
; B: en las 40 ternas, los dos lados son el mismo conjunto. La demostración vale para todos los lenguajes finitos, no solo para estos.
