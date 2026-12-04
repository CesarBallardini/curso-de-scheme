; fuentes: DP-5.1-2, DP-5.1-1
;;; propuesto
; Lo que sobra de la lista más larga después de emparejar los elementos
; de las dos, uno con uno: tantos elementos como la diferencia de largos.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (sobrante a b)
  (cond ((null? a) b)
        ((null? b) a)
        (else (sobrante (cdr a) (cdr b)))))

; Las trazas, una línea por llamada a sobrante, como listas citadas. Las
; listas que son valores van citadas también: '(luna).
(define traza-tres-y-dos
  '((sobrante '(sol sol sol) '(luna luna))
    ...))
(define traza-uno-y-dos
  '((sobrante '(sol) '(luna luna))
    ...))
;;; solucion
(define (sobrante a b)
  (cond ((null? a) b)
        ((null? b) a)
        (else (sobrante (cdr a) (cdr b)))))

(define traza-tres-y-dos
  '((sobrante '(sol sol sol) '(luna luna))
    (sobrante '(sol sol) '(luna))
    (sobrante '(sol) '())
    '(sol)))
(define traza-uno-y-dos
  '((sobrante '(sol) '(luna luna))
    (sobrante '() '(luna))
    '(luna)))
;;; pruebas
(probar "tres y dos: la traza entera"
        traza-tres-y-dos
        '((sobrante '(sol sol sol) '(luna luna))
          (sobrante '(sol sol) '(luna))
          (sobrante '(sol) '())
          '(sol)))
(probar "uno y dos: la traza entera"
        traza-uno-y-dos
        '((sobrante '(sol) '(luna luna))
          (sobrante '() '(luna))
          '(luna)))
(probar "uno y dos: se detiene con a vacía, sin llegar a (sobrante '() '())"
        (and (member '(sobrante '() '()) traza-uno-y-dos) #t)
        #f)
;;; contexto
(define (sobrante a b)
  (cond ((null? a) b)
        ((null? b) a)
        (else (sobrante (cdr a) (cdr b)))))
;;; predecir
; Antes de escribir las trazas, predecir los valores.
(sobrante '(sol sol sol) '(luna luna))         ; ⇒ (sol)
; Dos parejas, y sobra un sol.
(sobrante '(sol) '(luna luna))                 ; ⇒ (luna)
; Ahora sobra de la segunda.
(sobrante '(a b) '(c d))                       ; ⇒ ()
; Mismo largo: no sobra nada.
(length (sobrante '(1 2 3 4 5) '(6 7)))        ; ⇒ 3
; La diferencia de los largos, 5 - 2.
