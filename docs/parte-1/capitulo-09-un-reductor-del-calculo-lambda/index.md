---
prev:
  text: "8.8 Índices por clave"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-8
next:
  text: "9.1 Leer la notación de la cátedra"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-1
---

# Capítulo 9 — Un reductor del cálculo lambda

Este capítulo es el tercero de los cuatro proyectos integradores de la Parte I, y el de los
**términos como datos**. Las secciones 6.4 a 6.7 escribieron términos del cálculo lambda,
buscaron sus variables libres, sustituyeron sin capturar y redujeron paso a paso, todo a mano, con
lápiz y papel. Aquí lo hace un programa: un **reductor** escrito en Scheme, que recibe un término
como texto, en la notación de la cátedra, y lo lleva hasta su forma normal.

Es el ejercicio 2 de los parciales de la cátedra resuelto por funciones. Ese ejercicio da un término
y pide marcar sus redex, armar la tabla de variables libres y ligadas, y reducirlo hasta la forma
normal con la estrategia indicada, paso por paso. Cada una de esas preguntas es una etapa del
proyecto, y la primera etapa agrega la pregunta del ejercicio 1 de la Guía 1 de la cátedra: si un
texto es un término válido. Al final, el programa reduce los numerales de Church de la
sección 6.6 y el combinador Y de la 6.7 sin que nadie imite nada a mano: $((\mathsf{Y}\;F)\;3)$
llega a su valor.

El reductor sigue la misma especificación que usa **Verificar** para corregir las tablas de términos
del capítulo 6: el orden normal, la manera de elegir un nombre nuevo cuando hay que renombrar y un
tope de pasos. Así, las formas normales que calcula son las mismas que esas tablas aceptan. Las
máquinas abstractas de Felleisen y Flatt no forman parte del proyecto: son de la Parte IV. Las
máquinas CC y CK evitan buscar el redex desde la raíz en cada paso, pero todavía sustituyen; la
CEK, además, cambia la sustitución por un entorno.

Un proyecto se lee y se trabaja distinto que los capítulos 1 a 6:

- Cada sección es una **etapa** del proyecto, y su ejercicio marcado con ★ es la etapa misma:
  varias funciones, con las pruebas de **Verificar**. Hacer los ★ de las secciones 9.1 a 9.6 es
  hacer el proyecto.
- Cada etapa usa las anteriores. Para que nadie quede atrás, el bloque de cada etapa trae
  escritas, con el comentario «dada», las funciones de las etapas anteriores que necesita, en su
  versión de referencia; quien prefiere las suyas las pega encima.
- Verificar prueba cada función con tres colecciones de términos: los términos chicos del texto,
  con dos o tres redex y alguna captura, al estilo del parcial; los términos codificados de la
  sección 6.6 y la 6.7 (booleanos, pares, numerales, $\Omega$ y Y); y una tercera, definida solo
  en las pruebas ocultas, con nombres que terminan en cifras, anidamientos profundos y un término
  que crece en cada paso. Así, ninguna solución puede depender de los términos que se ven.
- Las páginas de práctica traen variaciones y ampliaciones de cada etapa. No hacen falta para
  seguir, y quedan fuera del tiempo de la semana.

## Lo que supone

El proyecto supone:

- [6.4 Cálculo lambda: sintaxis](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-4.md):
  la gramática de la cátedra, los términos como listas `(λ x M)` y `(M N)`, las variables libres y
  ligadas, y las seis reglas de la sustitución;
- [6.5 Reducción y formas normales](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-5.md):
  la regla β, los redex, el orden normal y el aplicativo, y el grafo de reducción;
- [6.6 Codificar datos](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-6.md) y
  [6.7 Recursión sin nombres](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-7.md):
  los booleanos, los pares y los numerales de Church, y el combinador Y, que son los datos de
  prueba;
- [4.5 Listas anidadas como árboles](../capitulo-04-arboles-y-grafos/seccion-4-5.md): recorrer un
  término es recorrer una S-expresión;
- [4.7 Grafos](../capitulo-04-arboles-y-grafos/seccion-4-7.md): la tabla de adyacencia y el
  recorrido en anchura con una cola, para el grafo de reducción de la etapa 9.6;
- el capítulo 5, desde
  [5.1 Funciones como valores](../capitulo-05-funciones-de-orden-superior/seccion-5-1.md): la
  estrategia de reducción llega como argumento, y los plegados de
  [5.6 Reducir y acumular](../capitulo-05-funciones-de-orden-superior/seccion-5-6.md) arman
  términos.

Supone también lo que esas secciones suponen: los capítulos 1 a 3, en particular
[3.8 Conjuntos finitos](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-8.md) para
los conjuntos de variables, y los caracteres y las cadenas de
[1.3 Datos compuestos](../capitulo-01-arranque-rapido/seccion-1-3.md) y
[1.6 Condicionales](../capitulo-01-arranque-rapido/seccion-1-6.md) para el lector de la 9.1. No supone
las secciones 6.1 a 6.3 ni la 6.8: quien elige este proyecto en la semana 5 lee antes las secciones
6.4 a 6.7, que suponen solo el capítulo 1 y la sección 2.6.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- leer un término escrito en la notación de la cátedra y obtener su lista, o saber que no es un
  término, con una función por regla de la gramática;
- calcular las variables libres y ligadas de un término, por casos;
- escribir la sustitución sin captura como una función, con el renombre que hace falta y solo
  cuando hace falta;
- encontrar los redex de un término y dar un paso en orden normal o en orden aplicativo;
- llegar a la forma normal con un tope de pasos que asegura que el programa termina, y responder
  `sin-forma-normal` cuando el tope se alcanza;
- armar el grafo de reducción de un término chico y comprobar en él la unicidad de la forma
  normal, consecuencia del teorema de Church-Rosser de la sección 6.5;
- (optativo) reducir términos sin nombres, con índices de De Bruijn, y evaluar programas con números
  y primitivas por sustitución.

::: info Tiempo estimado

El proyecto se empieza en la semana 5 y sigue en la 6. Su núcleo, las secciones 9.1 a 9.6, ocupa
el lugar de la práctica sugerida de esas dos semanas (4 h cada una), así que la semana de quien
hace el proyecto sigue en unas 11 h:

- **Semana 5**, secciones 9.1 a 9.3: unas **3 h 55 min** (1 h de lectura y 2 h 55 min de ★).
- **Semana 6**, secciones 9.4 a 9.6: unas **3 h 55 min** (1 h 05 min de lectura y 2 h 50 min de
  ★).
- Núcleo: unas **7 h 50 min**, con 8 ejercicios ★.
- Las etapas optativas: la 9.7, 1 h 15 min, y la 9.8, 1 h 45 min.

:::

Las soluciones de los ★ y de la práctica, explicadas paso a paso, están en una página aparte para
cada sección. Conviene leerlas después de intentar la etapa: la siguiente etapa trae la solución de
referencia de todos modos.

## Secciones

- [9.1 Leer la notación de la cátedra](./seccion-9-1.md): la gramática de los términos, hecha
  funciones; del texto a las fichas, y de las fichas al término, con una función por regla que
  devuelve lo que leyó y lo que sobra; decidir si un texto es un término.
- [9.2 Libres y ligadas](./seccion-9-2.md): las variables libres y ligadas de un término, por casos,
  como las define la cátedra, y con un acumulador de las variables declaradas; qué λ liga cada
  aparición.
- [9.3 Sustitución sin captura](./seccion-9-3.md): las seis reglas de la cátedra como una función;
  la captura que comete el reemplazo a ciegas y la prueba de las libres que la delata; el renombre
  solo cuando hace falta, y la elección del nombre nuevo.
- [9.4 Redex y un paso en cada orden](./seccion-9-4.md): la lista de los redex de un término, en
  preorden; un paso en orden normal y en orden aplicativo, que difieren solo en dónde buscan el
  redex, con el mismo paso que usa Verificar.
- [9.5 La forma normal con un tope](./seccion-9-5.md): repetir el paso hasta la forma normal, con un
  contador que asegura el final; la reducción entera, como lista de términos, con la estrategia como
  argumento; los numerales de Church y el factorial con Y como datos de prueba.
- [9.6 El grafo de reducción](./seccion-9-6.md): los sucesores de un término, uno por redex, y el
  grafo recorrido en anchura como tabla de adyacencia, con los términos salvo renombre como nodos y
  un tope de nodos; la unicidad de la forma normal, consecuencia del teorema de Church-Rosser,
  comprobada en cada grafo.
- [9.7 Términos sin nombres](./seccion-9-7.md) (optativa): los términos con índices de De Bruijn y
  la vuelta a los nombres; el desplazamiento, la sustitución y la regla β sin renombrar nada; un
  reductor sin nombres que da la forma normal de la etapa 9.5, pasada a índices.
- [9.8 Un evaluador por sustitución con primitivas](./seccion-9-8.md) (optativa): los términos con
  números, operaciones y un condicional; la regla δ; la evaluación por valor, sin entrar en las
  abstracciones, hasta un valor o un término trabado; el factorial con Z y con números.

<!-- Al cerrar el capítulo van aquí ## Ejercicios, ## Resumen y ## Temas que se retoman. -->

<small>La notación de los términos y el formato del ejercicio 2 de los parciales son los de
Paradigmas de Programación de la UTN Santa Fe; el reductor programa la reducción mecánica que
describe la sección 11.2 de *Functional Programming: Practice and Theory*, de Bruce MacLennan, con
la sustitución que el reductor de ese capítulo cambia por contextos de ligaduras. Fuentes:
FRSF-guia1-ej1, FRSF-guia1-ej2, FRSF-guia1-ej4, FRSF-guia1-ej5, FRSF-guia1-ej6, FRSF-lambda-sust,
ML-11.2.</small>
