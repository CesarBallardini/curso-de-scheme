; fuentes: DP-4.2-2
;;; propuesto
; Un día se describe con la lista de sus tres rasgos
; (cielo viento temperatura): el cielo está despejado, nublado o con
; lluvia; el viento, calmo o fuerte; la temperatura, frio, templado o
; calor. Una regla es un par (condiciones . plan), con una condición por
; rasgo: un valor, o el símbolo cualquiera, que acepta cualquier valor.
; coincide?: si un rasgo cumple una condición.
; cumple?: si cada rasgo cumple la condición de su misma posición (las
; dos listas tienen el mismo largo).
; categoria-de: la categoría (el plan) de la primera regla cuyas
; condiciones cumplen los rasgos, o por-omision si no la cumple ninguna.
; (categoria-de '(despejado calmo calor) reglas-del-paseo 'casa) ; ⇒ pileta
; (categoria-de '(despejado calmo frio) reglas-del-paseo 'casa) ; ⇒ casa

(define reglas-del-paseo
  '(((lluvia cualquiera cualquiera) . cine)
    ((despejado calmo calor) . pileta)
    ((despejado cualquiera templado) . bicicleta)
    ((cualquiera fuerte cualquiera) . barrilete)
    ((nublado calmo cualquiera) . caminata)))

; firma: simbolo simbolo -> booleano
(define (coincide? condicion rasgo)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (cumple? condiciones rasgos)
  ...)

; firma: (lista-de simbolo) (tabla-de (lista-de simbolo) c) c -> c
(define (categoria-de rasgos reglas por-omision)
  ...)
;;; solucion
(define reglas-del-paseo
  '(((lluvia cualquiera cualquiera) . cine)
    ((despejado calmo calor) . pileta)
    ((despejado cualquiera templado) . bicicleta)
    ((cualquiera fuerte cualquiera) . barrilete)
    ((nublado calmo cualquiera) . caminata)))

; firma: simbolo simbolo -> booleano
(define (coincide? condicion rasgo)
  (or (eq? condicion 'cualquiera)
      (equal? condicion rasgo)))

; El molde de subconjunto?, sobre dos listas a la vez: la primera
; condición que no se cumple responde #f.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (cumple? condiciones rasgos)
  (or (null? condiciones)
      (and (coincide? (car condiciones) (car rasgos))
           (cumple? (cdr condiciones) (cdr rasgos)))))

; valor-de, con cumple? en lugar de equal? para comparar la clave.
; firma: (lista-de simbolo) (tabla-de (lista-de simbolo) c) c -> c
(define (categoria-de rasgos reglas por-omision)
  (cond ((null? reglas) por-omision)
        ((cumple? (car (car reglas)) rasgos) (cdr (car reglas)))
        (else (categoria-de rasgos (cdr reglas) por-omision))))
;;; alternativa todas-las-que-cumplen
(define reglas-del-paseo
  '(((lluvia cualquiera cualquiera) . cine)
    ((despejado calmo calor) . pileta)
    ((despejado cualquiera templado) . bicicleta)
    ((cualquiera fuerte cualquiera) . barrilete)
    ((nublado calmo cualquiera) . caminata)))

; firma: simbolo simbolo -> booleano
(define (coincide? condicion rasgo)
  (or (eq? condicion 'cualquiera)
      (equal? condicion rasgo)))

; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (cumple? condiciones rasgos)
  (or (null? condiciones)
      (and (coincide? (car condiciones) (car rasgos))
           (cumple? (cdr condiciones) (cdr rasgos)))))

; categorias-posibles: las categorías de todas las reglas que los rasgos
; cumplen, en el orden de las reglas.
; firma: (lista-de simbolo) (tabla-de (lista-de simbolo) c) -> (lista-de c)
(define (categorias-posibles rasgos reglas)
  (cond ((null? reglas) '())
        ((cumple? (car (car reglas)) rasgos)
         (cons (cdr (car reglas)) (categorias-posibles rasgos (cdr reglas))))
        (else (categorias-posibles rasgos (cdr reglas)))))

; La primera de las posibles; si no hay ninguna, la de omisión.
; firma: (lista-de simbolo) (tabla-de (lista-de simbolo) c) c -> c
(define (categoria-de rasgos reglas por-omision)
  (let ((posibles (categorias-posibles rasgos reglas)))
    (if (null? posibles)
        por-omision
        (car posibles))))
;;; pruebas
(probar "un rasgo cumple su valor" (coincide? 'calmo 'calmo) #t)
(probar "un rasgo no cumple otro valor" (coincide? 'calmo 'fuerte) #f)
(probar "cualquiera acepta todo" (coincide? 'cualquiera 'fuerte) #t)
(probar "cumple todas" (cumple? '(despejado cualquiera templado) '(despejado fuerte templado)) #t)
(probar "falla la última" (cumple? '(despejado cualquiera templado) '(despejado fuerte frio)) #f)
(probar "sin condiciones" (cumple? '() '()) #t)
(probar "una regla exacta" (categoria-de '(despejado calmo calor) reglas-del-paseo 'casa) 'pileta)
(probar "la lluvia manda" (categoria-de '(lluvia fuerte calor) reglas-del-paseo 'casa) 'cine)
(probar "gana la primera que se cumple"
        (categoria-de '(despejado fuerte templado) reglas-del-paseo 'casa)
        'bicicleta)
(probar "con viento fuerte" (categoria-de '(nublado fuerte frio) reglas-del-paseo 'casa) 'barrilete)
(probar "nublado y calmo" (categoria-de '(nublado calmo calor) reglas-del-paseo 'casa) 'caminata)
(probar "ninguna regla" (categoria-de '(despejado calmo frio) reglas-del-paseo 'casa) 'casa)
(probar "una regla nueva, adelante"
        (categoria-de '(nublado calmo calor)
                      (cons '((nublado calmo calor) . plaza) reglas-del-paseo)
                      'casa)
        'plaza)
(probar "una tabla completa, sin comodines"
        (categoria-de '(chica roja) '(((grande roja) . a) ((chica roja) . b)) 'nada)
        'b)
;;; contexto
(define (plan-con-cond cielo viento temperatura)
  (cond ((eq? cielo 'lluvia) 'cine)
        ((and (eq? cielo 'despejado) (eq? viento 'calmo) (eq? temperatura 'calor))
         'pileta)
        ((and (eq? cielo 'despejado) (eq? temperatura 'templado)) 'bicicleta)
        ((eq? viento 'fuerte) 'barrilete)
        ((and (eq? cielo 'nublado) (eq? viento 'calmo)) 'caminata)
        (else 'casa)))
;;; predecir
(plan-con-cond 'lluvia 'fuerte 'calor)         ; ⇒ cine
; La primera cláusula ya se cumple: la del viento fuerte, más abajo, no llega a preguntarse.
(plan-con-cond 'despejado 'fuerte 'templado)   ; ⇒ bicicleta
; Se cumplen la tercera cláusula y la cuarta; gana la que está antes.
(plan-con-cond 'despejado 'fuerte 'frio)       ; ⇒ barrilete
; Despejado pero frío: la cuarta cláusula es la primera que se cumple.
(plan-con-cond 'nublado 'calmo 'frio)          ; ⇒ caminata
; La temperatura no importa en la quinta cláusula.
(plan-con-cond 'despejado 'calmo 'frio)        ; ⇒ casa
; Ninguna cláusula se cumple: responde el else.
;;; clasificar
; opciones: 5, 12, 18, 36
"¿Cuántas filas tendría una tabla que nombrara cada día posible, sin comodines?" ; ⇒ 18
; Tres cielos, dos vientos y tres temperaturas: 3 × 2 × 3 = 18 combinaciones.
