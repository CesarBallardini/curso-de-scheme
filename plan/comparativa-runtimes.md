# Comparativa: entornos de ejecución de Scheme en el navegador

Pregunta: ¿qué entorno ejecuta los bloques **Ejecutar / Verificar / Detener** del curso, en un sitio
estático publicado en GitHub Pages (sin servidor, sin cabeceras COOP/COEP)?

Se probaron tres candidatos con la misma lista de comprobación, en pruebas de concepto que están en
`spikes/` (cada una con su `README.md`, su código y sus resultados). Fecha: 30 de noviembre de 2026.

- **Guile Hoot 0.9.0** (`spikes/hoot/`): Scheme compilado a WebAssembly, con `eval` en el navegador.
- **MiniScheme de WebRacket** (`spikes/minischeme/`): un intérprete escrito en Racket, compilado a
  WebAssembly.
- **Jupyter en el navegador** (`spikes/jupyter/`): JupyterLite con dos variantes de núcleo: Chez
  Scheme compilado a WebAssembly, y Calysto Scheme (escrito en Python) sobre Pyodide.

**[M]** marca un dato medido en las pruebas; **[I]**, uno inferido.

## Resumen

| Criterio | Hoot 0.9.0 | MiniScheme (WebRacket) | JupyterLite + Chez | JupyterLite + Calysto |
|---|---|---|---|---|
| Lista de comprobación (a–n) | 13 sí, 1 parcial [M] | 9 sí, 2 parciales, 3 no [M] | casi todo sí; se cae al recolectar basura [M] | muchas faltas [M] |
| Velocidad (bucle de 10⁶ pasos) | ~1,4 s [M] | 59–85 s [M] | ~0,04 s [M] | 0,16 s, pero la recursión no final falla a 10⁵ [M] |
| `call/cc` reentrante (Parte IV) | Completo; `amb` ⇒ `(3 7)` [M] | Solo dentro de una forma; falla a través de `map`/`for-each` [M] | Falla entre formas [M] | Sí [M] |
| `syntax-rules` | Sí [M] | No [M] | Sí [M] | No [M] |
| Descarga al primer Ejecutar | ~1,2 MB gzip (0,74 MB brotli) [M] | ~0,6 MB gzip [M] | 3,5–8 MB gzip [I] | más de 12 MB (Pyodide) [M] |
| Primer Ejecutar en frío | 0,7–1,3 s [M] | 0,2–0,5 s [M] | aplicación Jupyter + 0,4–0,8 s [M] | ~4,4 s [M] |
| Ejecuciones siguientes | ~50 ms [M] | 15–30 ms [M] | — | — |
| Detener un bucle infinito | Terminar el Worker (~40 ms) y recrearlo (0,3–0,4 s con caché) [M] | API de pasos limitados (~10 ms) o Worker [M] | No se puede: congela la página [M] | Solo reiniciando el núcleo [M] |
| Sin COOP/COEP (GitHub Pages) | Sí [M] | Sí [M] | Sí [M] | Sí, pero sin interrupción [I] |
| Tipo MIME de `.wasm` | Necesita `application/wasm` (usa `instantiateStreaming`) [M] | Cualquiera [M] | — | — |
| Navegadores | Wasm GC + `exnref`: Chrome 137+, Firefox 131+, Safari 18.4+ [I] | Ídem [I] | — | — |
| Mensajes de error | En castellano los de ejecución (los arma el runner); lector y expansor en inglés; sin nombre de procedimiento [M] | En inglés, estilo Racket [M] | Claros, en inglés [M] | Mezcla errores de Python [M] |
| Mantenimiento | Spritely Institute; pre-1.0; un error de `eval` necesitó un parche al código fuente [M] | Un solo autor (5574 de 5577 commits); la receta documentada no compila [M] | Núcleo de un autor, sin versiones desde dic. 2024, atado a JupyterLite < 0.5 [M] | Calysto mantenido; Pyodide activo [I] |

## Hoot 0.9.0

**Funciona** como entorno del curso. Es el único candidato que pasó casi toda la lista: números
exactos y grandes, recursión profunda sin desbordar la pila (`(suma 1000000)` en ~2,4 s), recursión
de cola en espacio constante, `syntax-rules` higiénico, `call/cc` reentrante completo con `amb`, CPS
y trampolines de 10⁶ pasos, y una biblioteca precargada una vez y compartida por todos los bloques.

- **Diseño probado.** Un runner en Scheme (`runner.scm`) crea un módulo nuevo por ejecución (2–5 ms,
  sin fugas en 2000 ejecuciones), evalúa forma por forma, atrapa cada error dentro de Scheme y
  devuelve los valores escritos (`⇒`), la salida y los errores. Corre en un Web Worker: Detener lo
  termina y un temporizador de 5 s hace lo mismo.
- **Costos.** La descarga (~1,2 MB gzip) y la compilación (0,5–1 s) se pagan al primer Ejecutar y
  después de cada Detener (~0,3 s con el `.wasm` en caché). Es ~50 veces más rápido que MiniScheme,
  pero ~35 veces más lento que Chez.
- **Defectos de `eval` en 0.9.0** (también presentes en el código de 0.10.0):
  - `set!` de nivel superior falla: se corrigió en la copia del autor (`CesarBallardini/hoot`,
    etiqueta `course-0.9.0-1`), el primero de los trece arreglos que compila `hoot/Dockerfile`
    (ver `hoot/github-copy.md`).
  - `exact->inexact`, `inexact->exact`, `(- x)`, `(/ x)` y los operadores de comparación usados
    como valores fallan: el runner los reemplaza por versiones compiladas (~20 % más lento en
    aritmética).
  - Una excepción que escapa cierra la instancia: el runner atrapa todas.
  - `define-record-type` no funciona dentro de `eval`, y `call/cc` dentro de `dynamic-wind`
    vuelve a ejecutar las guardas (desviación documentada de Hoot). Ninguno de los dos afecta a la
    Parte I.
- **Faltan** (no son R7RS-small) `sort`, `random` y `assert`. Hoy la biblioteca del curso trae
  `sort` (estable), `aleatorio` (puro, con semilla explícita) y, en lugar de `assert`, `probar`,
  `probar-aprox` y `probar-error`.
- **El paquete 0.9.0 ya solo está en snapshot.debian.org**: por eso `hoot/Dockerfile` compila Hoot
  desde las fuentes de la copia del autor, y `runner.wasm` se versiona con su hash.

## MiniScheme (WebRacket)

**Funciona, pero no alcanza.** Es el más liviano (0,6 MB gzip, arranque de 0,2–0,4 s) y su API de
pasos limitados da un Detener inmediato sin Worker. Pero:

- Es **muy lento**: ~70 µs por paso de bucle; 10⁶ pasos tardan un minuto, y un trampolín de 10⁶
  pasos no terminó en 120 s.
- **Le faltan cosas que el curso usa**: `syntax-rules` (200–400 líneas de trabajo [I]), `set-car!`
  (los pares son inmutables), `error` (5 líneas), y el `call/cc` no es reentrante a través de
  `map`/`for-each`, así que el `amb` clásico de la Parte IV falla.
- **La cadena de construcción es frágil**: la receta documentada no compila en la versión actual,
  la compilación que sí funciona no trae `read` (la prueba escribió un lector de 152 líneas), no hay
  API para incrustarlo y casi todo el código es de un solo autor.

## Jupyter en el navegador (JupyterLite)

**No sirve como motor de los bloques del curso**; sí puede servir como **extra**: un cuaderno por
capítulo, descargable o abierto en `/lite/`, como en el curso de redes eléctricas del autor.

- **El artículo de gallon.me** usa Racket con IRacket en un servidor Jupyter local: nada de eso
  corre en un sitio estático.
- **Chez Scheme a WebAssembly** (el único núcleo Scheme real para JupyterLite): rápido y completo,
  pero se cae en cada recolección de basura (después de ~10⁶ celdas), congela la página con un
  bucle infinito, pierde continuaciones entre formas, no tiene versiones desde diciembre de 2024 y
  exige JupyterLite < 0.5.
- **Calysto Scheme sobre Pyodide**: reutiliza la receta probada del curso de redes, pero le faltan
  partes básicas de R5RS (`syntax-rules`, `do`, `exact->inexact`, `dynamic-wind`), desborda a 10⁵
  llamadas anidadas y es de 4 a 300 veces más lento.
- **Peso**: unos 20 MB por sitio (6–8 MB gzip) y un arranque de la aplicación antes de ejecutar nada.
- **Si se quieren cuadernos**, el mejor camino es un núcleo propio de JupyterLite que envuelva el
  mismo Hoot de los bloques, en un Worker: 1–2 días de TypeScript [I], más seguir las versiones de
  JupyterLite. La prueba ya dejó escrito un control de CI que ejecuta cuadernos bajo Node.

## Recomendación

**Decisión (30/11/2026): Hoot 0.9.0, fijado**, como se recomienda abajo.

**Hoot 0.9.0, fijado, para los bloques del curso.** Es el único que cumple con todas las partes
(R5RS puro en la Parte I, mutación en la II, el evaluador de SICP en la III, `call/cc`, `amb` y
trampolines en la IV) a una velocidad que permite los ejercicios de recursión profunda, en un sitio
estático sin cabeceras especiales.

Condiciones:

1. **Fijar la versión** y versionar `runner.wasm` con su hash, como estaba planeado (`make hoot`,
   `make hoot-check`). Los trece arreglos están documentados en `hoot/Dockerfile` y
   `hoot/github-copy.md`, y los reemplazos del runner en `hoot/runner.scm`.
2. **La lista de comprobación de la prueba pasa a ser una prueba de regresión en CI**: cada cambio
   de versión de Hoot la vuelve a correr.
3. **Tipo MIME**: comprobar en el primer despliegue que GitHub Pages sirve `.wasm` como
   `application/wasm` (`curl -sI`). Si no, cargar con `fetch` + `WebAssembly.instantiate` en lugar
   de `instantiateStreaming`. Resuelto: `src/adapters/hoot/wasm-mime.ts` carga con `arrayBuffer`
   cuando el tipo no es `application/wasm`, así que el sitio funciona con cualquier servidor.
4. **Errores para principiantes**: el runner ya traduce los de ejecución; los del lector (paréntesis
   sin cerrar) y del expansor conviene traducirlos también, y agregar el número de forma donde
   ocurrió el error.
5. **Biblioteca del curso** precargada: `sort` (estable), `aleatorio` con semilla explícita (para
   L-99 P23–P25) y las formas de prueba de Verificar (`probar`, `probar-aprox`, `probar-error`).

MiniScheme queda descartado por velocidad y por las faltas de lenguaje. Jupyter queda como posible
extra para más adelante, construido sobre Hoot.

## Fuentes

- `spikes/hoot/README.md`, `spikes/minischeme/README.md`, `spikes/jupyter/README.md`, con los
  resultados crudos en cada `results/`.
- [Hoot 0.9.0](https://spritely.institute/news/hoot-0-9-0-released.html)
- [WebRacket](https://github.com/soegaard/webracket) y su
  [MiniScheme](https://soegaard.github.io/webracket/minischeme.html)
- [JupyterLite](https://jupyterlite.readthedocs.io/),
  [jupyterlite-scheme-kernel-canary](https://pypi.org/project/jupyterlite-scheme-kernel-canary/),
  [Calysto Scheme](https://github.com/Calysto/calysto_scheme)
- [Trabajar SICP en cuadernos Jupyter (gallon.me)](https://gallon.me/working-through-sicp-in-jupyter-notebooks)
