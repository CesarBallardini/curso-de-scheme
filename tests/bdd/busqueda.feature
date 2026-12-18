# language: es
Característica: La búsqueda del sitio
  El cuadro «Buscar» lee el castellano sin tildes, no muestra las páginas de
  soluciones y lista los resultados en el orden del curso.

  Escenario: Una búsqueda sin tildes encuentra el texto con tildes
    Dado que se abre la página del sitio ""
    Cuando se busca "calculo lambda"
    Entonces un resultado se titula "Cálculo lambda"

  Escenario: Los resultados siguen el orden del curso y no incluyen soluciones
    Dado que se abre la página del sitio ""
    Cuando se busca "lista"
    Entonces hay al menos 2 resultados
    Y ningún resultado es una página de soluciones
    Y los resultados están en el orden de la barra lateral
