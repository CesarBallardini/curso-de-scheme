# Libros de referencia

Material de consulta para escribir el curso. **Todos tienen derechos de autor**: los originales y sus
versiones en Markdown quedan fuera del repositorio (`.gitignore`) y nunca se publican en el sitio.
Solo se versiona este archivo. El texto del curso es siempre redacción propia.

| Libro | Uso en el curso | Original | Markdown local |
|---|---|---|---|
| Bruce J. MacLennan, *Functional Programming: Practice and Theory*, Addison-Wesley, 1990 | Enfoque de la Parte I | DjVu propio, copiado en `libros/Functional Programming/` | `maclennan-functional-programming/` |
| Brian Harvey y Matthew Wright, *Simply Scheme: Introducing Computer Science*, 2.ª ed., MIT Press, 1999 | Parte II; en la Parte I, solo su enfoque y algún ejemplo citado (`plan/banco-de-ejercicios/enfoque-sicp-simply-scheme.md`) | <https://people.eecs.berkeley.edu/~bh/ss-toc2.html> ("posted here for your personal use, not for resale or redistribution") | `harvey-wright-simply-scheme/` |
| R. Kent Dybvig, *The Scheme Programming Language*, 4.ª ed., MIT Press, 2009 | Referencia del lenguaje; macros higiénicas (3.1, cap. 8); `call/cc` y CPS en la Parte IV (3.3, 3.4) | <https://www.scheme.com/tspl4/> (reproducido electrónicamente con permiso de la editorial) | `dybvig-tspl4/` |
| Matthias Felleisen, Robert Bruce Findler, Matthew Flatt y Shriram Krishnamurthi, *How to Design Programs*, 2.ª ed., MIT Press | Receta de diseño de la Parte I; ejercicios `HtDP2e-ej-N` del banco | <https://htdp.org/> (la versión vigente; "© 1 August 2014 MIT Press", licencia CC BY-NC-ND, sin obras derivadas) | `felleisen-et-al-htdp/` |
| Daniel P. Friedman y Matthias Felleisen, *The Little Schemer*, 4.ª ed., MIT Press, 1996 | Recursión de la Parte I (los Diez Mandamientos y las Cinco Reglas como guía de diseño); procedimientos de orden superior (cap. 8); el combinador Y (cap. 9) para el capítulo 6 y el proyecto 9; el intérprete del cap. 10 para el proyecto 10 | PDF propio con capa de texto, en `libros/scheme/` (las dos copias son el mismo escaneo; se usa `The Little Schemer 4th Ed.pdf`) | `friedman-felleisen-little-schemer/` |
| Max Hailperin, Barbara Kaiser y Karl Knight, *Concrete Abstractions: An Introduction to Computer Science Using Scheme*, Brooks/Cole, 1999 | Ejercicios de las Partes I y II (`Exercise N.M`); su enfoque de la abstracción procedural, la iteración frente a la recursión (con invariantes) y la abstracción de datos | PDF propio en `libros/scheme/`, con capa de texto de TeX (agotado; los autores lo ofrecen gratis en <http://www.gustavus.edu/~max/concrete-abstractions.html>, sin licencia: «Copyright © 1999», «All rights reserved») | `hailperin-kaiser-knight-concrete-abstractions/` |
| John Hughes, «Why Functional Programming Matters», en D. Turner (ed.), *Research Topics in Functional Programming*, Addison-Wesley, 1990 | Enfoque de los capítulos 2, 5 y 6: modularidad, pegar funciones (`foldr`), la evaluación diferida como pegamento; ejemplos de 5.x y 6.3 (banco `articulos-enfoque.md`, `WFM-…`) | PDF propio en `libros/Functional Programming/`, con capa de texto de pdfTeX (revisión del autor de 2006; «Copyright belongs to The British Computer Society», copia permitida solo con fines educativos) | `hughes-why-fp-matters/` |
| D. A. Turner, «Total Functional Programming», *Journal of Universal Computer Science* 10(7), 2004 | Terminación, ⊥ y recursión estructural (6.1, 6.8, 3.x) (banco `articulos-enfoque.md`, `TFP-…`) | PDF propio en `libros/Functional Programming/`, con capa de texto de pdfTeX (sin licencia declarada) | `turner-total-functional-programming/` |
| John McCarthy, «Recursive Functions of Symbolic Expressions and Their Computation by Machine, Part I», *Communications of the ACM* 3(4), 1960 | S-expresiones y su historia (1.3–1.4), expresiones condicionales (1.6), funciones recursivas sobre S-expresiones (3.x, 4.5), `eval` para los proyectos 9 y 10 (banco `articulos-enfoque.md`, `RFSE-…`) | PDF propio en `libros/`, la versión en LaTeX que el autor rehízo en 1995, con notas de ese año (sin licencia declarada; el artículo original es © ACM) | `mccarthy-recursive-functions/` |
| Tom Addis y Jan Addis, *Drawing Programs: The Theory and Practice of Schematic Functional Programming*, Springer, 2010 | Programación funcional con diagramas (el lenguaje esquemático Clarity): convenciones de diagramas que pueden sumarse a los de Mermaid y DOT del curso; recursión, orden superior y coincidencia de patrones dibujados (banco `drawing-programs.md`, `DP-…`) | PDF propio en `libros/Functional Programming/`, con capa de texto («© Springer-Verlag London Limited 2010»); faltan las páginas en blanco, así que el número de página impreso se corre desde el capítulo 4 | `addis-addis-drawing-programs/` |
| Greg Michaelson, *An Introduction to Functional Programming Through Lambda Calculus*, Addison-Wesley, 1989 | Cálculo lambda como base de la programación funcional: booleanos, naturales y recursión codificados en λ (6.4–6.7), evaluación normal, aplicativa y perezosa (6.1–6.3), listas y árboles con coincidencia de estructura (3.x, 4.x, recuadros Haskell/ML), SML y Lisp (recuadros) (banco `michaelson.md`, `MIC-…`) | PDF propio en `libros/Functional Programming/`, el texto del autor compuesto con troff, con capa de texto exacta (sin licencia declarada) | `michaelson-intro-fp-lambda-calculus/` |
| Matthias Felleisen y Matthew Flatt, *Programming Languages and Lambda Calculi*, borrador del 8/3/2006 (Utah CS7520) | Cálculo lambda formal: reducciones α, β, η, codificaciones de Church, recursión y Y (6.4–6.7); ISWIM, evaluación por valor y contextos de evaluación (6.1, 6.5); máquinas abstractas para los proyectos 9 y 10 (banco `felleisen-flatt-pllc.md`, `PLLC-…`) | PDF propio en `libros/Functional Programming/`, con capa de texto de pdfTeX («Copyright © 1989, 2003 Felleisen, Flatt», sin licencia) | `felleisen-flatt-pllc/` |
| Raúl Rojas, *A Tutorial Introduction to the Lambda Calculus*, FU Berlin, 1997/98 | Recorrido corto del cálculo lambda: sintaxis, variables libres y ligadas, numerales, booleanos, predecesor con pares, Y (6.4–6.7) (banco `calculo-lambda-tutoriales.md`, `ROJ-…`) | PDF propio en `libros/Functional Programming/`, de pdfTeX, capa de texto exacta (sin licencia declarada) | `rojas-lambda-calculus-tutorial/` |
| Henk Barendregt y Erik Barendsen, *Introduction to Lambda Calculus*, ed. revisada, 1998/2000 | Teoría del cálculo lambda: conversión, punto fijo, numerales, reducción, Church-Rosser, estrategias y formas normales (6.4–6.7) (banco `calculo-lambda-tutoriales.md`, `BB-…`) | PDF propio en `libros/Functional Programming/`, de TeX por dvips, capa de texto exacta (sin licencia declarada) | `barendregt-barendsen-lambda-calculus/` |
| John Maraist, Martin Odersky y Philip Wadler, «The Call-by-Need Lambda Calculus», *Journal of Functional Programming* 8(3), 1998 | Evaluación por necesidad: compartir con `let` frente a la sustitución por nombre (6.1, 6.2) (banco `calculo-lambda-tutoriales.md`, `CBN-…`) | PDF propio en `libros/Functional Programming/` (preimpresión de los autores; la matemática en fuentes Type 3 sale aproximada) | `maraist-odersky-wadler-call-by-need/` |
| Benjamin C. Pierce, *Types and Programming Languages*, MIT Press, 2002 | Cap. 5, cálculo lambda sin tipos (6.4–6.7) y su §5.2, programar en él; caps. 9 y 22, tipos simples e inferencia, como enfoque de los recuadros Haskell/ML; el resto, para más adelante (banco `calculo-lambda-tutoriales.md`, `TAPL-…`) | PDF propio en `libros/types/`, convertido del libro electrónico CHM (sin páginas impresas; «All rights reserved»); y un escaneo con OCR de §5.2 (págs. 58–68) en `libros/Functional Programming/programming in lambda calcuius.pdf` | `pierce-tapl/` y `pierce-tapl-5-2-scan/` |
| Abelson y Sussman, *Structure and Interpretation of Computer Programs*, 2.ª ed. | Parte III; en la Parte I, solo su enfoque y algún ejemplo citado (`plan/banco-de-ejercicios/enfoque-sicp-simply-scheme.md`) | <https://github.com/CesarBallardini/sicp-spanish> (traducción en curso); en inglés, PDF propio en `libros/scheme/SICP.pdf`, una captura de 2002 de la edición HTML del MIT Press («© 1996 … All rights reserved») | `abelson-sussman-sicp/` (del PDF en inglés) |
| Shriram Krishnamurthi, *Programming Languages: Application and Interpretation* (PLAI), 3.ª ed., v3.2.5 (14/7/2025) | Intérpretes, sintaxis abstracta, sustitución, azúcar sintáctico y macros con `syntax-rules` (enfoque de los capítulos 9 y 10 y de las Partes III y IV); su prosa no se copia (el inventario de ejercicios va aparte) | <https://plai.org/3/5/plai-v325.pdf>; PDF propio en `libros/scheme/`, con capa de texto de un navegador (licencia CC BY-NC-SA 4.0) | `krishnamurthi-plai/` |
| Dorai Sitaram, *Teach Yourself Scheme in Fixnum Days* | Arranque de la Parte I | Adaptación castellana en <https://github.com/CesarBallardini/programacion-drracket/tree/master/teach-yourself-scheme-in-fixnum-days> | se consulta en su repositorio |

## Cómo regenerar las versiones en Markdown

Desde la raíz del repositorio, en Git Bash. `make libros` regenera todos; cada uno tiene también su
propio objetivo, que ejecuta los comandos que se muestran debajo.

MacLennan (`make libro-maclennan`; el DjVu tiene capa de texto OCR en todas sus páginas; la extracción tarda unos 50 s):

```sh
docker build -t curso-de-scheme/djvu-extract tools/djvu-extract
MSYS_NO_PATHCONV=1 docker run --rm -v "$(pwd -W):/work" curso-de-scheme/djvu-extract \
    sh tools/djvu-extract/extract.sh "libros/Functional Programming/Functional programming  practice and theory (Bruce J MacLennan) (z-library.sk, 1lib.sk, z-lib.sk).djvu" libros/maclennan-functional-programming/.crudo
uv run --group libros tools/djvu2md.py libros/maclennan-functional-programming/.crudo libros/maclennan-functional-programming --source "Functional Programming/Functional programming  practice and theory (Bruce J MacLennan) (z-library.sk, 1lib.sk, z-lib.sk).djvu"
```

*Simply Scheme* (`make libro-simply-scheme`; descarga las páginas una sola vez a `.crudo/`, de a una y con pausa; desde la caché
tarda unos 10 s):

```sh
uv run --group libros tools/html2md_simply_scheme.py
```

*The Scheme Programming Language*, 4.ª ed. (`make libro-tspl4`; el mismo método; desde la caché tarda unos 10 s):

```sh
uv run --group libros tools/html2md_tspl4.py
```

*How to Design Programs*, 2.ª ed. (`make libro-htdp`; el mismo método: toma la versión vigente del
enlace «Current version of the book» de la portada de <https://htdp.org/>, hoy
<https://htdp.org/2026-5-28/Book/>, y guarda cada versión en su propia carpeta de `.crudo/`; para
pasar a una versión nueva se borra `.crudo/htdp.org.html`; desde la caché tarda unos 25 s):

```sh
uv run --group libros tools/html2md_htdp.py
```

*The Little Schemer*, 4.ª ed. (`make libro-little-schemer`; el PDF tiene capa de texto de ClearScan; tarda
unos 6 s). `tools/pdf2md.py` es un conversor genérico de PDF: lo propio de cada libro (páginas por
capítulo, disposición, qué fuente es código) va en un perfil de `tools/pdf-profiles/`:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/little-schemer.toml
```

*Concrete Abstractions* (`make libro-concrete-abstractions`; el mismo conversor, con la disposición
`textbook` para un libro de texto a una columna; el PDF salió de TeX y su capa de texto es exacta;
tarda unos 12 s). Los ejercicios quedan como `**Exercise N.M**`, con la numeración del libro, y el
`README.md` de la carpeta da cuántos tiene cada capítulo:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/concrete-abstractions.toml
```

Hughes, Turner y McCarthy (`make libro-articulos`; el mismo conversor y la misma disposición
`textbook`, un perfil y una carpeta por artículo; tarda unos 3 s). Los programas de Hughes y de
McCarthy están compuestos como matemática, así que quedan como líneas de texto; los de Turner van
en bloques `haskell`, aunque la notación es la de Miranda:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/hughes-why-fp-matters.toml
uv run --group libros tools/pdf2md.py tools/pdf-profiles/turner-total-fp.toml
uv run --group libros tools/pdf2md.py tools/pdf-profiles/mccarthy-recursive-functions.toml
```

SICP (`make libro-sicp`; el mismo conversor; el PDF es una captura de la edición HTML, que pone
todos los fragmentos de una línea en la misma x, así que el código conserva sus propios espacios
con la opción `code_spaces`; tarda unos 6 s). Los ejercicios quedan en negrita al comienzo de su
párrafo, `**Exercise 1.1.**`, y el `README.md` de la carpeta da cuántos tiene cada capítulo:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/sicp.toml
```

*Drawing Programs* (`make libro-drawing-programs`; el mismo conversor; los programas del libro
son dibujos, que no se reproducen; tarda unos 16 s):

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/drawing-programs.toml
```

Michaelson (`make libro-michaelson`; el mismo conversor y la misma disposición `textbook`; el PDF
salió de troff y su capa de texto es exacta; tarda unos 3 s). Los capítulos empiezan a mitad de
página, así que el perfil corta cada archivo en el título de su capítulo (`start` y `end`). Las
respuestas de los ejercicios están en el último archivo:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/michaelson.toml
```

Felleisen y Flatt (`make libro-felleisen-flatt-pllc`; el mismo conversor; el PDF salió de pdfTeX y
su capa de texto es exacta, pero la matemática pierde la disposición; tarda unos 7 s). Los
ejercicios quedan como `**Exercise N.M.**`:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/felleisen-flatt-pllc.toml
```

Rojas, Barendregt y Barendsen, y Maraist, Odersky y Wadler (`make libro-rojas-lambda`,
`make libro-barendregt-barendsen`, `make libro-call-by-need`; el mismo conversor, disposición
`textbook`; menos de 2 s cada uno). Los dos primeros salieron de TeX y su capa de texto es exacta;
el perfil de Barendregt y Barendsen recupera los símbolos que Ghostscript dejó sin traducir (Γ,
−, ⊢, ≢, ∉). En el artículo de Maraist, Odersky y Wadler la prosa es exacta, pero la matemática
está en fuentes Type 3 de mapa de bits: el perfil reconstruye λ, β, ≡, `→`, `:=`, paréntesis y
dígitos, y marca con □ lo demás, así que las fórmulas se confirman en el PDF:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/rojas-lambda-calculus.toml
uv run --group libros tools/pdf2md.py tools/pdf-profiles/barendregt-barendsen-lambda-calculus.toml
uv run --group libros tools/pdf2md.py tools/pdf-profiles/maraist-odersky-wadler-call-by-need.toml
```

Pierce, *Types and Programming Languages* (`make libro-tapl`; el mismo conversor; tarda unos
17 s). El PDF es una conversión del libro electrónico CHM: una página de PDF por página HTML, sin
los números de página impresos, todo en Helvetica (el código no sale como bloque) y con `?` en
lugar de los símbolos que esa fuente no tiene (★, ↦, ▸). Los ejercicios quedan como
`**5.2.1** **Exercise [** ? ? **]**` (dos estrellas) y sus soluciones están en el apéndice A. Para
las páginas impresas 58–68 (§5.2) está el escaneo con OCR (`make libro-tapl-5-2-scan`), de texto
mucho más sucio:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/pierce-tapl.toml
uv run --group libros tools/pdf2md.py tools/pdf-profiles/pierce-tapl-5-2-scan.toml
```

PLAI, 3.ª ed. (`make libro-plai`; el mismo conversor; el PDF salió de un procesador de textos y su
capa de texto es exacta; tarda unos 30 s). Queda un archivo por cada parte del libro:

```sh
uv run --group libros tools/pdf2md.py tools/pdf-profiles/plai.toml
```

Cada carpeta tiene su propio `README.md` con el índice de capítulos y los defectos conocidos de la
conversión. Las dependencias de Python de los conversores están en el grupo `libros` de
`pyproject.toml`: el resto de las herramientas del curso no las instala.
