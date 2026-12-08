; fuentes: FRSF-clase2411-registros
; Un legajo del personal, con la barrera de registros de la sección 4.1:
; el nombre, el área donde trabaja y el sueldo.
; firma: simbolo simbolo natural -> legajo
(define (crea-legajo nombre area sueldo)
  (list 'legajo nombre area sueldo))

; firma: legajo -> simbolo
(define (legajo-nombre l)
  (cadr l))

; firma: legajo -> simbolo
(define (legajo-area l)
  (caddr l))

; firma: legajo -> natural
(define (legajo-sueldo l)
  (cadddr l))

(define personal
  (list (crea-legajo 'lucia 'programacion 2100000)
        (crea-legajo 'ramiro 'seguridad 1250000)
        (crea-legajo 'antonia 'programacion 2340000)
        (crea-legajo 'gaston 'gerencia 4100000)
        (crea-legajo 'mirta 'programacion 1980000)
        (crea-legajo 'ezequiel 'soporte 1500000)))

; filtrar, de la sección 5.4, y los dos plegados de esta sección.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; El máximo de una lista no vacía, como lo escribe la cátedra: el
; primero es el valor de partida, y max lo compara con cada uno de los
; demás.
; firma: (lista-de numero) -> numero
(define (maximo l)
  (plegar-izquierda max (car l) (cdr l)))

(maximo '(10 2 22 5 -9 42 5))                  ; ⇒ 42

; La consulta, en tres pasos: elegir los legajos, sacar el sueldo de
; cada uno y quedarse con el mayor.
; firma: legajo -> booleano
(define (de-programacion? l)
  (eq? (legajo-area l) 'programacion))

(filtrar de-programacion? personal)            ; ⇒ ((legajo lucia programacion 2100000) (legajo antonia programacion 2340000) (legajo mirta programacion 1980000))
(map legajo-sueldo (filtrar de-programacion? personal)) ; ⇒ (2100000 2340000 1980000)

; firma: (lista-de legajo) -> natural
(define (mayor-sueldo-de-programacion base)
  (maximo (map legajo-sueldo (filtrar de-programacion? base))))

(mayor-sueldo-de-programacion personal)        ; ⇒ 2340000

; El área, como parámetro: la pregunta se arma con una lambda que la ve.
; firma: simbolo (lista-de legajo) -> natural
(define (mayor-sueldo-de area base)
  (maximo (map legajo-sueldo
               (filtrar (lambda (l) (eq? (legajo-area l) area)) base))))

(mayor-sueldo-de 'soporte personal)            ; ⇒ 1500000

; Un área sin nadie deja la lista vacía, y maximo no tiene valor de
; partida: el car de la vacía es un error.
(mayor-sueldo-de 'limpieza personal)           ; ⇒ error

; Con otro plegado, el total de sueldos del área: la suma tiene neutro.
(plegar-derecha + 0 (map legajo-sueldo (filtrar de-programacion? personal))) ; ⇒ 6420000

; El legajo entero del que más cobra, no solo el sueldo: el plegado
; compara legajos y se queda con uno.
(define programadores (filtrar de-programacion? personal))

(plegar-izquierda (lambda (mejor l)
                    (if (> (legajo-sueldo l) (legajo-sueldo mejor)) l mejor))
                  (car programadores)
                  (cdr programadores))         ; ⇒ (legajo antonia programacion 2340000)

; La cantidad y el total en un solo recorrido: lo acumulado es un par.
(plegar-izquierda (lambda (par l)
                    (cons (+ (car par) 1) (+ (cdr par) (legajo-sueldo l))))
                  (cons 0 0)
                  programadores)               ; ⇒ (3 . 6420000)

; El sueldo promedio del área, a partir de ese par.
(let ((par (plegar-izquierda (lambda (par l)
                               (cons (+ (car par) 1) (+ (cdr par) (legajo-sueldo l))))
                             (cons 0 0)
                             programadores)))
  (/ (cdr par) (car par)))                     ; ⇒ 2140000
