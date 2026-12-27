---
next:
  text: "1.1 El intérprete"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-1
---

# Capítulo 1 — Arranque rápido

Este capítulo enseña a leer y a escribir programas pequeños de Scheme desde el primer día, sin
teoría previa. Sigue el ritmo de los seis primeros capítulos de *Teach Yourself Scheme in Fixnum
Days*: en una semana se recorre todo el lenguaje que usa la Parte I —los datos, las expresiones, los
procedimientos, los condicionales, los nombres locales y una primera recursión—, y los capítulos
siguientes lo profundizan con el enfoque de MacLennan.

A diferencia de esa fuente, aquí ningún programa imprime ni modifica nada. Cada resultado es un
**valor**: el que escribe el intérprete al evaluar una expresión. No es un detalle de estilo, sino
la idea central del paradigma funcional, que el capítulo 2 desarrolla: un programa es una
expresión, y ejecutarlo es calcular su valor.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- usar el intérprete para evaluar expresiones y leer sus respuestas con la notación `E ⇒ v`;
- reconocer los datos simples de Scheme (booleanos, números exactos e inexactos, caracteres,
  símbolos) y los compuestos (cadenas, vectores, pares y listas);
- distinguir un dato de un programa, y usar `quote` para tratar un programa como dato;
- definir procedimientos con `lambda` y `define`, con una cantidad fija o variable de parámetros;
- elegir entre alternativas con `if`, `cond`, `case`, `and` y `or`;
- introducir nombres locales con `let` y `let*`, y explicar su alcance;
- escribir una primera recursión y reconocer la iteración como un caso particular de recursión.

::: info Tiempo estimado

- Leer el capítulo, ejecutar y modificar sus ejemplos y hacer las actividades: **4 h**.
- Resolver los ejercicios marcados con ★, que encabezan la página de práctica de cada sección:
  **3 h**. Con la lectura, el recorrido mínimo de la semana lleva unas **7 h**.
- Resolver el resto de los ejercicios de las páginas de práctica: **3 a 5 h**.
- Total: **10 a 12 h**.

:::

::: tip Para quienes cursan en FRSF
El programa de la Facultad Regional Santa Fe presenta el cálculo lambda (unidad 6) antes que
Scheme (unidad 7). Quien siga ese orden puede leer primero las secciones de cálculo lambda del
capítulo 6 y volver después a este capítulo; los ejercicios en Scheme que acompañan esas secciones
conviene dejarlos para cuando este capítulo esté terminado.
:::

## Antes de empezar

Cada bloque de código del curso se edita y se ejecuta en el navegador; la
[presentación](../../index.md) explica sus botones. Para probarlos, se puede modificar el bloque
siguiente y pulsar **Ejecutar**: debajo aparece el valor de cada forma, precedido de `⇒`.

```scheme
(* 6 7)
"¡Hola!"
```

Si una forma da un error, en lugar de su valor aparece la explicación, precedida de `✗`, y las
formas que siguen no se evalúan. Para verlo, se puede agregar `(car '())` entre las dos formas del
bloque y ejecutar otra vez. **Restaurar** devuelve el bloque a su código original.

<!-- tests/bdd/*.feature usan el bloque 1 de esta página para Ejecutar, Detener y Restaurar, y
comprueban que no tiene Verificar. Verificar se prueba en practica-1-5.md, cuyo bloque 1 es el
ejercicio 1-5-01. -->

Este capítulo es una clase para leer de una vez: el texto tiene muchos ejemplos y ningún ejercicio.
Los ejercicios de cada sección están en su **página de práctica**, enlazada al final de la sección,
y empiezan por los marcados con ★, que son el recorrido mínimo de la semana. Cada ejercicio tiene,
además de Ejecutar, el botón **Verificar**, que corre unas pruebas ocultas y marca cada una con ✔ o
✘; la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve) explica cómo se resuelve uno.
Las soluciones, explicadas paso a paso, están en una página aparte para cada sección, y conviene
leerlas después de intentar el ejercicio.

## Secciones

- [1.1 El intérprete](./seccion-1-1.md): el ciclo de leer, evaluar y escribir, las cuatro clases de
  expresiones y un primer recorrido por el lenguaje.
- [1.2 Datos simples](./seccion-1-2.md): booleanos, números exactos e inexactos, caracteres y
  símbolos, cada uno con su predicado de tipo.
- [1.3 Datos compuestos](./seccion-1-3.md): cadenas, vectores, pares y listas, los `c…r` y las
  conversiones entre tipos.
- [1.4 Formas](./seccion-1-4.md): `quote`, los programas como datos, la evaluación de una
  combinación, las formas especiales y la cuasicita.
- [1.5 Procedimientos](./seccion-1-5.md): `lambda` y `define`, procedimientos como argumentos,
  cantidad variable de argumentos y `apply`.
- [1.6 Condicionales](./seccion-1-6.md): `if`, `cond`, `case`, `and` y `or`, la búsqueda con
  `memq`, `memv` y `member`, y las listas de asociación.
- [1.7 Variables léxicas](./seccion-1-7.md): `let`, `let*` y las definiciones internas, el ámbito
  léxico y los procedimientos que devuelven procedimientos.
- [1.8 Primera recursión](./seccion-1-8.md): `letrec`, el `let` con nombre, la iteración como un
  caso de la recursión, `map` y `reverse`, a partir de la primera recursión sobre una lista.
- [1.9 Otras formas](./seccion-1-9.md): un anticipo de las formas que la Parte I usa y que las
  secciones anteriores no presentan: `delay` y `force`, la biblioteca del curso, la `λ` como dato
  y los caracteres delimitadores.

## Ejercicios

Los ejercicios de cada sección están en su página de práctica, que empieza por los marcados con
★: el recorrido mínimo de la semana, 31 en total. Después vienen los demás, ordenados por
dificultad, de (1), que se resuelve con lo que presenta la sección, a (3), que pide elaboración
propia; en este capítulo todos son (1) o (2). Cada ejercicio tiene **Ejecutar**, para probar
ideas, y **Verificar**, que corre las pruebas ocultas. Las soluciones, explicadas paso a paso,
están en una página aparte por sección; conviene leerlas después de intentar el ejercicio.

- **1.1 El intérprete** ([práctica](./practica-1-1.md), [soluciones](./soluciones-1-1.md)):
  - [1-1-01](./soluciones-1-1.md#ejercicio-1-1-01) Veinte expresiones para predecir
  - [1-1-02](./soluciones-1-1.md#ejercicio-1-1-02) Tipo y valor de cada expresión
- **1.2 Datos simples** ([práctica](./practica-1-2.md), [soluciones](./soluciones-1-2.md)):
  - [1-2-01](./soluciones-1-2.md#ejercicio-1-2-01) Aritmética exacta e inexacta
  - [1-2-02](./soluciones-1-2.md#ejercicio-1-2-02) Distancia al origen
  - [1-2-03](./soluciones-1-2.md#ejercicio-1-2-03) Predicados de tipo
- **1.3 Datos compuestos** ([práctica](./practica-1-3.md), [soluciones](./soluciones-1-3.md)):
  - [1-3-01](./soluciones-1-3.md#ejercicio-1-3-01) Listas anidadas con cons
  - [1-3-02](./soluciones-1-3.md#ejercicio-1-3-02) car y cdr de un cons
  - [1-3-03](./soluciones-1-3.md#ejercicio-1-3-03) Primero, resto, segundo
  - [1-3-04](./soluciones-1-3.md#ejercicio-1-3-04) De cadena a lista y vuelta
- **1.4 Formas** ([práctica](./practica-1-4.md), [soluciones](./soluciones-1-4.md)):
  - [1-4-01](./soluciones-1-4.md#ejercicio-1-4-01) De infija a prefija
  - [1-4-02](./soluciones-1-4.md#ejercicio-1-4-02) Datos citados, reescritos
  - [1-4-03](./soluciones-1-4.md#ejercicio-1-4-03) Predecir citas
- **1.5 Procedimientos** ([práctica](./practica-1-5.md), [soluciones](./soluciones-1-5.md)):
  - [1-5-01](./soluciones-1-5.md#ejercicio-1-5-01) Área del círculo
  - [1-5-02](./soluciones-1-5.md#ejercicio-1-5-02) Conversores
  - [1-5-03](./soluciones-1-5.md#ejercicio-1-5-03) Distancia entre dos puntos
  - [1-5-04](./soluciones-1-5.md#ejercicio-1-5-04) lista y segundo, con lo visto
- **1.6 Condicionales** ([práctica](./practica-1-6.md), [soluciones](./soluciones-1-6.md)):
  - [1-6-01](./soluciones-1-6.md#ejercicio-1-6-01) ¿Es múltiplo?
  - [1-6-02](./soluciones-1-6.md#ejercicio-1-6-02) Cuadrados de los dos mayores
  - [1-6-03](./soluciones-1-6.md#ejercicio-1-6-03) Signo
  - [1-6-04](./soluciones-1-6.md#ejercicio-1-6-04) O exclusivo y una palabra censurada
- **1.7 Variables léxicas** ([práctica](./practica-1-7.md), [soluciones](./soluciones-1-7.md)):
  - [1-7-01](./soluciones-1-7.md#ejercicio-1-7-01) Quitar el azúcar de let
  - [1-7-02](./soluciones-1-7.md#ejercicio-1-7-02) Un let que intercambia + y -
  - [1-7-03](./soluciones-1-7.md#ejercicio-1-7-03) Nombrar las subexpresiones repetidas
- **1.8 Primera recursión** ([práctica](./practica-1-8.md), [soluciones](./soluciones-1-8.md)):
  - [1-8-01](./soluciones-1-8.md#ejercicio-1-8-01) Los dos últimos elementos
  - [1-8-02](./soluciones-1-8.md#ejercicio-1-8-02) El largo de una lista
  - [1-8-03](./soluciones-1-8.md#ejercicio-1-8-03) Fibonacci
  - [1-8-04](./soluciones-1-8.md#ejercicio-1-8-04) La traza de factorial
  - [1-8-05](./soluciones-1-8.md#ejercicio-1-8-05) Sumar y multiplicar con el sucesor
- **1.9 Otras formas** ([práctica](./practica-1-9.md), [soluciones](./soluciones-1-9.md)):
  - [1-9-01](./soluciones-1-9.md#ejercicio-1-9-01) Las formas nuevas en expresiones cortas
  - [1-9-02](./soluciones-1-9.md#ejercicio-1-9-02) Ordenar
  - [1-9-03](./soluciones-1-9.md#ejercicio-1-9-03) Dos dados

## Resumen

| Sección | Formas e ideas que se incorporan |
|---|---|
| 1.1 El intérprete | Leer, evaluar y escribir; `E ⇒ v`; el valor frente a la salida; las cuatro clases de expresiones: constantes, nombres, combinaciones y formas especiales |
| 1.2 Datos simples | Booleanos `#t` y `#f`; números exactos (enteros y racionales) e inexactos; caracteres; símbolos; un predicado de tipo para cada clase; cada valor lleva su tipo |
| 1.3 Datos compuestos | Cadenas y vectores; pares con `cons`, `car` y `cdr`; listas, listas impropias y los `c…r`; `list`, `append`, `list?`, `null?`; conversiones entre tipos |
| 1.4 Formas | `quote` y `'`; los programas son datos; la regla de evaluación de una combinación; formas especiales; cuasicita con `` ` `` y `,` |
| 1.5 Procedimientos | `lambda` y `define`; parámetros; procedimientos como argumentos; cantidad variable de argumentos; `apply`; nombres que dicen qué valor devuelven |
| 1.6 Condicionales | `if`, `cond` (con `else` y `=>`), `case`, `and`, `or`; todo lo que no es `#f` es verdadero; `memq`, `memv`, `member`; listas de asociación |
| 1.7 Variables léxicas | `let`, `let*`, definiciones internas; ámbito léxico y sombreado; `let` como `lambda` aplicada; un procedimiento que devuelve otro |
| 1.8 Primera recursión | Caso base y llamada recursiva; recursión sobre números y sobre listas; `letrec`, `let` con nombre; recursión de cola; `map`, `reverse` |
| 1.9 Otras formas | `delay` y `force`; `sort`, `aleatorio`, `probar`; `λ` como dato; caracteres delimitadores |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- Un programa es una expresión, y ejecutarlo es calcular su valor.
- Un dato y un programa se escriben igual: `quote` decide cuál de los dos es.
- Un procedimiento es un valor, que se puede nombrar, pasar y devolver.
- Un nombre local ve lo que lo rodea en el texto del programa, no en el momento de la llamada.
- Una recursión necesita un caso base y confía en que la llamada recursiva calcula lo que dice.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| Valor, expresión y `E ⇒ v` (1.1) | Capítulo 2: expresiones frente a sentencias, transparencia referencial y razonamiento ecuacional |
| El modelo de sustitución (1.5, 1.7, 1.8) | Capítulo 2 (2.6), como método de trazas; capítulo 6, donde es la reducción β del cálculo lambda |
| Tipos de los valores (1.2) | Capítulo 2 (2.8), con los contratos de cada procedimiento; recuadros «La misma idea en Haskell / ML» |
| Pares y listas (1.3), recursión sobre una lista (1.8) | Capítulo 3: recursión sobre secuencias, conjuntos y funciones finitas |
| Listas de asociación y `memq`, `memv`, `member` (1.6) | Capítulo 3 (3.9), como funciones y funciones finitas |
| `let` con nombre y recursión de cola (1.8) | Capítulo 3 (3.7), al medir el rendimiento y usar acumuladores |
| Los programas como datos (1.4) | Capítulo 4, con los árboles y las expresiones; capítulos 9 y 10, el reductor y el evaluador |
| `map` y los procedimientos como valores (1.5, 1.8) | Capítulo 5: funciones de orden superior, `filtrar` y `plegar` |
| `delay` y `force` (1.9) | Capítulo 6: evaluación diferida y flujos |
| `λ` como dato y `lambda` aplicada (1.7, 1.9) | Capítulo 6: sintaxis y reducción del cálculo lambda; capítulo 9 |
| `sort`, `aleatorio` y las pruebas (1.9) | Capítulo 3 (3.7), para el azar puro; capítulo 2 (2.8), donde se enseña a escribir las pruebas |
| Mutación y vectores modificables (1.3) | Parte II, que levanta la restricción de no tener efectos |
