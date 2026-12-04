# language: es
@desktop
Característica: Diagramas, fórmulas y la fuente del código
  Los diagramas y las fórmulas se dibujan con lo que sirve el propio sitio, sin
  pedir nada a otro servidor, y su texto usa la fuente del curso, JuliaMono,
  que tiene los símbolos ⏚, ⊥ y λ.

  Escenario: La página de notación dibuja sus diagramas sin salir del sitio
    Dado que se registran los pedidos del navegador
    Y que se abre la página del sitio "notacion.html"
    Entonces los diagramas de Mermaid están dibujados
    Y cada etiqueta de Mermaid cabe en su caja
    Y una etiqueta de un diagrama de Mermaid es una fórmula
    Y el diagrama de cajas 1 tiene 0 flechas y 0 tierras
    Y el diagrama de cajas 2 tiene 2 flechas y 1 tierras
    Y el diagrama de cajas 3 tiene 3 flechas y 2 tierras
    Y el diagrama de cajas 4 tiene 1 flechas y 2 tierras
    Y ningún pedido salió del sitio
    Y el navegador descargó la fuente "JuliaMono-Regular.woff2"
    Y la fuente JuliaMono dibuja "⏚"
    Cuando se guarda una captura de ".diagrama-dot >> nth=2" en "cajas-lista-anidada"
    Y se guarda una captura de ".diagrama-dot >> nth=3" en "cajas-lista-vacia-en-car"
    Y se guarda una captura de ".diagrama-mermaid >> nth=0" en "mermaid-lista-vacia"
    Y se guarda una captura de ".diagrama-mermaid >> nth=1" en "mermaid-grafo-de-reduccion"

  Escenario: Una página sin λ, ⊥ ni ⏚ descarga solo la parte latina de la fuente
    Dado que se registran los pedidos del navegador
    Y que se abre la página del sitio ""
    Entonces el navegador descargó la fuente "JuliaMono-RegularLatin.woff2"
    Y el navegador no descargó la fuente "JuliaMono-Regular.woff2"
    Y el navegador no descargó la fuente "JuliaMono-Bold.woff2"
