; fuentes: HtDP2e-ej-59, HtDP2e-ej-60, HtDP2e-ej-61
;;; propuesto
; Un semáforo pasa de rojo a verde, de verde a amarillo y de amarillo a
; rojo.
; 1. Con los estados como símbolos: siguiente-simbolo recibe rojo, verde o
;    amarillo y devuelve el estado que sigue.
(define (siguiente-simbolo estado)
  ...)
; 2. Con los estados como números (rojo 0, verde 1, amarillo 2):
;    siguiente-numero, con modulo y sin condicionales.
(define (siguiente-numero estado)
  ...)
; 3. Con constantes con nombre para los números, y un cond que compara con
;    esas constantes: siguiente-con-nombres.
(define rojo 0)
(define verde 1)
(define amarillo 2)
(define (siguiente-con-nombres estado)
  ...)
;;; solucion
(define (siguiente-simbolo estado)
  (case estado
    ((rojo) 'verde)
    ((verde) 'amarillo)
    ((amarillo) 'rojo)
    (else estado)))

(define (siguiente-numero estado)
  (modulo (+ estado 1) 3))

(define rojo 0)
(define verde 1)
(define amarillo 2)
(define (siguiente-con-nombres estado)
  (cond ((= estado rojo) verde)
        ((= estado verde) amarillo)
        (else rojo)))
;;; pruebas
(probar "símbolos: después de rojo" (siguiente-simbolo 'rojo) 'verde)
(probar "símbolos: después de verde" (siguiente-simbolo 'verde) 'amarillo)
(probar "símbolos: después de amarillo" (siguiente-simbolo 'amarillo) 'rojo)
(probar "números: después de 0" (siguiente-numero 0) 1)
(probar "números: después de 1" (siguiente-numero 1) 2)
(probar "números: después de 2" (siguiente-numero 2) 0)
(probar "nombres: después de rojo (0)" (siguiente-con-nombres 0) 1)
(probar "nombres: después de verde (1)" (siguiente-con-nombres 1) 2)
(probar "nombres: después de amarillo (2)" (siguiente-con-nombres 2) 0)
;;; clasificar
; 4. Un cambio de codificación.
; opciones: la versión 2 (con modulo), la versión 3 (con nombres), las dos, ninguna
"Si cambiara la codificación a rojo 0, verde 2 y amarillo 1, ¿cuál sigue funcionando con solo cambiar las constantes?" ; ⇒ la versión 3 (con nombres)
