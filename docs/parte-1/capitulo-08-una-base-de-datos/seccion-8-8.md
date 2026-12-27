---
prev:
  text: "8.7 Preguntas en castellano"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-7
next:
  text: "Capítulo 9 — Un reductor del cálculo lambda"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/
---

# 8.8 Índices por clave

Todas las consultas del proyecto recorren una lista. `libro-de-codigo`, de la etapa 8.1, mira los
libros uno por uno hasta encontrar el código, y los de un autor salen de `filtrar`, que mira todos.
Con los ocho libros del barrio no se nota; con los cien mil de una biblioteca grande, una pregunta
por autor recorre los cien mil registros, y una por código, la mitad en promedio. Las bibliotecas
resolvieron este problema antes que las computadoras: el **fichero**, un cajón de fichas por título
y otro por autor, cada uno ordenado alfabéticamente, donde se busca un libro sin mirar los demás.

Esta etapa escribe ese fichero. Un **índice** guarda los registros en un árbol de búsqueda ordenado
por una **clave**, el título o el autor, y lo mantiene balanceado con la inserción rojinegra del
capítulo 4, para que ningún camino sea mucho más largo que otro. Es lo que anunciaba el ejercicio
8-4-06: para saber los libros de un autor sin recorrer todas las filas hace falta otra función cuya
clave sea el autor. La idea es la de los diccionarios de *Concrete Abstractions*, en su capítulo
sobre abstracciones basadas en objetos, de la parte del libro dedicada al estado, sin el estado:
insertar un registro devuelve un índice nuevo, como cualquier otra función del proyecto.

::: info Ampliación optativa
Esta etapa es optativa: unos **20 minutos** de lectura, fuera de las horas de la semana, y sin
ejercicios ★. Supone, además de la etapa 8.1, los árboles de búsqueda de
[4.3 Árboles binarios de búsqueda](../capitulo-04-arboles-y-grafos/seccion-4-3.md), con los árboles
rojinegros del [ejercicio 4-3-12](../capitulo-04-arboles-y-grafos/practica-4-3.md#ejercicio-4-3-12)
y los registros con clave repetida del
[ejercicio 4-3-06](../capitulo-04-arboles-y-grafos/practica-4-3.md#ejercicio-4-3-06), y la
inserción con comparador y clave del
[ejercicio 5-1-29](../capitulo-05-funciones-de-orden-superior/practica-5-1.md#ejercicio-5-1-29).
Su práctica también es optativa; si hay tiempo, el ejercicio **8-8-01**, unos treinta y cinco
minutos, es la línea principal de la etapa.
:::

::: actividad Antes de empezar
Los ocho títulos del barrio, en el orden de la base, son: «El faro de arena», «Cuentos del río
Salado», «La casa de los jacarandás», «Poemas para leer en el colectivo», «Historia de un puerto»,
«Las islas de enfrente», «Noches de laguna» y «El jardín de los números».

1. ¿Cuántos títulos mira una búsqueda que recorre la lista hasta encontrar «Noches de laguna»? ¿Y
   una que busca «Rayuela», que no está?
2. Si los ocho estuvieran en un árbol de búsqueda ordenado alfabéticamente, con la menor altura
   posible, ¿cuántos títulos miraría la búsqueda, como mucho?

La lista mira siete títulos para «Noches de laguna» y los ocho para «Rayuela». Un árbol de ocho
nodos con la menor altura tiene cuatro niveles, y una búsqueda mira un título por nivel: cuatro como
mucho, encuentre o no lo que busca.
:::

## Clave, comparación e índice

Un índice necesita tres cosas:

- **La clave**: la función que saca de un registro el dato por el que se busca. En el índice por
  título es `libro-titulo`, y en el índice por autor, `libro-autor`.
- **La comparación**: la función que dice dónde va una clave respecto de otra. Es una comparación
  de **tres vías**: devuelve el símbolo `<`, `=` o `>`, según que la primera clave vaya antes, sea
  igual o vaya después que la segunda. Es `comparacion-de-anios` del ejercicio 4-3-06, que comparaba
  un año con el de un libro, ahora entre dos claves.
- **El árbol**: un árbol rojinegro de registros, ordenado por su clave.

La inserción de 5-1-29 solo necesitaba un menor estricto, `menor?`; la búsqueda necesita tres vías.
Para insertar alcanza con saber si una clave va antes que otra. Para buscar, en cambio, hay que
saber además cuándo son iguales, y con `menor?` eso cuesta dos llamadas: dos claves son iguales
cuando ninguna es menor que la otra. Con una comparación de tres vías basta una llamada por nodo, y
el `case` de la sección 1.6 elige el lado.

Las tres cosas viajan juntas en un registro, el índice, y no por separado: así nadie puede buscar
un autor con la comparación de los títulos, ni insertar en el árbol de los títulos con la clave del
autor, que dejaría el árbol desordenado.

::: ejemplo 8-8-indices un índice por título y otro por autor
<small>Fuentes: CA-ej-key-comparator. Los diccionarios de *Concrete Abstractions*, cap. 13, con su
comparador de cadenas, sobre el árbol rojinegro puro de 4-3-12 y la inserción por clave de 5-1-29
(véase CA-13.20, CA-13.21 y CA-13.24, catalogados allí), con los libros de la biblioteca en lugar
de las películas.</small>
:::

- **Lo que trae.** Las barreras de la sección 8.1 que hacen falta para escribir la base del barrio.
- **`comparacion-de-cadenas`.** Usa `string<?` y `string=?`, de la sección 1.3: si la primera cadena
  va antes, `<`; si son iguales, `=`; si no, `>`. El orden de `string<?` en el sitio, y también en
  Racket, es el de los códigos de los caracteres. Coincide con el del diccionario para las
  minúsculas sin tilde, pero no siempre: las mayúsculas van antes que las minúsculas, así que
  `"Zama"` va antes que `"abeja"`, y las letras con tilde van después de la `z`, así que `"jardín"`
  va después que `"jardinero"`. El informe R5RS solo fija el orden de las mayúsculas entre sí, el de
  las minúsculas entre sí y el de los dígitos, y deja el resto (el espacio, las mayúsculas frente a
  las minúsculas, las tildes) a cada intérprete. Para un índice no importa: lo único que necesita es
  un orden que no cambie.
- **`comparacion-de-simbolos`.** Los autores son símbolos, y se comparan sus nombres, con
  `symbol->string`. El ejercicio 3-6-28 escribió una comparación de símbolos que respondía con las
  palabras `menor`, `igual` y `mayor`; aquí las respuestas son los símbolos `<`, `=` y `>`, como en
  4-3-06 y en *Concrete Abstractions*.
- **`menor-segun`.** Recibe una comparación y devuelve el menor estricto que espera la inserción de
  5-1-29: una función que devuelve una función, como las fábricas de criterios de la etapa 8.3. Con
  ella, la inserción se usa sin cambiar una letra.
- **El árbol rojinegro.** La barrera `(color valor izq der)`, `rojo?` y `balanceado` son las de
  4-3-12, y `insertado-rn-por-clave`, la de 5-1-29: baja por el árbol comparando la clave del
  registro nuevo con la de cada nodo, una clave igual va a la derecha, y al volver cada nodo del
  camino se rearma con `balanceado`. `balanceado` no compara claves: solo mueve nodos, y por eso
  sirve igual para números y para libros.
- **`arbol-con-registros`.** Inserta los registros de una lista, en el orden de la lista, sobre un
  árbol dado. Es `insertados-rn` de las pruebas de 4-3-12, con la comparación y la clave: el árbol
  que ya se armó va como argumento, y cada llamada le agrega un registro.
- **La barrera del índice.** `crea-indice` junta la comparación, la clave y el árbol, y
  `indice-comparacion`, `indice-clave` e `indice-arbol` los sacan; `indice-vacio` es el índice de
  una comparación y una clave, sin registros. El ejemplo muestra el árbol del índice vacío: mostrar
  el índice entero no sirve de mucho, porque sus dos primeros campos son procedimientos.
- **Dos índices sobre los mismos libros.** `por-titulo` y `por-autor` se arman con la misma lista.
  Ninguno copia los libros: cada nodo del árbol apunta al mismo registro que la lista, como en los
  diagramas de cajas de la sección 1.3, así que dos índices cuestan dos árboles, no dos bases.
- **Un índice también ordena.** `inorden-rn` es el inorden de la sección 4.2 sobre un árbol
  rojinegro, y da los registros de menor a mayor clave: los títulos en orden alfabético, y los
  autores con sus repetidos juntos. El inorden de los códigos, `(101 103 102 107 105 108 106 104)`,
  muestra que los dos libros de cada autor quedan en el orden en que se insertaron.
- **`registro-de-clave-en-arbol`.** Busca en un solo camino: compara la clave buscada con la de la
  raíz y sigue por la izquierda con `<`, por la derecha con `>`, y con `=` devuelve el registro de
  la raíz. Si llega al árbol vacío, no hay ninguno, y devuelve `#f`, como `libro-de-codigo`. Si hay
  varios con esa clave, devuelve el que encuentra primero, el más alto del camino: para `ibarra`
  da «Cuentos del río Salado», aunque «Noches de laguna» también es suyo.

La búsqueda de «Noches de laguna» en el índice por título hace dos comparaciones, y la de
«Rayuela», que no está, tres:

| Paso | Raíz del subárbol | `(comparacion-de-cadenas "Noches de laguna" …)` | Sigue |
|---|---|---|---|
| 1 | «La casa de los jacarandás» | `>` | por la derecha |
| 2 | «Noches de laguna» | `=` | devuelve el libro 107 |

| Paso | Raíz del subárbol | `(comparacion-de-cadenas "Rayuela" …)` | Sigue |
|---|---|---|---|
| 1 | «La casa de los jacarandás» | `>` | por la derecha |
| 2 | «Noches de laguna» | `>` | por la derecha |
| 3 | «Poemas para leer en el colectivo» | `>` | por la derecha, que está vacía: `#f` |

La lista, en cambio, mira siete títulos para la primera y ocho para la segunda.

Para probar una variante: armar un índice por año, con una comparación de números escrita como
`comparacion-de-cadenas` pero con `<` y `=`; buscar con él el libro de 1984; armar el índice por
título con la lista de libros al revés, con `reverse`, y comparar su raíz con la de `por-titulo`:
el árbol cambia, y las respuestas no.

## El índice por autor

Este es el árbol de `por-autor`, con el autor y el código de cada libro. Los nodos rojos tienen el
borde rojo y punteado, como en el dibujo del ejercicio 4-3-12; los negros, el borde lleno.

```dot
digraph {
  node [shape=box, style=rounded, fontsize=12, penwidth=1.5]
  ordering=out
  m105 [label="molina\n105"]
  f103 [label="ferreyra\n103"]
  f101 [label="ferreyra\n101"]
  i102 [label="ibarra\n102"]
  i107 [label="ibarra\n107", color="#c92a2a", fontcolor="#c92a2a", style="rounded,dashed", penwidth=2]
  q106 [label="quintana\n106"]
  m108 [label="molina\n108"]
  s104 [label="soria\n104"]
  v1 [style=invis, label=""]
  m105 -> f103
  m105 -> q106
  f103 -> f101
  f103 -> i102
  i102 -> v1 [style=invis]
  i102 -> i107
  q106 -> m108
  q106 -> s104
}
```

El árbol cumple los tres invariantes de 4-3-12: la raíz es negra, el único rojo no tiene hijos
rojos, y cada camino de la raíz a un árbol vacío pasa por tres nodos negros. Y muestra algo que la
inserción no hacía sola: «El faro de arena» (101) de Ferreyra entró primero, y «La casa de los
jacarandás» (103), también de Ferreyra, entró después y fue a su derecha, porque una clave igual va
a la derecha. Pero al rebalancear, el 103 subió y el 101 quedó en su subárbol **izquierdo**. Las
rotaciones conservan el inorden, no el lado de cada clave: en un árbol rojinegro con claves
repetidas, los registros de una clave pueden estar a los dos lados de otro con la misma clave. Por
eso, para recuperar **todos** los registros de una clave, cuando la comparación da `=` hay que
seguir buscando por los dos subárboles, como en el ejercicio 4-3-06. Con `<` alcanza el izquierdo: a
la derecha todas las claves son mayores o iguales que la de la raíz, y por lo tanto mayores que la
buscada. Con `>` alcanza el derecho, por la razón simétrica.

::: actividad Contar comparaciones en el dibujo
Una búsqueda de un camino compara la clave buscada con la de cada nodo por el que pasa, hasta
encontrarla o llegar al árbol vacío. La búsqueda de todos los registros de una clave sigue por los
dos subárboles cada vez que la comparación da `=`. Contar, en el dibujo:

1. las comparaciones de la búsqueda de un camino de `ibarra`, de `molina` y de `borges`, que no
   está;
2. las de la búsqueda de todos los libros de `ferreyra` y de todos los de `molina`.

`ibarra` hace tres (molina, ferreyra 103, ibarra 102), `molina` una, y `borges` tres (molina,
ferreyra 103, ferreyra 101, y el árbol vacío a la izquierda). Todos los de `ferreyra` cuestan cuatro:
molina, ferreyra 103, y desde allí los dos lados, ferreyra 101 a la izquierda e ibarra 102 a la
derecha. Todos los de `molina`, seis: con `=` en la raíz, la búsqueda sigue por los dos subárboles,
y a la izquierda tiene que bajar por la derecha hasta ibarra 107, donde podría haber otro Molina,
antes de saber que no hay. En la lista, todos los libros de un autor cuestan siempre ocho
comparaciones, las de `filtrar`.
:::

## Un índice cambia el costo, no la respuesta

Lo que devuelve una consulta con un índice es lo mismo que devuelve `filtrar` sobre la lista: los
mismos registros, quizás en otro orden. Lo que cambia es cuántas comparaciones cuesta. En la lista,
buscar el primer registro con una clave cuesta, en promedio, la mitad de la lista, y todos los
registros de una clave, la lista entera: $n$ comparaciones, el orden lineal de la sección 3.10. En
un árbol rojinegro, ningún camino es más del doble de largo que otro, y eso alcanza para que la
altura de un árbol de $n$ nodos no pase de $2 \log_2 (n + 1)$:

| Registros | Lista: todos los de una clave | Árbol rojinegro: un camino, como mucho |
|---|---|---|
| 8 | 8 | 6 |
| 200 | 200 | 15 |
| 1 000 | 1 000 | 19 |
| 1 000 000 | 1 000 000 | 39 |

En la práctica el árbol es más bajo que esa cota: los 200 libros de las pruebas del ejercicio
8-8-02, cada uno de un autor distinto, quedan en un árbol de altura 10, y la búsqueda de un autor
hace, en promedio, unas siete comparaciones, contra unas cien de la lista. Recuperar todos los
registros de una clave repetida cuesta un camino más los nodos con esa clave y sus vecinos, que
siguen siendo pocos mientras cada clave tenga pocos registros.

El índice no es gratis. Armarlo cuesta una inserción por registro, cada una de un camino; cada
índice es un árbol más, y un libro nuevo tiene que entrar en todos los índices de la base, o alguno
quedará sin él. Por eso una base de datos no indexa todos los campos, sino los que más se
consultan: es lo que hace la orden `CREATE INDEX` de SQL, el lenguaje de las bases de datos
relacionales de la etapa 8.4.

## Lo que viene

La práctica sube el índice un escalón. El ejemplo pasa la comparación y la clave en cada llamada;
el ejercicio 8-8-01, la línea principal, escribe las operaciones del índice, que las sacan del
registro: insertar, buscar uno y recuperar todos los de una clave sin `append`, como en 4-3-06. El
8-8-02 carga una base en los dos índices con un plegado y cuenta las comparaciones de cada búsqueda,
en el índice y en la lista.

Con esta etapa termina el proyecto de la base de datos: la misma biblioteca consultada con
recursión, con orden superior, con consultas armadas por fábricas, como tablas de un álgebra
relacional, resumida en un informe, preguntada por un flujo sin fin, en castellano y, por último,
con un índice.

Ejercicios de esta sección: [Práctica 8.8](./practica-8-8.md).
