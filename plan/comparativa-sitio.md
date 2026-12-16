# Comparativa: VitePress (Vue) frente a MkDocs Material (el del curso de Prolog)

Pregunta: ¿qué generador de sitio conviene para un curso cuyos ejemplos y ejercicios se editan y
ejecutan en el navegador, y que se lee en teléfonos, tabletas y portátiles?

Condición de partida: como el curso de Prolog, el sitio es **estático y se publica en GitHub Pages**
(`katra.ballardini.com.ar/curso-de-scheme/`), construido y desplegado por GitHub Actions. No hay
servidor propio: todo lo que se ejecuta, incluido Scheme, corre en el navegador del estudiante.

## Resumen

| Criterio | VitePress 1.x (Vue 3) | MkDocs + Material |
|---|---|---|
| Bloques ejecutables (editor + Ejecutar + Verificar) | Componente Vue dentro del Markdown: estado propio por bloque, carga diferida, varias instancias por página | JS suelto o *web component* que se reinicializa en cada navegación (`document$` con `navigation.instant`); un hook de Python reescribe el HTML |
| Navegación | SPA con prefetch; el estado de la página se maneja con Vue | `navigation.instant` (XHR); los scripts propios tienen que tolerar el reemplazo del DOM |
| Responsive | Tema por defecto adaptable: barra lateral en menú hamburguesa, índice "En esta página" desplegable | Tema adaptable muy probado: cajón lateral, pestañas, índice integrado |
| Búsqueda | Local (MiniSearch), sin raíz de palabras en español salvo configuración | lunr con `lang: es` (raíz de palabras en español) |
| Admoniciones, matemática, diagramas | Contenedores `::: tip`, propios con markdown-it; `markdown.math` (MathJax); Mermaid con plugin comunitario | Admoniciones nativas muy ricas; KaTeX/MathJax; Mermaid integrado |
| PDF por capítulo | Sin solución oficial: Playwright imprimiendo cada página, o plugin comunitario | El curso de Prolog ya lo resuelve (`tools/md2pdf.py`) |
| Reutilizar herramientas del curso de Prolog | Solo las ideas y los scripts que no dependen de MkDocs (pruebas de ejemplos, chequeos, CI, pre-commit) | Hooks, `mkdocs.yml`, asistente "Preguntar al curso", PDF: casi todo |
| Lenguaje de las extensiones | TypeScript/Vue, el mismo que el entorno de ejecución en el navegador | Python para el build, JS aparte para el navegador |
| Estado del proyecto (nov. 2026) | 1.6.4 estable (ago. 2025); 2.0 en alfa todo 2026 | **En mantenimiento desde nov. 2025**: el equipo pasó a Zensical; fin de soporte entre nov. 2026 y may. 2027 según la fuente |
| Desarrollo local | Vite: recarga en caliente casi instantánea | `mkdocs serve`: recarga completa, más lenta en sitios grandes |
| Publicación en GitHub Pages | `vitepress build` → `docs/.vitepress/dist`; flujo oficial con `upload-pages-artifact` + `deploy-pages`; `base: '/curso-de-scheme/'` | `mkdocs build` → `site/`; el mismo flujo que ya usa el curso de Prolog (`sitio.yml`) |
| Página 404 | Genera `404.html`, que GitHub Pages usa | Genera `404.html` |

## Interactividad: el punto que decide

El corazón de este curso son bloques que el estudiante **edita y ejecuta**, con verificación de los
ejercicios. Cada bloque necesita estado propio (código editado, resultado, ejecución en curso, botón
Detener), un editor con resaltado y paréntesis emparejados (CodeMirror 6) y el runtime de Scheme
cargado una sola vez por página.

- En **VitePress** eso es un componente `<EjecutorScheme>`: el Markdown lo usa directamente, Vue maneja
  el estado, y la navegación SPA conserva el runtime ya cargado al pasar de un capítulo a otro.
- En **MkDocs** se logra con un *web component* o JS propio, pero hay que reengancharlo después de
  cada navegación instantánea y evitar fugas del runtime. Es la parte más frágil del sitio, justo la
  que más importa aquí. El curso de Prolog no tuvo este problema porque delega la ejecución en SWISH,
  con un enlace a otra página.

## Lo que impone GitHub Pages

Los dos generadores producen HTML estático y se publican igual (el mismo flujo de Actions del curso
de Prolog), así que GitHub Pages no inclina la balanza entre ellos. Sí condiciona el **entorno de
ejecución de Scheme** y la forma de cargarlo:

| Condición | Comprobado | Consecuencia para el curso |
|---|---|---|
| Sin servidor | — | Todo corre en el navegador. Queda descartado Jupyter con kernel en un servidor (Binder, JupyterHub); solo sirve JupyterLite, que es estático |
| Sin cabeceras propias (no hay COOP/COEP) | Medido en `katra.ballardini.com.ar/curso-de-prolog/`: la respuesta no trae cabeceras de aislamiento | Sin aislamiento entre orígenes no hay `SharedArrayBuffer`. El botón **Detener** no puede depender de él: se implementa terminando el Web Worker (`worker.terminate()`) y creando otro. Un entorno que necesite `SharedArrayBuffer` (p. ej. la interrupción del kernel en JupyterLite) requiere el truco de [coi-serviceworker](https://github.com/gzuidhof/coi-serviceworker), que recarga la página en la primera visita y trae sus propios problemas |
| `Cache-Control: max-age=600` y `ETag` | Medido: `max-age=600`, con `ETag` | El runtime Wasm se revalida cada 10 minutos (respuesta 304, sin volver a bajarlo). Para uso sin conexión o en teléfonos con datos escasos, un *service worker* puede guardarlo en caché |
| Límites de GitHub Pages | Documentados por GitHub: sitio de hasta 1 GB, ancho de banda orientativo de 100 GB/mes | Un runtime de pocos MB no es problema. Un JupyterLite con Pyodide (decenas de MB por visitante) sí pesa en el ancho de banda |
| Tipo MIME de `.wasm` | Resuelto: el sitio carga con cualquier tipo | `WebAssembly.instantiateStreaming` necesita `application/wasm`; si no llegara así, se carga con `fetch` + `arrayBuffer` (`src/adapters/hoot/wasm-mime.ts`) |

## Teléfonos, tabletas y portátiles

Los dos temas se adaptan bien a las tres pantallas para **leer**. Lo que cambia según el dispositivo
es **escribir y ejecutar código**, y eso depende del componente y del runtime, no del generador:

| Aspecto | Teléfono | Tableta | Portátil |
|---|---|---|---|
| Lectura | Buena en ambos | Buena | Buena |
| Escribir Scheme | Incómodo: el teclado virtual esconde `(`, `)`, `'`, `#`. Hace falta una **barra de símbolos** táctil sobre el editor | Aceptable; muy bueno con teclado externo | Completo |
| Editor | CodeMirror 6 funciona con pantallas táctiles y teclados virtuales | Ídem | Ídem |
| Descarga del runtime Wasm | Puede pesar varios MB: cargarlo **solo al primer Ejecutar** y dejarlo en caché | Ídem | Sin problema |
| Requisitos del navegador | Hoot exige Wasm GC: Safari 26+ en iOS, Chrome 119+, Firefox 121+ | Ídem | Ídem |
| Bucle infinito | Congela la pestaña si el runtime corre en el hilo principal: ejecutar en un **Web Worker**; Detener lo termina y crea otro (sin `SharedArrayBuffer`, que GitHub Pages no habilita) | Ídem | Ídem |

Estas tres medidas (barra de símbolos, carga diferida, Web Worker) se implementan con la misma
facilidad en cualquiera de los dos generadores. En VitePress quedan dentro de un solo componente.

## Riesgos

- **MkDocs Material**: el tema dejó de recibir funciones nuevas. Un curso que va a crecer durante años
  empezaría sobre una base que su propio equipo reemplaza (Zensical promete compatibilidad, pero
  cambia la arquitectura de plugins). El curso de Prolog va a tener que migrar tarde o temprano.
- **VitePress**: la rama estable 1.x no publica versiones desde agosto de 2025 y la 2.0 lleva todo 2026
  en alfa. Conviene fijar la versión 1.x y revisar la 2.0 cuando salga estable.
- **Ambos**: el PDF por capítulo hay que resolverlo con Playwright si se necesita.

## Recomendación

**VitePress**, como ya se decidió. Publicar en GitHub Pages no cambia la elección: los dos generan un
sitio estático que se despliega con el mismo flujo de Actions. Lo que el curso más necesita (bloques editables con estado,
Verificar, Detener, una sola carga del runtime) es un componente, y VitePress está hecho para
componentes. Se pierde la reutilización directa de los hooks de Python del curso de Prolog, pero esos
hooks resuelven otro problema (enlaces a SWISH), y su tema está en mantenimiento. Las convenciones de
contenido, las pruebas de ejemplos, la CI y el flujo de git se trasladan igual.

## Fuentes

- [Zensical, anuncio del equipo de Material for MkDocs (5 nov. 2025)](https://squidfunk.github.io/mkdocs-material/blog/2025/11/05/zensical/)
- [Material for MkDocs: aviso de mantenimiento (issue #8523)](https://github.com/squidfunk/mkdocs-material/issues/8523)
- [Material for MkDocs Insiders, gratis para todos (9.7.0)](https://squidfunk.github.io/mkdocs-material/blog/2025/11/11/insiders-now-free-for-everyone/)
- [VitePress en GitHub](https://github.com/vuejs/vitepress)
- [Guía de migración de VitePress 2 (alfa)](https://www.mintlify.com/vuejs/vitepress/resources/migration-guide)
- [Requisitos de navegador de Hoot 0.9.0](https://spritely.institute/news/hoot-0-9-0-released.html)
- [GitHub Pages no permite fijar COOP/COEP (discusión #13309)](https://github.com/orgs/community/discussions/13309)
- [coi-serviceworker](https://github.com/gzuidhof/coi-serviceworker)
- Cabeceras medidas con `curl -sI https://katra.ballardini.com.ar/curso-de-prolog/` (30 nov. 2026)
