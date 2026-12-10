; fuentes: ML-7.66, ML-7.67
;;; clasificar
; ¿De cuál de las tres traducciones, A, B o C, habla cada frase?
; opciones: A, B, C
"Es la traducción de cons-stream: el primero se calcula, el resto se promete." ; ⇒ B
; (cons-stream a b) es (cons a (delay b)): cons calcula a, y delay demora b. Es la mapa-flujo del ejemplo 6-3-flujos.
"Llamarla no calcula nada, ni siquiera el primer elemento."                     ; ⇒ A
; El delay envuelve el cons entero: el valor de la llamada es una promesa, y f no se aplica hasta que alguien la fuerce.
"Su valor no es un par, y cabeza da error con él."                              ; ⇒ A
; cabeza es car, y el valor de A es una promesa. Para usarla habría que forzarla antes, y cada cola también: los selectores ya no servirían.
"Calcula el primer elemento al llamarla, y nada más."                           ; ⇒ B
; cons calcula (f (cabeza s)) para armar el par; la llamada recursiva queda dentro del delay.
"Con un flujo infinito, la llamada no termina."                                 ; ⇒ C
; Sin delay, cons calcula sus dos argumentos, y el segundo es otra llamada a mapa-flujo, que calcula otra, y así sin fin: nunca llega a armar el primer par.
"Es lo que haría cons-stream si fuera un procedimiento y no una forma especial." ; ⇒ C
; Un procedimiento recibe sus argumentos ya calculados, así que el segundo no quedaría demorado. Por eso cons-stream de SICP es una forma especial, como if.
"Funcionaría tal como está en un lenguaje en el que cons no calculara sus argumentos hasta que se los pide." ; ⇒ C
; Es lo que pasa en Haskell, donde todo se calcula recién cuando hace falta: el map de listas sirve para listas infinitas sin ninguna promesa escrita.
;;; clasificar
; ¿Es cierta o falsa cada frase sobre mapa-flujo, que no tiene caso base?
; opciones: cierta, falsa
"No tiene caso base porque un flujo nunca es vacío: siempre tiene cabeza y cola." ; ⇒ cierta
; Un flujo es (cons a (delay resto)), y el resto es otro flujo: no hay un flujo vacío al que llegar.
"Le falta un caso base: sin él, cada llamada a mapa-flujo se sigue llamando sin fin." ; ⇒ falsa
; Una llamada a mapa-flujo termina siempre que f termine: arma un par y promete el resto. Lo que no termina es pedir todos los elementos, y eso no lo arregla ningún caso base.
"Una llamada a mapa-flujo termina porque la llamada recursiva queda dentro de un delay." ; ⇒ cierta
; La llamada recursiva se hace recién cuando alguien fuerza la cola, y entonces arma un solo par más.
"Al llamarla, aplica f a todos los elementos del flujo."                          ; ⇒ falsa
; Aplica f a uno solo, la cabeza. Cada elemento se transforma cuando se arma su par.
"El map de las listas necesita el caso de la lista vacía porque toda lista termina en '()." ; ⇒ cierta
; La recursión de map baja por los cdr y llega a '(): ahí tiene que devolver algo sin seguir.
"Para un flujo que puede terminar en '(), como el de las reinas de 6-3-primera-solucion, el mapa sí necesita ese caso." ; ⇒ cierta
; Sin él, la cabeza de '() daría error al llegar al final. Es el caso que tienen flujo-de-lista y mapeo-aplanado-flujo en ese ejemplo.
