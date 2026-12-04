; fuentes: PDR-RES-007.3
;;; propuesto
; Una cadena anidada es una lista de un elemento, (x), o de dos, (x c),
; con c otra cadena anidada: (a (b (c))) tiene tres eslabones, a, b y c.
; cadena-invertida: la cadena con los eslabones en el orden contrario,
; (a (b (c))) ⇒ (c (b (a))). Un auxiliar interno lleva la cadena invertida
; de los eslabones ya recorridos; se «ceba» con el primer eslabón solo.
; (cadena-invertida '(a (b (c)))) ; ⇒ (c (b (a)))

; firma: cadena-anidada -> cadena-anidada
(define (cadena-invertida c)
  ...)
;;; solucion
; siguiente: el resto de la cadena después del primer eslabón, o '() si
; no hay más.
; Invariante de invertida-sobre: (invertida-sobre resto hecha) es la
; cadena de los eslabones de resto, al revés, con hecha colgando del
; último.
; firma: cadena-anidada -> cadena-anidada
(define (cadena-invertida c)
  (define (siguiente c)
    (if (null? (cdr c))
        '()
        (car (cdr c))))
  (define (invertida-sobre resto hecha)
    (if (null? resto)
        hecha
        (invertida-sobre (siguiente resto) (list (car resto) hecha))))
  (invertida-sobre (siguiente c) (list (car c))))
;;; alternativa sin-cebar
; Sin cebar: el acumulador empieza vacío, y cada paso pregunta si ya hay
; algo que colgar.
; firma: cadena-anidada -> cadena-anidada
(define (cadena-invertida c)
  (define (siguiente c)
    (if (null? (cdr c))
        '()
        (car (cdr c))))
  (define (invertida-sobre resto hecha)
    (cond ((null? resto) hecha)
          ((null? hecha) (invertida-sobre (siguiente resto) (list (car resto))))
          (else (invertida-sobre (siguiente resto) (list (car resto) hecha)))))
  (invertida-sobre c '()))
;;; pruebas
(probar "tres eslabones" (cadena-invertida '(a (b (c)))) '(c (b (a))))
(probar "un eslabón" (cadena-invertida '(a)) '(a))
(probar "dos eslabones" (cadena-invertida '(1 (2))) '(2 (1)))
(probar "cinco eslabones" (cadena-invertida '(a (b (c (d (e)))))) '(e (d (c (b (a))))))
(probar "eslabones que son listas" (cadena-invertida '((1 2) ((3)))) '((3) ((1 2))))
(probar "dos veces es la misma" (cadena-invertida (cadena-invertida '(x (y (z))))) '(x (y (z))))
