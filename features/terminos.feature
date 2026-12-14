# language: es
Característica: Escribir λ en un bloque de términos
  Un bloque cuyo código tiene λ escribe términos del cálculo lambda como datos,
  '(λ x M). Tiene un botón λ junto a Ejecutar, y en su editor la tecla \
  escribe λ, salvo donde Scheme usa la barra: en un carácter (#\a), dentro de
  una cadena y en un comentario. Así λ se escribe igual con cualquier
  distribución de teclado. Los demás bloques no cambian.

  Antecedentes:
    Dado que se abre la página "parte-1/capitulo-01-arranque-rapido/seccion-1-9"

  Escenario: Solo un bloque con λ tiene el botón λ
    Entonces el bloque 5 tiene el botón "Escribir λ en el código"
    Y el bloque 1 no tiene el botón "Escribir λ en el código"

  Escenario: El botón λ escribe λ en el código
    Cuando se reemplaza el código del bloque 5 por:
      """
      '(
      """
    Y se presiona "Escribir λ en el código" en el bloque 5
    Y se teclea " x x)" al final del bloque 5
    Entonces el código del bloque 5 contiene "'(λ x x)"
    Cuando se presiona "Ejecutar" en el bloque 5
    Entonces el bloque 5 muestra la línea "⇒ (λ x x)"

  Escenario: La tecla \ escribe λ, pero no en un carácter
    Cuando se reemplaza el código del bloque 5 por:
      """
      (list '(
      """
    Y se teclea "\ x x) #\a)" al final del bloque 5
    Entonces el código del bloque 5 contiene "(list '(λ x x) #\a)"
    Cuando se presiona "Ejecutar" en el bloque 5
    Entonces el bloque 5 muestra la línea "⇒ ((λ x x) #\a)"

  Escenario: Un bloque sin λ deja la tecla \ como barra
    Cuando se reemplaza el código del bloque 1 por:
      """
      (list
      """
    Y se teclea " \)" al final del bloque 1
    Entonces el código del bloque 1 contiene "(list \)"
