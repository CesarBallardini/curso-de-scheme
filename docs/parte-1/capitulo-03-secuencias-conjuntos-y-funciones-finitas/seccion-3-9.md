---
prev:
  text: "3.8 Conjuntos finitos"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-8
next:
  text: "3.10 Cuánto cuesta un proceso"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-10
---

# 3.9 Funciones finitas

La altura de cada alumno de un curso, el código de área de cada ciudad, el precio de cada producto de
un almacén: son **tablas** de dos columnas. A cada clave de la primera columna le corresponde un solo
valor en la segunda. Eso es una función, aunque no tenga fórmula: está dada por la lista de sus
valores, y como tiene una cantidad finita de claves, es una **función finita**. La matemática define
toda función así, como un conjunto de pares en el que ningún primer elemento se repite; la sección 3.8
ya sabe representar conjuntos con listas. Esta sección representa las tablas con las **listas de
asociación** que presentó la sección 1.6, y escribe sus operaciones: buscar el valor de una clave,
extender, quitar y sobrescribir. Después las usa para contar frecuencias, para estudiar las relaciones,
y para describir una máquina con una tabla: un autómata.

## Una tabla como lista de pares

Una **lista de asociación** es una lista de pares `(clave . valor)`. La tabla de alturas, en
centímetros, se escribe `((ana . 162) (bruno . 175) (carla . 158))`, y se dibuja así: cada par de la
lista principal señala, con su `car`, un par de la tabla, que tiene la clave en el `car` y el valor en
el `cdr`.

```dot cajas
digraph {
  { rank=same; t1 t2 t3 }
  { rank=same; p1 p2 p3 }
  alturas [shape=plaintext, label="alturas"]
  t1 [label="<car> |<cdr> "]
  t2 [label="<car> |<cdr> "]
  t3 [label="<car> |<cdr> ⏚"]
  p1 [label="<car> |<cdr> 162"]
  p2 [label="<car> |<cdr> 175"]
  p3 [label="<car> |<cdr> 158"]
  ana [shape=plaintext, label="ana"]
  bruno [shape=plaintext, label="bruno"]
  carla [shape=plaintext, label="carla"]
  alturas -> t1 [dir=forward]
  t1:cdr:c -> t2
  t2:cdr:c -> t3
  t1:car:c -> p1
  t2:car:c -> p2
  t3:car:c -> p3
  p1:car:c -> ana
  p2:car:c -> bruno
  p3:car:c -> carla
}
```

::: ejemplo 3-9-asociacion buscar en una tabla, con un valor por omisión y con assoc
<small>Fuentes: ML-3.20, ML-4-ej10, HtDP2e-ej-206, HtDP2e-ej-369, L11-ej3, L11-ej4,
CS3-fa91-mt1-P3a, COMP210-S03-HW3-2, TFP-ej-primero-total, RFSE-ej-assoc, DP-Q2.3-3, DP-Q4.1-11,
DP-Q4.1-13.</small>
:::

- **Aplicar la tabla es buscar.** `valor-de` es el molde «buscar» de la sección 3.2 con otra
  respuesta: no devuelve el par encontrado sino su `cdr`, el valor. Tiene tres casos: la tabla vacía,
  un primer par cuya clave es la buscada, y un primer par con otra clave, que manda la búsqueda al
  resto. Compara las claves con `equal?`, como `pertenece?`, así que sirven símbolos, números,
  cadenas y listas.
- **La traza, sobre el dibujo.** `(valor-de 'carla alturas 0)` sigue la flecha del `cdr` dos veces:
  el primer par es de Ana, el siguiente de Bruno, y el tercero es el de Carla. Su `cdr`, 158, es la
  respuesta. Cada renglón de la traza del archivo vale lo mismo.
- **Un valor por omisión.** Si la clave no está, `valor-de` no da un error: devuelve su tercer
  argumento. Así es una función **total**, con un valor para cualquier clave, y quien la llama
  decide qué significa «no está»: 0 para una cuenta, `'sin-dato` para un mes que no existe.
- **Una tabla es un arreglo.** Con los números del 1 al 4 como claves, `dias-del-mes` funciona como
  un arreglo de cuatro casillas: la casilla 4 vale 30. Cualquier dato que `equal?` pueda comparar
  sirve de índice.
- **Un valor que es una lista.** El par `("Parana" . (9 15))` se escribe `("Parana" 9 15)`: un par
  cuyo `cdr` es una lista se escribe como una lista más larga (sección 1.3). La tabla de horarios
  asocia a cada ciudad la lista de sus horarios, y su `cdr` es esa lista.
- **Las primitivas devuelven el par.** `assq`, `assv` y `assoc` buscan igual, comparando con `eq?`,
  `eqv?` y `equal?`, pero devuelven el **par** entero, o `#f`. Con valores que pueden ser `#f`, la
  diferencia importa: en la tabla `asistio`, `valor-de` responde `#f` para Bruno, que faltó, y para
  Darío, que no está en la lista. `assq` los distingue: `(bruno . #f)` es un par, y por lo tanto
  verdadero para `if`; `#f` es la falta.
- **Con `cond` y `=>`.** `valor-de-con-assoc` es la versión corta: `assoc` busca, y si encuentra, la
  flecha pasa el par a `cdr`, como en `codigo-de-area` de la sección 1.6.
- **Un registro como tabla.** Una altura también se puede escribir como una tabla de unidades,
  `((metros . 1) (centimetros . 62))`. `en-centimetros` busca cada parte por su nombre, así que el
  orden de los pares no importa.

La lista de registros de la sección 3.2, la base de alumnos buscada por legajo, es una tabla con otra
forma: cada registro tiene la clave en su primer campo. `assoc` busca también ahí, porque el `car`
de cada registro es su legajo: `(assoc 1203 base)` devuelve el registro entero.

En las firmas, `(tabla-de c v)` es una lista de pares `(clave . valor)`, con claves de tipo `c` y
valores de tipo `v`. Si una clave aparece en dos pares, vale el primero.

::: haskell
En Haskell, una lista de asociación es una lista de tuplas, y la búsqueda está en la biblioteca:
`lookup`. Su resultado no puede ser «el valor o `False`», porque una función devuelve siempre valores
de un mismo tipo. Devuelve un `Maybe`, como `primerMayor` en la sección 3.2:

```haskell
lookup :: Eq a => a -> [(a, b)] -> Maybe b
lookup _ [] = Nothing
lookup x ((k, v) : resto)
  | x == k    = Just v
  | otherwise = lookup x resto

alturas :: [(String, Int)]
alturas = [("ana", 162), ("bruno", 175), ("carla", 158)]

valorDe :: Eq a => a -> [(a, b)] -> b -> b
valorDe x tabla porOmision =
  case lookup x tabla of
    Nothing -> porOmision
    Just v  -> v
```

`Maybe` resuelve el problema de la tabla `asistio` sin envolver el par: `lookup "bruno" asistio` vale
`Just False`, y `lookup "dario" asistio`, `Nothing`. El tipo obliga a tratar los dos casos antes de
usar el valor; en Scheme, nada impide tomar el `cdr` de un `#f`, que es un error. En ML, la misma idea
se llama `option`, con `NONE` y `SOME v`.
:::

Para probar una variante: agregar a `alturas` un alumno con la misma clave que otro, adelante, y
predecir qué devuelven `valor-de` y `assq`; escribir `tiene-clave?`, que dice si una clave está en una
tabla, con `assoc`.

## Extender, quitar y sobrescribir

Una tabla cambia: se agrega un alumno, alguien cambia de apodo. En la Parte I nada se modifica, así que
cada operación devuelve una **tabla nueva**, y la vieja sigue disponible tal como estaba.

::: ejemplo 3-9-actualizar las operaciones de una tabla, sin destruir la vieja
<small>Fuentes: ML-4-ej8, L11-ej5, CS017-F17-HW4-4.</small>
:::

- **La vacía y extender.** `tabla-vacia` es `'()`, y `extendida` pone un par adelante: es `cons`,
  sin preguntar nada. `apodos` se arma con tres extensiones.
- **Extender tapa.** Si la clave ya estaba, el par nuevo queda adelante del viejo, y la búsqueda se
  detiene en él: en `apodos-nuevos`, Bruno es «bruni». El par viejo sigue en la lista, **tapado**.
- **La tabla vieja no cambia.** `apodos` sigue diciendo «beto». Es más: `apodos-nuevos` no copia
  `apodos`, la usa entera como su cola. `eq?` lo confirma, porque los dos son el mismo par. Es la cola
  compartida de la sección 3.2:

  ```dot cajas
  digraph {
    { rank=same; n1 v1 v2 v3 }
    nuevos [shape=plaintext, label="apodos-nuevos"]
    viejos [shape=plaintext, label="apodos"]
    n1 [label="<car> |<cdr> "]
    v1 [label="<car> |<cdr> "]
    v2 [label="<car> |<cdr> "]
    v3 [label="<car> |<cdr> ⏚"]
    bruni [shape=plaintext, label="(bruno . bruni)"]
    ana [shape=plaintext, label="(ana . anita)"]
    beto [shape=plaintext, label="(bruno . beto)"]
    caro [shape=plaintext, label="(carla . caro)"]
    nuevos -> n1 [dir=forward]
    viejos -> v1 [dir=forward]
    n1:cdr:c -> v1
    v1:cdr:c -> v2
    v2:cdr:c -> v3
    n1:car:c -> bruni
    v1:car:c -> ana
    v2:car:c -> beto
    v3:car:c -> caro
  }
  ```

  Extender cuesta un `cons`, por grande que sea la tabla.
- **Quitar una clave.** `sin-clave` copia los pares hasta encontrar el primero de la clave, y lo
  saltea: el resto queda como estaba, compartido. Si la clave no está, devuelve una tabla igual. Quitar
  lo que se acaba de extender da la tabla de antes, con el par tapado otra vez a la vista: Bruno vuelve
  a ser «beto».
- **Sobrescribir.** `sobrescrita` no tapa: reemplaza el par de la clave **en su lugar**, y si la clave
  no está, agrega el par al final, que es el caso base de la recursión. Una tabla armada así nunca
  tiene dos pares de la misma clave.
- **Dos listas, una función.** `sobrescrita-adelante` hace lo mismo de otra manera: quita el par viejo
  y extiende. El nuevo queda adelante, y la lista es otra; pero cada clave tiene el mismo valor en las
  dos. Como función, son la misma tabla, igual que dos listas con los mismos elementos son el mismo
  conjunto en la sección 3.8.
- **El dominio.** Las claves de una tabla son el `car` de cada par: `dominio` es
  `primeros-de-cada-una`, de la sección 3.5. En una tabla sin pares tapados, el dominio es un
  conjunto. Con un par tapado, una clave aparece dos veces, y para volverlo conjunto hace falta
  `sin-repetidos`, del ejercicio 3-8-01.

Las operaciones cumplen reglas que se pueden comprobar con `probar`, como las leyes de los conjuntos
de la sección 3.8. Dos de ellas:

| Regla | Qué dice |
|---|---|
| `(valor-de k (extendida k v t) d)` es `v` | lo que se acaba de poner es lo que se encuentra |
| `(valor-de j (extendida k v t) d)` es `(valor-de j t d)` si `j` no es `k` | extender una clave no cambia las otras |

Para probar una variante: predecir `(dominio (sin-clave 'ana apodos-nuevos))`; escribir la tabla de
precios de un almacén con tres productos y subir uno de precio con `sobrescrita`.

## Una base de hechos

Una tabla puede tener una clave de dos partes. En una **base de hechos**, cada dato es una terna
`(objeto atributo valor)`: `(marte lunas 2)` dice que Marte tiene dos lunas. La clave es el par
objeto–atributo: Marte puede tener otros atributos, y otros planetas pueden tener lunas.

::: ejercicio 3-9-01 Una base de ternas
★ **(2)** Escribir `valor-de-atributo`, que da el valor de un atributo de un objeto en una base de
ternas, o `#f` si la base no tiene esa terna; `sin-terna`, la base sin las ternas de un objeto y un
atributo; y `base-con-valor`, que devuelve una base nueva con la terna `(objeto atributo valor)`
adelante, sin la terna vieja de ese objeto y ese atributo si la había. El constructor `terna` y los
selectores `terna-objeto`, `terna-atributo` y `terna-valor` ya están escritos.

<small>Fuentes: FRSF-guia2-ej31, ST98-PS4-T3, COMP210-S03-HW4-2, MIC-ej-cadenas.</small>
:::

::: predecir 3-9-01 Una base de ternas
Antes de las ternas, una secuencia de operaciones sobre una tabla de precios, con las funciones del
ejemplo anterior. Predecir el valor de cada fila: ¿qué tablas cambian?
:::

[Solución del ejercicio 3-9-01](./soluciones-3-9.md#ejercicio-3-9-01)

## Tablas de frecuencias

Cuántas veces aparece cada palabra en un texto, cada nota en un curso, cada letra en un mensaje: la
respuesta es una tabla `((palabra . veces) …)`.

::: ejemplo 3-9-frecuencias contar las apariciones de cada elemento
<small>Fuentes: ML-4-ej9, CHI-T11-1, UA06-C4-E4, FA02-P1-9, PY-fa17-lab13.tally, TSPL-3.6.2,
C211-24-ps7a.</small>
:::

- **Anotar una aparición.** `anotada` devuelve la tabla con una aparición más de `x`: busca su cuenta
  con `valor-de`, con 0 por omisión, y la sobrescribe sumándole uno. Gracias al valor por omisión, una
  palabra nueva no es un caso aparte: su cuenta era 0, y queda en 1.
- **El método de diferencias.** `frecuencias` sigue la plantilla de la lista con una pregunta: si ya
  se tienen las frecuencias del resto, ¿qué **diferencia** hace el primero? Una aparición más de esa
  palabra. Por eso el caso recursivo anota el primero en la tabla del resto.
- **La traza.** En `(frecuencias '(a b a))`, la tabla se arma desde el final: la del último elemento
  es `((a . 1))`; anotar `b` la agrega al final, y anotar la primera `a` sube su cuenta a 2. Cada
  renglón vale `((a . 2) (b . 1))`.
- **El orden de la tabla.** Como la tabla se arma desde el final, las palabras quedan en un orden
  raro: en la del cuento, `deja`, la última palabra, va primera. Para una tabla, el orden no importa;
  para leerla, sí. `sort`, de la biblioteca del curso, la ordena con la comparación que recibe:
  `palabra-anterior?`, que es `palabra<?` de la sección 3.8 aplicada al `car` de cada par.
- **De la más frecuente a la menos.** `antes-por-cuenta?` pone primero la cuenta mayor y, entre dos de
  igual cuenta, la palabra anterior en el diccionario. Sin ese desempate, el orden de las palabras que
  aparecen una vez dependería de cómo trabaja `sort` por dentro.
- **Cualquier dato.** Como `valor-de` compara con `equal?`, la misma función cuenta las notas de un
  curso y las letras de `"banana"`, como caracteres.
- **Otra manera.** `frecuencias-por-conteo` primero calcula los elementos distintos, con
  `sin-repetidos` del ejercicio 3-8-01, y después cuenta las apariciones de cada uno, con
  `apariciones` de la sección 3.4. La tabla sale en el orden de la primera aparición.

`codificada`, de la sección 3.5, también contaba, pero solo los repetidos **consecutivos**:
`(codificada '(a b a))` es `((1 a) (1 b) (1 a))`, con dos corridas de `a`. Con la lista ordenada, las
palabras iguales quedan juntas, y las corridas son las frecuencias.

¿Cuál de las dos versiones trabaja menos? `frecuencias` busca cada palabra en la tabla, que tiene a lo
sumo una entrada por palabra distinta; `frecuencias-por-conteo` recorre el texto entero una vez por
cada palabra distinta, y antes recorre el texto para quitar los repetidos. La conjetura es que, con un
texto largo y muchas palabras distintas, las dos hacen del orden de (palabras del texto) × (palabras
distintas) comparaciones. La sección 3.10 las cuenta.

Para probar una variante: contar las letras de una frase con `string->list`; escribir
`la-mas-frecuente`, el primer par de la tabla ordenada con `antes-por-cuenta?`.

## Relaciones y funciones

Una **relación** entre dos conjuntos es un conjunto de pares: «vive en», «es hermano de». Una función
finita es una relación especial, y la diferencia se puede preguntar con las funciones de la sección
3.8.

::: ejemplo 3-9-relaciones relación, función, inversa e inyectiva
<small>Fuentes: TLS-rel, TLS-fun?, TLS-revrel, TLS-fullfun? (*The Little Schemer*, cap. 7),
DP-ej-funciones-como-tablas, DP-ej-talles.</small>
:::

- **Una relación.** `relacion?` pide dos cosas: que cada elemento sea un par, y que la lista sea un
  conjunto, con `conjunto?` de la sección 3.8. `(ana bruno)` no es una relación, porque sus elementos
  no son pares; `((ana . rosario) (ana . rosario))` tampoco, porque repite un par.
- **Una función.** Una relación es una función cuando ningún primer elemento se repite: a cada uno le
  corresponde un solo segundo. `funcion?` toma los primeros con `primeros-de-cada-una`, de la sección
  3.5, que sirve con pares porque solo pide el `car`, y pregunta si son un conjunto. `vive-en` es una
  función: cada persona vive en un solo lugar. `hermano-de` no: Ana tiene dos hermanos.
- **La inversa.** `inversa` da vuelta cada par. La primera versión lo hace en una sola expresión, con
  `cdr` y `car` mezclados en el `cons`; la segunda lo delega en `par-invertido`, y la recursión queda
  igual a la de cualquier molde «transformar». La inversa de una función no siempre es una función: la
  de `vive-en` asocia Rosario con Ana y con Carla.
- **Inyectiva.** Una función es **inyectiva** cuando tampoco se repite ningún segundo: dos claves
  distintas nunca tienen el mismo valor. `legajo-de` lo es, porque cada alumno tiene su propio legajo;
  `vive-en` no. `inyectiva-por-inversa?` lo pregunta de otra manera: una función es inyectiva cuando su
  inversa también es una función. Las dos versiones dan lo mismo; la segunda dice por qué importa: una
  tabla inyectiva se puede consultar al revés, del legajo al alumno.

Una tabla puede describir una relación entera, con un par por cada caso verdadero, o solo unos pocos
casos y un valor por omisión para todos los demás. «Está casada con» se escribe con los pocos pares de
quienes lo están, y `valor-de` con `#f` por omisión responde por el resto. Lo mismo hace una tabla de
talles: unos pocos rangos de medidas, cada uno con su talle.

Para probar una variante: predecir `(funcion? (inversa legajo-de))` e `(inyectiva? '())`; escribir
`imagen-de`, la lista de todos los segundos de los pares de un elemento en una relación (los hermanos
de Ana).

## Un autómata como tabla

La puerta automática de la sección 1.6 era un **autómata**: un estado, unas entradas, y una regla que
da el estado siguiente. La regla era un `cond`. Pero la regla es una función finita de pares
`(estado entrada)` a estados, y se puede escribir como una tabla: la **tabla de transiciones**.

```dot
digraph {
  rankdir=LR
  node [shape=circle]
  inicio [shape=point]
  e1 [label="1"]
  e2 [label="2"]
  e3 [label="3", shape=doublecircle]
  inicio -> e1
  e1 -> e2 [label="j"]
  e2 -> e3 [label="a"]
  e3 -> e2 [label="j"]
}
```

El dibujo es el autómata de la risa escrita: empieza en el estado 1, cada flecha es una transición con
su letra, y el doble círculo marca el estado en que la palabra puede terminar. «ja», «jaja» y
«jajaja» llegan al 3.

::: ejemplo 3-9-automata la tabla de transiciones y la lectura de una palabra
<small>Fuentes: HtDP2e-mp-12.8, HtDP2e-ej-226, HtDP2e-ej-227, HtDP2e-ej-228, 61A-MT2-2.P6a,
61A-MT2-2.P6b, RFSE-ej-diagramas-de-flujo.</small>
:::

- **Claves que son listas.** En la tabla `risa`, cada clave es una lista de dos elementos, el estado y
  la letra: `((1 #\j) . 2)` dice que desde el 1, con una `j`, se pasa al 2. `valor-de` compara con
  `equal?`, que compara listas elemento por elemento, como pide esta clave; `assq` no serviría, porque
  dos listas iguales armadas por separado no son el mismo par.
- **La transición que falta.** Desde el 2, una `j` no tiene flecha. `estado-siguiente` responde 0, el
  valor por omisión: un estado del que no se sale y que no es final, que el dibujo no muestra. Desde el
  0, toda entrada da 0, porque la tabla no tiene ninguna clave con el 0.
- **Leer una palabra.** `estado-final` aplica una transición por cada entrada, y le pasa el estado
  nuevo a la llamada siguiente, como el acumulador de la sección 3.7 o la semilla de `aleatorio`. La
  llamada está en posición de cola: es un proceso iterativo. Con la lista vacía, el estado es el
  inicial.
- **La traza.** `(estado-final 1 '(#\j #\a) risa)` pasa por `(estado-final 2 '(#\a) risa)` y
  `(estado-final 3 '() risa)`, que vale 3. `string->list` convierte una cadena en la lista de sus
  caracteres.
- **Reconocer.** `risa?` pregunta si el estado final es el 3. Con «jaaj», el autómata cae al 0 en la
  segunda `a`, y ahí se queda.
- **Una tabla de otro autómata.** `estado-final` no sabe nada de risas: recibe la tabla. Con la tabla
  `interruptor`, de dos estados que alternan con cada pulsación, la misma función dice que tres
  pulsaciones dejan encendida una luz apagada. Los estados son símbolos, y se comparan con `equal?`,
  como las letras.

Un autómata también se puede escribir sin tabla, con una función por estado: `estado-1`, `estado-2` y
`estado-3`, que se llaman entre sí según la letra que leen, como `en-posiciones-impares` y
`en-posiciones-pares` en la sección 3.6. Todo diagrama de flujo se puede traducir así. La tabla tiene
una ventaja: es un dato, y la misma `estado-final` lee cualquier autómata. Con una tabla también se
puede revisar que un número romano esté bien escrito, el problema que dejó pendiente el ejercicio
3-7-31: la práctica lo resuelve en el ejercicio 3-9-42.

Para probar una variante: cambiar la tabla `risa` para que acepte también «je», «jeje» y las mezclas
como «jaje»; escribir `luz-encendida?`, que dice si una cantidad de pulsaciones, dada como lista,
deja encendida la luz.

## Lo que viene

La práctica tiene tablas de todo tipo: atributos y valores, la lluvia de cada mes, los votos de una
elección, una libreta de teléfonos, una tabla de posiciones, una matriz con casi todos sus elementos
en cero, y una base de ventas. También las operaciones que faltan (el recorrido, la composición, la
superposición de dos tablas), un aceptador que recibe la tabla del autómata, y un criptoanálisis por
frecuencias.

La sección 3.10 cuenta cuánto cuestan las búsquedas de esta sección. El capítulo 4 representa un
grafo como una tabla que asocia a cada nodo la lista de sus vecinos (sección 4.7), y los proyectos de
los capítulos 8 y 10 usan tablas para una base de datos y para el entorno de un evaluador, que asocia
a cada variable su valor.

Ejercicios de esta sección: [Práctica 3.9](./practica-3-9.md).
