---
search: false
---

# Soluciones de la sección 8.8

Soluciones de los ejercicios de la sección «[8.8 Índices por clave](./seccion-8-8.md)» del
[capítulo 8](./index.md), los de su [práctica](./practica-8-8.md), en su orden. La etapa es
optativa y no tiene ★. Las bibliotecas, sus libros y sus socios son inventados.

## Ejercicio 8-8-01 — Insertar y recuperar {#ejercicio-8-8-01}

**Ejemplos primero.** Con `por-titulo` y `por-autor`, los índices del barrio que trae el bloque:

| Llamada | Valor |
|---|---|
| `(indice-arbol (con-registro (car libros) (indice-vacio comparacion-de-cadenas libro-titulo)))` | `(negro (101 "El faro de arena" ferreyra 1987 novela) () ())` |
| `(registro-de-clave "Noches de laguna" por-titulo)` | `(107 "Noches de laguna" ibarra 1984 cuentos)` |
| `(registro-de-clave "Rayuela" por-titulo)` | `#f` |
| `(registro-de-clave 'ibarra por-autor)` | `(102 "Cuentos del río Salado" ibarra 1979 cuentos)` |
| `(registros-de-clave 'ferreyra por-autor)` | los libros 103 y 101 |
| `(registros-de-clave 'borges por-autor)` | `()` |
| `(registros-de-clave-sobre comparacion-de-simbolos libro-autor 'soria (indice-arbol por-autor) '(fin))` | `((104 "Poemas para leer en el colectivo" soria 2003 poemas) fin)` |

Aquí `libros` es la lista de libros del barrio.

**`con-registro` y `registro-de-clave`: una capa sobre el árbol.** Las dos operaciones del árbol ya
existen y reciben la comparación y la clave como argumentos. Un índice las guarda, así que cada
operación del índice saca las suyas del registro y llama a la del árbol. Insertar es insertar en el
árbol, con `(menor-segun (indice-comparacion ind))` como menor estricto, y volver a armar el índice
con la misma comparación, la misma clave y el árbol nuevo: el índice viejo no cambia, como la base
de la etapa 8.1 cuando se registraba un préstamo. Buscar uno es la búsqueda de un camino del
ejemplo, sobre el árbol del índice.

**`registros-de-clave-sobre`, en cuatro pasos.** El ejemplo: con `ferreyra`, en el árbol de
`por-autor` y con `resto` igual a `(fin)`, los libros 103 y 101 delante de `fin`. La estructura: la
del árbol, con un caso para el árbol vacío y uno por cada respuesta de la comparación, como en
`registro-de-clave-en-arbol`. El resultado sobre los subárboles: la misma función, con otro `resto`.
Combinar: en el árbol vacío no hay ningún registro, y el resultado es `resto`; con `<` y con `>`, el
de un solo subárbol.

Falta el caso `=`. Un primer intento piensa en la inserción, que manda las claves iguales a la
derecha, y busca solo por ese lado:

```scheme sin-ejecutar
(define (registros-de-clave-sobre comparacion clave k a resto)
  (if (rn-vacio? a)
      resto
      (case (comparacion k (clave (rn-valor a)))
        ((<) (registros-de-clave-sobre comparacion clave k (rn-izq a) resto))
        ((>) (registros-de-clave-sobre comparacion clave k (rn-der a) resto))
        (else (cons (rn-valor a)
                    (registros-de-clave-sobre comparacion clave k (rn-der a) resto))))))
```

Con `ferreyra` da `((103 "La casa de los jacarandás" ferreyra 1995 novela) fin)`: falta «El faro de
arena», el 101, que entró primero: el 103 entró después, a su derecha, y subió cuando el árbol se
rebalanceó, de modo que el 101 quedó a su izquierda, como muestra el dibujo de la sección. Con `=`
hay que buscar por los dos lados. El orden de las dos búsquedas lo da el parámetro: los del subárbol
derecho se ponen sobre `resto`, y los del izquierdo, sobre lo que eso dio; el registro de la raíz va
delante de todo. Cada registro entra con un solo `cons`, y ninguna lista se recorre dos veces.

::: solucion 8-8-01
:::

`registros-de-clave` es `registros-de-clave-sobre` con la lista vacía como `resto`, sobre el árbol
del índice.

**Ambigüedades.** Con una clave repetida, el enunciado no dice cuál de los registros devuelve
`registro-de-clave`: la búsqueda de un camino da el más alto, y **Verificar** acepta cualquiera de
ellos. El orden de `registros-de-clave` tampoco se fija: depende de cómo quedó el árbol, que depende
del orden en que entraron los registros, y **Verificar** lo compara como un conjunto con lo que da
`filtrar` sobre la lista.

**Lo que Verificar no ve.** Que `registros-de-clave-sobre` no use `append`, y que las búsquedas sigan
un camino en lugar de recorrer el árbol entero: las pruebas miran los valores, y las dos versiones
de abajo dan los mismos. El costo es lo que las distingue, y es lo que cuenta el ejercicio 8-8-02.

**Otras soluciones.** La versión con `append`, como el primer intento del ejercicio 4-3-06: junta
los registros de los dos subárboles con `append`, que copia la lista de la izquierda en cada nodo
con esa clave, y después la pone sobre `resto`, con otro `append`.

::: solucion 8-8-01 con-append
:::

Y la que no usa el orden del árbol: su inorden es una lista, y `filtrar` elige los registros con la
clave. La respuesta es la misma, y el costo, el de recorrer todos los registros, como sin índice.

::: solucion 8-8-01 recorriendo-el-arbol
:::

**Referencias.** La barrera del índice, `menor-segun` y la búsqueda de un camino son del ejemplo
8-8-indices; la inserción, de 5-1-29; el parámetro «sobre», de 4-3-06. El ejercicio sigue los
ejercicios 13.23, 13.25 y 13.26 de *Concrete Abstractions*.

## Ejercicio 8-8-02 — Cargar la base en dos índices {#ejercicio-8-8-02}

**Ejemplos primero.** Con `barrio`, la biblioteca del barrio, y `libros`, sus libros:

| Llamada | Valor |
|---|---|
| `(indice-arbol (con-registros '() (indice-vacio comparacion-de-cadenas libro-titulo)))` | `()` |
| `(map libro-autor (registros-de-clave 'molina (indice-por-autor barrio)))` | `(molina molina)` |
| `(comparaciones-del-primero 'molina (indice-por-autor barrio))` | `1` |
| `(comparaciones-en-la-lista 'molina comparacion-de-simbolos libro-autor libros)` | `5` |
| `(comparaciones-en-la-lista 'borges comparacion-de-simbolos libro-autor libros)` | `8` |
| `(comparaciones-en-la-lista 'ferreyra comparacion-de-simbolos libro-autor '())` | `0` |

**`con-registros`: un plegado que acumula un índice.** Cargar una lista es repetir `con-registro`
con cada registro, empezando por el índice que se recibe: un plegado cuyo valor inicial es ese
índice. `con-registro` recibe el registro primero y el índice después, que es el orden en que
`plegar-derecha` le pasa a su función el elemento y lo acumulado, así que entra tal cual. Los
registros entran del último al primero: `plegar-derecha` combina el primero con lo que dio el resto.
`indice-por-titulo` e `indice-por-autor` cargan los libros de la base sobre el índice vacío de cada
clave.

**Las cuentas, desde la búsqueda.** Cada cuenta tiene la forma de la búsqueda que cuenta, con un
número en lugar de un registro: el árbol vacío no compara nada, y cada nodo suma 1 a lo que cuesta
el resto del camino. `comparaciones-del-primero` sigue `registro-de-clave-en-arbol`: con `<` o con
`>` suma las de un subárbol, y con `=` la búsqueda termina, así que es 1. `comparaciones-de-todos`
sigue `registros-de-clave-sobre`: con `=` suma las de los dos subárboles. Las dos necesitan el árbol,
así que reciben el índice y llaman a una función auxiliar con su comparación, su clave y su árbol,
como las del ejercicio 8-8-01. `comparaciones-en-la-lista` sigue `libro-de-codigo`, de la etapa 8.1:
la lista vacía no cuesta nada, y cada registro mirado cuesta 1, con el que tiene la clave como último.

::: solucion 8-8-02
:::

**El árbol depende del orden.** `plegar-derecha` inserta los libros al revés que el ejemplo, y el
árbol que arma `indice-por-autor` no es el de `por-autor`:

| Autor | Un camino, `por-autor` | Un camino, `indice-por-autor` | Todos, `por-autor` | Todos, `indice-por-autor` | Lista |
|---|---|---|---|---|---|
| `ferreyra` | 2 | 3 | 4 | 4 | 1 |
| `ibarra` | 3 | 2 | 4 | 6 | 2 |
| `molina` | 1 | 1 | 6 | 5 | 5 |
| `quintana` | 2 | 2 | 4 | 3 | 6 |
| `soria` | 3 | 3 | 3 | 3 | 4 |
| `borges` | 3 | 3 | 3 | 3 | 8 |

Los registros que devuelven los dos índices son los mismos; lo que cambia es cuánto cuesta
encontrarlos. Por eso **Verificar** no fija las cuentas de los índices que arma la solución de cada
uno: las compara con las de una cuenta de referencia sobre el mismo árbol, y fija valores solo en
árboles que arman las pruebas.

**Ambigüedades.** «Cuántas comparaciones» depende de cómo se escribe la búsqueda: una que preguntara
primero si las claves son iguales y después si la buscada es menor llamaría dos veces a la
comparación en algunos nodos. El enunciado fija la regla, una por nodo, que es la de la búsqueda con
`case`. En la lista, la cuenta es la de buscar el primero; recuperar todos los registros de una
clave cuesta siempre el largo de la lista, porque `filtrar` mira todos.

**Lo que Verificar no ve.** Que `con-registros` sea un plegado: una versión con recursión explícita
arma índices iguales y pasa las pruebas. Las cuentas tampoco miran cómo se calculan, solo su valor.

**Otras soluciones.** Con `plegar-izquierda` los libros entran en el orden de la lista, y el índice
del barrio es el del ejemplo; como `plegar-izquierda` le pasa a su función primero lo acumulado,
hace falta una `lambda` que invierta los argumentos. Las dos cuentas del árbol pueden ser una sola
función con un argumento `todos?`, que decide qué hacer con `=`; y la de la lista, un `let` con
nombre que lleva la cuenta en un acumulador, como en la sección 3.7.

::: solucion 8-8-02 en-orden-de-la-lista
:::

**Doscientos libros.** Las pruebas arman una base de 200 libros, cada uno de un autor distinto. En
la lista, buscar el último autor cuesta 200 comparaciones; en el índice por autor, el camino más
largo tiene 10 nodos, y una búsqueda cuesta, en promedio, unas siete. Las pruebas piden que ningún
camino pase de 15, la cota $2 \log_2 (200 + 1)$ de cualquier árbol rojinegro de 200 nodos, que vale
cualquiera sea el orden en que entraron los libros.

**Referencias.** `con-registro` y las búsquedas son del ejercicio 8-8-01; los plegados, de la
sección 5.6; contar los pasos de un proceso, de la 3.10. El ejercicio sigue el 13.27 de *Concrete
Abstractions*.
