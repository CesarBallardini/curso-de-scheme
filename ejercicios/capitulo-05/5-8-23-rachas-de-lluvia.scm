; fuentes: FRBA-G4-OSL18
;;; propuesto
; Los milímetros de lluvia de cada día de abril; 0 es un día sin lluvia.
(define lluvias-de-abril
  '(0 0 12 5 0 0 0 3 8 22 1 0 0 0 0 4 0 0 7 7 2 15 9 0 0 0 0 0 6 0))

; De la sección 5.6: f recibe el elemento y el resultado del resto.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; A. Las rachas: cada tramo de días seguidos con lluvia, como la lista de
;    sus milímetros, en el orden del mes. Con un plegado.
; (rachas-de-lluvia '(0 3 4 0 0 9))            ; ⇒ ((3 4) (9))
; firma: (lista-de natural) -> (lista-de (lista-no-vacia-de natural))
(define (rachas-de-lluvia dias)
  ...)

; B. La cantidad de días de la racha más larga; 0 si no llovió.
; firma: (lista-de natural) -> natural
(define (racha-mas-larga dias)
  ...)

; C. Los milímetros que cayeron en cada racha, en el orden del mes.
; firma: (lista-de natural) -> (lista-de natural)
(define (milimetros-por-racha dias)
  ...)
;;; solucion
(define lluvias-de-abril
  '(0 0 12 5 0 0 0 3 8 22 1 0 0 0 0 4 0 0 7 7 2 15 9 0 0 0 0 0 6 0))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; El plegado va de atrás hacia adelante. Lo acumulado es una lista de
; grupos cuyo primero es la racha que empieza en el día siguiente (vacía
; si ese día no llovió). Un día con lluvia se suma a ese primer grupo; un
; día seco abre un grupo vacío. Al final se descartan los grupos vacíos.
; firma: (lista-de natural) -> (lista-de (lista-no-vacia-de natural))
(define (rachas-de-lluvia dias)
  (filtrar pair?
           (plegar-derecha (lambda (mm grupos)
                             (if (> mm 0)
                                 (cons (cons mm (car grupos)) (cdr grupos))
                                 (cons '() grupos)))
                           '(())
                           dias)))

; firma: (lista-de natural) -> natural
(define (racha-mas-larga dias)
  (plegar-derecha max 0 (map length (rachas-de-lluvia dias))))

; firma: (lista-de natural) -> (lista-de natural)
(define (milimetros-por-racha dias)
  (map (lambda (racha) (apply + racha)) (rachas-de-lluvia dias)))
;;; alternativa recursiva
; La de primer orden, como empaquetada de la sección 3.5: la recursión
; sobre el resto devuelve sus rachas, y hace falta saber si el día
; siguiente llovió. Una función interna devuelve el par
; (racha-que-empieza-aqui . rachas-siguientes).
(define lluvias-de-abril
  '(0 0 12 5 0 0 0 3 8 22 1 0 0 0 0 4 0 0 7 7 2 15 9 0 0 0 0 0 6 0))

; firma: (lista-de natural) -> (lista-de (lista-no-vacia-de natural))
(define (rachas-de-lluvia dias)
  (define (abierta-y-cerradas l)
    (if (null? l)
        (cons '() '())
        (let ((del-resto (abierta-y-cerradas (cdr l))))
          (cond ((> (car l) 0)
                 (cons (cons (car l) (car del-resto)) (cdr del-resto)))
                ((null? (car del-resto)) del-resto)
                (else (cons '() (cons (car del-resto) (cdr del-resto))))))))
  (let ((final (abierta-y-cerradas dias)))
    (if (null? (car final))
        (cdr final)
        (cons (car final) (cdr final)))))

; firma: (lista-de (lista-de a)) -> natural
(define (largo-maximo listas)
  (if (null? listas)
      0
      (max (length (car listas)) (largo-maximo (cdr listas)))))

; firma: (lista-de natural) -> natural
(define (racha-mas-larga dias)
  (largo-maximo (rachas-de-lluvia dias)))

; firma: (lista-de natural) -> (lista-de natural)
(define (milimetros-por-racha dias)
  (map (lambda (racha) (apply + racha)) (rachas-de-lluvia dias)))
;;; alternativa con-tomar-mientras
; La pista de la fuente: se saltean los días secos con descartar-mientras;
; si queda algo, la racha es lo que toma tomar-mientras, y el resto se
; agrupa igual.
(define lluvias-de-abril
  '(0 0 12 5 0 0 0 3 8 22 1 0 0 0 0 4 0 0 7 7 2 15 9 0 0 0 0 0 6 0))

; Del ejercicio 5-4-14.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (tomar-mientras p (cdr l))))
        (else '())))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (descartar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (descartar-mientras p (cdr l)))
        (else l)))

; firma: natural -> booleano
(define (llovio? mm)
  (> mm 0))

; firma: (lista-de natural) -> (lista-de (lista-no-vacia-de natural))
(define (rachas-de-lluvia dias)
  (let ((desde-la-lluvia (descartar-mientras (lambda (mm) (not (llovio? mm))) dias)))
    (if (null? desde-la-lluvia)
        '()
        (cons (tomar-mientras llovio? desde-la-lluvia)
              (rachas-de-lluvia (descartar-mientras llovio? desde-la-lluvia))))))

; firma: (lista-de natural) -> natural
(define (racha-mas-larga dias)
  (apply max 0 (map length (rachas-de-lluvia dias))))

; firma: (lista-de natural) -> (lista-de natural)
(define (milimetros-por-racha dias)
  (map (lambda (racha) (apply + racha)) (rachas-de-lluvia dias)))
;;; pruebas
(define abril-de-prueba
  '(0 0 12 5 0 0 0 3 8 22 1 0 0 0 0 4 0 0 7 7 2 15 9 0 0 0 0 0 6 0))
(probar "A: abril" (rachas-de-lluvia abril-de-prueba)
        '((12 5) (3 8 22 1) (4) (7 7 2 15 9) (6)))
(probar "A: el ejemplo" (rachas-de-lluvia '(0 3 4 0 0 9)) '((3 4) (9)))
(probar "A: un mes vacío" (rachas-de-lluvia '()) '())
(probar "A: ningún día con lluvia" (rachas-de-lluvia '(0 0 0)) '())
(probar "A: todos los días con lluvia" (rachas-de-lluvia '(2 1 6)) '((2 1 6)))
(probar "A: llueve el primer y el último día" (rachas-de-lluvia '(5 0 0 1 0 7))
        '((5) (1) (7)))
(probar "A: un solo día con lluvia" (rachas-de-lluvia '(30)) '((30)))
(probar "B: abril" (racha-mas-larga abril-de-prueba) 5)
(probar "B: sin lluvia" (racha-mas-larga '(0 0)) 0)
(probar "B: un mes vacío" (racha-mas-larga '()) 0)
(probar "B: la más larga al principio" (racha-mas-larga '(1 1 1 0 4 0 2 2)) 3)
(probar "B: dos empatadas" (racha-mas-larga '(0 9 9 0 8 8 0)) 2)
(probar "C: abril" (milimetros-por-racha abril-de-prueba) '(17 34 4 40 6))
(probar "C: sin lluvia" (milimetros-por-racha '(0 0 0)) '())
(probar "C: una racha" (milimetros-por-racha '(0 10 20 0)) '(30))
(probar-error "A: un día que no es un número" (rachas-de-lluvia '(0 lluvia 3)))
