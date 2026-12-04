# language: es
Característica: Detener una ejecución
  Un programa que no termina se detiene con el botón Detener, o solo, al
  superar el tiempo máximo; después el bloque vuelve a funcionar.

  Antecedentes:
    Dado que se abre la página "parte-1/capitulo-01-arranque-rapido/"
    Y se reemplaza el código del bloque 1 por:
      """
      (define (para-siempre n) (para-siempre (+ n 1)))
      (para-siempre 0)
      """

  Escenario: El botón Detener corta un ciclo infinito
    Cuando se presiona "Ejecutar" en el bloque 1
    Entonces el bloque 1 está ejecutando
    Cuando se presiona "Detener" en el bloque 1
    Entonces el bloque 1 muestra la línea "✗ Ejecución detenida."
    Y el bloque 1 está listo

  Escenario: Un ciclo infinito se corta solo al superar el tiempo máximo
    Cuando se presiona "Ejecutar" en el bloque 1
    Entonces el bloque 1 muestra la línea "✗ Ejecución detenida: superó 5 s (¿un ciclo infinito?)."

  Escenario: Después de detener, el bloque vuelve a ejecutar
    Cuando se presiona "Ejecutar" en el bloque 1
    Y se presiona "Detener" en el bloque 1
    Y se reemplaza el código del bloque 1 por:
      """
      (* 6 7)
      """
    Y se presiona "Ejecutar" en el bloque 1
    Entonces el bloque 1 muestra la línea "⇒ 42"
