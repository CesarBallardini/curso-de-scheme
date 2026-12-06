; fuentes: HtDP2e-ej-154, HtDP2e-ej-155
;;; propuesto
; Una matrioska, la muñeca rusa, es maciza, (maciza color), y no se abre,
; o es hueca, (hueca color interior), y adentro tiene otra matrioska.
; Los colores son cadenas. Los constructores, los selectores y los
; predicados ya están escritos. Escribir:
; - colores: la lista de los colores, de afuera hacia adentro;
; - texto-de-colores: los mismos colores en una cadena, separados por una
;   coma y un espacio;
; - color-del-centro: el color de la muñeca maciza, la de más adentro.
; (define juego (crea-hueca "verde" (crea-hueca "azul" (crea-maciza "rojo"))))
; (colores juego) ; ⇒ ("verde" "azul" "rojo")
; (texto-de-colores juego) ; ⇒ "verde, azul, rojo"
; (color-del-centro juego) ; ⇒ "rojo"

; firma: cadena -> matrioska
(define (crea-maciza color)
  (list 'maciza color))

; firma: matrioska -> booleano
(define (maciza? m)
  (eq? (car m) 'maciza))

; firma: matrioska -> cadena
(define (maciza-color m)
  (cadr m))

; firma: cadena matrioska -> matrioska
(define (crea-hueca color interior)
  (list 'hueca color interior))

; firma: matrioska -> booleano
(define (hueca? m)
  (eq? (car m) 'hueca))

; firma: matrioska -> cadena
(define (hueca-color m)
  (cadr m))

; firma: matrioska -> matrioska
(define (hueca-interior m)
  (caddr m))

; firma: matrioska -> (lista-de cadena)
(define (colores m)
  ...)

; firma: matrioska -> cadena
(define (texto-de-colores m)
  ...)

; firma: matrioska -> cadena
(define (color-del-centro m)
  ...)
;;; solucion
; firma: cadena -> matrioska
(define (crea-maciza color)
  (list 'maciza color))

; firma: matrioska -> booleano
(define (maciza? m)
  (eq? (car m) 'maciza))

; firma: matrioska -> cadena
(define (maciza-color m)
  (cadr m))

; firma: cadena matrioska -> matrioska
(define (crea-hueca color interior)
  (list 'hueca color interior))

; firma: matrioska -> booleano
(define (hueca? m)
  (eq? (car m) 'hueca))

; firma: matrioska -> cadena
(define (hueca-color m)
  (cadr m))

; firma: matrioska -> matrioska
(define (hueca-interior m)
  (caddr m))

; Una cláusula por variante; la llamada recursiva va donde la definición
; nombra otra vez a la matrioska: en el interior de la hueca.
; firma: matrioska -> (lista-de cadena)
(define (colores m)
  (cond ((maciza? m) (list (maciza-color m)))
        ((hueca? m) (cons (hueca-color m) (colores (hueca-interior m))))))

; La maciza no lleva coma: es la última.
; firma: matrioska -> cadena
(define (texto-de-colores m)
  (cond ((maciza? m) (maciza-color m))
        ((hueca? m)
         (string-append (hueca-color m) ", " (texto-de-colores (hueca-interior m))))))

; firma: matrioska -> cadena
(define (color-del-centro m)
  (cond ((maciza? m) (maciza-color m))
        ((hueca? m) (color-del-centro (hueca-interior m)))))
;;; alternativa desde-la-lista
; firma: cadena -> matrioska
(define (crea-maciza color)
  (list 'maciza color))

; firma: matrioska -> booleano
(define (maciza? m)
  (eq? (car m) 'maciza))

; firma: matrioska -> cadena
(define (maciza-color m)
  (cadr m))

; firma: cadena matrioska -> matrioska
(define (crea-hueca color interior)
  (list 'hueca color interior))

; firma: matrioska -> booleano
(define (hueca? m)
  (eq? (car m) 'hueca))

; firma: matrioska -> cadena
(define (hueca-color m)
  (cadr m))

; firma: matrioska -> matrioska
(define (hueca-interior m)
  (caddr m))

; firma: matrioska -> (lista-de cadena)
(define (colores m)
  (cond ((maciza? m) (list (maciza-color m)))
        ((hueca? m) (cons (hueca-color m) (colores (hueca-interior m))))))

; Las otras dos ya no recorren la matrioska: recorren la lista de
; colores, que nunca es vacía.
; unidos: las cadenas de una lista no vacía, separadas por ", ".
; firma: (lista-de cadena) -> cadena
(define (unidos l)
  (if (null? (cdr l))
      (car l)
      (string-append (car l) ", " (unidos (cdr l)))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: matrioska -> cadena
(define (texto-de-colores m)
  (unidos (colores m)))

; firma: matrioska -> cadena
(define (color-del-centro m)
  (ultimo (colores m)))
;;; pruebas
(define chica (crea-maciza "rojo"))
(define mediana (crea-hueca "azul" chica))
(define juego (crea-hueca "verde" mediana))
(define grande
  (crea-hueca "negro"
              (crea-hueca "dorado"
                          (crea-hueca "negro"
                                      (crea-hueca "blanco" (crea-maciza "dorado"))))))

(probar "colores de una maciza" (colores chica) '("rojo"))
(probar "colores de dos" (colores mediana) '("azul" "rojo"))
(probar "colores de tres, de afuera hacia adentro" (colores juego) '("verde" "azul" "rojo"))
(probar "colores repetidos" (colores grande) '("negro" "dorado" "negro" "blanco" "dorado"))
(probar "texto de una maciza, sin coma" (texto-de-colores chica) "rojo")
(probar "texto de dos" (texto-de-colores mediana) "azul, rojo")
(probar "texto de tres" (texto-de-colores juego) "verde, azul, rojo")
(probar "texto de cinco" (texto-de-colores grande) "negro, dorado, negro, blanco, dorado")
(probar "el centro de una maciza es ella" (color-del-centro chica) "rojo")
(probar "el centro de tres" (color-del-centro juego) "rojo")
(probar "el centro de cinco" (color-del-centro grande) "dorado")
(probar "el centro no depende de lo de afuera"
        (color-del-centro (crea-hueca "rojo" (crea-maciza "celeste")))
        "celeste")
