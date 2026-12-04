---
prev:
  text: "1.9 Otras formas"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-9
next:
  text: "2.1 Expresiones y sentencias"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-1
---

# Capítulo 2 — Funciones y transparencia referencial

El capítulo 1 presentó todo el Scheme que usa la Parte I, y con una regla que puede haber parecido
caprichosa: ningún programa asigna, imprime ni modifica nada. Los lenguajes que la mayoría conoce
primero, como C, Java o Python, se apoyan justamente en eso, en variables que cambian de valor y en
instrucciones que se ejecutan una detrás de otra. La pregunta de esta semana es **por qué se
programa sin asignación**: qué se pierde y qué se gana.

Este capítulo no enseña formas nuevas. Mira con otros ojos lo que el capítulo 1 ya enseñó, y
encuentra en eso las respuestas, que son propiedades de los programas que el estudiante ya escribe.
En una expresión sin asignaciones el orden en que se calculan las partes no cambia el resultado,
una expresión se puede reemplazar por otra que vale lo mismo, y todo lo que una función usa y
produce está a la vista. Por eso un programa se puede evaluar a mano por sustitución, se puede
razonar sobre él con ecuaciones, como en álgebra, y se puede describir con un contrato antes de
escribirlo. El hilo es el del capítulo 1 de *Functional Programming: Practice and Theory*, de Bruce
MacLennan: cada idea con un ejemplo y con su contraejemplo. Los contraejemplos usan justamente lo
que la Parte I deja afuera, así que van en recuadros que no se ejecutan, casi siempre escritos en
otro lenguaje.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- distinguir una expresión, que vale algo, de una sentencia, que cambia algo, y pasar un cálculo
  escrito con asignaciones a una sola expresión;
- explicar por qué el orden de evaluación no cambia el valor de una expresión sin efectos, y mostrar
  con un contraejemplo cómo lo cambia una asignación;
- reconocer cuándo dos expresiones se pueden intercambiar sin cambiar el valor de un programa
  (transparencia referencial);
- escribir la firma de una función, de modo que todo lo que usa y todo lo que produce quede a la
  vista;
- definir una función por enumeración, por composición, por casos y recursivamente, y usar la
  plantilla de una recursión sobre los números naturales;
- evaluar una aplicación a mano con el modelo de sustitución, citando la regla de cada paso, y
  decir dónde deja de servir ese modelo;
- explicar por qué termina una recursión cuyo argumento no baja de a uno, nombrando el natural que
  disminuye en cada llamada;
- demostrar propiedades sencillas de una función reemplazando iguales por iguales;
- diseñar una función con su contrato: firma, propósito y ejemplos, que son también sus pruebas.

::: info Tiempo estimado

- Leer el capítulo, ejecutar y modificar sus ejemplos y hacer las actividades: **3 h 50 min**.
- Resolver los ejercicios marcados con ★, que están en el texto de cada sección: **3 h 10 min**.
  Con la lectura, el recorrido mínimo de la semana lleva unas **7 h**.
- Resolver los ejercicios sugeridos de las páginas de práctica: **4 h**.
- Total: **11 h**.

:::

A diferencia del capítulo 1, que era una clase para leer de una vez, desde aquí los ejercicios
marcados con ★ están en el texto de cada sección, en el lugar donde se usan. Los demás están en la
**página de práctica** de la sección, enlazada al final del texto, ordenados por dificultad. Las
soluciones, explicadas paso a paso, siguen en una página aparte para cada sección.

## Secciones

- [2.1 Expresiones y sentencias](./seccion-2-1.md): un programa como función de la entrada a la
  salida, qué es un valor frente a cómo se calcula, la misma cuenta con asignaciones y sin ellas, y
  el `if` que vale algo.
- [2.2 El orden de evaluación no importa](./seccion-2-2.md): la misma expresión reducida en distinto
  orden, y la seudofunción que lo hace importar.
- [2.3 Transparencia referencial](./seccion-2-3.md): reemplazar iguales por iguales, el árbol que se
  vuelve grafo, dos sumadores intercambiables, y el contador que rompe la regla.
- [2.4 Interfaces manifiestas](./seccion-2-4.md): la raíz como caja negra, un programa sin estado,
  el estado que entra y sale de la mano de una semilla, y la firma de una función.
- [2.5 Definir funciones](./seccion-2-5.md): por enumeración, por composición, por casos y
  recursivamente, con el número natural como dato inductivo y su plantilla de dos preguntas.
- [2.6 El modelo de sustitución](./seccion-2-6.md): las reglas numeradas, en orden aplicativo y
  normal, la traza como cadena de igualdades, la recursión generativa con su argumento de
  terminación, y dónde deja de servir el modelo.
- [2.7 Razonamiento ecuacional](./seccion-2-7.md): demostrar con ecuaciones, reemplazando iguales
  por iguales; definiciones implícitas y explícitas, las leyes del `if` y de los pares, y la
  confianza en la llamada recursiva escrita con ecuaciones.
- [2.8 Contratos](./seccion-2-8.md): tipos y firmas, la receta de diseño (firma, propósito,
  ejemplos), cómo elegir los ejemplos, los errores que el contrato anticipa y el contrato de un
  tipo, escrito antes que su representación.

## Ejercicios

Los ejercicios marcados con ★ son el recorrido mínimo de la semana, 13 en total, y están en el
texto de cada sección, en el lugar donde se usan. La lista siguiente los enlaza allí, con su
dificultad: (1) se resuelve con lo que presenta la sección, (2) pide combinar ideas o escribir una
recursión, y (3) pide elaboración propia. Cada sección tiene además su página de práctica, ordenada
por dificultad, y su página de soluciones, explicadas paso a paso; conviene leerlas después de
intentar el ejercicio.

- **2.1 Expresiones y sentencias** ([práctica](./practica-2-1.md), [soluciones](./soluciones-2-1.md)):
  sin ★; la sección es la entrada del capítulo.
- **2.2 El orden de evaluación no importa** ([práctica](./practica-2-2.md),
  [soluciones](./soluciones-2-2.md)):
  - [2-2-01](./seccion-2-2.md#ejercicio-2-2-01) El otro orden (1)
- **2.3 Transparencia referencial** ([práctica](./practica-2-3.md),
  [soluciones](./soluciones-2-3.md)):
  - [2-3-01](./seccion-2-3.md#ejercicio-2-3-01) El polinomio de Horner (1)
  - [2-3-02](./seccion-2-3.md#ejercicio-2-3-02) ¿Intercambiables? (1)
- **2.4 Interfaces manifiestas** ([práctica](./practica-2-4.md), [soluciones](./soluciones-2-4.md)):
  - [2-4-01](./seccion-2-4.md#ejercicio-2-4-01) Funciones misteriosas (2)
- **2.5 Definir funciones** ([práctica](./practica-2-5.md), [soluciones](./soluciones-2-5.md)):
  - [2-5-01](./seccion-2-5.md#ejercicio-2-5-01) Conjunción e implicación por enumeración (1)
  - [2-5-02](./seccion-2-5.md#ejercicio-2-5-02) ¿Es primo? (2)
- **2.6 El modelo de sustitución** ([práctica](./practica-2-6.md),
  [soluciones](./soluciones-2-6.md)):
  - [2-6-01](./seccion-2-6.md#ejercicio-2-6-01) La traza de 3 por 5 (1)
  - [2-6-02](./seccion-2-6.md#ejercicio-2-6-02) ¿Qué regla se usa? (2)
  - [2-6-03](./seccion-2-6.md#ejercicio-2-6-03) ¿Son coprimos? (1)
- **2.7 Razonamiento ecuacional** ([práctica](./practica-2-7.md),
  [soluciones](./soluciones-2-7.md)):
  - [2-7-01](./seccion-2-7.md#ejercicio-2-7-01) La ley del if, caso falso (1)
  - [2-7-02](./seccion-2-7.md#ejercicio-2-7-02) Un par hecho de procedimientos (1)
- **2.8 Contratos** ([práctica](./practica-2-8.md), [soluciones](./soluciones-2-8.md)):
  - [2-8-01](./seccion-2-8.md#ejercicio-2-8-01) La receta con cadenas (1)
  - [2-8-02](./seccion-2-8.md#ejercicio-2-8-02) Dominio y recorrido (1)

Las páginas de práctica tienen 87 ejercicios más, que son más de los que caben en la semana. Las
cuatro horas de práctica del tiempo estimado alcanzan para este recorrido sugerido; el resto es
práctica optativa, con solución y pruebas:

- 2.1: [2-1-01](./practica-2-1.md#ejercicio-2-1-01) De sentencias a una expresión (1)
- 2.2: [2-2-02](./practica-2-2.md#ejercicio-2-2-02) Cuando el orden sí importa (2)
- 2.4: [2-4-02](./practica-2-4.md#ejercicio-2-4-02-tablas) Dominio y codominio (1)
- 2.5: [2-5-03](./practica-2-5.md#ejercicio-2-5-03) Mínimo de tres (1),
  [2-5-05](./practica-2-5.md#ejercicio-2-5-05) Año bisiesto (1) y
  [2-5-15](./practica-2-5.md#ejercicio-2-5-15) Mayor, con el orden de las preguntas (2)
- 2.6: [2-6-04](./practica-2-6.md#ejercicio-2-6-04) Trazas de expresiones anidadas (1),
  [2-6-11](./practica-2-6.md#ejercicio-2-6-11) Contar pasos (1),
  [2-6-12](./practica-2-6.md#ejercicio-2-6-12) Trazas con definiciones y cond (2) y
  [2-6-14](./practica-2-6.md#ejercicio-2-6-14) Aplicativo y normal (2)
- 2.7: [2-7-03](./practica-2-7.md#ejercicio-2-7-03) Resto y anteponer (1) y
  [2-7-09](./practica-2-7.md#ejercicio-2-7-09) cons no confunde (2)
- 2.8: [2-8-05](./practica-2-8.md#ejercicio-2-8-05) Pruebas que recorren cada rama (1) y
  [2-8-12](./practica-2-8.md#ejercicio-2-8-12) Precondiciones (2)

## Resumen

| Sección | Ideas que se incorporan |
|---|---|
| 2.1 Expresiones y sentencias | Una expresión vale algo y una sentencia cambia algo; un programa es una función de la entrada a la salida; qué es un valor (su propiedad) frente a cómo se calcula; la misma cuenta con asignaciones y con `let*`; el `if` que vale algo; programar sin asignación, como programar sin `goto` |
| 2.2 El orden de evaluación no importa | Una expresión sin efectos se reduce en cualquier orden y vale lo mismo; la seudofunción, que modifica algo fuera de ella, hace que el orden cambie el valor |
| 2.3 Transparencia referencial | Reemplazar iguales por iguales; la subexpresión repetida se calcula una vez, y el árbol de la expresión se vuelve un grafo; dos funciones hechas igual son intercambiables mientras no tengan estado; el contador con `set!` rompe la regla; los nombres terminados en `!` |
| 2.4 Interfaces manifiestas | Todo lo que una función usa entra por sus argumentos y todo lo que produce sale como su valor; la caja negra; un programa entero sin estado; el estado que entra y sale, como la semilla de `aleatorio`; la firma, escrita como dato |
| 2.5 Definir funciones | Por enumeración, por composición, por casos y recursivamente; el natural como dato inductivo, cero o sucesor de otro natural, y su plantilla de dos preguntas, que pregunta por 0 antes de calcular el predecesor |
| 2.6 El modelo de sustitución | Las reglas numeradas, en orden aplicativo y en orden normal; la traza como cadena de igualdades; la recursión generativa (el mcd de Euclides) y el argumento de terminación (la potencia rápida); la asignación, donde el modelo deja de servir |
| 2.7 Razonamiento ecuacional | Demostrar reemplazando iguales por iguales y citando la justificación de cada paso; definiciones implícitas y explícitas; la ley del `if`; las leyes de los pares; la confianza en la llamada recursiva, escrita con ecuaciones |
| 2.8 Contratos | Tipos, dominio y recorrido; la receta de diseño: firma, propósito, ejemplos y definición; elegir los ejemplos por los bordes y por las cláusulas; los errores y las precondiciones que el contrato anticipa; el contrato de un tipo, escrito antes que su representación |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- Sin asignación, el valor de una expresión depende solo del valor de sus partes.
- Por eso el orden de cálculo no cambia el resultado, y una expresión se puede reemplazar por otra
  que valga lo mismo.
- Por eso, también, se puede calcular a mano por sustitución y demostrar con ecuaciones, como en
  álgebra.
- Una función se describe por lo que recibe y lo que devuelve, antes de escribirla: su contrato.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| El orden de evaluación (2.2) y los órdenes aplicativo y normal (2.6) | Capítulo 6: el orden de evaluación y los cálculos que no terminan (6.1), y las estrategias de reducción con la propiedad de Church-Rosser (6.5); Parte IV, donde el estilo de paso de continuaciones escribe el orden en el programa y las máquinas abstractas CC, SCC, CEK y CK lo formalizan |
| La subexpresión que se calcula una vez, el árbol que se vuelve grafo (2.3) | Capítulo 6 (6.2): la evaluación diferida calcula cada promesa una sola vez |
| El estado que entra y sale: la semilla de `aleatorio` (2.4) | Capítulo 3 (3.7), que pasa el estado de mano en mano para generar listas al azar |
| El natural como dato inductivo y su plantilla (2.5) | Capítulo 3: la lista, vacía o un `cons`, con la misma plantilla (3.1); capítulo 4: los árboles |
| La firma (2.4) y el contrato (2.8) | Capítulos 3 a 6, que acompañan las funciones con su contrato; capítulo 5 (5.1), con las firmas de las funciones que reciben funciones; recuadros «La misma idea en Haskell / ML» desde 3.1, con las firmas de tipos, la inferencia y el polimorfismo |
| La precondición escrita en el contrato (2.8) | Capítulo 3 (3.2): qué hacer cuando la lista es más corta que la posición pedida |
| El contrato de un tipo, antes que su representación (2.8) | Capítulo 3 (3.8), con los conjuntos; capítulo 4 (4.1 y 4.2), con los registros y los árboles detrás de constructores y selectores |
| La traza de una lista y el molde «transformar» (2.6) | Capítulo 3 (3.5), que enseña a escribirlo |
| La recursión generativa, la terminación y el proceso que no crece (2.6) | Capítulo 3: el proceso iterativo y el acumulador (3.7), y el costo de un proceso, con la potencia rápida (3.10) |
| `primo?`, `mcd`, `coprimos?` y φ (2.5–2.7) | Capítulo 3: los primos en un rango y Goldbach (3.6), los factores primos (3.7) y la φ mejorada, comparada contando pasos (3.10) |
| El modelo de sustitución y la regla de aplicación (2.6) | Capítulo 6: la sustitución sin captura (6.4) y la reducción β (6.5); capítulo 9, el reductor del cálculo lambda |
| Las leyes de los pares y el par hecho de procedimientos (2.7) | Capítulo 3 (3.1), con las leyes de las primitivas de listas; capítulo 5 (5.7), con los datos hechos de funciones; capítulo 6 (6.6), con los pares de Church |
| El razonamiento ecuacional y la confianza en la llamada recursiva (2.7) | Capítulo 6 (6.8): la prueba por inducción sobre naturales y sobre listas |
| La asignación y el contador (2.3), donde el modelo de sustitución deja de servir (2.6) | Parte II, que levanta la restricción de no tener efectos; Parte III, con el modelo de entornos de *Structure and Interpretation of Computer Programs* |
