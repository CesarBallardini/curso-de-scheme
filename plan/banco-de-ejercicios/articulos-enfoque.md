# Banco de ejercicios: tres artículos de enfoque (Hughes, Turner, McCarthy)

Relevamiento completo de tres artículos cortos que no son libros de texto pero dan argumentos y
ejemplos para la Parte I:

- John Hughes, «Why Functional Programming Matters» (prefijo `WFM-`): por qué se programa sin
  asignación, y las dos «colas» o pegamentos de la programación funcional, el orden superior y la
  evaluación diferida.
- D. A. Turner, «Total Functional Programming» (prefijo `TFP-`): ⊥, terminación, recursión
  estructural, inducción, y datos infinitos separados de los finitos.
- John McCarthy, «Recursive Functions of Symbolic Expressions and Their Computation by Machine,
  Part I» (prefijo `RFSE-`): el artículo que define Lisp; expresiones condicionales,
  S-expresiones, funciones recursivas sobre ellas y la función universal `eval`.

Ninguno trae ejercicios numerados. Cada fila del inventario es un **ejemplo trabajado**, una
**definición** que el curso puede tomar como ejemplo o como ejercicio, una **pregunta** que el
artículo deja planteada o una **regla**. Se leyeron los tres artículos completos.

Las fuentes son las conversiones locales a Markdown (texto de los PDF, ignoradas por git; ver
`libros/README.md`): `libros/hughes-why-fp-matters/`, `libros/turner-total-functional-programming/`
y `libros/mccarthy-recursive-functions/`. Cada una es un solo archivo con marcas
`<!-- page P (pdf N) -->`; la columna **página** da la página del PDF. Los programas de Hughes y
McCarthy están compuestos como fórmulas y quedan como texto plano; los de Turner, en bloques.

Convenciones:

- Los resúmenes son **redacción propia**: describen lo que el artículo muestra, no traducen su
  texto. Los nombres de funciones de los artículos (`foldr`, `within`, `ff`, `sublis`) se
  conservan solo para identificar la fila. Donde el curso ya tiene un nombre (`plegar-derecha`,
  `plegar-arbol`, `concatenar`, `pertenece?`, `largo`, `filtrar`, `componer`, `sustituir`) se usa
  ese; para las demás se sugiere un nombre por el valor que devuelven, y lo decide quien escriba
  la sección.
- Los datos de los ejemplos (la lista `[1, 2, 3]`, los símbolos `A`, `B`, `X`) no se copian: cada
  enunciado del curso lleva datos propios.
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`; los proyectos
  integradores son `I 7` a `I 10`) y las notas de las Partes II–IV de [README.md](../README.md).

## 1. Los artículos y su enfoque

| Artículo | Prefijo | Páginas | Contenido | Ubicación principal |
|---|---|---|---|---|
| Hughes, «Why Functional Programming Matters», en D. Turner (ed.), *Research Topics in Functional Programming*, Addison-Wesley, 1990, págs. 17–42 (revisión del autor, 2006) | `WFM-` | 23 | Las ventajas «negativas» no explican nada; la modularidad depende del pegamento. Pegar funciones: `foldr` derivado de la suma, sus instancias, `map`, árboles rotulados y `foldtree`. Pegar programas: evaluación diferida; Newton–Raphson, derivación e integración numéricas como generador más selector; árbol de juego, minimax y alfa-beta | I 2.1, I 5.5, I 5.6, I 6.2, I 6.3 |
| Turner, «Total Functional Programming», *Journal of Universal Computer Science* 10(7), 2004 | `TFP-` | 18 | Las ecuaciones son a la vez definición y algoritmo, pero con recursión general aparece ⊥ y el razonamiento ecuacional falla. Tres reglas para programar solo con funciones totales (casos completos, tipos covariantes, recursión estructural); inducción estructural; codatos, correcursión y coinducción | I 2.8, I 3.1, I 6.1, I 6.3, I 6.8 |
| McCarthy, «Recursive Functions of Symbolic Expressions and Their Computation by Machine, Part I», *Communications of the ACM* 3(4), 1960 (versión en LaTeX de 1995, con notas del autor) | `RFSE-` | 34 | Funciones parciales y expresiones condicionales; λ y `label`; S-expresiones y M-expresiones; las cinco primitivas; `ff`, `subst`, `equal`, `append`, `among`, `pair`, `assoc`, `sublis`; los programas como S-expresiones y la función universal `apply`/`eval`; `maplist` y la derivación simbólica; listas en memoria, recolección de basura; diagramas de flujo como funciones recursivas | I 1.3, I 1.6, I 3.x, I 4.5, I 10 |

**Enfoque.** Los tres son argumentos más que cursos. Hughes muestra cada idea con una función que
se descompone paso a paso hasta que aparece una pieza reutilizable; su tesis es que la
programación funcional vale por lo que permite pegar, no por lo que prohíbe. Turner toma el lema
«los programas son ecuaciones» y muestra cuándo es falso: cada función que puede no terminar
introduce un valor ⊥ que rompe la aritmética y la inducción, y propone reglas sintácticas para que
todo termine. McCarthy presenta el lenguaje desde las matemáticas: primero la expresión
condicional y la recursión sobre números, después las S-expresiones, y llega a un intérprete
escrito en el mismo lenguaje que interpreta. La sección 4 de este banco analiza el enfoque de cada
uno y propone dónde usarlo.

### 1.1 Dialecto y portabilidad a R5RS

- **Hughes y Turner escriben en Miranda** (Turner con líneas de programa marcadas con `>`). Al pasar
  a R5RS hay que cambiar:
  - la **coincidencia de patrones** (`sum (Cons n list) = …`) por un `cond` sobre `null?`, o sobre
    el selector del árbol;
  - la **aplicación parcial** (`foldr (+) 0` es una función) por una `lambda` explícita o una
    función currificada (5.3);
  - las **guardas** (`= b, if …` / `otherwise`) por `cond`;
  - la **evaluación diferida por defecto** por flujos explícitos, `(cons a (delay resto))`, y un
    árbol infinito por un nodo cuya lista de hijos está diferida;
  - `n + 1` en los patrones de Turner por una prueba `(zero? n)` y `(- n 1)`;
  - los **tipos de datos** (`data Nat = Zero | Suc Nat`, `listof * ::= Nil | Cons …`) por la
    representación con listas y variantes etiquetadas de 4.1. En la Parte I quedan como recuadros
    «La misma idea en Haskell / ML».
- **McCarthy escribe M-expresiones**: `ff[x] = [atom[x] → x; T → ff[car[x]]]`. Se traducen a
  Scheme así: corchetes por paréntesis con el operador adentro, `[p → e; …]` por `cond`, `T` por
  `else` o `#t`, `atom` por un predicado propio (`atomo?`, ver la advertencia de
  [little-schemer.md](little-schemer.md), sección 1.1, sobre la lista vacía), `eq` por `eq?`, y
  `NIL` por `'()`. Sus S-expresiones usan el punto entre los dos elementos de un par y comas entre
  los elementos de una lista: `(A · B)` es `(A . B)` y `(A, B, C)` es `(A B C)`.
- **Valores indefinidos.** McCarthy deja indefinida una expresión condicional sin cláusula
  verdadera; R5RS no da error, deja el valor sin especificar. Una pregunta de «predecir el valor»
  tiene que evitar ese caso o aceptar la palabra `nada` si Hoot no imprime nada.
- Ninguno de los tres usa asignación en el código que interesa a la Parte I. El único programa
  imperativo es el contraejemplo en Fortran de Hughes (WFM-ej-raiz-newton), que va en un
  `::: contraejemplo` si se muestra.

### 1.2 Lo que los artículos no cubren del plan

No tratan cadenas, caracteres ni vectores (McCarthy menciona cadenas solo en su variante «Lisp
lineal»), ni `let`, conjuntos, grafos, árboles binarios de búsqueda (Turner nombra el treesort sin
escribirlo), ni el cálculo lambda en la notación de la FRSF. McCarthy usa λ para funciones y no
para reducir términos.

## 2. Licencia

| Material | Aviso (textual) | Fuente | Consecuencia |
|---|---|---|---|
| Hughes | "Copyright belongs to The British Computer Society, who grant permission to copy for educational purposes only without fee provided the copies are not made for direct commercial advantage and this BCS copyright notice appears." | Nota al pie de la pág. 1 | Permiso de copia solo con fines educativos y con el aviso. El curso no copia: toma las ideas y los esquemas de los programas, escritos de nuevo en Scheme con otros datos, y cita «Basado en Hughes, `WFM-ej-raiz-newton`» |
| Turner | Ninguno | El PDF (preimpresión del autor) | Se trata como obra con derechos: solo ideas, con cita |
| McCarthy | Ninguno en la versión de 1995; el artículo de *CACM* es © ACM | El PDF (versión del autor) | Se trata como obra con derechos: solo ideas, con cita. Los nombres de sus funciones (`ff`, `subst`, `sublis`) se citan para identificarlas, no se reutilizan |
| Copias locales en `libros/` | — | `libros/README.md` | Copia personal de referencia, ignorada por git; nunca se publica en el sitio ni se enlaza desde él |

## 3. Inventario completo

Una tabla por artículo, en el orden del texto. Prefijos de `id`:

- `WFM-ej-<nombre>`, `TFP-ej-<nombre>`, `RFSE-ej-<nombre>`: un ejemplo, una definición o una
  pregunta del artículo, con un nombre corto en castellano, en kebab-case.
- `TFP-regla-N`: las tres reglas de Turner para la programación total.

Columnas: **tipo** es ejemplo (el artículo desarrolla la función o la traza), ejercicio (el
artículo da la definición y el curso puede pedirla), predecir (expresiones cuyo valor se pregunta,
para las filas de «predecir»), pregunta (explicar o decidir, sin programar), regla o actividad;
**dificultad** de 1 a 3; **adaptación** dice «puro» y lo que hace falta para pasar a R5RS sin
efectos; **duplicados** remite a L-99 (`L-99 Pnn`), a los ítems de los otros bancos con sus
prefijos (`ML-…` en [maclennan.md](maclennan.md), `TLS-…` en [little-schemer.md](little-schemer.md),
`CA-…` en [concrete-abstractions.md](concrete-abstractions.md), `TYS-…` en
[fixnum-days.md](fixnum-days.md), `HtDP2e-…`, `COMP210-…`, `C311-…`, `C211-…` en
[htdp-indiana.md](htdp-indiana.md), `61A-…`, `CS3-…`, `PY-…` en
[berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md), `L…-ej…`, `6037-…`, `FT98-…` en
[mit-6001.md](mit-6001.md), `UA…`, `UCO…`, `CHI-…`, `TEC-…`, `MK-…`, `UNAM-…` en
[cursos-en-castellano.md](cursos-en-castellano.md), `PDR-RES-…` en
[ejercicios-resueltos.md](ejercicios-resueltos.md)) y a las filas de este mismo banco; `[?]` marca
una equivalencia parcial. **ubicación** es una sección de la Parte I (`I N.M`), un proyecto
(`I 7` a `I 10`), otra parte (`II`, `III`, `IV`) o `fuera: razón`.

### 3.1 Hughes — «Why Functional Programming Matters»

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| WFM-ej-ventajas-negativas | Las virtudes que se suelen enumerar (sin asignación, sin efectos, orden de ejecución libre, transparencia referencial) dicen lo que la programación funcional no tiene; un lenguaje no se vuelve más potente por quitarle cosas. Discutir qué explicaría de verdad que los programas funcionales sean más cortos | por qué programar sin asignación | pregunta | 1 | puro | — | I 2.1 | 2 |
| WFM-ej-analogia-goto | La analogía con la programación estructurada: no tener `goto` ayudó poco; lo que importó fue poder diseñar por módulos. Las formas de dividir un problema dependen de las formas de pegar las soluciones | modularidad y pegamento | actividad | 1 | puro | — | I 2.1 | 3 |
| WFM-ej-tipo-lista | Una lista de elementos de un tipo es la vacía o un par de un elemento y otra lista; los corchetes son una abreviatura de la cadena de pares | tipo de dato recursivo | ejemplo | 1 | puro; Miranda: recuadro Haskell / ML sobre tipos definidos por el usuario | TFP-ej-tipos-de-datos | I 3.1 | 4 |
| WFM-ej-suma-a-plegar | Partir de la suma recursiva de una lista, marcar las dos partes propias de la suma (el valor para la vacía y la operación que combina) y obtener el esquema general parametrizándolas: `plegar-derecha` | abstraer un patrón de recursión | ejemplo | 2 | puro; aplicación parcial: `(plegar-derecha + 0 l)` o una versión currificada | ML-6.82, ML-6-ej9, PRE-3.1a [?] | I 5.6 | 4–5 |
| WFM-ej-instancias-plegar | Con el mismo esquema y sin más programa: el producto de una lista, «¿alguno es verdadero?» y «¿todos son verdaderos?» | instancias de `plegar-derecha` | ejercicio | 1 | puro; `and` y `or` son formas especiales, así que se pasan como `(lambda (a b) (and a b))` | ML-6.87, ML-3.34, ML-3.37, ML-3.38, HtDP2e-ej-140 [?] | I 5.6 | 5 |
| WFM-ej-plegar-reemplaza | Leer `(plegar-derecha f v l)` como «cambiar cada `cons` de la lista por `f` y la vacía final por `v`»: con `cons` y `'()` se copia la lista. Escribir el cálculo como el término resultante, antes de evaluarlo | lectura estructural del plegado | actividad | 1 | puro; el término se escribe como dato o como traza | PRE-3.1a [?] | I 5.6 | 5 |
| WFM-ej-concatenar-plegar | `concatenar` como plegado que reemplaza la vacía final de la primera lista por la segunda, con su traza | `concatenar` con orden superior | ejercicio | 2 | puro | ML-6.87 [?], RFSE-ej-append | I 5.6 | 5 |
| WFM-ej-largo-plegar | El largo de una lista como plegado con una función que ignora el elemento y suma uno | `largo` con orden superior | ejercicio | 1 | puro | ML-6-ej11 [?] | I 5.7 | 6 |
| WFM-ej-duplicar-a-map | Duplicar todos los elementos: primero como plegado con una función auxiliar, después factorizándola en «aplicar y anteponer» y en una composición, hasta obtener `map` definido como plegado | de una función concreta a `map` | ejemplo | 2 | puro; la composición con `componer` de 5.5 | ML-6.97, COMP210-S03-HW8-5 | I 5.6 | 6 |
| WFM-ej-composicion-ecuacional | Comprobar que «anteponer `f` del elemento» es igual a la composición de `cons` con `f`, aplicando las dos a los mismos argumentos y reescribiendo con las definiciones | razonamiento ecuacional con composición | ejercicio | 2 | puro; `cons` currificado a mano: `(lambda (x) (lambda (l) (cons x l)))` | — | I 5.5 | 6 |
| WFM-ej-suma-matriz | La suma de todos los elementos de una matriz (lista de filas) como composición de la suma con el `map` de la suma | composición y `map` | ejercicio | 1 | puro | ML-6.89 [?] | I 5.6 | 7 |
| WFM-ej-arbol-rotulado | Árbol rotulado con una lista de subárboles (un nodo es un rótulo y su bosque), con un ejemplo de cuatro nodos escrito en la notación de pares | árbol n-ario | ejemplo | 1 | puro; el nodo como `(rotulo hijo …)` de 4.4 | — | I 4.4 | 7 |
| WFM-ej-plegar-arbol | El plegado de un árbol rotulado recibe tres reemplazos: uno para el nodo, uno para el `cons` del bosque y uno para la vacía; se escribe por recursión mutua sobre árbol y bosque | `plegar-arbol` n-ario | ejemplo | 2 | puro; dos funciones mutuamente recursivas o un `cond` que distingue nodo y bosque | ML-6.150, 61A-MT2-3.P2 [?] | I 5.6 | 7 |
| WFM-ej-instancias-plegar-arbol | Con `plegar-arbol`: la suma de los rótulos, la lista de los rótulos (con `concatenar`) y el `map` de un árbol, cada una con su término expandido | instancias de `plegar-arbol` | ejercicio | 2 | puro | ML-6.150 [?] | I 5.6 | 8 |
| WFM-ej-pegar-programas | Componer dos programas completos `g ∘ f` sin guardar la salida de `f`: con evaluación diferida, `f` produce solo lo que `g` pide, y puede no terminar si `g` sí termina. Así se separa la condición de corte del cuerpo del ciclo: un generador y un selector | evaluación diferida como pegamento | ejemplo | 2 | puro; flujos con `delay`/`force` | — | I 6.2 | 9 |
| WFM-ej-pereza-y-efectos | Por qué la evaluación diferida no se lleva bien con los efectos: el programador ya no controla cuándo ni si se ejecuta cada parte. Relacionar con la independencia del orden de evaluación | pereza y transparencia | pregunta | 2 | puro | TFP-ej-estricta | I 6.2 | 9 |
| WFM-ej-raiz-newton | Raíz cuadrada por Newton–Raphson en partes: la función que mejora una aproximación, el flujo infinito de aproximaciones (`iterar`: x, f x, f (f x), …) y un selector que devuelve la primera que difiere de la anterior en menos de una tolerancia. Contraste con el mismo cálculo como un ciclo imperativo que no se puede dividir | generador y selector con flujos | ejemplo | 2 | puro; `iterar` como flujo `(cons x (delay …))`; el ciclo en Fortran, si se muestra, va en `::: contraejemplo` | CHI-RAM-2 [?], TEC-EX-14 [?], UCO-T4-EJ3 [?], MK-ED-1..9 [?], RFSE-ej-raiz-newton, TFP-ej-codata [?] | I 6.3 | 9–11 |
| WFM-ej-relativa | Cambiar solo el selector: detenerse cuando el cociente entre dos aproximaciones sucesivas se acerca a 1, para números muy chicos o muy grandes; el generador no se toca | reutilizar las partes | ejercicio | 2 | puro; inexactos, con `probar-aprox` | — | I 6.3 | 11 |
| WFM-ej-derivada-numerica | La pendiente de una función en un punto con un incremento que se divide a la mitad en cada paso: el flujo de los incrementos, el `map` de la pendiente sobre él y el mismo selector de la raíz | `map` sobre un flujo infinito | ejercicio | 2 | puro; `map` de flujos de 6.3; inexactos | HtDP2e-ej-455 [?] | I 6.3 | 11–12 |
| WFM-ej-eliminar-error | Acelerar la convergencia de esas aproximaciones eliminando el término de error (extrapolación de Richardson): estimar el orden, mejorar el flujo, mejorarlo varias veces y tomar el segundo de cada mejora | transformar flujos de aproximaciones | ejemplo | 3 | puro; necesita logaritmo y redondeo | — | III: aceleración de series numéricas (SICP 3.5.3), excede la semana 6 | 12–14 |
| WFM-ej-integracion | Integral aproximada: la primera estimación por un trapecio; las siguientes suman, par a par, los flujos de estimaciones de cada mitad del intervalo. Una segunda versión pasa los valores ya calculados de la función para no repetirlos | flujos que se combinan elemento a elemento | ejemplo | 3 | puro; necesita un `map` de dos flujos (o `zip2` más `map`) | — | I 6.3 | 14–15 |
| WFM-ej-zip2 | Emparejar posición a posición dos listas en una lista de pares | recorrer dos listas a la vez | ejercicio | 1 | puro; en el artículo es sobre listas infinitas: la versión de listas va en 3.5 y la de flujos en 6.3 | ML-3.21, C311-a1-6, PDR-RES-012 [?], RFSE-ej-pair | I 3.5 | 14 |
| WFM-ej-arbol-de-juego | El árbol de juego: un nodo por posición y, como hijos, las posiciones alcanzables en una jugada; se genera aplicando repetidamente la función de jugadas (análogo a `iterar` para árboles) y puede ser infinito | árbol infinito generado | ejemplo | 3 | puro; los hijos como promesa; el juego (ta-te-ti) con datos propios | ML-7-ej7 [?] | I 6.3 | 16–17 |
| WFM-ej-minimax | Valor de una posición: rotular el árbol con una evaluación estática y subir por niveles el máximo y el mínimo alternados, con caso base en las hojas; la primera versión no tiene caso base y no termina | búsqueda con orden superior | ejemplo | 3 | puro; sobre un árbol finito ya podado | COMP210-S03-Lab14 | I 5.9 | 17–18 |
| WFM-ej-podar | Cortar el árbol a una profundidad fija antes de evaluarlo; la composición generar → podar → evaluar → maximizar termina gracias a la pereza y nunca tiene el árbol entero en memoria | pereza en una composición de funciones | ejemplo | 3 | puro; flujos de hijos | COMP210-S03-Lab14 [?] | I 6.2 | 19 |
| WFM-ej-alfa-beta | La poda alfa-beta derivada de minimax: separar el máximo de la lista de mínimos, descartar los mínimos que no pueden ganar y no mirar el resto de una lista en cuanto aparece un valor menor que el máximo provisorio | poda con evaluación diferida | ejemplo | 3 | puro; necesita listas diferidas en cada nivel | COMP210-S03-Lab14 [?] | III: optimización que depende de la pereza en todo el árbol; excede la semana 6 | 19–21 |
| WFM-ej-mejoras-evaluador | Más mejoras como piezas sueltas: ordenar los hijos por valor, quedarse con los tres mejores (`taketree` como plegado de árbol) y no cortar en posiciones «dinámicas» | modificar un programa modular | ejemplo | 3 | puro | — | III: continuación de WFM-ej-alfa-beta | 21–22 |

### 3.2 Turner — «Total Functional Programming»

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| TFP-ej-fib-ecuaciones | Fibonacci como tres ecuaciones que son a la vez definición matemática y algoritmo: el valor de un término se obtiene reescribiendo de izquierda a derecha | ecuaciones como reglas de reducción | ejemplo | 1 | puro; los patrones `n+2` como `cond` | — | I 2.5 | 1–2 |
| TFP-ej-fib-acumulador | Fibonacci con dos acumuladores, y la prueba por inducción de que coincide con la definición directa a partir de un lema sobre el paso general | probar que una versión iterativa es correcta | ejercicio | 3 | puro | ML-7.52 [?] | I 6.8 | 2 |
| TFP-ej-bucle | Una función que se llama a sí misma con el mismo argumento y le suma uno: si se la trata como ecuación, restando se «prueba» que 0 = 1. Su valor no es un entero sino ⊥ | ⊥ y razonamiento ecuacional | predecir | 2 | puro; la respuesta en Verificar es `no-termina`, en el texto ⊥ | TLS-eternity | I 6.1 | 2 |
| TFP-ej-sin-bottom | Con ⊥ no vale `e − e = 0`, y la inducción sobre naturales necesita un caso más; sin ⊥ se vuelve a la matemática de conjuntos | por qué ⊥ complica las pruebas | pregunta | 2 | puro | — | I 6.8 | 3 |
| TFP-ej-estricta | ¿Toda función da ⊥ si su argumento es ⊥? Scheme y ML dicen que sí (evaluación estricta); Miranda y Haskell, que no (evaluación diferida) | funciones estrictas | pregunta | 2 | puro; recuadro Haskell / ML | WFM-ej-pereza-y-efectos | I 6.1 | 4 |
| TFP-ej-conjuncion-bottom | La conjunción definida en los cuatro casos de verdadero y falso admite cuatro extensiones a ⊥: estricta en los dos lados, solo a izquierda, solo a derecha o paralela. Decidir cuál es `and` de Scheme | ⊥ y formas especiales | predecir | 2 | puro; `(and #f (bucle 0))` ⇒ `#f`, `(and (bucle 0) #f)` ⇒ `no-termina` | RFSE-ej-conectivos | I 6.1 | 4–5 |
| TFP-ej-church-rosser | La propiedad de Church-Rosser (las formas normales son únicas) frente a la fuerte (además, toda secuencia de reducciones termina): con la segunda, el orden de evaluación no cambia el resultado | confluencia y normalización | pregunta | 3 | puro | — | I 6.5 | 5 |
| TFP-ej-tipos-de-datos | Definir booleanos, naturales de Peano, listas y árboles binarios como tipos de datos con constructores | tipos algebraicos | ejemplo | 1 | puro; variantes etiquetadas de 4.1; recuadro Haskell / ML | WFM-ej-tipo-lista | I 4.1 | 6 |
| TFP-ej-tamano-arbol | El tamaño de un árbol binario por casos sobre sus dos constructores | recursión sobre árboles | ejercicio | 1 | puro | ML-5.36 [?] | I 4.6 | 7 |
| TFP-ej-filtrar-guardas | `filtrar` por casos sobre la lista y con guardas para el predicado | `filtrar` | ejercicio | 1 | puro; guardas como `cond` | — | I 5.5 | 7 |
| TFP-regla-1 | Regla 1: el análisis de casos tiene que ser completo (todos los constructores, y un `otherwise` final), y las primitivas también tienen que ser totales, aunque haya que fijar valores como 0/0 = 0 | funciones totales y contratos | regla | 2 | puro | — | I 2.8 | 7 |
| TFP-ej-primero-total | El primero de una lista vacía no tiene valor posible en un lenguaje total. Dos salidas: pasar como argumento el valor para la vacía, o no usar el selector y hacer siempre el análisis de casos. Escribir `primero-o` (con valor por omisión) | selectores totales | ejercicio | 1 | puro | HtDP2e-ej-206 [?] | I 3.9 | 7–8 |
| TFP-regla-2 | Regla 2: un tipo no puede recurrir a la izquierda de una flecha. Con un tipo así se escribe, sin recursión, un valor que se reescribe a sí mismo para siempre (la autoaplicación) | autoaplicación y términos sin forma normal | regla | 3 | puro; en Scheme, `((lambda (f) (f f)) (lambda (f) (f f)))` ⇒ `no-termina` | — | I 6.5 | 8 |
| TFP-regla-3 | Regla 3: cada llamada recursiva se hace sobre una subcomponente sintáctica del parámetro (recursión estructural); así toda recursión termina | recursión estructural | regla | 1 | puro | TLS-mandamiento-4a [?] | I 3.10 | 9 |
| TFP-ej-ackermann | Ackermann con recursión estructural anidada en dos argumentos: termina aunque no sea primitiva recursiva de primer orden | recursión anidada que termina | ejemplo | 2 | puro; patrones `m+1` como `cond` | TLS-A, UCO13-P3-E10 [?], UNAM-P2-E1 [?], C311-a2-13 [?] | I 6.1 | 9 |
| TFP-ej-treesort | Quicksort no es estructural (las particiones no son subcomponentes), pero el ordenamiento por árbol de búsqueda sí, y hace las mismas comparaciones | ordenar con un árbol de búsqueda | pregunta | 2 | puro | C211-24-lab12a [?] | I 4.3 | 10 |
| TFP-ej-potencia-bits | La potencia rápida baja de n a n/2, que no es estructural; se recodifica recorriendo la lista de los dígitos binarios del exponente. Escribir la lista de bits y la potencia sobre ella | recodificar con una estructura intermedia | ejercicio | 2 | puro | 61A-H3.1a [?], L4-ej10 [?], PY-sp22-lab10.pow [?] | I 3.10 | 10 |
| TFP-ej-cota-de-pasos | Cualquier algoritmo con una cota de pasos conocida se vuelve estructural agregando un contador que empieza en la cota y baja en cada llamada | recursión con tope | ejemplo | 2 | puro | — | I 9 | 11 |
| TFP-ej-mcd | El algoritmo de Euclides no es estructural: termina porque el resto achica los argumentos, no porque sean subcomponentes. Explicar por qué termina | terminación de una recursión general | pregunta | 2 | puro | RFSE-ej-mcd | I 6.1 | 10, 14–15 |
| TFP-ej-induccion-estructural | El principio de inducción se lee de la definición del tipo: para los naturales, el caso cero y el paso del sucesor; lo mismo para listas y árboles | inducción estructural | regla | 2 | puro | ML-3.18 [?] | I 6.8 | 11 |
| TFP-ej-codata | Datos infinitos como codatos, separados de los finitos: una colista; la colista de unos y la de Fibonacci con dos acumuladores | flujos infinitos | ejemplo | 2 | puro; `(cons a (delay resto))` | ML-7-ej9 [?], ML-7-ej6, ML-7.70, FT98-Q2-3, PY-fa19-disc11.factorials-fibs [?] | I 6.2 | 11–12 |
| TFP-ej-correcursion | Regla de la correcursión: la llamada recursiva va como argumento de un constructor del flujo, así cada paso produce un elemento (el flujo es productivo) | flujos productivos | regla | 2 | puro; la llamada dentro del `delay` del `cdr` | — | I 6.1 | 12 |
| TFP-ej-criba-total | La criba de Eratóstenes sobre un flujo no cumple la regla de correcursión sin una cota de la distancia entre primos: preguntar por qué igual produce cada primo | productividad de la criba | pregunta | 3 | puro | L21-ej21 [?] | I 6.3 | 12 |
| TFP-ej-coinduccion | Probar por coinducción que iterar desde `f x` es lo mismo que el `map` de `f` sobre iterar desde `x`, sin caso base | coinducción sobre flujos | ejemplo | 3 | puro | — | III: la coinducción excede la inducción de 6.8 | 13–14 |
| TFP-ej-pares-implicitos | Un flujo definido en términos de sí mismo con un `map` en el medio (los pares desde 2, sumando 2 al propio flujo): no es correcursión primitiva pero es productivo | flujos definidos implícitamente | ejercicio | 2 | puro; `map` de flujos de 6.3 | — | I 6.3 | 15 |
| TFP-ej-seguridad-o-universalidad | Un lenguaje en que todo programa termina no puede escribir su propio intérprete (corolario del problema de la detención); se elige entre seguridad y universalidad. Incluye la objeción del sistema operativo, que se responde con codatos | totalidad y computabilidad | pregunta | 3 | puro | TLS-will-stop? [?] | III: computabilidad y problema de la detención | 5–6, 16–17 |

### 3.3 McCarthy — «Recursive Functions of Symbolic Expressions…»

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| RFSE-ej-funciones-parciales | Una función parcial está definida solo en parte de su dominio; las definidas por cómputo lo son cuando el cálculo no termina | funciones parciales y dominio | pregunta | 1 | puro | TFP-ej-bucle | I 2.8 | 2 |
| RFSE-ej-expresion-condicional | La expresión condicional: las condiciones se examinan de izquierda a derecha y el valor es el de la primera verdadera. Predecir el valor de varias, con una cláusula final siempre verdadera, con una rama sin valor que no se alcanza y con una que sí | `cond` y su regla de evaluación | predecir | 1 | puro; `cond` de R5RS; una condición sin cláusula verdadera tiene valor no especificado (ver 1.1) | — | I 1.6 | 3–4 |
| RFSE-ej-abs-delta-signo | Valor absoluto, la delta de Kronecker y el signo, cada uno con una expresión condicional | `cond` con varias cláusulas | ejercicio | 1 | puro | PY-sp18-hw08.sign, MK-GP-1..14 [?], PF-1..7 [?] | I 1.6 | 4 |
| RFSE-ej-factorial-traza | Factorial con una expresión condicional y la traza completa de su evaluación para un número chico, donde la rama que no se elige nunca se calcula | traza de sustitución | ejemplo | 1 | puro | RFSE-ej-expresion-condicional | I 2.6 | 4–5 |
| RFSE-ej-mcd | Máximo común divisor por Euclides, con una primera cláusula que intercambia los argumentos | recursión con varios casos | ejercicio | 1 | puro; `remainder` | TFP-ej-mcd | I 2.6 | 5 |
| RFSE-ej-raiz-newton | Raíz cuadrada por Newton como función recursiva de tres argumentos (número, aproximación, tolerancia) | primera recursión numérica | ejercicio | 1 | puro; inexactos, con `probar-aprox` | CHI-RAM-2 [?], TEC-EX-14 [?], UCO-T4-EJ3 [?], WFM-ej-raiz-newton | I 1.8 | 5 |
| RFSE-ej-conectivos | Conjunción, disyunción, negación e implicación definidas con expresiones condicionales; con valores indefinidos la conjunción deja de ser conmutativa | conectivos por casos y orden de evaluación | ejercicio | 1 | puro | ML-1-ej4, TFP-ej-conjuncion-bottom | I 2.5 | 6 |
| RFSE-ej-formas-y-funciones | Una expresión con variables libres no es una función hasta que se dice el orden de sus parámetros: aplicada a (3, 4) podría dar dos valores distintos. La notación λ fija ese orden | `lambda` y orden de los parámetros | predecir | 1 | puro; `lambda` de Scheme, nunca λ en el código | — | I 1.5 | 6 |
| RFSE-ej-variables-ligadas | Las variables de una λ son ligadas y se pueden renombrar sin cambiar la función, siempre que no se junten dos distintas; las otras son libres | variables libres y ligadas, renombrar | pregunta | 2 | puro | — | I 6.4 | 6–7 |
| RFSE-ej-label | La notación λ no alcanza para nombrar una función recursiva; McCarthy agrega `label`, que liga el nombre dentro de la propia expresión | nombrar funciones recursivas | pregunta | 2 | puro; en Scheme, `letrec` o `define`; sin nombres, el combinador de 6.7 | — | I 6.7 | 7–8 |
| RFSE-ej-s-expresiones | Átomos y pares con punto; una lista como cadena de pares que termina en `NIL`, y su abreviatura con o sin punto final. Pasar expresiones de una notación a la otra | pares con punto y listas | ejercicio | 1 | puro; `(A · B)` es `(A . B)`, `(A, B)` es `(A B)` | TYS-2.2.3-ej14 [?], TLS-1.1-1.19 [?] | I 1.3 | 8–10 |
| RFSE-ej-m-expresiones | Dos notaciones: las M-expresiones para escribir funciones y las S-expresiones para los datos; los programas se pueden escribir como datos | los programas son datos | ejemplo | 1 | puro; nota histórica | — | I 1.4 | 10 |
| RFSE-ej-primitivas | Las cinco primitivas (`atom`, `eq`, `car`, `cdr`, `cons`) con ejemplos, los casos sin valor y las tres leyes que relacionan `car`, `cdr` y `cons` | primitivas de pares y sus leyes | predecir | 1 | puro; `eq?`; `atom` no es R5RS | TLS-ley-car, TLS-ley-cdr, TLS-ley-cons, TLS-ley-eq | I 3.1 | 10–11 |
| RFSE-ej-ff | El primer átomo de una S-expresión ignorando los paréntesis, por recursión sobre el `car`, con la traza completa de un caso | recursión sobre el `car` | ejemplo | 1 | puro; `atomo?` propio | TLS-leftmost | I 4.5 | 12–13 |
| RFSE-ej-subst | Sustituir un átomo por una expresión en toda una S-expresión, recursando sobre `car` y `cdr` | `sustituir` en árboles de pares | ejercicio | 2 | puro | TLS-subst-star, 61A-H4.5, UCO13-P4-E13, UA-P07-E4 [?], HtDP2e-ej-377 | I 4.5 | 13 |
| RFSE-ej-equal | Igualdad estructural de dos S-expresiones con una sola expresión lógica | `equal?` propio | ejercicio | 2 | puro | TLS-equal?, 61A-H5.10 [?], ML-3-ej6 [?] | I 4.5 | 13 |
| RFSE-ej-abreviaturas | `null` definido con `atom` y `eq`; las composiciones `cadr`, `caddr`; `list` como cadena de `cons` | `null?`, `cadr`, `list` | ejemplo | 1 | puro | — | I 1.3 | 13–14 |
| RFSE-ej-append | Concatenar dos listas por recursión sobre la primera | `concatenar` | ejercicio | 1 | puro | ML-3-ej2, WFM-ej-concatenar-plegar | I 3.3 | 14 |
| RFSE-ej-among | ¿Está una S-expresión entre los elementos de una lista? Con negación, conjunción y disyunción en lugar de una condicional | `pertenece?` con `equal?` | ejercicio | 1 | puro | ML-3.17, TLS-member?, CA-7.8 [?] | I 3.2 | 14 |
| RFSE-ej-pair | La lista de pares de elementos correspondientes de dos listas del mismo largo | emparejar dos listas | ejercicio | 1 | puro | ML-3.21, C311-a1-6, WFM-ej-zip2 | I 3.5 | 14 |
| RFSE-ej-assoc | Buscar en una lista de pares el valor asociado a una clave | listas de asociación | ejercicio | 1 | puro; el `assoc` de R5RS devuelve el par, este devuelve el valor | ML-3.20, HtDP2e-ej-206 [?] | I 3.9 | 15 |
| RFSE-ej-sublis | Sustitución simultánea: reemplazar en una S-expresión cada átomo que figura en una lista de asociación por su valor, con una función auxiliar para los átomos | sustituir con un entorno | ejercicio | 2 | puro | RFSE-ej-subst [?] | I 4.5 | 15 |
| RFSE-ej-traduccion-m-s | Reglas para escribir un programa como S-expresión: constantes con `QUOTE`, condicionales con `COND`, funciones con `LAMBDA` y `LABEL`; un ejemplo completo | `quote` y la forma de lista de un programa | ejercicio | 2 | puro | — | I 1.4 | 15–16 |
| RFSE-ej-apply-eval | La función universal: `apply` cita los argumentos y llama a `eval`, que evalúa una expresión con una lista de asociación como entorno, despacha por la primera palabra, usa `evcon` para las condicionales y `evlis` para los argumentos, y extiende el entorno en `LAMBDA` y `LABEL` | un evaluador escrito en el lenguaje que evalúa | ejemplo | 3 | puro; evaluador propio, no el `eval` de R5RS (que la Parte I no usa) | TLS-value-meaning [?] | I 10 | 16–18 |
| RFSE-ej-traza-apply | Traza a mano de `apply` sobre la representación de `ff` y un argumento chico, abreviando las subexpresiones con letras | seguir un evaluador | actividad | 3 | puro | RFSE-ej-ff | I 10 | 19–21 |
| RFSE-ej-entorno-sin-captura | La lista de asociación evita sustituir los argumentos en el cuerpo y con eso los problemas de captura de variables; la nota de 1995 advierte que esta versión de `eval` tiene un error | entorno frente a sustitución | pregunta | 3 | puro | — | I 9 | 18 |
| RFSE-ej-maplist | Aplicar una función a cada cola de una lista (no a cada elemento) | funcional sobre las colas | ejercicio | 2 | puro; nombre sugerido `map-colas` | CS3-sp94-mt2-P3 | I 5.8 | 21 |
| RFSE-ej-derivada | Derivación simbólica de sumas y productos con cualquier cantidad de términos, escrita con `maplist` y funciones anónimas, y el resultado sin simplificar de un ejemplo | derivación simbólica | ejemplo | 3 | puro; `+` y `*` en lugar de `PLUS` y `TIMES` | PY-sp18-hw09.derive, 6037-P1-5 [?], 6037-P1-8 [?], ML-10.50 [?] | I 10 | 21 |
| RFSE-ej-search | Buscar en una lista el primer elemento que cumple un predicado y aplicarle una función, o devolver un valor por omisión | funcional de búsqueda | ejercicio | 2 | puro; el «valor por omisión» de McCarthy es una función sin argumentos: se pasa un valor | — | I 5.8 | 21–22 |
| RFSE-ej-estructura-de-listas | Las S-expresiones en memoria como palabras de dos campos con punteros; una subexpresión puede estar compartida pero no puede haber ciclos; compartir no cambia los resultados | estructura compartida | ejemplo | 1 | puro; diagramas de cajas y punteros del curso | ML-3-ej11 | I 4.3 | 22–25 |
| RFSE-ej-recoleccion | La lista de memoria libre y la recolección de basura por marcado y barrido | gestión de memoria | ejemplo | 2 | — | — | III: implementación (SICP 5.3) | 26–27 |
| RFSE-ej-maquina-704 | Cómo se implementan `atom`, `eq`, `car`, `cdr` y `cons` en el IBM 704, la compilación de funciones recursivas con una pila y el estado del sistema en 1960 | implementación en la máquina | ejemplo | 2 | — | — | fuera: arquitectura y compilación (SICP cap. 5, Parte III, si acaso) | 27–30 |
| RFSE-ej-lisp-lineal | Otra base de datos simbólicos: cadenas de caracteres con primero, resto y combinar, y tres predicados | palabras como datos | ejemplo | 1 | puro; `string->list` o las palabras de *Simply Scheme* | — | II | 30–31 |
| RFSE-ej-diagramas-de-flujo | Todo diagrama de flujo con una entrada y una salida se traduce a funciones recursivas sobre el estado, una por punto de ramificación, mutuamente recursivas | ciclos como recursión | ejemplo | 2 | puro; el estado como lista o varios argumentos | — | I 3.9 | 31–33 |

## 4. Enfoque didáctico

Cómo enseña cada artículo los conceptos de la Parte I, comparado con lo que el curso ya toma de
MacLennan (el enfoque inductivo, de lo concreto a lo abstracto), Fixnum Days (el ritmo de la primera
semana), *The Little Schemer* (diálogo, reglas de recursión) y *Concrete Abstractions* (la
recursión con la inducción, los procesos iterativos con invariantes). Cada apartado dice lo que hay
que evitar.

### 4.1 Hughes: la modularidad como argumento

**El argumento de 2.1.** MacLennan motiva el capítulo 2 con la transparencia referencial y la
analogía con `goto`. Hughes acepta la analogía y la da vuelta: quitar `goto` no fue lo valioso, lo
valioso fue dividir en módulos, y cuánto se puede dividir depende de cuánto se puede pegar. Su
crítica a las «ventajas negativas» (no hay asignación, no hay efectos) es un buen contrapeso para no
presentar la programación funcional como una lista de prohibiciones.

- **En el curso.** Un recuadro en 2.1 después de la analogía con `goto`, y la pregunta
  WFM-ej-ventajas-negativas como actividad. La respuesta se completa en el capítulo 5 (orden
  superior) y en 6.2–6.3 (pereza): «Temas que se retoman» del capítulo 2 puede anunciarlo.
- **Evitar.** Las cifras de productividad sin fuente («un orden de magnitud») y la ironía sobre el
  monje medieval: son retórica, no argumento.

**Derivar el plegado de la suma.** Es el mismo movimiento que MacLennan (cap. 6) y que *The
Little Schemer* (mandamiento 9): abstraer lo común de varias funciones. Hughes lo hace marcando en
la definición de la suma las dos únicas partes propias, el valor de la vacía y la operación, y
parametrizándolas. Después lee el plegado como «reemplazar cada `cons` por `f` y la vacía por `v`»,
una lectura que explica de un vistazo por qué `concatenar` y la copia son plegados. Con esa lectura
el plegado de un árbol n-ario sale sin ejemplo previo: un reemplazo por constructor.

- **En el curso.** El ejemplo central de 5.6: la suma con sus dos partes resaltadas (un recuadro
  con las partes en negrita), `plegar-derecha`, y la lectura de reemplazo como actividad con la
  lista dibujada en cajas y punteros, donde cada flecha `cdr` se cambia por `f`. Después, la
  cadena WFM-ej-duplicar-a-map hasta `map`, que muestra que `map` es un caso de plegado. En el
  mismo 5.6, `plegar-arbol` para los árboles de 4.4 con sus tres reemplazos.
- **Evitar.** Copiar la notación de tipos de Miranda en el texto principal: va en un recuadro
  «La misma idea en Haskell / ML». Presentar la aplicación parcial como algo automático: en Scheme
  se escribe la `lambda` o se currifica (5.3).

**La pereza como pegamento.** El punto más útil del artículo para el capítulo 6: la evaluación
diferida no es una optimización sino una forma de dividir programas en un **generador** de
candidatos posiblemente infinito y un **selector** que decide cuándo parar. La raíz de Newton se
arma con tres piezas (mejorar, iterar, seleccionar), y la misma pieza `iterar` y los mismos
selectores sirven para la derivada y la integral. MacLennan (cap. 7) presenta las listas infinitas
y los flujos; Hughes da el motivo.

- **En el curso.** WFM-ej-raiz-newton es el ejemplo trabajado de 6.3: las tres piezas como flujos
  de R5RS, el ciclo imperativo equivalente como contraejemplo, y WFM-ej-relativa como ejercicio
  que cambia una sola pieza. WFM-ej-derivada-numerica es la práctica (★★). La integral, con su
  `map` de dos flujos, es la de dificultad (3). El minimax sobre un árbol finito va en 5.9; la
  versión con el árbol infinito y la poda, en 6.3 como lectura optativa.
- **Evitar.** La extrapolación de Richardson (WFM-ej-eliminar-error) y la poda alfa-beta: exceden la
  semana 6 y van a la Parte III. Usar el nombre `repetir` para el iterador: el curso ya lo usa en 3.6
  para «n copias»; se sugiere `iterar`.

### 4.2 Turner: ⊥, terminación y recursión estructural

**⊥ como precio de la recursión general.** El ejemplo de la función que se llama a sí misma y suma
uno es la mejor motivación disponible para el ⊥ de 6.1: si se razona con su ecuación como si fuera
una igualdad entre enteros, se prueba que 0 = 1. MacLennan introduce ⊥ desde la semántica; *The
Little Schemer* (cap. 9) desde las funciones parciales (`eternity`). Turner lo pone en contra del
razonamiento ecuacional que el curso enseña en 2.7.

- **En el curso.** TFP-ej-bucle como pregunta de «predecir» con respuesta `no-termina` en 6.1 y como
  advertencia en 2.7 (el razonamiento ecuacional supone que las expresiones tienen valor). La
  conjunción con cuatro extensiones a ⊥ (TFP-ej-conjuncion-bottom) es una tabla para completar en
  6.1 que muestra que `and` de Scheme es la versión estricta a izquierda, y por qué `and` es forma
  especial. TFP-ej-estricta abre el recuadro Haskell / ML del capítulo 6.
- **Evitar.** La discusión de productos levantados y no levantados de Haskell y Miranda: es un
  detalle de semántica de dominios sin uso en la Parte I.

**Tres reglas que el curso puede adoptar como hábitos.** Turner no propone un lenguaje para la
Parte I, pero sus tres reglas coinciden con lo que el curso enseña como diseño:

- **Casos completos** (regla 1) es la pregunta del paso 2 del diseño (todos los casos de la forma
  del dato) y es lo que el contrato de 2.8 tiene que decir cuando una función es parcial. La
  alternativa de pasar un valor por omisión (TFP-ej-primero-total) es un buen ejercicio de 3.2.
- **Recursión estructural** (regla 3) es la plantilla «Recursión sobre una lista» de 3.1 y «sobre un
  árbol» de 4.2, y explica por qué terminan: cada llamada recibe una parte del dato. *The Little
  Schemer* lo dice con el cuarto mandamiento; Turner agrega que alcanza para casi todo, y que lo
  que no es estructural (Euclides, la potencia rápida, quicksort) se recodifica con una estructura
  intermedia o se justifica aparte.
- **Inducción leída del tipo** (TFP-ej-induccion-estructural) es la regla de 6.8: hay un caso de
  prueba por constructor, como hay un caso de código por constructor.

- **En el curso.** Las reglas 1 y 3 en un recuadro breve de 3.1 («Por qué termina»), con
  TFP-ej-potencia-bits y TFP-ej-treesort como contraste en 3.7 y 4.3. La prueba de
  TFP-ej-fib-acumulador es un ★★★ de 6.8 que une acumuladores (3.7) e inducción. La técnica del
  contador con tope (TFP-ej-cota-de-pasos) es exactamente la «forma normal con un tope de pasos»
  del proyecto 9.
- **Evitar.** Proponer que el curso prohíba la recursión general. La regla 2 (tipos covariantes)
  solo interesa por la autoaplicación que produce, que ya está en 6.5.

**Codatos.** Turner separa los datos finitos de los infinitos y pide que una definición infinita
produzca un elemento en cada paso (correcursión). En R5RS esto es una regla de estilo para 6.3: la
llamada recursiva va dentro del `delay` del `cdr`.

- **En el curso.** La regla de correcursión como criterio para saber si un flujo está bien
  definido; TFP-ej-pares-implicitos como ejercicio de flujos definidos en términos de sí mismos; la
  pregunta sobre la criba (TFP-ej-criba-total) como ★★★ optativo.
- **Evitar.** La coinducción (Parte III) y la discusión sobre Turing-completitud (Parte III).

### 4.3 McCarthy: la fuente de las S-expresiones

**Primero la condicional.** McCarthy presenta la expresión condicional como su aporte (la nota de
1995 cuenta cómo se rechazó para Algol 60) y define todo con ella: el valor absoluto, el signo, el
factorial con su traza, los conectivos lógicos. Es el orden de Fixnum Days invertido: allí `if`
llega después de los procedimientos; aquí la condicional es la herramienta que hace posible la
recursión sin circularidad («la rama que no se elige nunca se calcula»).

- **En el curso.** Un recuadro histórico en 1.6 («De dónde viene `cond`») con la regla de evaluación
  de izquierda a derecha, y las preguntas de RFSE-ej-expresion-condicional en la práctica de 1.6.
  RFSE-ej-conectivos como ejercicio de 2.5 junto a los de MacLennan (ML-1-ej4), con la observación
  de que con valores indefinidos la conjunción no es conmutativa: anticipa 6.1.
- **Evitar.** Pedir el valor de un `cond` sin cláusula verdadera: R5RS no lo especifica.

**Las S-expresiones y la doble notación.** McCarthy define las S-expresiones como pares con punto y
las listas como abreviatura, exactamente lo que 1.3 enseña con los diagramas de cajas y punteros.
Su separación entre M-expresiones (programas) y S-expresiones (datos), y su traducción de una a
otra, es el origen histórico de «los programas son datos» de 1.4: las M-expresiones nunca se
implementaron y los programadores escribieron directamente las S-expresiones.

- **En el curso.** Un recuadro histórico en 1.4 con un programa en las dos notaciones
  (RFSE-ej-traduccion-m-s reescrito con datos propios), y RFSE-ej-s-expresiones como ejercicio de
  pasar entre la notación con punto y la de lista en 1.3.
- **Evitar.** Las mayúsculas, las comas entre elementos y el punto centrado de la notación de 1960
  fuera del recuadro histórico.

**Recursión sobre `car` y `cdr`.** `ff`, `subst`, `equal` y `sublis` son los primeros programas de
recursión doble sobre árboles de pares, con la traza completa de `ff`. Son los ejemplos de 4.5
(listas anidadas como árboles); *The Little Schemer* (cap. 5) tiene sus versiones sobre listas
(`leftmost`, `subst*`, `equal?`), que recursan sobre la lista de hijos en lugar de sobre el par.

- **En el curso.** En 4.5, después de las funciones «estrella» del curso, una nota que muestra la
  otra manera de recorrer: sobre `car` y `cdr` del par, como McCarthy, donde la lista vacía es un
  átomo más. La traza de RFSE-ej-ff es buena para una actividad. Los duplicados con *The Little
  Schemer* se funden en un solo ítem por función (sección 3: `TLS-leftmost`, `TLS-subst-star`,
  `TLS-equal?`).
- **Evitar.** Mezclar las dos definiciones de átomo sin decirlo: para McCarthy, `NIL` es un átomo.

**`eval` como culminación.** El intérprete en el propio lenguaje cierra el artículo como cierra
*The Little Schemer* (cap. 10). La versión de McCarthy es más corta y usa una lista de asociación
como entorno, que es la representación del curso desde 3.9. La nota de 1995 admite que tiene un
error.

- **En el curso.** El proyecto 10 puede presentar la idea con RFSE-ej-apply-eval: despachar por la
  primera palabra, evaluar los argumentos con un `map`, extender el entorno al aplicar. La
  derivación simbólica de McCarthy (RFSE-ej-derivada) es una etapa del mismo proyecto. El proyecto
  9 cita RFSE-ej-entorno-sin-captura para explicar por qué el reductor necesita sustitución sin
  captura.
- **Evitar.** Usar `eval` de R5RS (excluido de la Parte I). Reproducir la versión de 1960 tal cual,
  con su error.

**Ciclos como recursión.** La última sección traduce cualquier diagrama de flujo a funciones
recursivas sobre el estado, una por punto de ramificación. Es la contracara de 3.7, que convierte
recursión en iteración: allí se ve que todo ciclo es una recursión de cola.

- **En el curso.** Un ejemplo en 3.7: un ciclo con dos puntos de decisión escrito como dos funciones
  mutuamente recursivas con recursión de cola, dibujado como diagrama de flujo en Mermaid.

### 4.4 Resumen: rasgo y lugar

| rasgo | artículo | lugar en el curso |
|---|---|---|
| Las «ventajas negativas» no alcanzan; la modularidad depende del pegamento | Hughes | 2.1 (recuadro y actividad); se retoma en 5 y 6.3 |
| Derivar el plegado marcando las partes propias de la suma | Hughes | 5.6, ejemplo central |
| El plegado como reemplazo de `cons` y de la vacía | Hughes | 5.6, actividad con cajas y punteros; `plegar-arbol` con un reemplazo por constructor |
| `map` como plegado, por factorización paso a paso | Hughes | 5.6 (y la composición en 5.5) |
| Generador infinito y selector: la pereza como pegamento | Hughes | 6.2 (idea), 6.3 (raíz de Newton, derivada, integral) |
| Árbol de juego y minimax | Hughes | 5.9 (árbol finito); 6.3 optativo (árbol infinito podado) |
| ⊥ rompe el razonamiento ecuacional (0 = 1) | Turner | 6.1; advertencia en 2.7 |
| Las cuatro conjunciones posibles con ⊥ | Turner | 6.1, tabla para completar |
| Casos completos y selectores totales | Turner | 2.8 (contratos), 3.2 (valor por omisión) |
| Recursión estructural: por qué termina | Turner | 3.1 y 4.2 (recuadro); contraste en 3.7 y 4.3 |
| Inducción leída de la definición del tipo | Turner | 6.8 |
| Recursión con tope de pasos | Turner | Proyecto 9 |
| Correcursión productiva | Turner | 6.3, criterio para flujos bien definidos |
| La expresión condicional como origen de `cond` | McCarthy | 1.6 (recuadro histórico y práctica) |
| M-expresiones y S-expresiones: los programas son datos | McCarthy | 1.3 y 1.4 (recuadro histórico) |
| Recursión sobre `car` y `cdr` del par | McCarthy | 4.5 |
| Un evaluador con la lista de asociación como entorno | McCarthy | Proyecto 10 (y 9 para la captura) |
| Diagramas de flujo como funciones recursivas | McCarthy | 3.7 |

## 5. Qué tomar

### Los mejores ítems, por capítulo del curso

- **Capítulo 1.** El recuadro histórico de la condicional (RFSE-ej-expresion-condicional,
  RFSE-ej-abs-delta-signo) en 1.6; la notación con punto y su abreviatura
  (RFSE-ej-s-expresiones) en 1.3; las dos notaciones de McCarthy en 1.4; el orden de los
  parámetros de una `lambda` (RFSE-ej-formas-y-funciones) en 1.5.
- **Capítulo 2.** La crítica de las ventajas negativas y la analogía con `goto` (WFM-ej-…) en 2.1;
  los conectivos por casos (RFSE-ej-conectivos) en 2.5; la traza del factorial en 2.6; la regla 1
  de Turner en 2.8.
- **Capítulo 3.** La regla 3 (recursión estructural) como recuadro de 3.1; `primero-o` en 3.2;
  `among`, `append`, `pair` y `assoc` de McCarthy, que se funden con los de MacLennan; la potencia
  por bits y los diagramas de flujo en 3.7.
- **Capítulo 4.** `ff`, `subst`, `equal` y `sublis` en 4.5; el árbol rotulado de Hughes en 4.4; el
  treesort de Turner en 4.3.
- **Capítulo 5.** La derivación del plegado, sus instancias y `map` como plegado (WFM-ej-suma-a-plegar
  y siguientes) en 5.6; `plegar-arbol` n-ario; la composición en 5.5; minimax en 5.9; `maplist` y
  `search` en 5.8.
- **Capítulo 6.** El bucle que prueba 0 = 1 y las cuatro conjunciones en 6.1; la pereza como
  pegamento en 6.2; la raíz de Newton, la derivada y la integral como flujos en 6.3; Fibonacci con
  acumuladores y la inducción estructural en 6.8.
- **Proyectos.** `eval` y la derivación simbólica de McCarthy en el 10; el tope de pasos de Turner y
  el entorno sin captura en el 9.

## 6. Cifras

### Filas por artículo

| Artículo | Ejemplos | Ejercicios | Predecir | Preguntas | Reglas | Actividades | Filas | Parte I | II | III | Fuera |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Hughes (`WFM-`) | 14 | 9 | 0 | 2 | 0 | 2 | 27 | 24 | 0 | 3 | 0 |
| Turner (`TFP-`) | 6 | 6 | 2 | 7 | 5 | 0 | 26 | 24 | 0 | 2 | 0 |
| McCarthy (`RFSE-`) | 11 | 15 | 3 | 4 | 0 | 1 | 34 | 31 | 1 | 1 | 1 |
| **Total** | **31** | **30** | **5** | **13** | **5** | **3** | **87** | **79** | **1** | **6** | **1** |

Dificultad: 34 filas de (1), 36 de (2) y 17 de (3).

### Filas por sección del curso

Solo las secciones con alguna fila.

| Ubicación | Filas |
|---|---|
| I 1.3 Datos compuestos | 2 |
| I 1.4 Formas | 2 |
| I 1.5 Procedimientos | 1 |
| I 1.6 Condicionales | 2 |
| I 1.8 Primera recursión | 1 |
| I 2.1 Expresiones y sentencias | 2 |
| I 2.5 Definir funciones | 2 |
| I 2.6 El modelo de sustitución | 2 |
| I 2.8 Contratos | 2 |
| I 3.1 Listas como secuencias | 2 |
| I 3.2 Seleccionar elementos | 1 |
| I 3.3 Concatenar | 1 |
| I 3.5 Transformar y filtrar elemento a elemento | 2 |
| I 3.7 Recursión de cola y acumuladores | 0 |
| I 3.9 Funciones finitas | 3 |
| I 3.10 Cuánto cuesta un proceso | 2 |
| I 4.1 Registros y variantes | 1 |
| I 4.2 Árboles binarios | 0 |
| I 4.3 Árboles binarios de búsqueda | 2 |
| I 4.4 Árboles n-arios | 1 |
| I 4.5 Listas anidadas como árboles | 4 |
| I 5.4 Filtrar | 0 |
| I 5.5 Componer y construir | 2 |
| I 5.6 Reducir y acumular | 8 |
| I 5.8 Funcionales recursivos | 2 |
| I 5.9 Búsqueda | 1 |
| I 6.1 Orden de evaluación | 6 |
| I 6.2 Evaluación diferida | 4 |
| I 6.3 Flujos y listas infinitas | 7 |
| I 6.4 Cálculo lambda: sintaxis | 1 |
| I 6.5 Reducción y formas normales | 2 |
| I 6.7 Recursión sin nombres | 1 |
| I 6.8 Prueba por inducción | 3 |
| I 9 Proyecto: reductor del cálculo lambda | 2 |
| I 10 Proyecto: evaluador de expresiones | 3 |
| **Parte I** | **79** |
| II | 1 |
| III | 6 |
| Fuera | 1 |
| **Total** | **87** |

Parte I por capítulo del curso: cap. 1, 8; cap. 2, 8; cap. 3, 11; cap. 4, 9; cap. 5, 14; cap. 6,
24; proyecto 9, 2; proyecto 10, 3. El peso está en los capítulos 5 y 6, donde los tres artículos
aportan más enfoque que el resto de las fuentes.

### Duplicados

55 de las 87 filas tienen algún duplicado; 44 remiten a otro banco, 22 de ellas con al menos
una equivalencia sin la marca `[?]`. Por banco (una fila puede contar en varios): MacLennan, 22;
HtDP e Indiana, 13; *The Little Schemer*, 11; Berkeley, 8; cursos en castellano, 7; MIT, 4;
Fixnum Days, *Concrete Abstractions* y ejercicios resueltos, 1 cada uno. Los principales:

- McCarthy con *The Little Schemer*: `ff` con `TLS-leftmost`, `subst` con `TLS-subst-star`, `equal`
  con `TLS-equal?`, `among` con `TLS-member?`, las primitivas con las leyes `TLS-ley-…`.
- McCarthy con MacLennan: `append` con `ML-3-ej2`, `among` con `ML-3.17`, `pair` con `ML-3.21`,
  `assoc` con `ML-3.20`, los conectivos con `ML-1-ej4`.
- Hughes con MacLennan: el plegado y sus instancias con `ML-6.82`, `ML-6-ej9`, `ML-6.87`; `map`
  como plegado con `ML-6.97`; `plegar-arbol` con `ML-6.150`.
- Turner con MacLennan y otros: los flujos de Fibonacci con `ML-7-ej6`, `ML-7.70` y `FT98-Q2-3`; la
  función que no termina con `TLS-eternity`; Ackermann con `TLS-A`.
- Entre los artículos: la raíz de Newton (`WFM-ej-raiz-newton`, `RFSE-ej-raiz-newton`), el máximo
  común divisor (`RFSE-ej-mcd`, `TFP-ej-mcd`), emparejar (`WFM-ej-zip2`, `RFSE-ej-pair`) y la
  conjunción con ⊥ (`TFP-ej-conjuncion-bottom`, `RFSE-ej-conectivos`).

### Motivos de "fuera" y de otras partes

| Motivo | Filas |
|---|---|
| III: aceleración de series, alfa-beta y mejoras del evaluador (exceden la semana 6) | 3 |
| III: coinducción | 1 |
| III: computabilidad y problema de la detención | 1 |
| III: recolección de basura | 1 |
| II: cadenas como datos simbólicos (palabras de *Simply Scheme*) | 1 |
| fuera: implementación en el IBM 704 | 1 |
