# language: es
Característica: Restaurar el código original
  El botón Restaurar devuelve el bloque al código que trae la página y borra
  los resultados.

  Escenario: Se restaura un bloque editado
    Dado que se abre la página "parte-1/capitulo-01-arranque-rapido/"
    Y se reemplaza el código del bloque 1 por:
      """
      (+ 1 2)
      """
    Y se presiona "Ejecutar" en el bloque 1
    Y el bloque 1 muestra la línea "⇒ 3"
    Cuando se presiona "Restaurar" en el bloque 1
    Entonces el código del bloque 1 es el original
    Y el bloque 1 no muestra resultados
