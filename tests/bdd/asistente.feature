# language: es
Característica: Preguntar al curso
  El panel «Preguntar al curso» responde con las secciones que tratan una
  pregunta, en el orden del curso, y los fragmentos que más se acercan a ella.
  Si el navegador trae un modelo de lenguaje ya instalado, agrega una respuesta
  escrita que cita los fragmentos.

  Escenario: Una pregunta lleva a la sección que la trata
    Dado que se abre la página del sitio ""
    Cuando se pregunta al curso "¿Cómo se dibuja la lista vacía?"
    Entonces la respuesta enlaza la sección "Cajas y punteros"
    Y la respuesta resalta "dibuja"
    Y ninguna sección de la respuesta es de soluciones

  Escenario: Con un modelo integrado, la respuesta escrita cita sus fragmentos
    Dado que el navegador tiene un modelo de lenguaje integrado que responde "Se dibuja con ⏚ [1]."
    Y que se abre la página del sitio ""
    Cuando se pregunta al curso "¿Cómo se dibuja la lista vacía?"
    Entonces la respuesta escrita dice "Se dibuja con ⏚"
    Y la cita "[1]" enlaza el fragmento 1 de la respuesta

  Escenario: Si el código del asistente no se puede descargar, el panel lo dice
    Dado que el navegador no puede descargar el código del asistente
    Y que se abre la página del sitio ""
    Cuando se presiona el botón "Preguntar al curso"
    Entonces el panel dice "No se pudo cargar el curso. Recargar la página puede resolverlo."
