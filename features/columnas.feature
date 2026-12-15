# language: es
@desktop
Característica: Los botones de las columnas, en la barra de navegación
  Dos botones de la barra de navegación ocultan y muestran el índice del
  curso, a la izquierda, y el índice de la página, a la derecha, para que el
  texto use todo el ancho. Un botón queda presionado mientras su columna está
  oculta, y la elección se recuerda al pasar a otra página.

  Escenario: El índice del curso se oculta y sigue oculto en otra página
    Dado que se abre la página del sitio "parte-1/"
    Entonces se ve la barra lateral
    Y el botón "Ocultar el índice del curso" está en la barra de navegación
    Y el botón "Ocultar el índice del curso" no está presionado
    Cuando se presiona el botón "Ocultar el índice del curso"
    Entonces no se ve la barra lateral
    Y el botón "Mostrar el índice del curso" está presionado
    Cuando se abre la página del sitio "notacion.html"
    Entonces no se ve la barra lateral
    Y el botón "Mostrar el índice del curso" está presionado
    Cuando se presiona el botón "Mostrar el índice del curso"
    Entonces se ve la barra lateral

  Escenario: El índice de la página se oculta y el texto se ensancha
    Dado que se abre la página del sitio "notacion.html"
    Entonces se ve el índice de la página
    Y el botón "Ocultar el índice de la página" está en la barra de navegación
    Y el botón "Ocultar el índice de la página" no está presionado
    Cuando se presiona el botón "Ocultar el índice de la página"
    Entonces no se ve el índice de la página
    Y el botón "Mostrar el índice de la página" está presionado
    Y el texto ocupa más de 750 píxeles de ancho
    Cuando se abre la página del sitio "asistente.html"
    Entonces no se ve el índice de la página
