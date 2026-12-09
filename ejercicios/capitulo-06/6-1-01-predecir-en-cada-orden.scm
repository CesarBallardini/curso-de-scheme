; fuentes: 61A-MT1-2.P3, UA-P02-E4b, CS3-sp94-mt1-P3, ML-1.3, ML-6.102, FT96-PS1-E3, FT97-PS1-T, FRSF-mc-3, PLLC-ej-llamada-por-valor, MIC-ej-orden-aplicativo-8
;;; contexto
; eterna, de la sección 1.8: se llama a sí misma para siempre.
(define (eterna x)
  (eterna x))
; prueba mira su segundo argumento solo si el primero no es 0.
(define (prueba x y)
  (if (= x 0)
      0
      y))
; constante, de la sección 5.7: la función que siempre da k.
(define (constante k)
  (lambda (x) k))
;;; predecir
(prueba 0 7)                    ; ⇒ 0
; El primer argumento es 0, y el if elige la rama que da 0. El 7 se calculó, pero no se usa.
(prueba 5 7)                    ; ⇒ 7
; El primer argumento no es 0: la otra rama devuelve y, que vale 7.
(prueba 0 (/ 1 0))              ; ⇒ error
; Scheme calcula los dos argumentos antes de entrar en prueba, y la división por cero se detiene ahí. El if que no la usaría no llega a ejecutarse.
(prueba 0 (eterna 0))           ; ⇒ no-termina
; Lo mismo con un argumento que no termina: el orden aplicativo intenta calcular (eterna 0) antes de entrar en prueba, y nunca termina. Es la pregunta del ejercicio 1.5 de Structure and Interpretation of Computer Programs.
((constante 1) (/ 1 0))         ; ⇒ error
; (constante 1) es la función que da 1 sin mirar su argumento, pero el argumento se calcula igual, antes de la llamada.
((constante 1) eterna)          ; ⇒ 1
; Una trampa: eterna, sin paréntesis, es un procedimiento, y calcular su valor termina enseguida. El argumento tiene valor, y la constante da 1.
(eterna (/ 1 0))                ; ⇒ error
; La división es un argumento de eterna, y se calcula antes de entrar: el error llega antes que el bucle.
eterna                          ; ⇒ procedimiento
; El nombre solo, sin aplicar, vale el procedimiento.
;;; clasificar
; ¿Y en orden normal? Cada argumento se pasa sin calcular, y se calcula
; recién cuando el cuerpo necesita su valor.
; opciones: 0, 1, 7, error, ⊥ (no termina)
(prueba 0 (eterna 0))           ; ⇒ 0
; (eterna 0) pasa sin calcular. El cuerpo es (if (= 0 0) 0 (eterna 0)): el if elige el 0 y la rama con eterna se tira sin mirarla.
(prueba 0 (/ 1 0))              ; ⇒ 0
; Lo mismo: la división nunca se calcula.
((constante 1) (/ 1 0))         ; ⇒ 1
; El cuerpo de la constante es 1, sin x: el argumento no aparece, y nunca se calcula.
((constante 1) (eterna 0))      ; ⇒ 1
; La misma razón: un argumento que no se usa no se calcula, termine o no.
(prueba 5 (/ 1 0))              ; ⇒ error
; Ahora el if elige la rama y, y para dar su valor hay que calcular (/ 1 0). El orden normal no evita los errores de los argumentos que se usan.
(prueba (eterna 0) 7)           ; ⇒ ⊥ (no termina)
; El if necesita la condición, (= (eterna 0) 0), y = necesita su argumento: ningún orden lo salva.
;;; clasificar
; ¿Qué orden de evaluación describe cada frase?
; opciones: orden aplicativo, orden normal
"El que usa Scheme para los argumentos de un procedimiento."        ; ⇒ orden aplicativo
; Por eso las filas de la primera tabla dan error o no terminan donde la segunda da un valor.
"El que da un valor en todos los casos en que el otro lo da, y en algunos más." ; ⇒ orden normal
; Si el orden aplicativo da un valor, el normal da el mismo; la primera tabla muestra casos donde solo el normal lo da.
"El que calcula cada argumento una sola vez, aunque el cuerpo lo use muchas." ; ⇒ orden aplicativo
; Calcula cada argumento una vez, al entrar, y el cuerpo usa el valor. El normal lo calcula cada vez que lo usa.
"El que nunca calcula un argumento que el cuerpo no usa."            ; ⇒ orden normal
; El aplicativo calcula todos los argumentos antes de mirar el cuerpo.
