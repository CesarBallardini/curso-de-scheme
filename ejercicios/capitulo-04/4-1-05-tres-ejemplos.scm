; fuentes: HtDP2e-ej-66, HtDP2e-ej-72, HtDP2e-ej-76, HtDP2e-ej-79, HtDP2e-ej-105, HtDP2e-ej-199, CS2500-F16-Ex1-1, CS2500-F16-Ex1-2, CS2500-F17-Ex1-2, CS2500-S23-Lab3-2, CS2500-S23-HW6-6, CS2500-S23-Lab8-mp5
;;; propuesto
; Para cada definición de datos, una lista con tres ejemplos distintos que
; la cumplan. Si la definición tiene variantes o casos especiales, los
; tres ejemplos los cubren, como dice cada una.

; Un teléfono es (telefono area numero): la característica, de 2 a 4
; cifras, y el número, de 6 a 8 cifras.
(define (crea-telefono area numero)
  (list 'telefono area numero))

(define ejemplos-de-telefonos
  (list ...))

; Una fecha es (fecha anio mes dia), con el mes de 1 a 12 y el día de 1
; a 31.
(define (crea-fecha anio mes dia)
  (list 'fecha anio mes dia))

(define ejemplos-de-fechas
  (list ...))

; Una pista de música es (pista titulo artista segundos): dos cadenas y
; un natural positivo.
(define (crea-pista titulo artista segundos)
  (list 'pista titulo artista segundos))

(define ejemplos-de-pistas
  (list ...))

; Una entrega es (entrega fecha ejercicios): una fecha y la lista de los
; números de los ejercicios entregados. Un ejemplo sin ejercicios, otro
; con uno y otro con varios.
(define (crea-entrega fecha ejercicios)
  (list 'entrega fecha ejercicios))

(define ejemplos-de-entregas
  (list ...))

; El estado de un juego es (mundo nave vidas): el punto donde está la
; nave y las vidas que le quedan, un natural. Uno de los ejemplos, con 0
; vidas: el juego terminado.
(define (crea-punto x y)
  (list 'punto x y))

(define (crea-mundo nave vidas)
  (list 'mundo nave vidas))

(define ejemplos-de-mundos
  (list ...))

; Un color de semáforo es uno de los símbolos rojo, amarillo o verde.
(define ejemplos-de-colores
  (list ...))

; Una temperatura de la ciudad es un número entre -10 y 45, los dos
; incluidos. Los dos extremos y uno del medio.
(define ejemplos-de-temperaturas
  (list ...))

; Una coordenada es una de tres cosas: un número negativo (un punto del
; eje y), un número positivo (un punto del eje x) o un punto. Uno de cada
; variante.
(define ejemplos-de-coordenadas
  (list ...))
;;; solucion
(define (crea-telefono area numero)
  (list 'telefono area numero))

(define ejemplos-de-telefonos
  (list (crea-telefono 342 4551234)
        (crea-telefono 11 43216789)
        (crea-telefono 3756 491020)))

(define (crea-fecha anio mes dia)
  (list 'fecha anio mes dia))

(define ejemplos-de-fechas
  (list (crea-fecha 2026 12 6)
        (crea-fecha 1816 7 9)
        (crea-fecha 2000 2 29)))

(define (crea-pista titulo artista segundos)
  (list 'pista titulo artista segundos))

(define ejemplos-de-pistas
  (list (crea-pista "Luna de río" "Las Garzas" 214)
        (crea-pista "Tren al sur" "Malena Cruz" 187)
        (crea-pista "Intro" "Las Garzas" 1)))

(define (crea-entrega fecha ejercicios)
  (list 'entrega fecha ejercicios))

; La lista de ejercicios tiene sus propias variantes: vacía, de un
; elemento y de varios.
(define ejemplos-de-entregas
  (list (crea-entrega (crea-fecha 2026 4 10) '())
        (crea-entrega (crea-fecha 2026 4 17) '(3))
        (crea-entrega (crea-fecha 2026 4 24) '(1 2 5 8))))

(define (crea-punto x y)
  (list 'punto x y))

(define (crea-mundo nave vidas)
  (list 'mundo nave vidas))

(define ejemplos-de-mundos
  (list (crea-mundo (crea-punto 0 0) 3)
        (crea-mundo (crea-punto 120 45) 1)
        (crea-mundo (crea-punto 60 200) 0)))

; Una enumeración: los tres ejemplos son los tres valores.
(define ejemplos-de-colores
  (list 'rojo 'amarillo 'verde))

; Un intervalo: los bordes son los ejemplos que más fallan.
(define ejemplos-de-temperaturas
  (list -10 45 18.5))

(define ejemplos-de-coordenadas
  (list -3 7/2 (crea-punto 2 -5)))
;;; alternativa a-mano
; Los mismos datos, escritos como listas citadas en lugar de llamar a los
; constructores. Valen lo mismo, pero repiten la representación: si
; cambia, hay que cambiar cada ejemplo.
(define ejemplos-de-telefonos
  '((telefono 341 155432) (telefono 223 4917788) (telefono 2944 422100)))

(define ejemplos-de-fechas
  '((fecha 1999 1 1) (fecha 2024 12 31) (fecha 2026 6 20)))

(define ejemplos-de-pistas
  '((pista "Zamba del viento" "Río Bravo" 245)
    (pista "Zamba del viento" "Ana Sol" 250)
    (pista "Final" "Río Bravo" 60)))

(define ejemplos-de-entregas
  '((entrega (fecha 2026 3 2) ())
    (entrega (fecha 2026 3 9) (7))
    (entrega (fecha 2026 3 16) (4 6))))

(define ejemplos-de-mundos
  '((mundo (punto 10 10) 5) (mundo (punto -4 0) 2) (mundo (punto 10 10) 0)))

(define ejemplos-de-colores
  '(verde amarillo rojo))

(define ejemplos-de-temperaturas
  '(45 -10 0))

(define ejemplos-de-coordenadas
  '((punto 0 0) -1/2 12))
;;; pruebas
; Pruebas: cada lista tiene tres ejemplos distintos que cumplen su
; definición y cubren sus casos.
(define (todos-cumplen? cumple? l)
  (cond ((null? l) #t)
        ((cumple? (car l)) (todos-cumplen? cumple? (cdr l)))
        (else #f)))
(define (alguno-cumple? cumple? l)
  (cond ((null? l) #f)
        ((cumple? (car l)) #t)
        (else (alguno-cumple? cumple? (cdr l)))))
(define (tres-distintos? e)
  (and (list? e)
       (= (length e) 3)
       (not (equal? (car e) (cadr e)))
       (not (equal? (car e) (caddr e)))
       (not (equal? (cadr e) (caddr e)))))
(define (natural? x)
  (and (integer? x) (exact? x) (>= x 0)))
(define (entre? a x b)
  (and (real? x) (<= a x) (<= x b)))
(define (registro? x etiqueta largo)
  (and (list? x) (= (length x) largo) (eq? (car x) etiqueta)))
(define (telefono-valido? x)
  (and (registro? x 'telefono 3)
       (natural? (cadr x)) (entre? 10 (cadr x) 9999)
       (natural? (caddr x)) (entre? 100000 (caddr x) 99999999)))
(define (fecha-valida? x)
  (and (registro? x 'fecha 4)
       (natural? (cadr x))
       (natural? (caddr x)) (entre? 1 (caddr x) 12)
       (natural? (cadddr x)) (entre? 1 (cadddr x) 31)))
(define (pista-valida? x)
  (and (registro? x 'pista 4)
       (string? (cadr x)) (string? (caddr x))
       (natural? (cadddr x)) (> (cadddr x) 0)))
(define (ejercicios-validos? l)
  (and (list? l) (todos-cumplen? natural? l)))
(define (entrega-valida? x)
  (and (registro? x 'entrega 3)
       (fecha-valida? (cadr x))
       (ejercicios-validos? (caddr x))))
(define (sin-ejercicios? x) (null? (caddr x)))
(define (con-un-ejercicio? x) (= (length (caddr x)) 1))
(define (con-varios-ejercicios? x) (> (length (caddr x)) 1))
(define (punto-valido? x)
  (and (registro? x 'punto 3) (real? (cadr x)) (real? (caddr x))))
(define (mundo-valido? x)
  (and (registro? x 'mundo 3) (punto-valido? (cadr x)) (natural? (caddr x))))
(define (sin-vidas? x) (= (caddr x) 0))
(define (color-valido? x)
  (and (symbol? x) (if (memq x '(rojo amarillo verde)) #t #f)))
(define (temperatura-valida? x) (entre? -10 x 45))
(define (en-el-borde? x) (or (= x -10) (= x 45)))
(define (coordenada-valida? x)
  (or (and (real? x) (not (= x 0))) (punto-valido? x)))
(define (negativo? x) (and (real? x) (< x 0)))
(define (positivo? x) (and (real? x) (> x 0)))

(probar "teléfonos: tres distintos" (tres-distintos? ejemplos-de-telefonos) #t)
(probar "teléfonos: cumplen la definición" (todos-cumplen? telefono-valido? ejemplos-de-telefonos) #t)
(probar "fechas: tres distintas" (tres-distintos? ejemplos-de-fechas) #t)
(probar "fechas: cumplen la definición" (todos-cumplen? fecha-valida? ejemplos-de-fechas) #t)
(probar "pistas: tres distintas" (tres-distintos? ejemplos-de-pistas) #t)
(probar "pistas: cumplen la definición" (todos-cumplen? pista-valida? ejemplos-de-pistas) #t)
(probar "entregas: tres distintas" (tres-distintos? ejemplos-de-entregas) #t)
(probar "entregas: cumplen la definición" (todos-cumplen? entrega-valida? ejemplos-de-entregas) #t)
(probar "entregas: una sin ejercicios" (alguno-cumple? sin-ejercicios? ejemplos-de-entregas) #t)
(probar "entregas: una con un ejercicio" (alguno-cumple? con-un-ejercicio? ejemplos-de-entregas) #t)
(probar "entregas: una con varios" (alguno-cumple? con-varios-ejercicios? ejemplos-de-entregas) #t)
(probar "mundos: tres distintos" (tres-distintos? ejemplos-de-mundos) #t)
(probar "mundos: cumplen la definición" (todos-cumplen? mundo-valido? ejemplos-de-mundos) #t)
(probar "mundos: uno terminado" (alguno-cumple? sin-vidas? ejemplos-de-mundos) #t)
(probar "colores: tres distintos" (tres-distintos? ejemplos-de-colores) #t)
(probar "colores: son colores de semáforo" (todos-cumplen? color-valido? ejemplos-de-colores) #t)
(probar "temperaturas: tres distintas" (tres-distintos? ejemplos-de-temperaturas) #t)
(probar "temperaturas: dentro del intervalo"
        (todos-cumplen? temperatura-valida? ejemplos-de-temperaturas)
        #t)
(probar "temperaturas: el borde de abajo" (if (memv -10 ejemplos-de-temperaturas) #t #f) #t)
(probar "temperaturas: el borde de arriba" (if (memv 45 ejemplos-de-temperaturas) #t #f) #t)
(probar "temperaturas: una del medio"
        (alguno-cumple? (lambda (x) (not (en-el-borde? x))) ejemplos-de-temperaturas)
        #t)
(probar "coordenadas: tres distintas" (tres-distintos? ejemplos-de-coordenadas) #t)
(probar "coordenadas: cumplen la definición"
        (todos-cumplen? coordenada-valida? ejemplos-de-coordenadas)
        #t)
(probar "coordenadas: un negativo" (alguno-cumple? negativo? ejemplos-de-coordenadas) #t)
(probar "coordenadas: un positivo" (alguno-cumple? positivo? ejemplos-de-coordenadas) #t)
(probar "coordenadas: un punto" (alguno-cumple? punto-valido? ejemplos-de-coordenadas) #t)
;;; clasificar
; ¿Es una coordenada, según la definición del ejercicio?
; opciones: sí, no
-7                                             ; ⇒ sí
; Un número negativo: un punto del eje y.
0                                              ; ⇒ no
; Cero no es negativo ni positivo: ninguna de las tres variantes lo admite. La definición deja afuera el origen escrito como número; se escribe (crea-punto 0 0).
2.5                                            ; ⇒ sí
; Un número positivo: la definición no pide que sea entero.
(crea-punto 0 0)                               ; ⇒ sí
; Un punto, la tercera variante; el origen, como punto, sí es una coordenada.
'(3 4)                                         ; ⇒ no
; Tiene las coordenadas de un punto, pero no la etiqueta: no es un número ni un punto.
"5"                                            ; ⇒ no
; Una cadena, aunque se lea como un número positivo.
(crea-punto -1 'a)                             ; ⇒ no
; Tiene la etiqueta, pero su ordenada no es un número: no es un punto.
