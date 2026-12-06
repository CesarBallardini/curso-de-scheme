; fuentes: CA-6.22, CA-7.45
;;; propuesto
; Parte A. Un intervalo de números se arma con crea-intervalo, a partir
; de su extremo inferior y su extremo superior, y se lee con
; intervalo-inferior e intervalo-superior, ya escritos. Escribir, usando
; solo esas tres funciones:
; - centro-del-intervalo: el punto medio entre los dos extremos;
; - mitad-derecha: el intervalo que va del centro al extremo superior.
; (centro-del-intervalo (crea-intervalo 2 10)) ; ⇒ 6
; (mitad-derecha (crea-intervalo 2 10)) ; ⇒ (intervalo 6 10)
;
; Parte B. Una pareja guarda dos números, y se lee con dos selectores:
; menor, el más chico de los dos, y mayor, el más grande. Escribirla dos
; veces:
; - crea-pareja, menor y mayor: el constructor ordena los dos números al
;   construir, y los selectores solo los toman;
; - crea-pareja-b, menor-b y mayor-b: el constructor los guarda en el
;   orden en que llegan, y los selectores eligen al seleccionar.
; Las dos son listas etiquetadas (pareja a b). Escribir también amplitud,
; la diferencia entre el mayor y el menor, usando solo crea-pareja, menor
; y mayor. Verificar prueba menor, mayor y amplitud con las dos versiones.
; (menor (crea-pareja 7 3)) ; ⇒ 3
; (crea-pareja 7 3) ; ⇒ (pareja 3 7)
; (crea-pareja-b 7 3) ; ⇒ (pareja 7 3)

; firma: numero numero -> intervalo
(define (crea-intervalo inferior superior)
  (list 'intervalo inferior superior))

; firma: intervalo -> numero
(define (intervalo-inferior i)
  (cadr i))

; firma: intervalo -> numero
(define (intervalo-superior i)
  (caddr i))

; firma: intervalo -> numero
(define (centro-del-intervalo i)
  ...)

; firma: intervalo -> intervalo
(define (mitad-derecha i)
  ...)

; Parte B, primera versión: ordena al construir.
; firma: numero numero -> pareja
(define (crea-pareja a b)
  ...)

; firma: pareja -> numero
(define (menor p)
  ...)

; firma: pareja -> numero
(define (mayor p)
  ...)

; firma: pareja -> numero
(define (amplitud p)
  ...)

; Segunda versión: ordena al seleccionar.
; firma: numero numero -> pareja
(define (crea-pareja-b a b)
  ...)

; firma: pareja -> numero
(define (menor-b p)
  ...)

; firma: pareja -> numero
(define (mayor-b p)
  ...)
;;; solucion
; firma: numero numero -> intervalo
(define (crea-intervalo inferior superior)
  (list 'intervalo inferior superior))

; firma: intervalo -> numero
(define (intervalo-inferior i)
  (cadr i))

; firma: intervalo -> numero
(define (intervalo-superior i)
  (caddr i))

; firma: intervalo -> numero
(define (centro-del-intervalo i)
  (/ (+ (intervalo-inferior i) (intervalo-superior i)) 2))

; Un intervalo nuevo, armado con el constructor.
; firma: intervalo -> intervalo
(define (mitad-derecha i)
  (crea-intervalo (centro-del-intervalo i) (intervalo-superior i)))

; El invariante: en una pareja de esta versión, el primer número nunca
; es mayor que el segundo. El constructor lo establece, y los selectores
; confían en él.
; firma: numero numero -> pareja
(define (crea-pareja a b)
  (if (<= a b)
      (list 'pareja a b)
      (list 'pareja b a)))

; firma: pareja -> numero
(define (menor p)
  (cadr p))

; firma: pareja -> numero
(define (mayor p)
  (caddr p))

; firma: pareja -> numero
(define (amplitud p)
  (- (mayor p) (menor p)))

; Sin invariante: cada selector compara los dos números.
; firma: numero numero -> pareja
(define (crea-pareja-b a b)
  (list 'pareja a b))

; firma: pareja -> numero
(define (menor-b p)
  (if (<= (cadr p) (caddr p)) (cadr p) (caddr p)))

; firma: pareja -> numero
(define (mayor-b p)
  (if (<= (cadr p) (caddr p)) (caddr p) (cadr p)))
;;; alternativa con-min-y-max
; firma: numero numero -> intervalo
(define (crea-intervalo inferior superior)
  (list 'intervalo inferior superior))

; firma: intervalo -> numero
(define (intervalo-inferior i)
  (cadr i))

; firma: intervalo -> numero
(define (intervalo-superior i)
  (caddr i))

; El centro es el inferior más la mitad del ancho.
; firma: intervalo -> numero
(define (centro-del-intervalo i)
  (+ (intervalo-inferior i)
     (/ (- (intervalo-superior i) (intervalo-inferior i)) 2)))

; firma: intervalo -> intervalo
(define (mitad-derecha i)
  (crea-intervalo (centro-del-intervalo i) (intervalo-superior i)))

; min y max de R5RS hacen la comparación.
; firma: numero numero -> pareja
(define (crea-pareja a b)
  (list 'pareja (min a b) (max a b)))

; firma: pareja -> numero
(define (menor p)
  (cadr p))

; firma: pareja -> numero
(define (mayor p)
  (caddr p))

; firma: pareja -> numero
(define (amplitud p)
  (- (mayor p) (menor p)))

; firma: numero numero -> pareja
(define (crea-pareja-b a b)
  (list 'pareja a b))

; firma: pareja -> numero
(define (menor-b p)
  (min (cadr p) (caddr p)))

; firma: pareja -> numero
(define (mayor-b p)
  (max (cadr p) (caddr p)))
;;; pruebas
(define i (crea-intervalo 2 10))

(probar "el centro" (centro-del-intervalo i) 6)
(probar "un centro fraccionario" (centro-del-intervalo (crea-intervalo 1 4)) 5/2)
(probar "un centro con negativos" (centro-del-intervalo (crea-intervalo -8 2)) -3)
(probar "la mitad derecha" (mitad-derecha i) (crea-intervalo 6 10))
(probar "la mitad derecha de la mitad derecha"
        (mitad-derecha (mitad-derecha i))
        (crea-intervalo 8 10))
(probar "el intervalo original no cambia"
        (let ((derecha (mitad-derecha i)))
          (list (intervalo-inferior derecha) (intervalo-inferior i)))
        '(6 2))

; Las funciones de la parte A con otra representación: el centro y el
; radio, la mitad del ancho.
(define (crea-intervalo inferior superior)
  (list 'intervalo-por-centro (/ (+ inferior superior) 2) (/ (- superior inferior) 2)))
(define (intervalo-inferior i)
  (- (cadr i) (caddr i)))
(define (intervalo-superior i)
  (+ (cadr i) (caddr i)))

(define i (crea-intervalo 2 10))

(probar "con centro y radio: la representación cambió" i '(intervalo-por-centro 6 4))
(probar "con centro y radio: el centro" (centro-del-intervalo i) 6)
(probar "con centro y radio: un centro fraccionario" (centro-del-intervalo (crea-intervalo 1 4)) 5/2)
(probar "con centro y radio: la mitad derecha"
        (list (intervalo-inferior (mitad-derecha i)) (intervalo-superior (mitad-derecha i)))
        '(6 10))
(probar "con centro y radio: la mitad derecha, dos veces"
        (mitad-derecha (mitad-derecha i))
        (crea-intervalo 8 10))

; La parte B: la misma batería con las dos versiones de la pareja.
(probar "ordenar al construir: la representación" (crea-pareja 7 3) '(pareja 3 7))
(probar "el menor" (menor (crea-pareja 7 3)) 3)
(probar "el mayor" (mayor (crea-pareja 7 3)) 7)
(probar "ya ordenados" (list (menor (crea-pareja 2 9)) (mayor (crea-pareja 2 9))) '(2 9))
(probar "dos iguales" (list (menor (crea-pareja 5 5)) (mayor (crea-pareja 5 5))) '(5 5))
(probar "con negativos" (list (menor (crea-pareja -1 -4)) (mayor (crea-pareja -1 -4))) '(-4 -1))
(probar "con fracciones" (menor (crea-pareja 1/2 1/3)) 1/3)
(probar "la amplitud" (amplitud (crea-pareja 7 3)) 4)
(probar "la amplitud de dos iguales" (amplitud (crea-pareja 5 5)) 0)

(define crea-pareja crea-pareja-b)
(define menor menor-b)
(define mayor mayor-b)

(probar "ordenar al seleccionar: la representación cambió" (crea-pareja 7 3) '(pareja 7 3))
(probar "ordenar al seleccionar: el menor" (menor (crea-pareja 7 3)) 3)
(probar "ordenar al seleccionar: el mayor" (mayor (crea-pareja 7 3)) 7)
(probar "ordenar al seleccionar: ya ordenados"
        (list (menor (crea-pareja 2 9)) (mayor (crea-pareja 2 9)))
        '(2 9))
(probar "ordenar al seleccionar: dos iguales"
        (list (menor (crea-pareja 5 5)) (mayor (crea-pareja 5 5)))
        '(5 5))
(probar "ordenar al seleccionar: con negativos"
        (list (menor (crea-pareja -1 -4)) (mayor (crea-pareja -1 -4)))
        '(-4 -1))
(probar "ordenar al seleccionar: con fracciones" (menor (crea-pareja 1/2 1/3)) 1/3)
(probar "ordenar al seleccionar: la amplitud" (amplitud (crea-pareja 7 3)) 4)
(probar "ordenar al seleccionar: la amplitud de dos iguales" (amplitud (crea-pareja 5 5)) 0)
