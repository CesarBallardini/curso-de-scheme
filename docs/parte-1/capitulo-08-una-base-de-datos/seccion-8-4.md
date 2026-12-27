---
prev:
  text: "8.3 Consultas que devuelven consultas"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-3
next:
  text: "8.5 Resúmenes y agrupamientos"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-5
---

# 8.4 Un álgebra relacional

Hasta la sección 8.3, la biblioteca son tres listas de registros, y cada consulta sabe por las
barreras dónde está cada campo: `libro-autor` sabe que el autor es el tercero. Un programa de bases
de datos ve la misma información de otra manera, como **tablas**: cada tabla dice, en su primera
línea, cómo se llama cada columna, y debajo tiene sus filas. Esta cuarta etapa del proyecto mira la
biblioteca así, y escribe cuatro operaciones que reciben tablas y devuelven tablas: **seleccionar**,
**proyectar**, **unir** y **reunir**.

Que el resultado sea otra vez una tabla es lo que vuelve a las cuatro un **álgebra**, como la suma y
el producto con los números: el resultado de una operación puede ser el argumento de la siguiente,
sin límite. Es la idea del modelo relacional de las bases de datos, y la que está detrás del lenguaje
SQL. Con ella, una pregunta como «qué títulos se llevó cada socio», que cruza las tres listas, se
arma juntando operaciones, sin escribir ninguna recursión nueva.

::: actividad Antes de empezar
Estos son los libros de la base del barrio, escritos como una tabla de papel:

| codigo | titulo | autor | anio | genero |
|---|---|---|---|---|
| 101 | El faro de arena | ferreyra | 1987 | novela |
| 102 | Cuentos del río Salado | ibarra | 1979 | cuentos |
| 103 | La casa de los jacarandás | ferreyra | 1995 | novela |
| 104 | Poemas para leer en el colectivo | soria | 2003 | poemas |
| 105 | Historia de un puerto | molina | 1968 | ensayo |
| 106 | Las islas de enfrente | quintana | 2011 | novela |
| 107 | Noches de laguna | ibarra | 1984 | cuentos |
| 108 | El jardín de los números | molina | 1999 | ensayo |

1. Para encontrar los libros de ibarra, ¿qué columna se mira? Si después solo interesan sus títulos,
   ¿qué columnas se tachan?
2. En la sección 8.1, el libro 101 es la lista `(101 "El faro de arena" ferreyra 1987 novela)`. ¿Qué
   tiene la tabla de papel que no tiene esa lista?
3. La tabla de préstamos tiene el código de cada libro, pero no su título. Con lápiz, ¿cómo se arma
   la tabla de los préstamos con el título de cada uno?

El ejemplo de la sección responde la segunda; la tercera es la operación que se llama reunir.
:::

## Tablas con esquema

Lo que tiene la tabla de papel, y no la lista del libro 101, es la primera línea: el nombre de cada
columna. Esa lista de nombres se llama el **esquema** de la tabla. Una tabla, en Scheme, es su
esquema seguido de sus filas, cada fila una lista de valores en el orden del esquema:

```scheme sin-ejecutar
((codigo titulo autor anio genero)
 (101 "El faro de arena" ferreyra 1987 novela)
 (102 "Cuentos del río Salado" ibarra 1979 cuentos)
 …)
```

Es la forma de la tabla del ejercicio 5-6-35, que también tiene el encabezado en la primera fila.
Como los registros de la sección 8.1, la tabla va detrás de una barrera: `crea-tabla` la construye
con un esquema y una lista de filas, y `tabla-esquema` y `tabla-filas` la desarman. Así, si mañana
la tabla guarda el esquema en otro lugar, solo cambian esas tres funciones.

Las dos vistas guardan la misma información, pero la esconden de distinta manera. En la de los
registros, la barrera esconde el lugar de cada campo: quien consulta usa `libro-autor` y no sabe que
el autor es el tercero. En la de las tablas, el lugar se averigua con el esquema, que viaja con la
tabla: una consulta pregunta por la columna `autor` por su nombre, y la misma consulta sirve para
cualquier tabla que tenga una columna con ese nombre.

## La biblioteca como tablas

El ejemplo trae las barreras de la sección 8.1, la base del barrio y `todos?` de la sección 5.4,
y pasa la base a tablas.

::: ejemplo 8-4-tablas-con-esquema la biblioteca como tablas con esquema
<small>Fuentes: HtDP2e-ej-403, DP-ej-funciones-como-relaciones. Basado en las bases con esquema de
*How to Design Programs* (con listas en lugar de estructuras, y los predicados de cada columna
aparte) y en las funciones como relaciones de *Drawing Programs*, con datos propios.</small>
:::

- **La barrera de una tabla.** `crea-tabla` es `cons`: el esquema delante, las filas detrás.
  `tabla-esquema` es `car` y `tabla-filas`, `cdr`. Los tres esquemas de la biblioteca son listas de
  símbolos, con un nombre por campo, en el orden de los constructores de la 8.1.
- **De los registros a la tabla.** `tabla-de-libros` recibe la lista de libros y arma una fila por
  libro con `map`. Cada fila se arma con los selectores, uno por columna, en el orden del esquema.
  Con la representación de la 8.1, la fila sale igual al registro; pero `tabla-de-libros` no lo sabe
  ni lo usa, porque la barrera de los libros no lo promete. Si la 8.1 cambiara el orden de los
  campos, la tabla seguiría saliendo bien. `tabla-de-socios` y `tabla-de-prestamos` son iguales;
  la sexta fila de los préstamos tiene `#f` en la columna `devolucion`, porque el libro 106 no
  volvió.
- **`posicion-de-columna`.** Busca un nombre en el esquema y devuelve su lugar, contando desde 0,
  como `list-ref` de la sección 1.3, o `#f` si no está. Es el molde «buscar» de la sección 3.2, con
  una diferencia: el lugar del resto se calcula antes de saber si sirve, y se le suma 1 si lo
  encontró. Con `'autor`:

  ```scheme sin-ejecutar
  (posicion-de-columna 'autor '(codigo titulo autor anio genero))
  (+ (posicion-de-columna 'autor '(titulo autor anio genero)) 1)
  (+ (+ (posicion-de-columna 'autor '(autor anio genero)) 1) 1)
  (+ (+ 0 1) 1)
  2
  ```

  La traza omite el `let` y el `if`, porque aquí el resto nunca da `#f`: cada renglón vale lo mismo
  que el anterior, y `autor` está en el tercer lugar, el 2 contando desde 0. Con `'editorial`, la búsqueda llega a la lista vacía, devuelve `#f`, y cada llamada de afuera ve
  `#f` y lo devuelve tal cual: sumarle 1 a `#f` sería un error. Por eso el `let` guarda el resultado
  del resto y el `if` pregunta por él antes de sumar.
- **`valor-en-columna`.** La celda de una fila en la columna de un nombre: la posición, con
  `posicion-de-columna`, y la celda, con `list-ref`. Recibe el nombre primero y la fila al final, y
  en el medio el esquema, que hace falta para saber dónde está la columna. Se supone que la columna
  existe: con un nombre que no está, `list-ref` recibe `#f` y es un error.
- **Un criterio por nombre de columna.** `columna-igual-a` es una fábrica de criterios, como las de
  la sección 8.3, pero el criterio que devuelve recibe dos argumentos, el esquema y la fila, porque
  una fila sola no dice cuál es cada columna. El mismo `(columna-igual-a 'numero 3)` sirve para la
  tabla de préstamos y para la de socios: en la primera fila de los préstamos el número es 1, y en
  la tercera de los socios, 3.
- **El tipo de cada columna.** *How to Design Programs* pone junto a cada nombre del esquema un
  predicado que dice qué valores admite la columna. Aquí el esquema queda solo con los nombres, y
  los predicados van en otra lista, `tipos-de-libros`, en el mismo orden. Así dos esquemas se pueden
  comparar con `equal?`, como pide la unión de tablas: un esquema que llevara procedimientos no se
  podría comparar. `celdas-validas?` recorre una fila y los predicados a la vez: si la fila se
  termina antes que los predicados, o al revés, la fila no tiene una celda por columna.
  `filas-validas?` le pregunta eso a cada fila con `todos?`. Las dos filas escritas a mano fallan
  por razones distintas: la primera tiene el autor y el título cambiados de lugar, y `string?`
  recibe el símbolo `ferreyra`; la segunda tiene cuatro celdas.
- **Una función que es una tabla.** `precio-de` es una función definida por extensión, escrita como
  una tabla de pares de la sección 3.9, y `valor-de` la aplica. `tabla-de-funcion` la convierte en
  una tabla de dos columnas, una fila por par, y `funcion-de-tabla` hace el camino de vuelta: la
  primera columna es la clave y la segunda, el valor.
- **Las filas de libros ya son una función.** Una fila de libros es una lista, y por lo tanto un
  par: su `car` es el código y su `cdr`, el resto de la fila. Entonces la lista de filas es, tal
  cual, una tabla de 3.9, y `valor-de` la aplica: al código 103 le corresponde el resto de su fila.
  Con los préstamos pasa algo distinto: el libro 101 salió dos veces, y `valor-de` devuelve solo el
  primer préstamo, `(1 10 24)`. El código no identifica una sola fila de préstamos: la relación de
  préstamos no es una función del código.

Para probar una variante: escribir `tipos-de-socios` y preguntar si la tabla de socios es válida; y
armar con `tabla-de-funcion` la tabla de una función propia, por ejemplo la de las alturas de la
sección 3.9, y volver con `funcion-de-tabla`.

## Funciones y relaciones

El último punto del ejemplo es la idea de *Drawing Programs*: una función definida por extensión es
una **relación**, una tabla de filas, y una tabla cuya primera columna no se repite es una función.
Las dos vistas se corresponden así:

| Función definida por extensión | Relación (tabla) |
|---|---|
| el nombre de la función, `precio-de` | el nombre de la tabla, `precios` |
| el parámetro (el dominio) | la columna **clave**, `producto` |
| el valor (el codominio) | las otras columnas, `precio` |
| un par `(yerba . 2400)` | una fila `(yerba 2400)` |
| aplicar: `(valor-de 'yerba precio-de 'sin-precio)` | elegir la fila de `yerba` y quedarse con la columna `precio` |
| una clave que no está da el valor por omisión | una clave que no está no tiene fila |

La sección 3.9 ya dice que una relación es una función cuando ningún primer elemento se repite. La
tabla de libros lo cumple con el código, que por eso es su clave; la de préstamos no lo cumple con
el código, ni con el número de socio. En una base de datos, la clave de una tabla es justamente lo
que permite verla como una función.

## Cuatro operaciones sobre tablas

Las operaciones del álgebra reciben tablas y devuelven tablas. Cada una se ve mejor con una tabla
antes y otra después.

**Seleccionar** elige filas: devuelve la tabla con el mismo esquema y solo las filas que cumplen un
criterio. Con el criterio `(columna-igual-a 'autor 'ibarra)`, de los ocho libros quedan dos:

| codigo | titulo | autor | anio | genero |
|---|---|---|---|---|
| 102 | Cuentos del río Salado | ibarra | 1979 | cuentos |
| 107 | Noches de laguna | ibarra | 1984 | cuentos |

**Proyectar** elige columnas: devuelve la tabla con solo algunas columnas, en el orden en que están
en la tabla, y una fila por cada fila. Proyectada a `titulo` y `anio`, la tabla anterior queda así:

| titulo | anio |
|---|---|
| Cuentos del río Salado | 1979 |
| Noches de laguna | 1984 |

Una proyección puede dejar filas repetidas: proyectada a `autor`, la tabla de los ocho libros tiene
ocho filas, y `ferreyra`, `ibarra` y `molina` aparecen dos veces cada uno. La proyección del curso
las deja, como el `SELECT` de SQL; el álgebra de los libros de bases de datos, que trata a una tabla
como un conjunto de filas, las quita.

**Unir** junta dos tablas del mismo esquema: devuelve la tabla con las filas que están en alguna de
las dos, cada una una sola vez, como la unión de conjuntos de la sección 3.8. Las novelas del barrio
(101, 103 y 106) unidas con los libros de ferreyra (101 y 103) son tres filas, no cinco:

| codigo | titulo | autor | anio | genero |
|---|---|---|---|---|
| 101 | El faro de arena | ferreyra | 1987 | novela |
| 103 | La casa de los jacarandás | ferreyra | 1995 | novela |
| 106 | Las islas de enfrente | quintana | 2011 | novela |

Como en la sección 3.8, el orden de las filas no importa: dos tablas con el mismo esquema y las
mismas filas en otro orden son la misma tabla. Dos tablas con las mismas columnas en otro orden no
tienen el mismo esquema, y no se unen.

**Reunir** cruza dos tablas que tienen una columna con el mismo nombre: por cada fila de la primera
y cada fila de la segunda que tienen el mismo valor en esa columna, una fila nueva con las dos
pegadas, sin repetir la columna común. Es lo que pide la tercera pregunta de la actividad. Los
préstamos abiertos del barrio son estos:

| codigo | numero | salida | devolucion |
|---|---|---|---|
| 106 | 3 | 41 | #f |
| 104 | 1 | 52 | #f |
| 102 | 2 | 60 | #f |

Reunidos con la tabla de libros por la columna `codigo`, cada préstamo encuentra su libro, y la
tabla nueva tiene las cuatro columnas de los préstamos y las otras cuatro de los libros:

| codigo | numero | salida | devolucion | titulo | autor | anio | genero |
|---|---|---|---|---|---|---|---|
| 106 | 3 | 41 | #f | Las islas de enfrente | quintana | 2011 | novela |
| 104 | 1 | 52 | #f | Poemas para leer en el colectivo | soria | 2003 | poemas |
| 102 | 2 | 60 | #f | Cuentos del río Salado | ibarra | 1979 | cuentos |

Si un valor aparece en varias filas de las dos tablas, la reunión arma todas las combinaciones: un
libro con tres préstamos da tres filas. Y una fila que no coincide con ninguna de la otra tabla no
aparece en el resultado: en esta reunión solo están los tres libros con un préstamo abierto, y en la
reunión con todos los préstamos tampoco estaría el libro 108, que nunca salió.

## Las consultas de la 8.3 y las operaciones de la 8.4

La sección 8.3 tiene dos funciones de nombre parecido, `seleccion` y `proyeccion`. Las de esta
etapa se llaman `seleccion-de-filas` y `proyeccion-de-columnas`, para no confundirlas, y hacen la
misma clase de trabajo sobre otra representación:

| | 8.3: listas de registros | 8.4: tablas con esquema |
|---|---|---|
| Elegir filas | `(seleccion criterio)` devuelve la función que filtra una lista | `(seleccion-de-filas criterio tabla)` devuelve una tabla con el mismo esquema |
| El criterio | recibe un registro y usa los selectores | recibe el esquema y la fila, y usa los nombres de las columnas |
| Elegir columnas | `(proyeccion selector)` devuelve la función que da la lista de los valores de **una** columna | `(proyeccion-de-columnas nombres tabla)` devuelve una tabla con **las** columnas nombradas |
| Unir y reunir | no hay | dos tablas dan una tabla |

La diferencia de fondo está en la tercera fila. La proyección de la 8.3 devuelve una lista de
títulos, que ya no son registros: a esa lista no se le puede pedir otra consulta del mismo tipo. La
de la 8.4 devuelve otra tabla, con su esquema, y a esa tabla se le puede aplicar cualquiera de las
cuatro operaciones. Las de la 8.3 son fábricas, que reciben el criterio y devuelven la función que
espera la lista; las de la 8.4 reciben la tabla en la misma llamada. Si hiciera falta una fábrica,
`(seccion-izquierda seleccion-de-filas criterio)`, de la sección 5.3, es la función que espera la
tabla.

## Qué títulos se llevó cada socio

Con las cuatro operaciones, una pregunta que cruza las tres listas se arma como una expresión, de
adentro hacia afuera. La tabla de socios reunida con la de préstamos por `numero` agrega a cada
préstamo el nombre y el barrio de su socio. Esa tabla, reunida con la de libros por `codigo`, le
agrega el título. La proyección a `nombre` y `titulo` deja la respuesta. El dibujo es el árbol de la
expresión, con las tablas en las hojas:

```mermaid
flowchart BT
    socios[("socios")] --> r1["reunir por numero"]
    prestamos[("préstamos")] --> r1
    r1 --> r2["reunir por codigo"]
    libros[("libros")] --> r2
    r2 --> p["proyectar nombre y titulo"]
    p --> respuesta(["una fila por préstamo"])
```

La tabla del medio, la de las dos reuniones, tiene diez columnas: todo lo que se sabe de cada
préstamo. Es la que más preguntas responde: proyectada da los títulos de cada socio, y seleccionada
por barrio, los préstamos de un barrio. Una proyección suya puede repetir filas; unida con la tabla
vacía de su mismo esquema, las pierde.

::: warning Un socio sin préstamos no aparece
La reunión solo deja los pares que coinciden. Un socio sin préstamos, como Diego Funes en la base
del barrio, no aparece en ninguna fila de la tabla de las dos reuniones, y por eso tampoco en
`titulos-por-socio`: la tabla responde «qué títulos se llevó cada socio que se llevó alguno», no
«qué títulos tiene cada socio». Para listar a todos los socios, con o sin préstamos, hace falta otra
operación (en SQL, la reunión externa, `LEFT JOIN`), que esta sección no define.
:::

::: haskell
La sección 5.4 presenta las listas por comprensión. Con registros de Haskell, una comprensión se lee
como una consulta: cada generador `<-` recorre una tabla, cada condición elige filas, y la expresión
de delante proyecta. Una comprensión con varios generadores y una condición que los relaciona es
una reunión.

```haskell
data Libro    = Libro    { codigo :: Int, titulo :: String, autor :: String,
                           anio :: Int, genero :: String }
data Socio    = Socio    { numero :: Int, nombre :: String, barrio :: String }
data Prestamo = Prestamo { libroPrestado :: Int, socioLector :: Int,
                           salida :: Int, devolucion :: Maybe Int }

-- Seleccionar y proyectar: los títulos de un autor.
titulosDe :: String -> [Libro] -> [String]
titulosDe a libros = [titulo l | l <- libros, autor l == a]

-- Reunir dos veces y proyectar: los títulos de cada socio.
titulosPorSocio :: [Socio] -> [Prestamo] -> [Libro] -> [(String, String)]
titulosPorSocio socios prestamos libros =
  [ (nombre s, titulo l)
  | s <- socios, p <- prestamos, numero s == socioLector p
  , l <- libros, codigo l == libroPrestado p ]
```

Los nombres de campo de un registro de Haskell son funciones, y dos registros no pueden usar el
mismo; por eso el préstamo tiene `libroPrestado` y `socioLector`. La devolución, `#f` mientras el
libro no vuelve, es un `Maybe Int`: `Nothing` o `Just` un día. En ML, el registro es
`{codigo : int, titulo : string, …}` y la consulta se escribe con `List.filter` y `List.map`.

La comprensión de `titulosPorSocio` tiene la forma de una consulta de SQL, el lenguaje de las bases
de datos relacionales: la expresión de delante es el `SELECT`, los generadores son el `FROM` y las
condiciones, el `WHERE`.

```sql
SELECT nombre, titulo
FROM socios, prestamos, libros
WHERE socios.numero = prestamos.numero AND prestamos.codigo = libros.codigo
```
:::

## La cuarta etapa

La etapa tiene dos partes. La primera escribe las tres operaciones que trabajan sobre una tabla, o
sobre dos del mismo esquema; la segunda, la reunión, y con ella la pregunta de los títulos de cada
socio. Los dos bloques traen las barreras, las dos bases, `filtrar` y `todos?` de la sección 5.4,
`plegar-derecha` de la 5.6, `pertenece?` de la 3.2 y las funciones del ejemplo; el segundo trae
también la solución del primero. Los errores son valores, como en la sección 8.1: un símbolo en
lugar de una tabla. **Verificar** prueba cada función con las tres bases, incluida la que no se ve.
Donde el enunciado deja libre el orden de las filas, compara las filas como conjuntos: el esquema
tiene que ser el mismo, en el mismo orden, y las filas, las mismas, en cualquier orden.

::: ejercicio 8-4-01 Seleccionar, proyectar y unir
★ **(2)** Escribir tres operaciones sobre tablas:

- `seleccion-de-filas`, que recibe un criterio de fila (que recibe el esquema y la fila, como los
  de `columna-igual-a`) y una tabla, y devuelve la tabla con el mismo esquema y solo las filas que
  cumplen el criterio, en su orden;
- `proyeccion-de-columnas`, que recibe una lista de nombres de columna y una tabla, y devuelve la
  tabla con solo esas columnas, en el orden en que están en la tabla, y una fila por cada fila de la
  tabla, aunque queden repetidas; si algún nombre no es una columna de la tabla, devuelve el
  símbolo `columna-inexistente`;
- `union-de-tablas`, que recibe dos tablas y, si tienen el mismo esquema (las mismas columnas, en el
  mismo orden), devuelve la tabla con ese esquema y cada fila que está en alguna de las dos, una sola
  vez, en cualquier orden; si no, el símbolo `esquemas-distintos`.

En la base del barrio, la selección de los libros de ibarra da los libros 102 y 107, y la proyección
de la tabla de libros a `(genero codigo)` es la tabla de esquema `(codigo genero)`, el orden de la
tabla. La unión de la proyección a `(autor)` con la tabla vacía `(crea-tabla '(autor) '())` da cada
autor una sola vez: ferreyra, ibarra, soria, molina y quintana, en cualquier orden.

<small>Fuentes: HtDP2e-ej-408, HtDP2e-ej-405, HtDP2e-ej-410. Basado en la selección, la proyección
y la unión de bases con esquema de *How to Design Programs*, con listas en lugar de estructuras,
errores como símbolos y datos propios; véase 5-6-35.</small>
:::

[Solución del ejercicio 8-4-01](./soluciones-8-4.md#ejercicio-8-4-01)

::: ejercicio 8-4-02 Reunir dos tablas
★ **(3)** Escribir:

- `reunion`, que recibe el nombre de una columna y dos tablas que la tienen, y devuelve una tabla.
  Su esquema es el de la primera seguido del de la segunda sin esa columna. Tiene una fila por cada
  par de filas, una de cada tabla, con el mismo valor en esa columna: la fila de la primera seguida
  de la fila de la segunda sin esa celda. Las filas van en cualquier orden. Si a alguna de las dos
  tablas le falta la columna, devuelve el símbolo `columna-inexistente`. Se supone que las dos
  tablas no comparten ningún otro nombre de columna;
- `prestamos-completos`, que recibe una base y devuelve la tabla de sus socios reunida con la de sus
  préstamos por `numero`, y ese resultado reunido con la de sus libros por `codigo`: una fila por
  préstamo, con el esquema `(numero nombre barrio codigo salida devolucion titulo autor anio
  genero)`;
- `titulos-por-socio`, que recibe una base y devuelve la tabla `(nombre titulo)` con el nombre del
  socio y el título del libro de cada préstamo, abierto o no (un socio sin préstamos no aparece);
- `titulos-leidos-en`, que recibe un barrio y una base, y devuelve la tabla `(titulo)` con los títulos
  que se llevaron alguna vez los socios de ese barrio, cada uno una sola vez.

En la base del barrio, `titulos-por-socio` tiene diez filas, una por préstamo, y entre ellas
`("Ana Lucero" "El faro de arena")`; los títulos leídos en candioti son los cuatro que se llevó Ana
Lucero, porque Diego Funes, el otro socio de candioti, no tiene préstamos. Con las tablas
`((clave x) (1 a) (2 b) (1 c))` y `((y clave) (p 1) (q 3) (r 1))`, la reunión por `clave` tiene
cuatro filas, todas las combinaciones de la clave 1: `(1 a p)`, `(1 a r)`, `(1 c p)` y `(1 c r)`.

<small>Fuentes: HtDP2e-ej-411. Basado en la reunión de dos bases de *How to Design Programs*, que
traduce la última columna de la primera con la segunda; aquí, generalizada a una columna común
cualquiera, con datos propios.</small>
:::

[Solución del ejercicio 8-4-02](./soluciones-8-4.md#ejercicio-8-4-02)

## Lo que viene

La práctica sigue con las tablas. Un ejercicio saca de la recursión un cálculo que la proyección
repite en cada fila, y cuenta cuántas veces lo hace cada versión. Otro reordena las columnas de una
tabla, y decide qué hacer cuando la lista de nombres no las nombra todas. Uno más modela con tablas
un problema de *Drawing Programs*, los talles de la ropa, y arma con una reunión la factura de una
compra. El último clasifica afirmaciones sobre funciones, relaciones y las dos maneras de ver una
base de datos.

La sección 8.5 resume las tablas y las listas de registros: agrupa los préstamos por socio o por
género, cuenta por grupo y arma un ranking.

Ejercicios de esta sección: [Práctica 8.4](./practica-8-4.md).
