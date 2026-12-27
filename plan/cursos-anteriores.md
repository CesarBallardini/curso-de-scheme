# Cursos anteriores: de qué material salen los ejemplos y ejercicios

Propuesta de enfoque para convertir el material de cursos anteriores en los ejemplos y ejercicios
del curso. Reúne cinco fuentes: los cuatro inventarios de
[banco-de-ejercicios](banco-de-ejercicios/) y el material de la cátedra de Paradigmas de
Programación de UTN FRSF. Les agrega L-99 ([l-99.md](l-99.md)). Para cada sección de la Parte I
([parte-1.md](parte-1.md)) propone una selección que cabe en las 11 h semanales; para las Partes
II–IV, la columna vertebral.

Convenciones:

- **Ids.** Se citan tal como figuran en cada inventario. Los de
  [mit-6001.md](banco-de-ejercicios/mit-6001.md) llevan aquí el prefijo `MIT-` (`MIT-P2-4`,
  `MIT-L13-ej8`, `MIT-FA02-P1-1`), porque `P2-4` es un proyecto de 6.001 y no tiene relación con
  L-99 P02. Los problemas de L-99 se escriben `L-99 P07`.
- **Ids FRSF.** Son propios de este documento, porque el material de la cátedra no está
  inventariado:
  - `FRSF-guia1-ejN` y `FRSF-guia2-ejN`: Guía 1 (cálculo lambda, 6 ejercicios) y Guía 2
    (programación en Scheme, 43 ejercicios).
  - `FRSF-rkt01-moldeN`: los seis moldes de recursión de `01-intro 16-11.rkt`.
  - `FRSF-rkt03-BN`: los ejercicios de orden superior `B1`–`B6` de `03-ejercicios_FOS_y_arboles.rkt`.
  - `FRSF-fos-…`: ejemplos y ejercicios de `fos.pdf` y de la serie «PPF – FOS».
  - `FRSF-clase2411-…`: el código de `Clase 24-11-2026 Comisión A.rkt`.
  - `FRSF-clase2511-formas`: las formas especiales de `Clase 25-11-2026 Comisión C - parte 1.rkt`.
  - `FRSF-carcdr-ejN`: la hoja de `cons`/`car`/`cdr` de 2022.
  - `FRSF-mc-N`: el conjunto de opción múltiple, 13 preguntas.
  - `FRSF-varios-ejN`: `Ejercicios varios de exámenes.pdf`.
  - `FRSF-tp3-2C2025-A-N` y `FRSF-tp3-2C2025-C-N`: los dos TP3 de 2025.
  - `FRSF-lambda-…`: las clases de cálculo lambda y sus resoluciones.
  - `FRSF-parcial-<cuatrimestre><año>-ejN` y `FRSF-recup-…`: parciales y recuperatorios. Los que
    son escaneos sin texto llevan un sufijo descriptivo (`FRSF-parcial-2C2023-calkin-wilf`).
- **Archivos FRSF.** Se citan por ruta entre comillas invertidas: están en `libros/curso-utn/`,
  que no se versiona, y no se enlazan.
- **Marcas.** **[inferido]** marca una conclusión propia, que no se leyó en una fuente. Las
  descripciones de los ítems son siempre redacción propia.

## Índice

1. [Propósito y fuentes](#1-proposito-y-fuentes)
2. [Enfoque propuesto](#2-enfoque-propuesto)
3. [Tipos de ejercicio para Verificar](#3-tipos-de-ejercicio-para-verificar)
4. [Parte I, sección por sección](#4-parte-i-seccion-por-seccion)
5. [Proyectos integradores (capítulos 7 a 10)](#5-proyectos-integradores-capitulos-7-a-10)
6. [Partes II, III y IV](#6-partes-ii-iii-y-iv)
7. [Equivalencias entre fuentes](#7-equivalencias-entre-fuentes)
8. [Huecos](#8-huecos)
9. [Alineación con FRSF](#9-alineacion-con-frsf)
10. [Próximos pasos](#10-proximos-pasos)

## 1. Propósito y fuentes

El objetivo es elegir, para cada sección del curso, los mejores ejemplos y ejercicios ya
probados en otros cursos, sin repetir problemas y sin copiar enunciados. Cuando una sección queda
sin material, se marca para escribirlo de cero.

| Fuente | Qué contiene | Filas o ítems | Inventario |
|---|---|---|---|
| HtDP e Indiana | HtDP 2.ª y 1.ª ed., Northeastern CS2500, Rice COMP 210, Brown CS 17, Indiana C211 y C311/B521 | 1219 | [htdp-indiana.md](banco-de-ejercicios/htdp-indiana.md) |
| MIT | 6.001 (OCW 2005, otoño 2002, 1996–1998, MIT Press), 6.090, 6.037, videos de 1986 | 898 | [mit-6001.md](banco-de-ejercicios/mit-6001.md) |
| Berkeley | CS61A de la era Scheme, CS3 (*Simply Scheme*), los componentes Scheme de CS61A en Python | 847 | [berkeley-cs61a-cs3.md](banco-de-ejercicios/berkeley-cs61a-cs3.md) |
| Cursos en castellano | Alicante, Córdoba (España), U. de Chile, UCA, UNAM, TEC, UTN FRBA (con Mumuki), FRC y otros | 507 | [cursos-en-castellano.md](banco-de-ejercicios/cursos-en-castellano.md) |
| UTN FRSF (la cátedra destinataria) | Guía 1 (6 ej.) y Guía 2 (43 ej.); 15 archivos `.rkt` de clase; teoría de cálculo lambda y de Scheme; 13 preguntas de opción múltiple; 13 parciales y recuperatorios (2015–2026; 7 escaneados); 2 TP3; una recopilación de exámenes (6 ej.) | unos 200 ítems [inferido: cuenta propia] | `libros/curso-utn/2026-11-30-audit-utn-frsf.md` (no versionado) |
| L-99 | 88 problemas, ya repartidos en los capítulos 1–5 | 88 | [l-99.md](l-99.md) |

**Licencias.** El detalle está en la sección 2 de cada inventario. Resumen:

| Situación | Material | Qué se puede hacer |
|---|---|---|
| Adaptable con atribución, sin fines de lucro y compartiendo igual | MIT OCW 6.001 de 2005 (`MIT-L…`, `MIT-P…`, `MIT-Q…`), otoño 2002 (`MIT-FA02-…`) y 6.090: CC BY-NC-SA 4.0 («You must give appropriate credit»). Alicante OCW 2006-07 (`UA06-…`) y Navas (`NAV-…`): CC BY-NC-SA 3.0, con declaraciones contradictorias en Alicante | Adaptar el enunciado citando autores, curso y licencia, y publicar la página adaptada bajo la misma licencia |
| Adaptable solo junto con SICP | Problemas de MIT Press de 1996 (`MIT-MITP-…`): «non-commercial use in conjunction with the book» | Sirven para la Parte III, que usa SICP. En la Parte I se prefiere su gemelo de OCW o una redacción de cero |
| Adaptable con atribución, compartiendo igual | Mumuki de FRBA (`MK-…`): CC BY-SA 4.0. *Composing Programs* (texto de CS61A en Python): CC BY-SA 3.0 | Adaptar citando la fuente. BY-SA y BY-NC-SA no se pueden mezclar en una misma página |
| Código bajo GPL v2 | Programas de *Simply Scheme* (`simply.scm`) | Publicar con su aviso de licencia (Parte II) |
| Sin derivadas (ND) | HtDP 2e (CC BY-NC-ND), PrePLAI (`PRE-…`), apunte de FRC (`FRC-…`) | Solo la idea: enlace y enunciado propio |
| Sin licencia o con todos los derechos reservados | Términos 1996–1998 de MIT (`MIT-FT96-…` a `MIT-ST98-…`), 6.037, CS61A de Harvey, exámenes de CS3, `cs61a.org`, CS2500, COMP 210, CS 17, C211, C311, Alicante actual (`UA-…`), Córdoba, Chile, UNAM, TEC, guías y parciales de FRBA, L-99 | Solo la idea: enunciado propio con otros datos y crédito («Basado en …») |
| Material de cátedra | UTN FRSF | Los enunciados también se reescriben, con otros datos, y no se publica ningún archivo de la cátedra. En cambio, el curso **adopta las convenciones de la cátedra**: representación de árboles, notación lambda, vocabulario y formato de examen. Ver 2.8 y 2.9 |

Por la regla del curso de redactar todo de nuevo, la mayoría de los ítems terminan como **ideas
con crédito**, aunque la licencia permita adaptar. Adaptar solo conviene cuando ahorra mucho
trabajo, como el torneo del dilema del prisionero de MIT P2 o las carreras de Mumuki. En ese caso,
la página adaptada lleva su propia nota de licencia [inferido].

## 2. Enfoque propuesto

Doce ideas, cada una con la fuente de la que sale.

### 2.1 La receta de diseño, en R5RS

Cada enunciado se presenta con la receta: datos, firma, propósito, ejemplos, plantilla, definición
y pruebas. Los ejemplos se escriben como `E ⇒ v` y son las pruebas que corre Verificar.

Fuente: HtDP, ver [bibliografia.md](bibliografia.md), recomendación 1. Se adapta así:
`check-expect` pasa a Verificar, `define-struct` pasa a listas con constructor y selectores, y un
`error` pasa a devolver `#f` o un símbolo.

### 2.2 Predecir antes de ejecutar

Cada sección abre con una tabla de expresiones ordenadas por dificultad. El estudiante anota el
valor que espera y recién después pulsa **Ejecutar**.

Fuentes: Alicante (`UA-P01-E1`), MIT (`MIT-P0-2`), las preguntas que se desbloquean en CS61A en
Python y la hoja de `cons`/`car`/`cdr` de FRSF (`FRSF-carcdr-ej2`–`ej6`).

### 2.3 El modelo de sustitución como reglas numeradas

El capítulo 2 presenta pocas reglas numeradas: evaluar los operandos, reemplazar el nombre por su
valor, aplicar la `lambda` sustituyendo, y la regla de las formas especiales. Cada paso de una
traza cita el número de la regla que usa.

- **De Alicante** (`UA-T2-1.4`) se toman las cuatro reglas, con la cuarta en variante aplicativa y
  normal.
- **De FRSF** se toman las **seis reglas de la sustitución `[N/x]M`** de la clase de cálculo
  lambda (`FRSF-lambda-sust`), con las que se resuelve cada paso de la reducción.

En 6.5 se muestra que aplicar una `lambda` en el capítulo 2 era la **regla β**
(`(λx.M N) = [N/x]M`). La cátedra describe esa regla como reemplazar el **argumento nominal** por
el **argumento efectivo**.

### 2.4 Los seis moldes de recursión de FRSF

La plantilla del capítulo 3 son los seis moldes que la cátedra enseña en `01-intro 16-11.rkt`:

| Molde | Caso base | Caso recursivo |
|---|---|---|
| 1. Acumular | 0 o 1 | Operar con `(car l)` y el resultado de `(f (cdr l))` |
| 2. Buscar | `#f` | Si el `car` es el buscado se devuelve; si no, se sigue con el `cdr` |
| 3. Transformar | `'()` | `(cons (g (car l)) (f (cdr l)))` |
| 4. Filtrar | `'()` | Dos ramas: se agrega el `car` o se saltea |
| 5. Máximo | Queda un solo elemento | Comparar el `car` con el máximo del resto, guardado con `let` |
| 6. Árbol | Árbol vacío | Combinar la raíz con `(f izq)` y `(f der)` |

Cada molde tiene plantilla, ejemplo y traza. Van con la consigna «confiar en la recursión», que
también usa Alicante, y con la **regla de oro**: un selector por campo, y en el resto del código
nunca `cadr` sobre un registro.

En el capítulo 5 cada molde se vuelve una función de orden superior: el 3 es `map`, el 4 es
`filtrar` y el 1 es `plegar`.

### 2.5 Un problema, varias técnicas

El mismo ejercicio se resuelve primero con recursión directa, después con recursión de cola y
después con orden superior. Luego se prueba que las versiones son equivalentes (2.7 y 6.8).

Fuentes:
- FRSF: la Guía 2 pide los ej. 19 y 20 primero con recursión y después «otra vez» con `map` y
  `filtrar` (`03-ejercicios_FOS_y_arboles.rkt`).
- FRBA: el hilo de «múltiplo de».
- Alicante: dos versiones de cada función.
- CS3: el caso «Difference Between Dates».

### 2.6 La misma interfaz sobre dos representaciones

Se escribe con selectores y después se cambia la representación sin tocar a los clientes.
Verificar corre las mismas pruebas con las dos representaciones.

Fuentes: CS61A (`61A-MT1-2.P6a/b`, `PY-sp22-hw07.kwlist`) y el semáforo de HtDP
(`HtDP2e-ej-59`–`61`).

FRSF da un caso real. La Guía 2 y `01-intro 16-11.rkt` representan el árbol vacío con `'()`. La
clase del 24/11 (`FRSF-clase2411-arbol`) y el parcial 1C-2023 lo representan con `'nil`. Con
`arbol-vacio?` como selector, el código no cambia.

### 2.7 Tres niveles de ejercicio, alineados con las tres guías de FRSF

La planificación de FRSF tiene tres guías por paradigma:
1. **Conceptual**, independiente del lenguaje.
2. **Problemas simples** para introducir el lenguaje.
3. **Problemas más complejos.**

El curso marca tres niveles:
- **★**: el recorrido mínimo. Cada semana incluye al menos un ítem conceptual (como la guía 1:
  predecir, opción múltiple, analizar un término) y varios problemas simples (como la guía 2).
- **Ejercicio**: práctica de la sección.
- **Desafío**: problemas compuestos, con el nivel de la guía 3 o del Ej. 4 de un parcial.

Fuentes: los tres niveles de C311 (obligatorio, desafío, «postre»), los «Extra for experts» de
CS61A y los ejercicios «de ampliación» de Alicante.

### 2.8 El vocabulario de la cátedra

El curso usa los términos de la clase de cálculo lambda (`Cálcula Lambda 2025-2C.pdf`), de
`fos.pdf` y de los parciales:

- **cálculo lambda**: «abstracción funcional», «aplicación funcional», «argumento nominal» y
  «argumento efectivo», «regla β», «redex», «forma normal», «orden normal», «orden aplicativo»;
- **funciones**: «FOS» (función de orden superior) y «recursión de cola»;
- **listas**: «molde».

Junto a cada uno va el término que usan otras fuentes, del glosario de
[cursos-en-castellano.md](banco-de-ejercicios/cursos-en-castellano.md):
- «recursividad», como dice FRBA;
- «clausura», como dice Alicante.

**Corrección.** Ese inventario afirma que la UTN no enseña recursión de cola. FRSF sí la enseña:
es un contenido de la Unidad 7 y `fos.pdf` le dedica cinco diapositivas.

### 2.9 Árboles y términos con la notación de la cátedra

**Árboles binarios.** Se escriben `(raíz izq der)`, con `'()` como árbol vacío y la hoja como
`(x () ())`. Los selectores llevan los nombres de la cátedra: `crea-arbol`, `crea-hoja`,
`arbol-raiz`, `arbol-izq`, `arbol-der` y `arbol-vacio?`. Coincide con la representación de L-99
que ya fija [l-99.md](l-99.md).

**Términos lambda.** Se escriben como en la Guía 1:
- la abstracción va sin paréntesis: `λx.M`;
- la aplicación va siempre entre paréntesis y con dos términos: `(M N)`;
- la sustitución se escribe `[N/x]M`.

Con esa gramática, «¿es un término válido?» tiene respuesta exacta. Para manipular términos en
Scheme (6.4) se propone una representación como lista que se traduce de ida y vuelta a esa
notación [inferido].

### 2.10 Datos como base de registros

Los TP3 y el Ej. 4 de los parciales de FRSF representan una «base de datos» como una lista de
registros con selectores. Los ejercicios de 3.9, 4.1 y 5.3–5.6 usan ese formato: animales de una
veterinaria, personas, planillas de notas, partidos.

Fuente: FRSF, `TP3-Scheme-Ejemplo-Enunciado.pdf` y los parciales 2022–2026.

### 2.11 Restricciones explícitas

Algunos ejercicios fijan restricciones de forma: «sin `if`», «sin `length`», «una sola
expresión», «sin recursión explícita». Además, no se acepta como solución la primitiva que ya
resuelve el ejercicio: `concatenar` no se escribe con `append`. Verificar comprueba estas
restricciones mirando el código.

Fuentes: FRBA (restricciones) y C311 (la regla de la primitiva).

### 2.12 Hilos conductores

Un mismo dominio vuelve de capítulo en capítulo. Hay tres hilos:
- el **cifrado de César**, en 2.5, 3.5 y 5.9;
- **«múltiplo de»**, en 1.6, 2.5, 2.7 y 5.5;
- una **base de registros al estilo de los TP de FRSF**, en 3.9, 4.1, 5.3 y el proyecto del capítulo 8.

Fuentes: Alicante y FRBA.

## 3. Tipos de ejercicio para Verificar

Verificar corre en el navegador. Cada formato dice qué entrega el estudiante y qué comprueba
Verificar; algunos necesitan herramientas que hay que escribir (ver 10).

| # | Formato | Qué entrega el estudiante | Cómo lo comprueba Verificar | De dónde sale |
|---|---|---|---|---|
| 1 | Escribir una función | Una definición | Pruebas ocultas (las mismas de la CI) y el chequeo de pureza y de R5RS | Todas las fuentes. Ej. 3 y 4 de los parciales FRSF |
| 2 | Predecir el valor | Para cada `E`, el valor `v` escrito como dato, o una de las palabras `error`, `no-termina`, `procedimiento`, `promesa` o `nada` | Evalúa `E` en un worker con tiempo límite y compara con `equal?` | `UA-P01-E1`, `MIT-P0-2`, `61A-L1b.1`, `FRSF-carcdr-ej2`–`ej5` |
| 3 | Opción múltiple o verdadero/falso | El índice de cada opción elegida; puede haber varias correctas (`FRSF-parcial-1C2015-ej1.4`) | Compara con la clave, que viaja codificada en la página (`src/core/predict/choices.ts`): sirve para autoestudio, no para evaluar | Ej. 1 de todos los parciales FRSF, `FRSF-mc-1`–`13`, `MIT-Q1-13`–`18` |
| 4 | Analizar un término lambda | (a) si el término es válido; (b) la lista de redex, como subtérminos; (c) la tabla de ocurrencias libres y ligadas, como `((x 1 2) (y 0 1))`; (d) la reducción a forma normal paso a paso, como lista de términos y con la estrategia indicada | Un analizador de la notación de la cátedra comprueba (a). Una función de redex resuelve (b) y una de ocurrencias resuelve (c). Para (d) controla que cada paso sea exactamente una reducción β del redex que elige la estrategia, igualdad salvo renombrado α, y que el último término no tenga redex | Ej. 2 de los parciales FRSF, `FRSF-guia1-ej1`–`ej6`, `FRSF-lambda-resol-2013` |
| 5 | Sustitución con reglas | El resultado de `[N/x]M` y, opcionalmente, el número de regla de cada paso | Compara salvo renombrado α; los números de regla se comparan con los de la solución | `FRSF-guia1-ej5`, `FRSF-lambda-sust`, `FRSF-mc-13` |
| 6 | Traza de sustitución en Scheme | Una lista de expresiones `E0 … En` | Cada `Ei+1` debe salir de `Ei` por un paso del modelo de sustitución del curso, que hay que escribir. Versión mínima: todas las `Ei` valen lo mismo y `En` es un valor | `HtDP2e-ej-21`, `-22`, `-121`, `-122`; trazas de `FRSF-rkt01-molde1` y `molde3`; `UA-P02-E4a` |
| 7 | Encontrar el error | Una prueba (entrada y valor esperado) que la versión con errores falla y la correcta pasa | Corre las dos versiones | `CS2500-F17-Ex1-4`, `CS3-fa91-f-P4a`, `CS3-fa92-f-P4a`–`d`, `61A-MT2-2.P5` |
| 8 | Completar el hueco | La expresión que falta, o «imposible» | Inserta la expresión y corre las pruebas | `MIT-Q1-19`–`23` (correcto, error o valor equivocado), «completar para que valga» de CS3, `UA-P05-E3` |
| 9 | La misma función con y sin orden superior | Dos definiciones | Las mismas pruebas para las dos. La versión A no puede usar `map`, `filtrar` ni `plegar`; la B no puede llamarse a sí misma | `FRSF-guia2-ej19` y `ej20`, y sus versiones en `03-ejercicios_FOS_y_arboles.rkt`; exámenes CS2500 |
| 10 | Dar tres ejemplos de datos | Tres valores | Que los tres cumplan el predicado de la definición de datos, que sean distintos y que cubran las variantes (por ejemplo, uno vacío) | Exámenes CS2500 |
| 11 | Escribir las pruebas | Una lista de casos | La solución pasa todos los casos y cada versión con un error sembrado («mutante») falla al menos uno | `CS3-sp05-mt1-P1a`, `CS3-fa91-mt1-P3d`, `HtDP2e-ej-50` |
| 12 | Contrato | La firma como dato, por ejemplo `((numero numero) -> booleano)` | Compara la firma con la de la solución. El propósito, escrito como texto, no se comprueba | `61A-F3.P1`, `MIT-L6-ej4`, `MK-PTD-1`–`11` |
| 13 | Contar pasos | Una función que devuelve el número de pasos, o una opción entre O(n), O(n log n) y O(n²) | Pruebas, u opción múltiple | `HtDP2e-ej-493`, `-497`, `MIT-Q1-13`–`18`, L-99 P38 |
| 14 | Emparejar | Una lista de pares (llamada, descripción) | Compara con la clave | `MIT-Q2-8`–`12` |
| 15 | Dos representaciones | Dos implementaciones de una misma interfaz | La misma batería de pruebas, cargada una vez con cada implementación | `PY-sp22-hw07.kwlist`, `61A-MT1-1.P7a`–`c` |
| 16 | Restricción de forma | Una definición | Además de las pruebas, Verificar mira el código: formas que no aparecen, llamadas a sí misma, cantidad de expresiones | FRBA, regla de la primitiva de C311 |
| 17 | Recursión de cola | Una definición | Pruebas más un control del código (la llamada a sí misma está en posición de cola) y una prueba con un `n` grande | `FRSF-fos-…-cola`, `UA06-C3-E1`, `61A-F2.P2` |
| 18 | Función que devuelve una función | Una definición de orden superior | Primero comprueba que el resultado de `(f args)` sea un procedimiento y después lo aplica a los casos | Ej. 3 de los parciales FRSF (`reduceIz`, `los-que-cumplen`, `ordenGenerico`, `filtraPlanilla`) |

## 4. Parte I, sección por sección

Las tablas tienen cinco columnas:
- **Ítem**: descripción propia.
- **Rol**: *ejemplo*, *ejercicio ★*, *ejercicio* o *desafío*.
- **Dif.**: dificultad de 1 a 3.
- **Fuente**: el id elegido va primero; los «equiv.» son problemas iguales que se descartan.
- **Adaptación**: lo que hay que cambiar para R5RS puro.

Los problemas de L-99 de cada sección se listan aparte con su rol de [l-99.md](l-99.md) y no se
repiten en la tabla.

**Presupuesto semanal.** Cada semana tiene unas 11 h: 4 de lectura y ejemplos, 3 de ★ y 4 para el
resto. Los capítulos 3 y 4 ya traen muchos problemas de L-99, así que la selección propia les suma
pocos ★. Los capítulos 1, 2 y 6, con poco o nada de L-99, son los que más ★ reciben de los cursos
anteriores.

### Capítulo 1 — Arranque rápido

#### 1.1 El intérprete

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Tabla de unas veinte expresiones para predecir, de fácil a difícil: `(+)`, un procedimiento como valor, un carácter | ejercicio ★ | 1 | `UA-P01-E1`; equiv. `MIT-P0-2`, `61A-L1a.2a`, `MIT-6090-HW1-2` | Formato 2. Evitar el valor de `define`, que R5RS no especifica |
| Repaso de la cátedra: operador primero, `define`, `lambda` con nombre y sin nombre, listas | ejemplo | 1 | `FRSF-rkt01-repaso` (sección 0 de `01-intro 16-11.rkt`) | Ninguna |
| Valor y tipo de expresiones sueltas | ejercicio | 1 | `MIT-6090-HW1-2` | Formato 2, con el tipo como símbolo |

#### 1.2 Datos simples

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Exactos, racionales e inexactos; cuántos argumentos aceptan `+ - * /` | ejercicio ★ | 1 | `UCO-P1-E2` (elegir unos 10 casos de 30); equiv. `HtDP2e-ej-1` | Ninguna |
| El orden de una suma inexacta cambia el resultado; con exactos no | ejercicio | 1 | `CS2500-S23-Lab11-3`; equiv. `HtDP2e-ej-419`, `-420` | Ninguna |
| Predicados de tipo | ejercicio | 1 | `UCO-P2-E1` (acortado) | Ninguna |

#### 1.3 Datos compuestos

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Armar cuatro listas anidadas con `cons` a partir de tres símbolos ya definidos | ejercicio ★ | 1 | `FRSF-carcdr-ej1`; equiv. `PY-fa22-disc10.build-list`, `MIT-6090-HW4-3` | Datos propios |
| Completar las tablas de `(car (cons a l))` y `(cdr (cons a l))`; valor de `cons` con pares impropios | ejercicio ★ | 1 | `FRSF-carcdr-ej2`, `ej3`; equiv. `UA-P01-E2`, `E3`, `61A-MT1-2.P1b` | Formato 2 |
| La cadena `c…r` que llega a un elemento de una lista anidada | ejercicio | 1 | `FRSF-carcdr-ej4`, `ej5`; equiv. `UA-P01-E4`, `CS3-su98-mt1-P3` | Ninguna |
| Verdadero o falso con `list?`, `null?` y `eq?` | ejercicio | 1 | `FRSF-carcdr-ej6` | Formato 3 |
| Comparar `append` y `cons` aplicados a un `cadddr` (opción múltiple de parcial) | ejercicio | 2 | `FRSF-parcial-2C2022-ej1d` | Formato 3 |
| Escribir una lista para la que `cdadr` dé `()` o un símbolo dado | desafío | 2 | `CS3-fa02-f-P1b`, `P1c` | Ninguna |
| De cadena a lista de caracteres y vuelta | ejercicio | 1 | `HtDP2e-ej-209` | Ninguna |

#### 1.4 Formas

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Fórmulas infijas a prefijas (la cuadrática) | ejercicio ★ | 1 | `UCO-P1-E3`; equiv. `CHI-EJ-1.1`, `COMP210-S03-HW1-1` (SICP 1.2) | Ninguna |
| Formas especiales de R5RS que usa la cátedra; `(if 0 1 2)` y `if` sin alternativa | ejemplo | 1 | `FRSF-clase2511-formas` | Sacar el `if` sin alternativa de lo que se ejecuta |
| ¿Es una expresión, una definición o un error? | ejercicio | 1 | `HtDP2e-ej-116`–`120` (uno combinado) | Formato 3 |
| Por qué el `car` de un símbolo citado dos veces da `quote` | ejercicio | 2 | `61A-L5.2` (SICP 2.55); equiv. `MIT-L9-ej8` | Formato 2 |
| Un `let` dado como dato, transformado en la aplicación de `lambda` equivalente | desafío | 2 | `UA06-C4-E5`; equiv. `PY-sp23-proj04.opt` (vuelve en 6.4) | Ninguna |

#### 1.5 Procedimientos

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `define` más `lambda`; una `lambda` sin nombre aplicada en el acto; `(lambda () 10)` | ejemplo | 1 | `FRSF-rkt01-repaso`, `FRSF-clase2511-formas`; equiv. `MIT-L2-ej1`, `ej2` | Ninguna |
| Perímetro y superficie | ejemplo | 1 | `FRSF-ejemplos-perimetro` (`Codigo-Scheme-Ejemplos.pdf`) | Datos propios |
| Distancia entre dos puntos representados como pares | ejercicio ★ | 1 | `UA-P01-E6a`; equiv. `HtDP2e-ej-1` | Ninguna |
| «Los que tienen la paridad del primero», con cantidad variable de argumentos | ejercicio | 2 | `61A-H4.3` (SICP 2.20); equiv. `MIT-L16-ej5` | Ninguna |
| `apply` dentro de una recursión variádica | ejercicio | 2 | `UA-P04-E4b` | Ninguna |

#### 1.6 Condicionales

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `multiplo?` de uno y de dos argumentos: abre el hilo «múltiplo de» | ejercicio ★ | 1 | `FRBA-G1-E1`, `E2` | De Haskell a Scheme |
| Suma de los cuadrados de los dos mayores de tres | ejercicio ★ | 1 | `61A-L1b.3`; equiv. `CHI-EJ-1.2`, `MIT-FT98-PS1-T1` (SICP 1.3) | Ninguna |
| Raíces reales de una cuadrática, o `#f` si no hay | ejercicio | 1 | `MIT-P1-2`; equiv. `UA-S-5` | Ya devuelve `#f` |
| El semáforo en tres representaciones | ejemplo | 1 | `HtDP2e-ej-59`–`61` | Sin dibujo |
| `and` y `or` devuelven valores, no solo booleanos | ejercicio | 1 | `CS3-fa05-mt1-P1.7`, `P1.8` | Formato 2 |
| Clasificar caracteres con `case` | ejercicio | 1 | `CS2500-S23-Lab2-4`, `-5` | Ninguna |

#### 1.7 Variables léxicas

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Predecir un `let` que intercambia `+` y `-` | ejercicio ★ | 1 | `61A-MT1-3.P1a-3`; equiv. `MIT-Q1-5` | Formato 2 |
| `maximo` con `let` frente a la versión que recalcula el máximo del resto | ejemplo | 1 | `FRSF-rkt01-molde5` | Ninguna; adelanta el molde 5 |
| `let` frente a `let*` | ejercicio | 1 | `61A-MT1-2.P1a-3` | Formato 2 |
| Área de Herón con el semiperímetro en un `let` | ejercicio | 1 | `UCO-P1-E10` | Ninguna |
| Marcar dónde se liga cada nombre | ejercicio | 1 | `HtDP2e-ej-300`, `-303` | Ninguna |

#### 1.8 Primera recursión

L-99: P01 (ejemplo), **P02 ★**, P03 (ejemplo), **P04 ★**. `FRSF-guia2-ej3` (largo de una lista) es
L-99 P04.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Molde «acumular»: `largo` y `suma`, con traza | ejemplo | 1 | `FRSF-rkt01-molde1` (`FRSF-guia2-ej3`, `ej4`) | Ninguna |
| Factorial y Fibonacci, con la traza de `(factorial 3)` | ejercicio ★ | 1 | `FRSF-guia2-ej1`, `ej17`; equiv. `MIT-L3-ej3`, `C311-F15-a1-10`, `a1-12`, `CHI-EJ-1.4`–`1.10` | Ninguna |
| Potencias de n menores que un límite | ejercicio | 1 | `FRSF-varios-ej3` | Ninguna |
| Cociente y resto por restas sucesivas, devueltos como par | ejercicio | 2 | `FRBA08-G3-1.14` | Ninguna |
| Sumar y multiplicar usando solo el sucesor | ejercicio | 1 | `HtDP2e-ej-150`, `-151`; equiv. `MIT-6090-HW2-3` | `add1` se define a mano |
| Una recursión que no achica su argumento: predecir | ejercicio | 1 | `CS3-fa96-mt2-P7a` | Formato 2 con `no-termina` |
| Torres de Hanoi devolviendo la lista de movimientos | desafío | 2 | `UCO-T4-EJ1` | Devolver una lista en vez de imprimir |

### Capítulo 2 — Funciones y transparencia referencial

#### 2.1 Expresiones y sentencias

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| La raíz cuadrada definida por su propiedad, frente a un método que la calcula | ejemplo | 1 | `MIT-L1-ej1` | Ninguna |
| Programa como función matemática: la introducción de la cátedra | ejemplo | 1 | `FRSF-intro` (`PPF Intro 2025-2C.pdf`) | Ninguna |
| Una tubería de cuatro funciones compuestas | ejemplo | 1 | `UA-T2-1.2.5` | Ninguna |

#### 2.2 El orden de evaluación no importa

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `cuadrado (3+4)` reducido de tres maneras distintas | ejemplo | 1 | `FRBA-S4` (idea) | De Haskell a Scheme |
| ¿Qué expresiones podrían cambiar de valor según el orden? Solo las que tienen efectos | ejercicio | 2 | `61A-MT1-3.P4` | Formato 3. Bloque no ejecutable |

#### 2.3 Transparencia referencial

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Contraejemplo: la misma expresión da dos valores antes y después de un `set!` | ejemplo | 1 | `MIT-L12-ej1`; equiv. `UA06-C1-E9`, `61A-L8.4`, `FRBA-S1` | Bloque no ejecutable con la marca de contraejemplo |
| Un polinomio y su forma de Horner son expresiones intercambiables | ejercicio ★ | 1 | `CS2500-S23-HW1-3` | Ninguna |
| ¿Son «el mismo» dos sumadores puros? | ejemplo | 1 | `MIT-L22-ej1` | Ninguna |
| Dar nombre a una subexpresión repetida: ¿cambia algo? | ejercicio | 1 | `HtDP2e-ej-261`; ampliación: `CHI-C1-1` (desafío) | Ninguna |

#### 2.4 Interfaces manifiestas

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Generador pseudoaleatorio puro: `(siguiente-aleatorio semilla)` devuelve el número y la semilla nueva. Es el estado explícito que usan L-99 P23–P25 | ejemplo | 2 | Propio ([l-99.md](l-99.md)) | Ninguna |
| Una auxiliar que depende de una variable global no tiene la interfaz a la vista | ejercicio | 2 | `CS3-sp92-mt2-P3a`, `P3b` | Pasar de Common Lisp a Scheme |
| Escribir el contrato de funciones «misteriosas» (`const`, `flip`, `compose`) y ponerles nombre | ejercicio ★ | 2 | `EF-inferencia`; equiv. `MK-INF-1`–`18`, `FRBA08-G4-1.1` | Recuadro Haskell con el tipo inferido |

#### 2.5 Definir funciones

L-99: P46 (ejemplo), **P31 ★**, **P33 ★**.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Mínimo de tres, por casos y por composición | ejercicio ★ | 1 | `UA-P02-E3` | Ninguna |
| `bisiesto?` reutilizando `multiplo?` | ejercicio | 1 | `FRBA-G1-E5` | Ninguna |
| César sobre un carácter, con cuatro auxiliares | ejercicio | 2 | `UA-P02-E2`; continúa en 3.5 | Ninguna |
| Números perfectos a partir de la suma de divisores | ejercicio | 2 | `FRSF-ejemplos-perfecto` (`Codigo-Scheme-Ejemplos.pdf`) | Ninguna |
| Paridad, doble y producto usando solo sucesor y predecesor | ejercicio | 1 | `CS2500-S23-Lab6-3`–`9` | `add1` y `sub1` propias |
| Un factorial sin caso base: por qué no termina | ejercicio | 1 | `MIT-L3-ej4` | Formato 2 |
| Clasificar un cuadrilátero entre diez tipos | desafío | 3 | `UCO-P2-E12` | Ninguna |

#### 2.6 El modelo de sustitución

L-99: P32 (ejemplo, con traza).

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Las reglas numeradas del modelo de sustitución, con una variante aplicativa y otra normal | ejemplo | 2 | `UA-T2-1.4` (idea); vocabulario de `FRSF-lambda-regla-beta` | Redacción propia |
| Trazas de los moldes (`largo`, `cuadrados`) | ejemplo | 1 | `FRSF-rkt01-molde1`, `molde3` | Ninguna |
| Escribir la traza antes de pulsar Ejecutar | ejercicio ★ | 1 | `HtDP2e-ej-21`, `-22`, `-121`, `-122`; equiv. `MIT-L3-ej2` | Formato 6 |
| Traza de una expresión con pares, en orden aplicativo y en orden normal | ejercicio ★ | 2 | `UA-P02-E4a` | Formato 6 |
| Predecir aplicaciones anidadas de funciones que devuelven funciones (Ej. 1 de parcial) | ejercicio | 2 | `FRSF-parcial-1C2015-ej1.5`, `FRSF-mc-5`, `FRSF-mc-7`, `FRSF-mc-10` | Formato 3 |
| Suma recursiva frente a iterativa (SICP 1.9) | ejercicio | 2 | `MIT-6090-HW4-2` | Formato 6 |

#### 2.7 Razonamiento ecuacional

L-99: P34.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Convertir °C a °F y volver da la identidad: prueba por álgebra | ejercicio ★ | 1 | `FRBA-G1-E6`, `E7` | Prueba escrita, más la prueba de Verificar con casos |
| (n+1)² = n² + 2n + 1 como definición recursiva del cuadrado | ejercicio | 2 | `CS2500-S23-Lab6-10` | Ninguna |
| Las dos versiones de `multiplo?` son iguales | ejercicio | 2 | Idea 3 de FRBA en [cursos-en-castellano.md](banco-de-ejercicios/cursos-en-castellano.md) [inferido] | Ninguna |

#### 2.8 Contratos

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Diseñar con la receta: quitar el primer y el último carácter de una cadena | ejercicio ★ | 1 | `HtDP2e-ej-37`, `-38` | Ninguna |
| Dominio y recorrido de tres procedimientos | ejercicio ★ | 1 | `61A-F3.P1`; equiv. `MIT-L6-ej4` | Formato 12. El tercero usa `set-cdr!`: cambiarlo por uno puro |
| Diseñar pruebas de caja negra | ejercicio | 2 | `CS3-sp05-mt1-P1a`; equiv. `CS3-fa91-mt1-P3d`, `HtDP2e-ej-50` | Formato 11 |
| Dos errores, con una prueba que falle por cada uno | ejercicio | 2 | `CS2500-F17-Ex1-4` | Formato 7 |
| Tipos y contratos de funciones simples y polimórficas | ejercicio | 2 | `MK-PTD-1`–`11` (CC BY-SA); equiv. `MIT-L6-ej24` | Recuadro Haskell |
| Área que devuelve `#f` en vez de llamar a `error` | ejercicio | 1 | `HtDP2e-ej-110` | `error` → `#f` |

### Capítulo 3 — Secuencias, conjuntos y funciones finitas

La plantilla del capítulo son los seis moldes de FRSF (ver 2.4).

#### 3.1 Listas como secuencias

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Cómo pensar una recursión sobre listas: caso base, «confiar en la recursión» | ejemplo | 1 | `FRSF-rkt01` (introducción); equiv. `CHI-RAM-1`, `UA-T2-2.7` | Ninguna |
| `cadr`, `cddr` y `caddr` escritos con `car` y `cdr` | ejercicio | 1 | `PY-sp23-hw08.cadr-caddr` | Ninguna |
| Comprobar las leyes de `cons`, `car` y `cdr` | ejercicio | 1 | `HtDP2e-ej-136` | Ninguna |

#### 3.2 Seleccionar elementos

L-99: **P20 ★**, P21.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Molde «buscar»: `pertenece?` y `primer-mayor` | ejemplo | 1 | `FRSF-rkt01-molde2` (`FRSF-guia2-ej5`); equiv. `HtDP2e-ej-134`, `UA-P03-E1d` | Ninguna |
| El n-ésimo, o `#f` si la lista es más corta | ejercicio | 1 | `FRSF-guia2-ej7` (variante de L-99 P03) | Ninguna |
| ¿Son consecutivos x e y? | ejercicio | 1 | `FRSF-guia2-ej21`; equiv. `CS3-sp92-f-P5a` | Ninguna |
| ¿Prefijo?, ¿sufijo?, ¿uno es prefijo del otro? | ejercicio | 2 | `FRSF-guia2-ej14`, `ej15` | Ninguna |
| Buscar un registro por id en una base | ejercicio | 1 | `FRSF-tp3-2C2025-C-3` | Datos propios |

#### 3.3 Concatenar

L-99: P05 (ejemplo), **P06 ★**, P17, P18, P19. `FRSF-guia2-ej28` (mover los primeros n al final) es
L-99 P19.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `concatenar` | ejercicio | 1 | `FRSF-guia2-ej6`; equiv. `C311-a1-8`, `MIT-L5-ej14` | Sin `append` (formato 16) |
| Intercalar dos listas | ejercicio | 1 | `FRSF-tp3-2C2025-A-2`; equiv. `PY-sp23-hw09.interleave`, `COMP210-S03-HW6-3` | Ninguna |
| Rotar un lugar a la izquierda (el caso n = 1 de P19, como calentamiento) | ejercicio | 1 | `FRSF-tp3-2C2025-A-1` | Ninguna |
| Mezclar dos listas ordenadas | ejercicio | 2 | `UCO-P4-E12`; equiv. `HtDP2e-ej-394`, `UNAM-P2-E8` | Ninguna |
| ¿Es una sublista de otra, también dentro de sublistas? | desafío | 3 | `FRSF-guia2-ej8` | Ninguna |
| Sustituir todas las apariciones de un patrón por otro | desafío | 2 | `FRSF-guia2-ej29` | Ninguna |

#### 3.4 Reducir

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Moldes «acumular» y «máximo» | ejemplo | 1 | `FRSF-rkt01-molde1`, `molde5` (`FRSF-guia2-ej2`–`ej4`) | Ninguna |
| Mínimo de una lista de números | ejercicio ★ | 1 | `FRSF-tp3-2C2025-A-3`; equiv. `UA-P03-E1a`, `CS3-fa92-mt2-P4` | Ninguna |
| La mayor versión de un programa, a partir de los «hechos» como lista (puente con Prolog) | ejercicio | 1 | `FRSF-guia2-ej23` | Ninguna |
| Suma de los elementos en posiciones pares | ejercicio | 1 | `FRSF-tp3-2C2025-A-4`; equiv. `UCO-P4-E11` | Ninguna |
| Nota máxima de un examen dado como lista de ejercicios | ejercicio | 1 | `FRSF-parcial-2C2022-ej4a` | Datos propios |
| Promedio que devuelve `#f` si la lista está vacía | ejercicio | 1 | `HtDP2e-ej-143` | Ninguna |

#### 3.5 Transformar elemento a elemento

L-99: **P14 ★**, P15, P16, **P08 ★**, P09 (ejemplo), P10 (ejemplo), P11, **P12 ★**, P13.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Moldes «transformar» y «filtrar» | ejemplo | 1 | `FRSF-rkt01-molde3`, `molde4` | Ninguna |
| Reemplazar todas las x por y (vuelve en 5.1 con `map`) | ejercicio | 1 | `FRSF-guia2-ej19`; equiv. `61A-L2.2` | Ninguna |
| Partir una lista en menores y mayores que un valor (vuelve en 5.4 con `filtrar`) | ejercicio | 2 | `FRSF-guia2-ej20` | Ninguna |
| César sobre una cadena entera, pasando por listas de caracteres | ejercicio | 2 | `UA-P03-E1c`; equiv. `MIT-FA02-P1-1`, `C211-24-lab7` | Ninguna |
| Suma, resta y producto por escalar de polinomios como listas de coeficientes | ejercicio | 2 | `FRSF-parcial-1C2015-ej3`; equiv. `UNAM-P2-E3` | Datos propios |

#### 3.6 Generar y comparar

L-99: P22 (ejemplo), P39, **P40 ★**, P41, P49.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `eq?`, `eqv?`, `equal?` y `=` sobre varios tipos | ejercicio ★ | 2 | `UCO-P2-E2` (unos 12 casos); equiv. `MIT-L9-ej6` | Formato 2 |
| `iguales?`: igualdad estructural de listas planas | ejercicio | 2 | `61A-H5.10` (SICP 2.54); equiv. `C311-a1-11` | Sin `equal?` (formato 16) |
| Ordenamiento por inserción | ejemplo | 2 | `HtDP2e-mp-11.3`; equiv. `UA-P04-E2bc`, `61A-N3` | Ninguna |
| Una prueba por propiedad que detecta un «ordenamiento» tramposo | ejercicio | 2 | `HtDP2e-ej-186` | Formato 11 |
| Armar una matriz de m × n con 1, 2, 3… por filas | ejercicio | 1 | `FRSF-varios-ej5` | Ninguna |
| Producto cartesiano de varias listas | desafío | 2 | `FRSF-guia2-ej26`; equiv. `HtDP2e-ej-387`, `MIT-ST98-PS8-T1` | Ninguna |

#### 3.7 Rendimiento y recursión de cola

L-99: **P35 ★**, P36, P37, P38, P23 (ejemplo), P24, P25.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Factorial y Fibonacci con y sin recursión de cola, con la pila dibujada | ejemplo | 2 | `FRSF-fos-factorial-cola`, `FRSF-fos-fib-cola`, `FRSF-tailrec` (`Codigo-Tail-Recursion.pdf`); equiv. `MIT-L3-ej5` con `MIT-L4-ej9`, `NAV-10`, `UA-T3-1` | Contar pasos en vez de medir tiempos (formato 13) |
| `longitud` e `invertir` con recursión de cola, escribiendo el invariante del acumulador | ejercicio ★ | 1 | `FRSF-fos-cola-ej` (`fos.pdf`); equiv. `HtDP2e-ej-499`, `-500`, `-493` | Formato 17 |
| `primerosN` recursivo frente a de cola, que agrega al final: ¿cuánto cuesta? | ejercicio | 2 | `FRSF-fos-primerosN` | Formato 13 |
| ¿Proceso recursivo o iterativo? Clasificar cinco procedimientos | ejercicio | 2 | `UA06-C3-E1`; equiv. `61A-F2.P2`, `P3`, `MIT-FT98-Q1-2` | Formato 3 |
| Potencia rápida por cuadrados | ejercicio | 2 | `MIT-L4-ej10` (SICP 1.16); equiv. `61A-H3.1a`, `PY-sp22-lab10.pow`, `CS2500-S23-Lab10-mp2` | Ninguna |
| Horner sobre una lista de bits, iterativo | ejercicio | 1 | `UA-P06-E3b`; equiv. `C311-a1-13` | Ninguna |
| Contar las formas de dar cambio, con la lista de monedas como argumento | desafío | 2 | `61A-L3.3` (SICP 1.2.2, 2.19); equiv. `61A-L3.1` | Ninguna |

#### 3.8 Conjuntos finitos

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Quitar todos los repetidos (no solo los consecutivos, como hace L-99 P08) | ejercicio ★ | 1 | `FRSF-guia2-ej18`; equiv. `PY-sp23-hw09.no-repeats`, `61A-L1b.4`, `FRBA08-G3-1.10` | Preguntar qué aparición se conserva |
| Pertenencia, agregar, unión, intersección y diferencia | ejercicio | 1 | `TEC-EX-22`; equiv. `HtDP2e-ej-393`, `C311-a1-16` | Ninguna |
| Dos representaciones de conjunto, con y sin repetidos, o como lista ordenada | ejercicio | 2 | `HtDP2e-ej-160`; equiv. `PY-sp18-hw08.sets` (SICP 2.61, 2.62) | Formato 15 |
| ¿Todos distintos?; ¿exactamente un par repetido? | ejercicio | 1 | `UA-P03-E2b`, `E2c` | Ninguna |

#### 3.9 Funciones finitas

L-99: P96, que se resuelve con un aceptador genérico (ver abajo).

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Base de ternas (objeto, atributo, valor): leer un valor, y escribir uno devolviendo una base nueva | ejercicio ★ | 2 | `FRSF-guia2-ej31`; equiv. `MIT-ST98-PS4-T3`, `COMP210-S03-HW4-2`, `MIT-L11-ej4`, `ej5` | Datos propios |
| Comisiones de vendedores a partir de dos tablas | ejercicio | 2 | `FRSF-varios-ej1` = `FRSF-guia2-ej42` | Datos propios |
| `assoc` propio con valor por omisión | ejercicio | 1 | `HtDP2e-ej-206` | Ninguna |
| Frecuencia de palabras como lista de asociación ordenada | ejercicio | 2 | `CHI-T11-1`; equiv. `C211-24-ps7a`, `PY-fa17-lab13.tally`, `MIT-FA02-P1-7`–`9` | El texto va en el código |
| Dos representaciones detrás de la misma interfaz de tabla | ejercicio | 2 | `PY-sp22-hw07.kwlist`; equiv. `61A-MT1-2.P6a`, `P6b` | Formato 15 |
| Aceptador genérico con la tabla de transiciones como argumento, probado con el autómata de la cátedra y con el de P96 | ejercicio | 2 | `FRSF-guia2-ej32` con L-99 P96; equiv. `HtDP2e-mp-12.8`, `-ej-230`, `61A-MT2-2.P6a` | La función devuelve `#t` o `#f` |
| Matriz rala: pasar a forma compacta, leer un elemento, escribir uno | desafío | 2 | `FRSF-parcial-2C2018-ej4` = `FRSF-guia2-ej34` | Datos propios |

### Capítulo 4 — Árboles y grafos

#### 4.1 Registros y variantes

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| La regla de oro (un selector por campo) aplicada a una base de animales | ejemplo | 1 | `FRSF-rkt01` (regla de oro), `FRSF-tp3-2C2025-C-1`, `C-2`, `C-4` | Datos propios |
| Consultas sobre la base: contar los adultos, ¿tiene una clasificación?, filtrar por clasificación, el más viejo | ejercicio ★ | 1 | `FRSF-tp3-2C2025-C-5`–`C-8` | Datos propios |
| Figura que es círculo o rectángulo: perímetro, ¿contiene un punto?, trasladar | ejercicio | 2 | `COMP210-S03-HW2-3`; equiv. `61A-LIB-resist`, `MIT-L10-ej4`, `ej5` | Listas etiquetadas |
| Hora del día con cambio de representación | ejercicio | 2 | `61A-MT1-1.P7a`–`c`; equiv. `MIT-ST98-Q1-2` | Formato 15 |
| Pila persistente | ejercicio | 1 | `UNAM-P3-E6`; equiv. `MIT-L12-ej6` | Ninguna |
| Modificar un registro devolviendo uno nuevo | ejemplo | 1 | `UCO-T6-LIBRO`; equiv. `HtDP2e-ej-73` | La versión destructiva queda para la Parte II |

#### 4.2 Árboles binarios

L-99: P54A (ejemplo), **P61 ★**, P61A, P62, **P62B ★**, **P56 ★**, P63, P64, P65, P66, P68.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Representación y selectores de la cátedra; molde «árbol»: `cantidad-nodos`, `pertenece-arbol?` | ejemplo | 1 | `FRSF-rkt01-molde6` (`FRSF-guia2-ej9`, `ej16`) | Ninguna |
| El árbol vacío como `'()` o como `'nil`, ocultado por `arbol-vacio?` | ejemplo | 1 | `FRSF-clase2411-arbol`, `FRSF-parcial-1C2023-ej3` | Formato 15 |
| Recorridos en preorden, inorden y posorden | ejercicio ★ | 1 | `FRSF-guia2-ej11`–`ej13`; equiv. `UNAM-P3-E5`, `HtDP2e-ej-324`, parte de L-99 P68 | Ninguna |
| ¿Es completo? (con una auxiliar de altura) | ejercicio | 2 | `FRSF-guia2-ej10`; equiv. `UA06-C6-E3` | Ninguna |
| ¿Es balanceado? | ejercicio | 2 | `FRSF-parcial-2C2024-balanceado` (escaneado) | Ninguna |
| Elegir, de una lista de árboles con pesos en las hojas, el de menor peso total | ejercicio | 2 | `FRSF-guia2-ej40`; cercano a L-99 P71 y P50 [inferido] | Ninguna |
| Móvil: peso total y equilibrio | ejercicio | 2 | `61A-H5.3` (SICP 2.29); equiv. `C211-24-ps6b` | Ninguna |
| Recorrido por niveles con una cola de árboles pendientes | desafío | 3 | `FRSF-guia2-ej35`; cercano a `61A-N5a` | Ninguna |

#### 4.3 Árboles binarios de búsqueda

L-99: P57 (ejemplo).

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| ¿Son todos menores que v? ¿Es un ABB? | ejercicio ★ | 2 | `61A-MT2-1.P2a`, `P2b`; equiv. `UA-P08-E6` | Ninguna |
| Buscar aprovechando el orden; insertar devolviendo un árbol nuevo | ejercicio | 2 | `HtDP2e-ej-325`, `-326`; equiv. `UA-P08-E7`, `MIT-L13-ej8` | Ninguna |
| Ordenar con un recorrido inorden | ejercicio | 1 | `HtDP2e-ej-324` y el plan | Ninguna |
| Árbol balanceado a partir de una lista ordenada | desafío | 2 | `C211-24-lab12a` | Ninguna |
| Eliminar un nodo | desafío | 3 | `TEC-T1-2.7` | Ninguna |

#### 4.4 Árboles n-arios

L-99: P70B, P70C (ejemplo), **P71 ★**, P72, P73.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Recursión mutua árbol/bosque; `map` sobre los hijos | ejemplo | 2 | `UA-T4-2`; equiv. `61A-N5a` | Ninguna |
| Un árbol que representa palabras binarias: ¿está una palabra en el lenguaje? | ejercicio | 2 | `FRSF-guia2-ej37` | Ninguna |
| Camino de la raíz a una hoja con suma máxima | ejercicio | 2 | `61A-MT2-2.P4`; equiv. `PY-mb-proj.tree-sums` | Ninguna |
| Línea de ensamblado: horas totales y cantidad de estaciones | ejercicio | 2 | `MIT-FT98-PS2-C13`, `C15` (idea); cercano a L-99 P70C | Datos propios |
| Lista de materiales: materias primas necesarias para una unidad de producto | desafío | 3 | `FRSF-varios-ej4` | Datos propios |
| Árbol de directorios: camino a un archivo | desafío | 3 | `HtDP2e-ej-342`; equiv. `CHI-T11-5`–`7` | `error` → símbolo |

#### 4.5 Listas anidadas como árboles

L-99: P07 (ejemplo; es `FRSF-guia2-ej22`), P67, P69, P70.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Contar los átomos de una S-expresión | ejemplo | 1 | `HtDP2e-mp-19.3`; equiv. `MIT-L13-ej2`, `ej3` | Ninguna |
| Profundidad | ejercicio ★ | 2 | `MIT-FA02-Q1-22`; equiv. `HtDP2e-ej-318` | Ninguna |
| Sustituir a cualquier profundidad | ejercicio | 2 | `61A-H4.5`; equiv. `HtDP2e-ej-319`, `UA-P07-E4` | Ninguna |
| Invertir a todas las profundidades | ejercicio | 2 | `61A-L5.3` (SICP 2.27); equiv. `MIT-FA02-Q1-23` | Ninguna |
| Invertir el orden de los niveles de `(a (b (c)))` | ejercicio | 2 | `FRSF-guia2-ej24` | Ninguna |
| Encontrar y corregir el error de un `aplanar` | ejercicio | 2 | `CS3-fa92-f-P4a`–`d` | Formato 7 |

#### 4.6 Expresiones aritméticas

L-99: P47 (ejemplo), P50.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Calculadora prefija: el evaluador | ejemplo | 1 | `61A-LIB-calc`; equiv. `HtDP2e-ej-345`, `-347`, `MIT-L19-ej2`, `ej3` | Sin el bucle lector; código propio |
| Evaluar con un entorno representado como lista de asociación | ejercicio ★ | 2 | `HtDP2e-ej-355`; equiv. `UA06-C6-E5` | Una variable sin valor da un símbolo de error |
| Polinomio como árbol de expresión: evaluarlo y decidir si es una función impar | ejercicio | 2 | `FRSF-guia2-ej36` | Los operadores como símbolos, no como procedimientos |
| Pasar a notación posfija | ejercicio | 1 | Propio (ninguna fuente lo trae) | Ninguna |
| Derivación simbólica, con constructores que simplifican | ejercicio | 3 | `MIT-L9-ej13`, `ej14`; equiv. `PY-sp18-hw09.derive` (SICP 2.56) | Ninguna |
| Integral definida de una función generada por una gramática | desafío | 3 | `FRSF-guia2-ej43` | Ninguna |

#### 4.7 Grafos

L-99: P80 (ejemplo; es `FRSF-guia2-ej41`, y se usan los datos de la cátedra), P87 (ejemplo),
**P81 ★**, P82, **P88 ★**, P89, P86.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Búsqueda genérica: el orden en que se arma la agenda decide si es en profundidad o en anchura | ejemplo | 2 | `MIT-P3-1`, `P3-2a`, `P3-2b`; equiv. `TEC-EX-26`, `HtDP2e-mp-31.2` | La lista de visitados es un argumento. Quedó repartida: la línea que cambia entre las dos búsquedas en 4-7-07 (`MIT-P3-1`, `TEC-EX-26`), y la función genérica en el ★ 7-4-01 del proyecto (`P3-2a`–`c`) |
| Grafo de un proceso productivo: dar la transición, el nodo destino, las actividades sin repetir, y decidir si un proceso es válido | ejercicio ★ | 2 | `FRSF-parcial-1C2023-ej4` | Datos propios |
| Por qué la búsqueda ingenua no termina si hay ciclos | ejercicio | 1 | `MIT-P3-W2`; equiv. `HtDP2e-ej-473` | Formato 3 |
| ¿Es conexo? A partir de las componentes de P88 | ejercicio | 1 | `FRSF-guia2-ej39`; equiv. `USM-T4-8` | Ninguna |
| ¿Tiene ciclos? Prerrequisitos de materias | desafío | 3 | `MIT-MITP-ps5adv-L3`, `L5` (idea) | Datos propios |
| Misioneros y caníbales, en anchura | desafío | 3 | `HtDP2e-mp-33.2` (idea) | Ninguna |

### Capítulo 5 — Funciones de orden superior

#### 5.1 Funciones como valores

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Definición de FOS de la cátedra; las funciones como datos de primera clase; por qué `'(cubo cuadrado)` no es una lista de funciones y `(list cubo cuadrado)` sí | ejemplo | 1 | `FRSF-fos2026-definicion`, `FRSF-fos-listaf` | Ninguna |
| `dos-veces`; `cuatro-veces` como `(dos-veces dos-veces)` | ejemplo | 2 | `FRSF-clase2411-dos-veces`; equiv. `MIT-L6-ej21`, `61A-H2.1e` (SICP 1.41) | Ninguna |
| `mapeo` propio, y con él rehacer `reemplazar` de 3.5 sin recursión | ejercicio ★ | 1 | `FRSF-fos-mapeo`, `FRSF-guia2-ej19` (versión con `map`); equiv. `PY-fa22-disc10.map-fn`, `C311-a1-4`, `CHI-EJ-2.14` | Formato 9 |
| Si `((g) 1)` vale 3, ¿cómo puede ser `g`? | ejercicio | 1 | `61A-L2.3` | Ninguna |
| Opción múltiple sobre FOS | ejercicio | 1 | `FRSF-mc-6`, `FRSF-parcial-1C2015-ej1.4` | Formato 3 |

#### 5.2 Abstracción funcional

L-99: P26 (ejemplo), P27.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `combina`: abstraer el factorial y la sumatoria en una sola función | ejemplo | 1 | `FRSF-fos-combina`; equiv. `MIT-L6-ej6`–`ej8`, `CHI-RAM-3`, `61A-N2` (SICP 1.3.1) | Ninguna |
| `tree-map`: aplicar una función a cada nodo de un árbol | ejercicio | 2 | `61A-H5.4`, `H5.5` (SICP 2.30, 2.31); equiv. `MIT-L13-ej4` | Ninguna |
| Todos los subconjuntos, con `map` | ejercicio | 2 | `61A-H5.6` (SICP 2.32); equiv. `C311-a1-18` | Ninguna |
| Abstraer «qué hacer al encontrar» y derivar `filtrar`, `buscar` y `pertenece?` | desafío | 3 | `CHI-T10-4`–`6` | Ninguna |
| Aplicar a cada nivel de un árbol la función de esa posición en una lista | desafío | 3 | `FRSF-parcial-1C2015-ej4` | Ninguna |

#### 5.3 Secciones y currificación

L-99: **P28 ★**, que reutiliza `ordenGenerico`.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `aplicaSi`: dada una condición y una operación, devuelve una función sobre listas | ejemplo | 1 | `FRSF-fos-aplicaSi` | Ninguna |
| `selecciona`: dada una base, devuelve una función que, dada una actividad, da los nombres; rehacer `pintores` con ella | ejercicio ★ | 2 | `FRSF-varios-ej2` = `FRSF-rkt03-P1` | Formato 18; datos propios |
| `valorExtremo` y `ordenGenerico`: elegir y ordenar según un criterio | ejercicio | 2 | `FRSF-recup-2C2022-ej3`; equiv. `MIT-FA02-P1-12`, `UA-P05-E2`, `HtDP2e-ej-430` | Formato 18 |
| `filtrar` currificado | ejercicio | 2 | `CHI-T10-2` | Ninguna |
| `armaVerificador`: fabricar el verificador de un número autoverificable (ISBN, tarjeta) | ejercicio | 2 | `FRSF-fos2023-verificador` | Los números como lista de dígitos |
| ¿Está ordenada según un comparador?; fabricar el verificador | ejercicio | 1 | `61A-MT1-1.P6a`, `P6b`; equiv. `HtDP2e-ej-292` | Ninguna |

#### 5.4 Filtrar

L-99: P55 (ejemplo), **P58 ★**, P59, P60.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `filtrar` propio, y con él rehacer `partir` de 3.5 sin recursión | ejercicio ★ | 1 | `FRSF-rkt03-B1`, `FRSF-guia2-ej20` (versión con `filtrar`); equiv. `PY-sp23-hw09.my-filter`, `C311-a1-5` | Formato 9 |
| `take-while` y `drop-while` | ejercicio | 2 | `FRSF-rkt03-B2`, `B3`; equiv. `CS2500-F17-Ex2-1`, `FRBA-G4-OSL14` | Ninguna |
| `contar-si` y `suma-elementos-si` | ejercicio | 1 | `FRSF-tp3-2C2025-C-9`, `FRSF-tp3-2C2025-A-5` | Ninguna |
| `los-que-cumplen`: dada una condición, devuelve una función que junta los nodos de un árbol que la cumplen | ejercicio | 2 | `FRSF-parcial-1C2023-ej3`; equiv. `FRSF-parcial-1C2025-map-condicional-arbol` | Formato 18 |
| Generadores de predicados sobre una base de personal | ejercicio | 2 | `MIT-Q1-9`, `Q1-10` | Ninguna |

#### 5.5 Componer y construir

L-99: **P48 ★**.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `composicion` | ejemplo | 1 | `FRSF-fos-composicion`; equiv. `PY-sp23-lab11.composed`, `CS2500-F14-Ex2-4a` (SICP 1.42) | Ninguna |
| `aplica-mapeo` (una lista de funciones aplicadas en cadena) y `aplica-filtro` (devuelve una función) | ejercicio ★ | 2 | `FRSF-rkt03-B5`, `B6`; equiv. `UA06-C4-E6` | Formato 18 |
| Aplicar todas las funciones de una lista a cada elemento | ejercicio | 1 | `FRSF-guia2-ej38`; equiv. `UA-T2-5.6`, `MK-PL` | Ninguna |
| `mapeoPares` sobre elementos consecutivos, y `aplicaMapeos` | ejercicio | 2 | `FRSF-parcial-2C2018-ej3` | Ninguna |
| `Aplica` en una posición y `aplica-all` en todas | ejercicio | 2 | `FRSF-rkt03-B4` | Ninguna |
| `multiplo?` y `bisiesto?` por composición y aplicación parcial (hilo de 1.6) | ejercicio | 2 | `FRBA-G2-E6`, `E7` | Ninguna |

#### 5.6 Reducir y acumular

L-99: P95.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `acumular` de la cátedra; `suma-lista`, `producto-lista` y `componer-funciones` como `(acumular componer id)` | ejemplo | 2 | `FRSF-clase2411-acumular`; equiv. `MIT-L6-ej12`, `ej13`, `C311-a1-17` | Ninguna |
| `reduceIz`: plegar a izquierda sin valor inicial, devolviendo una función | ejercicio ★ | 2 | `FRSF-parcial-2C2022-ej3`; equiv. `HtDP2e-ej-507`, `CS3-sp05-mt2-P1`, `UA-P06-E3a` | Formato 18 |
| El mayor salario de los programadores, con `filtrar`, `map` y máximo | ejemplo | 1 | `FRSF-clase2411-registros` | Datos propios |
| Reescribir funciones del capítulo 3 con `plegar` | ejercicio | 2 | `UA-P05-E4`; equiv. `C311-a1-20`, `HtDP2e-ej-273` | Formato 9 |
| ¿Cuándo coinciden el plegado a izquierda y el plegado a derecha? | ejercicio | 2 | `61A-H5.9` (SICP 2.38); equiv. `CS2500-S23-Lab11-1` | Ninguna |
| Emparejar llamadas a un plegado de árbol con lo que calculan | ejercicio | 2 | `MIT-Q2-8`–`12` | Formato 14 |
| MapReduce de juguete: contar palabras, índice invertido | desafío | 2 | `61A-N4b`, `61A-L13.2a`–`c` | Los datos van como listas |

#### 5.7 Funciones constantes y construcción condicional

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `id` y la función constante; aplicar f o g según p | ejercicio | 1 | `FRBA08-G4-1.2`; `FRSF-clase2411-acumular` (`id` como neutro de `componer`) | Ninguna |
| `map-condicional` con una lista de pares (condición, función) | ejercicio ★ | 2 | `FRSF-parcial-1C2024-map-condicional` (escaneado) | Datos propios |
| Extender un predicado para que también acepte un valor dado | ejercicio | 2 | `C311-a2-3` | `match` → `cond` |

#### 5.8 Funcionales recursivos

L-99: P83, **P84 ★**, P85, P94.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `repetir`: aplicar f n veces | ejercicio ★ | 1 | `FRSF-guia2-ej27`; equiv. `MIT-L7-ej11`, `ej12`, `61A-H2.1f`, `UA06-C2-E7` (SICP 1.43) | Ninguna |
| Cinco candidatos al caso recursivo de `repetir`: ¿correcto, error o valor equivocado? | ejercicio | 2 | `MIT-Q1-19`–`23` | Formato 8 |
| `desplegar` (*unfold*) | ejercicio | 2 | `CS017-F17-HW6-2` | Ninguna |
| Mejora iterativa | desafío | 2 | `61A-H2.1g` (SICP 1.46) | Ninguna |

#### 5.9 Búsqueda

L-99: P90 (ejemplo), P91, P92, P93, P97, P98, P99.

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Permutaciones de una lista | ejercicio | 2 | `PY-sp18-lab13.permutations`; equiv. `HtDP2e-ej-213`, `-214`, `USM-T4-9` | Ninguna |
| ¿Se amenazan dos reinas? (paso previo de P90) | ejercicio | 1 | `HtDP2e-ej-479` | Ninguna |
| Todas las formas de dar cambio (sigue a 3.7) | ejercicio | 2 | `PY-sp18-proj04.list-change` | Ninguna |
| Romper César por fuerza bruta | ejercicio | 2 | `MIT-FA02-P1-3`, `P1-4` | Ninguna |
| Asignar aulas a materias según capacidad y módulo horario | desafío | 3 | `FRSF-guia2-ej25` | Devolver la lista de éxitos |

### Capítulo 6 — Evaluación diferida y cálculo lambda

L-99 no asigna problemas a este capítulo. Las secciones 6.4–6.7 son las que preparan el Ej. 1 y el
Ej. 2 de los parciales de FRSF.

#### 6.1 Orden de evaluación

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| `if` escrito como procedimiento: por qué una función recursiva que lo usa no termina | ejercicio ★ | 2 | `61A-H1.1`; equiv. `UA06-C1-E5`, `CS017-F18-HW2-6`, `MIT-L2-ej6` (SICP 1.6) | Formato 2 con `no-termina` |
| Un argumento que no se usa y no termina, o divide por cero | ejercicio | 1 | `61A-MT1-2.P3`; equiv. `UA-P02-E4b`, `MIT-FT96-PS1-E3`, `CS3-sp94-mt1-P3` (SICP 1.5) | Formato 2 |
| Contar las multiplicaciones en cada orden | ejercicio | 2 | `UA06-C1-E6`; equiv. `MIT-L21-ej2` | Contar pasos en vez de imprimir |
| ¿Qué estrategia usa Scheme? (opción múltiple) | ejercicio | 1 | `FRSF-mc-3` | Formato 3 |
| Diseñar una prueba de que `and` y `or` son formas especiales | ejercicio | 2 | `61A-H1.6` | Ninguna |

#### 6.2 Evaluación diferida

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Diferir una lista entera frente a diferir elemento por elemento | ejercicio ★ | 2 | `61A-L11.3`; equiv. `FRBA-M4c` | Ninguna |
| El tipo de una promesa; forzarla; se evalúa una sola vez | ejercicio | 1 | `61A-L11.1` | Ninguna |
| Un flujo cuya cola divide por cero | ejercicio | 1 | `MIT-L21-ej16` | Ninguna |
| Buscar con `filtrar` recorre toda la lista; con un flujo, no | ejercicio | 2 | `CHI-T10-3` | Ninguna |

#### 6.3 Flujos y listas infinitas

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Flujos de unos y de naturales; enteros definidos a partir de sí mismos | ejemplo | 1 | `MIT-L21-ej19`, `ej20`; equiv. `PY-fa19-disc11.naturals` | `(cons a (delay resto))` |
| Criba de Eratóstenes | ejemplo | 2 | `MIT-L21-ej21`; equiv. `61A-N11` | Ídem |
| Iterar, ciclar, el primero que cumple, potencias de 2 (elegir tres) | ejercicio ★ | 2 | `MK-ED-1`–`9` (CC BY-SA) | De Haskell a flujos |
| Fibonacci como flujo | ejercicio | 2 | `MIT-FT98-Q2-3` (idea); equiv. `PY-fa19-disc11.factorials-fibs` | Ídem |
| La sucesión de Collatz como flujo, y su largo | ejercicio | 1 | `61A-L11.4a`, `L11.4b` | Ídem |
| Las potencias de `FRSF-varios-ej3`, sin límite | ejercicio | 1 | `FRSF-varios-ej3` [inferido: variante] | Ídem |
| Números de Hamming | desafío | 3 | `61A-H11.1e` (SICP 3.56) | Ídem |
| Detectar un flujo cíclico con dos punteros | desafío | 3 | `PY-fa17-hw11.has-cycle` | Ídem |

#### 6.4 Cálculo lambda: sintaxis

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| ¿Es un término válido según la gramática de la cátedra? | ejercicio ★ | 1 | `FRSF-guia1-ej1`; equiv. `C311-a2-5`, `HtDP2e-ej-512` | Formato 4a; términos propios |
| Ocurrencias libres y ligadas de cada variable, en tabla | ejercicio ★ | 2 | `FRSF-guia1-ej2`, Ej. 2b de los parciales; equiv. `C311-a2-9`–`11`, `CHI-C1-2` | Formato 4c. Las diapositivas de la cátedra (2025-2C, pp. 6–7) cuentan como ocurrencia ligada también la variable que sigue a la λ; el curso no la cuenta (6.4 y 9.2 lo dicen y dan la conversión) |
| Resolver sustituciones `[N/x]M` citando las seis reglas | ejercicio ★ | 2 | `FRSF-guia1-ej5`, `FRSF-lambda-sust`; equiv. `MIT-P5-CE9` (símbolo fresco) | Formato 5 |
| ¿Es una aplicación funcional? | ejercicio | 1 | `FRSF-guia1-ej3` | Formato 3 |
| Qué expresión de Scheme corresponde a un término (opción múltiple) | ejercicio | 1 | `FRSF-mc-2`, `FRSF-mc-12` | Formato 3 |
| La `lambda` currificada de una lista de parámetros, construida como dato | ejercicio | 2 | `PY-sp22-hw07.curry-cook` | Ninguna |
| Renombrado α para que las variables ligadas sean únicas; índices de De Bruijn | desafío | 3 | `61A-H8.X`; equiv. `C311-a3-1`, `C311-F15-a2-D2`, `HtDP2e-ej-517` | El contador se pasa y se devuelve |

#### 6.5 Reducción y formas normales

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| ¿Está en forma normal? Marcar los redex | ejercicio ★ | 1 | `FRSF-guia1-ej4`, Ej. 2a de los parciales | Formato 4b |
| Forma normal paso a paso, indicando la estrategia y la regla de cada paso | ejercicio ★ | 2 | `FRSF-guia1-ej6`, Ej. 2c (`FRSF-parcial-2C2022-ej2`, `FRSF-parcial-1C2023-ej2`, `FRSF-parcial-1C2015-ej2`, `FRSF-parcial-2C2018-ej2`); dos resoluciones completas: `FRSF-lambda-resol-2013`, `FRSF-lambda-resol-2014` | Formato 4d; términos propios |
| Un término que reduce en orden normal y no en orden aplicativo | ejemplo | 2 | `FRSF-lambda-estrategias` (`Cálcula Lambda 2025-2C.pdf`); equiv. `MIT-L26-ej1`, `HtDP2e-ej-284` | Ninguna |
| Opción múltiple sobre la regla β, los redex y las formas normales | ejercicio ★ | 2 | `FRSF-mc-1`, `4`, `8`, `9`, `11`, `13`; `FRSF-parcial-2C2022-ej1a`, `b`, `c`, `e`; `FRSF-parcial-1C2015-ej1.1`–`1.3` | Formato 3; preguntas propias |
| Grafo de reducción de un término: todos los caminos hasta la forma normal | ejercicio | 2 | Propio. La Unidad 6 de FRSF lo nombra y ninguna fuente lo trae | La lista de aristas como dato |
| Un evaluador por sustitución, sin `define` | ejemplo | 2 | `61A-L6.1a` (idea) | Código propio, sin `scheme1.scm` |

#### 6.6 Codificar datos

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Booleanos de Church y `if-then-else`, reducidos paso a paso | ejemplo | 1 | `FRSF-lambda-extra` (`EXTRA-Primitivas-Cálculo-Lambda.pdf`, que la cátedra marca como fuera de examen), `PPF clase 2_2024.pdf` | Ninguna |
| Numerales de Church como «repetidores»: cero, sucesor, conversión desde y hacia los naturales | ejercicio ★ | 2 | `CS2500-S23-Lab8-14`–`17`; equiv. `61A-H4.X2`, `C311-a3-6` (SICP 2.6) | Ninguna |
| Pares como procedimientos | ejercicio | 2 | `61A-L4.6c` (SICP 2.4) | Ninguna |

#### 6.7 Recursión sin nombres

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Del autoaplicado al combinador Y: expansión η y punto fijo | ejemplo | 3 | `MIT-L26-ej7`–`ej11` | La versión con expansión η, porque Scheme evalúa en orden aplicativo |
| Factorial sin ningún `define` | desafío | 3 | `61A-H2.X` (SICP 4.21); equiv. `61A-L6.1b` | Ninguna |

#### 6.8 Prueba por inducción

| Ítem | Rol | Dif. | Fuente | Adaptación |
|---|---|---|---|---|
| Correctitud de `map` por inducción | ejemplo | 1 | `MIT-L13-ej1`; metáforas del dominó y de la fila del cine: `FRBA-S2`, `FRBA-M4a` | Ninguna |
| `(longitud (concatenar a b))` = `(+ (longitud a) (longitud b))` | ejercicio ★ | 2 | Propio, del plan | La prueba se escribe; Verificar prueba casos |
| El factorial recursivo calcula n! | ejemplo | 2 | `MIT-L3-ej8` | Ninguna |
| `invertir` con acumulador es igual a la versión ingenua | ejercicio | 2 | Propio, con el invariante de `HtDP2e-ej-499` [inferido] | Ninguna |
| Asociatividad de `concatenar` | desafío | 3 | `C311-a12-B1`, replanteado [inferido] | Ninguna |

#### Proyectos (capítulos 7 a 10)

Ver la sección 5.

### Conteos y carga semanal

Ítems propios (sin L-99) por capítulo, según las tablas de arriba. Las columnas de L-99 salen de
[l-99.md](l-99.md).

| Cap. | Ítems | Ejemplos | ★ propios | Ejercicios | Desafíos | ★ de L-99 | Otros L-99 | ★ en la semana |
|---|---|---|---|---|---|---|---|---|
| 1 | 41 | 7 | 10 | 21 | 3 | 2 | 2 | 12 |
| 2 | 34 | 9 | 8 | 16 | 1 | 2 | 3 | 10 |
| 3 | 49 | 6 | 5 | 33 | 5 | 7 | 22 | 12 |
| 4 | 43 | 8 | 6 | 21 | 8 | 6 | 24 | 12 |
| 5 | 46 | 7 | 7 | 27 | 5 | 4 | 16 | 11 |
| 6 | 40 | 8 | 11 | 16 | 5 | 0 | 0 | 11 |
| **Total** | **253** | **45** | **47** | **134** | **27** | **21** | **67** | **68** |

**Lectura del presupuesto** [inferido]:

- **★ de cada semana.** Entre 10 y 12. Con 15 a 20 minutos por ★, entran en las 3 h. Los ★ de los
  capítulos 1 y 2 son ejercicios de minutos; los de los capítulos 4 y 5 tienen la escala del Ej. 3
  de un parcial y conviene no sumar más.
- **El resto.** En los capítulos 3 a 5, entre ejercicios propios y L-99 hay más de lo que caben en
  4 h (por ejemplo, 33 ejercicios propios más 22 de L-99 en el capítulo 3). Como ya dice
  [l-99.md](l-99.md), los ★ son el recorrido mínimo y el resto queda como práctica de la sección.
  Todos llevan solución y pruebas.
- **La semana 6.** Junta 11 ★ con el proyecto integrador, y no entra en 11 h. Ver la decisión 4
  en la sección 10.

## 5. Proyectos integradores (capítulos 7 a 10)

Cinco candidatos; se eligieron cuatro, cada uno en su capítulo, del 7 al 10 (decisión 8 de la
sección 10). Todos son puros, tienen datos escritos en el código y se comprueban con
Verificar.

### A. Rutas en un mapa (recomendado)

**Alcance.**
- El mapa es un grafo de ciudades. Cada arista lleva dos datos: la distancia y los kilómetros de
  tierra.
- Funciones a escribir: vecinos, todos los caminos sin ciclos, búsqueda en profundidad y en
  anchura (con la misma función de orden superior cambiando la agenda), y la ruta de menor
  longitud que no supera un máximo de tierra.
- Opcional: un flujo de caminos ordenados por longitud.

**Fuentes.**
- `FRSF-guia2-ej33`, la función principal.
- `FRSF-parcial-1C2023-ej4`, la validación de un recorrido.
- `MIT-P3-1`, `MIT-P3-2a`–`c`, `TEC-EX-26`, `HtDP2e-mp-29.1`, `61A-LIB-maze`, y L-99 P81 y P87.

**Integra.** 3.9, 4.7, 5.4–5.6 y, con la parte opcional, 6.3. Coincide con la primera opción de
[parte-1.md](parte-1.md).

**Datos** (decisión del autor, 15/12/2026). El mapa es el de carreteras de Rumania de Russell y
Norvig, *Artificial Intelligence: A Modern Approach* (cap. 3), con las distancias de `romania_map`
de aima-python (MIT) y los kilómetros de tierra que agrega el curso (`AIMA-3-rumania`, banco
[aima.md](banco-de-ejercicios/aima.md)).

**Verificar.**
- Pruebas ocultas sobre tres mapas.
- Pruebas por propiedad: la ruta devuelta es un camino del grafo, respeta el tope de tierra y
  ninguna ruta válida es más corta. Esto último se comprueba con una búsqueda exhaustiva de
  referencia en mapas chicos.

### B. Base de datos al estilo del Ej. 4 de FRSF

**Alcance.**
- Un dominio narrativo con registros: un torneo, una biblioteca o una planilla de notas.
- Consultas de primer orden.
- Funciones de orden superior que devuelven funciones, como `filtraPlanilla` o `selecciona`.
- Una mini álgebra relacional: seleccionar, proyectar y unir.
- Una pregunta final sobre una lista infinita, con un flujo.

**Fuentes.**
- FRSF, como modelo del formato: `FRSF-parcial-2C2022-ej4` (planilla), `FRSF-recup-2C2022-ej4`
  (torneo), `FRSF-parcial-1C2026-biblioteca`, `FRSF-recup-2C2024-almacenes`,
  `FRSF-tp3-2C2025-C-1`–`9`.
- Otras: `HtDP2e-ej-403`, `-405`–`411` (mini base relacional), `MK-CH-1`–`11` (carrera de
  chocobos, adaptable con CC BY-SA) y el formato de los parciales de FRBA.

**Integra.** 3.x, 4.1, 5.3–5.6 y 6.3. Es el que más se parece al examen de la cátedra.

**Verificar.** Pruebas por función. Las funciones que devuelven funciones se comprueban con el
formato 18.

### C. Torneo del dilema del prisionero

**Alcance.**
- Pagos en una lista de asociación.
- Estrategias como funciones de los dos historiales, fábricas de estrategias y combinadores.
- Un torneo de todos contra todos que devuelve la matriz de puntajes.
- Un tipo abstracto que resume el historial.
- Estrategias al azar con semilla explícita: reciben la semilla y devuelven la jugada y la semilla
  nueva.

**Fuentes.** `MIT-P2-1`–`P2-14` y `MIT-P2-EC`. Hay que tomarlo de OCW, que es CC BY-NC-SA, y no de
`MIT-MITP-ps4prs`.

**Integra.** 2.4 (estado explícito), 3.9, 4.1 y 5.3–5.6. Con un flujo de números pseudoaleatorios
integra también 6.3.

**Verificar.** Determinista gracias a la semilla. Hay pruebas para cada estrategia y para la
matriz del torneo.

### D. Reductor del cálculo lambda

**Alcance.**
- Analizar la notación de la cátedra.
- Funciones sobre términos: variables libres y ligadas, lista de redex, sustitución sin captura
  con símbolo fresco, un paso β en orden normal y en orden aplicativo.
- La forma normal, con un límite de pasos que devuelve `sin-forma-normal`.
- El grafo de reducción de un término chico.
- Numerales de Church como datos de prueba.

**Fuentes.**
- FRSF: `FRSF-guia1-ej1`–`ej6`, `FRSF-lambda-sust`, el Ej. 2 de los parciales.
- Otras: `61A-L6.1a`, `61A-H8.X`, `C311-a2-9`–`11`, `MIT-P5-CE9`, `CS2500-S23-Lab8-14`–`17`.

**Integra.** 4.5, el capítulo 5 y 6.4–6.7. Es la tercera opción de [parte-1.md](parte-1.md).

**Verificar.** Compara las formas normales salvo renombrado α, la cantidad de pasos y los redex
elegidos. Las tablas de términos de 6.4–6.7 ya se comprueban sin este proyecto, con
`src/core/predict/alpha.ts` y `beta.ts` (`; comparar: alfa` y `; comparar: beta`), en TypeScript.
El reductor del capítulo 9 escribe en Scheme la misma especificación (orden normal, el nombre
nuevo `x1`, `x2`, …, topes de 1000 pasos y 2000 nodos), así que sus resultados coinciden con los
que aceptan esas tablas; una prueba de contrato en Hoot lo vigila (ver [parte-1.md](parte-1.md),
«Capítulos 7 a 10»).

### E. Evaluador de expresiones extendido

**Alcance.**
- Expresiones con variables, en un entorno representado como lista de asociación.
- Una tabla de operadores, de operador a función.
- `if`, derivación simbólica con simplificación, y pasaje a posfija.
- Errores como símbolos.

**Fuentes.** `61A-LIB-calc`, `HtDP2e-ej-345`–`355`, `MIT-L19-ej2`–`ej6`, `PY-sp18-hw09.derive`,
`FRSF-guia2-ej36` y `FRSF-guia2-ej43`. De las de HtDP, `345`–`348` están en la sección 4.6
(4-6-arboles-de-expresion y 4-6-valor), `352` y `353` en 4-6-06, y el resto (`349`–`351`, `354`,
`355`) en el capítulo 10.

**Integra.** 3.9, 4.1, 4.6 y el capítulo 5. Es la segunda opción de [parte-1.md](parte-1.md).

**Verificar.** Pruebas sobre expresiones dadas. La derivada se comprueba evaluándola en varios
puntos.

### El Veintiuno no va como proyecto final

El Veintiuno de CS61A (`61A-P1.1`–`P1.10`) es motivador, pero [README.md](README.md) lo ubica en
la Parte II y no toca el capítulo 6. Se propone dejarlo allí (ver la decisión 5 en la sección 10).

## 6. Partes II, III y IV

### Parte II — *Simply Scheme* y primeros efectos

Columna vertebral:
- **Veintiuno** con estrategias como funciones y combinadores: `61A-P1.1`–`P1.10`; equiv.
  `UA06-C5-E2`, `E6`, `E7`, `MIT-MITP-ps2tw1`.
- **Reconocedor de patrones** (cap. 16 del libro): `CS3-fa91-f-P7`, `P8a`–`c`, `CS3-fa92-f-P5a`–`c`.
- El caso **«Difference Between Dates»**, resuelto con tres técnicas: `CS3-fa91-mt1-P2a`, `P2b`,
  `CS3-sp92-mt1-P2a`–`P5`.
- **Juegos**: el núcleo de Nimrod (`MIT-6090-HW6`) y Cinco en Línea con minimax
  (`COMP210-S03-Proy-Connect5`).
- **Juego de piezas que caen**, con la lógica pura en texto: `HtDP2e-ej-220`–`223`,
  `CS2500-S23-HW7-1`.
- **Robot de béisbol**: integración numérica pura (`MIT-P1-4`–`P1-9`).

**Primeros efectos:**
- Valor frente a efecto: `CS3-fa96-mt2-P8a`–`e`, `CS3-fa00-f-P4a`–`c`.
- Vectores con mutación: `61A-H9.4`–`H9.6`.
- Un juego de adivinar animales que aprende: `61A-LIB-animal`.
- El libro de Córdoba en dos versiones, funcional y destructiva: `UCO-T6-LIBRO`.
- Compresión de caminos con cajas: `C311-a2-15`.
- La receta de diseño con estado de HtDP 1e, caps. 35–36.

**Fractales.** `CS3-fa02-f-P2a`–`d` y `PY-fa19-lab11.dragon` son puros si devuelven la lista de
segmentos y el sitio la dibuja en SVG.

### Parte III — SICP

- **Lenguaje de figuras**: `61A-P2.1`–`P2.5`, `MIT-L8`, `MIT-MITP-ps4hnd`.
- **Operaciones genéricas**: `61A-H6.1`–`H6.3c`, `MIT-MITP-ps5` (SICP 2.77–2.88), `UA06-C8-E1`–`E6`.
- **Estado, entornos y objetos**:
  - `MIT-L15` (modelo de entornos), `61A-L8.1`–`L8.5`, `UA06-C9-E1`–`E6`;
  - la aventura `MIT-P4-W1`–`CE11` o `61A-P3.1`–`P3.9`, con trabajo dividido.
- **Evaluadores**, en este orden:
  - la escalera de `HtDP2e-ej-356`–`362`;
  - `MIT-L19` (seis versiones), `MIT-L20` (metacircular), `MIT-L21-ej4`–`ej15` (perezoso);
  - `C311-a3`–`a5` (entornos como datos y como procedimientos, y cuatro modos de pasar
    parámetros);
  - las extensiones de `MIT-P5-CE1`–`CE10` y `MIT-MITP-ps8`;
  - el intérprete de Logo `61A-P4.*`, para contrastar alcance dinámico y léxico;
  - desde el plan del capítulo 10 (15/12/2026): la salida explicativa de Mini-Scheme de *Concrete
    Abstractions* (`CA-ej-mini-scheme-traza`, `CA-10.23`, `CA-10.24`, `CA-10.26`–`10.30`), junto
    al evaluador de SICP 4.1 (separar el análisis de la ejecución, 4.1.7) y al de control explícito
    de 5.4, y `TLS-10.94-10.100` (el intérprete sin `define` y la parada), junto a SICP 4.15 y 4.21.
- **Flujos**: series de potencias, `MIT-MITP-ps9` (SICP 3.59–3.62).
- **Macros** (si van al cierre de la Parte III, como sugiere [bibliografia.md](bibliografia.md)):
  - las transformaciones sintácticas de `MIT-P5-CE6`–`CE10`, `MIT-MITP-ps4-3`, `MIT-6037-P3-3` y
    `UA06-C7-E1`–`E5`;
  - `MIT-P5-CE9` y `CE10` muestran el problema de la captura que la higiene resuelve.

### Parte IV — Control

C311 es la columna vertebral. Usa los números de unidad de [bibliografia.md](bibliografia.md):

| Unidad | Material | Qué aporta |
|---|---|---|
| u1 CPS | `C311-a6`, `a6-1`–`a6-17` | Funciones para pasar a CPS, con el truco de `empty-k` |
| u2 Intérprete en CPS | `C311-a7`, `a7-III-1`–`12` | Doce pasos, cada uno con su Verificar |
| u3 Trampolines | `C311-a8`, `a8-2`, `a9-8` | Trampolín sin ParentheC |
| u4 Registración | `C311-a8-1`, `a9-1`–`a9-7` | ParentheC queda como lectura |
| u5 `call/cc` | `C311-a7-I-1`, `C311-a9-D`; Fixnum Days cap. 13 | Salidas y generadores |
| u6 `amb` | `61A-H14.2` (SICP 4.36–4.52), `MIT-ST98-PS11-T1`, `C1`; Fixnum Days cap. 14 | Acertijos con vuelta atrás; los problemas de L-99 del cap. 5 resueltos con `amb` |
| u7 Prolog y miniKanren | `C311-a10`, `a10-1`–`a10-6`; `61A-L15.1`, `61A-H15.X`, `61A-F1.P15`; `UCO-P6-E1`–`E12` como casos de prueba | Enlace con el curso de Prolog |
| u8 Enriquecimiento | `C311-a11` (inferencia de tipos), `C311-a12` (mónadas) | Puente a Haskell |

Además, `CHI-CDP` (búsqueda con una acción de éxito) y `61A-L14.2a`, `b` (continuaciones de éxito
y fracaso) anticipan la continuación de éxito.

### Lo que hay que reescribir con macros higiénicas

Ningún inventario usa `define-macro` en material de las Partes I–III, salvo CS61A en Python.

| Origen | Qué es | Cómo se reescribe |
|---|---|---|
| `PY-fa22-lab12.or-macro`, `.if-macro`, `.list-of`, `PY-sp21-lab12.*`, `PY-sp21-hw09.switch` | `define-macro` | `syntax-rules`, en la Parte III |
| `PY-fa22-lab12.repeat-macro`, `PY-fa22-hw09.when`, `PY-fa22-disc12.multi-assign` | `define-macro` con efectos | `syntax-rules`, en la Parte III. Fuera de la Parte I |
| `PY-fa22-disc12.replace` | Reemplazo de un símbolo en código arbitrario: no es higiénico | `syntax-case`, o se descarta |
| `obj.scm` de Berkeley (`define-class`) y `cons-stream` de `berkeley.scm` y de MIT | Formas propias | Clausuras con despacho; `cons-stream` con `syntax-rules` en la Parte III y a mano, con `delay`, en la Parte I |
| `match`, `pmatch` y ParentheC (`define-union`, `union-case`) de C311; `mk.rkt` | Formas de Racket | `cond` en la Parte I; `pmatch` y miniKanren con `syntax-rules` en la Parte IV |
| `amb` de Fixnum Days cap. 14 | `define-macro` | `syntax-rules`, como ya dice [README.md](README.md) |

## 7. Equivalencias entre fuentes

Problemas que aparecen en varias fuentes. Se usa uno solo (columna «Elegido») y los demás se citan
como equivalentes. «—» significa que la fuente no lo trae.

| Problema | HtDP / Indiana | MIT | Berkeley | Castellano | FRSF | L-99 | Elegido (sección) |
|---|---|---|---|---|---|---|---|
| Aplanar | — | `MIT-Q2-12`, `MIT-FT98-PS2-T5` | `CS3-fa92-f-P4a`–`d` (depurar) | `UCO-T5-EJ`, `UA-T4-1` | `FRSF-guia2-ej22` | P07 | L-99 P07 (4.5); `CS3-fa92-f-P4` como formato 7 |
| Invertir a toda profundidad | — | `MIT-FA02-Q1-23`, `MIT-Q2-11` | `61A-L5.3` | — | `FRSF-guia2-ej24` (otro problema) | — | `61A-L5.3` (4.5) |
| Contar el cambio | — | — | `61A-L3.1`–`L3.3`, `PY-sp18-proj04.list-change`, `CS3-fa05-mt2-P5` | — | — | — | `61A-L3.3` (3.7); `list-change` (5.9) |
| Ocho reinas | `HtDP2e-ej-478`–`483`, `HtDP1e-ext-14` | — | — | — | — | P90 | L-99 P90 (5.9); `HtDP2e-ej-479` como paso previo |
| `map` a mano | `C311-a1-4` | `MIT-L6-ej10` | `PY-fa22-disc10.map-fn` | `CHI-EJ-2.14` | `FRSF-fos-mapeo`, `FRSF-clase2411-mapear` | — | `FRSF-fos-mapeo` (5.1) |
| `filtrar` a mano | `C311-a1-5` | `MIT-L6-ej11` | `PY-sp23-hw09.my-filter` | `CHI-EJ-3.2`, `CHI-EJ-3.3` | `FRSF-rkt03-B1` = `FRSF-fos-filtro` | — | `FRSF-rkt03-B1` (5.4) |
| Plegado a derecha | `C311-a1-17` | `MIT-L6-ej12` | `61A-H2.1b` | `CHI-EJ-2.11` | `FRSF-clase2411-acumular` | — | `FRSF-clase2411-acumular` (5.6) |
| Plegado a izquierda | `HtDP2e-ej-507` | — | `CS3-sp05-mt2-P1` | `UA-P06-E3a` | `FRSF-parcial-2C2022-ej3` (`reduceIz`) | — | `reduceIz` (5.6) |
| Recorridos de un árbol binario | `HtDP2e-ej-324` | — | — | `UNAM-P3-E5` | `FRSF-guia2-ej11`–`ej13` | P68 (en parte) | `FRSF-guia2-ej11`–`13` (4.2) |
| Recorrido en anchura | `HtDP2e-mp-33.2` (grafos) | `MIT-P3-1` | `61A-N5a` | — | `FRSF-guia2-ej35` | P62B (cercano) | `FRSF-guia2-ej35` (4.2) y `MIT-P3-1` (4.7) |
| Conjunto potencia | `C311-a1-18`, `CS017-F17-HW7-2` | — | `61A-H5.6` | — | — | — | `61A-H5.6` (5.2) |
| Permutaciones | `HtDP2e-ej-213`, `-214` | — | `PY-sp18-lab13.permutations` | `USM-T4-9` | — | P25 (al azar) | `PY-sp18-lab13.permutations` (5.9) |
| Componer | `CS2500-F14-Ex2-4a` | `MIT-L6-ej22` | `PY-sp23-lab11.composed` | `MK-PAP` | `FRSF-fos-composicion` | — | `FRSF-fos-composicion` (5.5) |
| Repetir n veces | `CS2500-S23-Lab8-12`, `-13` | `MIT-L7-ej11`, `ej12` | `61A-H2.1f` | `UA06-C2-E7`, `UA-P05-E1a` | `FRSF-guia2-ej27` = `FRSF-fos-repetir` | — | `FRSF-guia2-ej27` (5.8) |
| Dos veces | — | `MIT-L6-ej21` | `61A-H2.1e` | `FRC-U4-a` | `FRSF-clase2411-dos-veces` | — | `FRSF-clase2411-dos-veces` (5.1) |
| Componer una lista de funciones | `COMP210-S03-Ex2-2` | — | `PY-fa17-lab13.compose-all` | `UA06-C4-E6` | `FRSF-clase2411-componer-funciones`, `FRSF-rkt03-B5` | — | `FRSF-clase2411-acumular` (5.6) y `FRSF-rkt03-B5` (5.5) |
| Numerales de Church | `CS2500-S23-Lab8-14`–`17`, `C311-a3-6` | — | `61A-H4.X2` | — | `FRSF-lambda-extra` | — | `CS2500-S23-Lab8-14`–`17` (6.6) |
| Combinador Y | `C311-a6-16` (Parte IV) | `MIT-L26-ej7`–`ej11` | `61A-H2.X`, `61A-L6.1b` | — | — | — | `MIT-L26` como ejemplo y `61A-H2.X` como desafío (6.7) |
| Criba con flujos | — | `MIT-L21-ej21` | `61A-N11` | — | — | — | `MIT-L21-ej21` (6.3) |
| Fibonacci | `C311-F15-a1-12` | `MIT-L4-ej5`, `MIT-FT98-Q2-3` | `PY-fa22-disc10.vir-fib` | `CHI-EJ-1.4`–`1.10`, `FRBA08-G3-1.1` | `FRSF-guia2-ej17`, `FRSF-fos-fib-cola` | — | `FRSF-guia2-ej17` (1.8) y la versión de cola (3.7) |
| Factorial | `C311-F15-a1-10`, `HtDP2e-ej-497` | `MIT-L3-ej3` | — | `CHI-EJ-1.4` | `FRSF-guia2-ej1`, `FRSF-fos-factorial-cola` | — | `FRSF-guia2-ej1` (1.8) |
| MCD | `HtDP2e-ej-438`–`444` | `MIT-L5-ej23` (III) | — | `FRBA08-G3-1.16` | — | P32 | L-99 P32 (2.6) |
| Potencia rápida | `CS2500-S23-Lab10-mp2` | `MIT-L4-ej10` | `61A-H3.1a`, `PY-sp22-lab10.pow` | — | — | — | `MIT-L4-ej10` (3.7) |
| Hanoi | — | — | `61A-H11.X2` (flujo) | `UCO-T4-EJ1` | — | — | `UCO-T4-EJ1` (1.8) |
| Derivación simbólica | — | `MIT-L9-ej13`, `ej14`, `MIT-6037-P1-5`–`9` | `PY-sp18-hw09.derive` | — (`UNAM-P2-E3` deriva polinomios) | — | — | `MIT-L9-ej13`, `ej14` (4.6) |
| Evaluador de expresiones | `HtDP2e-ej-345`–`355` | `MIT-L19-ej2`, `ej3`, `MIT-L10-ej7` | `61A-LIB-calc` | `UA06-C6-E5` | `FRSF-guia2-ej36` (otro problema) | P47 (cercano) | `61A-LIB-calc` y `HtDP2e-ej-355` (4.6) |
| Profundidad y anchura en grafos | `HtDP2e-mp-29.1`, `-ej-492` | `MIT-P3-1`, `P3-2a`, `P3-2b` | `61A-LIB-maze` | `TEC-EX-26` | — | P87 | `MIT-P3` (4.7) y L-99 P87 |
| Cambiar la representación de un grafo | `HtDP2e-ej-471` (en parte) | — | — | — | `FRSF-guia2-ej41` | P80 | L-99 P80 con los datos de la cátedra (4.7) |
| Conexo y componentes | — | — | — | `USM-T4-8` | `FRSF-guia2-ej39` | P88 | L-99 P88, y `FRSF-guia2-ej39` como corolario (4.7) |
| Codificación por longitud de corrida | — | — | `PY-sp18-lab13.rle` (flujos) | `CHI-T11-1` (cercano) | — | P10–P13 | L-99 P10–P13 (3.5) |
| Tabla funcional | `HtDP2e-ej-206`, `COMP210-S03-HW4-2` | `MIT-ST98-PS4-T3`, `MIT-L11-ej4`, `ej5` | `61A-MT1-3.P7a` | `CHI-T11-1` | `FRSF-guia2-ej31` | — | `FRSF-guia2-ej31` (3.9) |
| Quitar todos los repetidos | — | — | `PY-sp23-hw09.no-repeats`, `61A-L1b.4` | `FRBA08-G3-1.10` | `FRSF-guia2-ej18` | P08 (solo consecutivos; es otro problema) | `FRSF-guia2-ej18` (3.8) |
| Operaciones de conjuntos | `HtDP2e-ej-393`, `C311-a1-16` | `MIT-MITP-ps5adv-Pre1` | `PY-sp18-hw08.sets` | `TEC-EX-22`, `UCO13-P4-E18` | — | — | `TEC-EX-22` (3.8) |
| Ordenamiento por inserción | `HtDP2e-mp-11.3` | — | `61A-N3`, `PY-sp18-lab13.insert` | `UA-P04-E2bc` | — | — | `HtDP2e-mp-11.3` (3.6) |
| Ordenamiento con criterio | `HtDP2e-ej-430` | `MIT-FA02-P1-12` | `CS3-sp92-f-P5c` | `UA-P05-E2`, `FRBA08-G4-1.7` | `FRSF-recup-2C2022-ej3` | P28 (lo usa) | `FRSF-recup-2C2022-ej3` (5.3) |
| Mezcla de listas ordenadas | `HtDP2e-ej-394` | `MIT-FT98-PS2-C9` | `PY-sp23-proj04.P16` | `UCO-P4-E12`, `UNAM-P2-E8` | — | — | `UCO-P4-E12` (3.3) |
| Matriz rala | — | — | — | — | `FRSF-parcial-2C2018-ej4` = `FRSF-guia2-ej34` | — | `FRSF-parcial-2C2018-ej4` (3.9) |
| Comisiones de vendedores | — | — | — | — | `FRSF-varios-ej1` = `FRSF-guia2-ej42` | — | `FRSF-varios-ej1` (3.9) |
| Base de personas y `selecciona` | — | `MIT-Q1-6`–`12` (cercano) | — | — | `FRSF-varios-ej2` = `FRSF-rkt03-P1` | — | `FRSF-varios-ej2` (5.3) |
| Intercalar | `COMP210-S03-HW6-3` | — | `PY-sp23-hw09.interleave` | `USM-T4-6` (cercano) | `FRSF-tp3-2C2025-A-2` | — | `FRSF-tp3-2C2025-A-2` (3.3) |
| Rotar | — | — | — | — | `FRSF-guia2-ej28`, `FRSF-tp3-2C2025-A-1` | P19 | L-99 P19; `tp3-A-1` como calentamiento (3.3) |
| Largo de una lista | — | — | — | — | `FRSF-guia2-ej3` | P04 | L-99 P04 (1.8) |
| Autómata finito | `HtDP2e-mp-12.8`, `-ej-230` | — | `61A-MT2-2.P6a` | — | `FRSF-guia2-ej32` | P96 | Un solo aceptador genérico para P96 y `FRSF-guia2-ej32` (3.9) |
| Producto cartesiano | `HtDP2e-ej-387` | `MIT-ST98-PS8-T1` | — | — | `FRSF-guia2-ej26` | — | `FRSF-guia2-ej26` (3.6) |
| `take-while` y `drop-while` | `CS2500-F17-Ex2-1` | — | — | `FRBA-G4-OSL14`, `OSL15` | `FRSF-rkt03-B2`, `B3` = `FRSF-fos-takewhile` | — | `FRSF-rkt03-B2`, `B3` (5.4) |
| `if` como procedimiento (SICP 1.6) | `CS017-F18-HW2-6` | `MIT-L2-ej6` | `61A-H1.1` | `UA06-C1-E5` | — | — | `61A-H1.1` (6.1) |
| Distinguir los órdenes (SICP 1.5) | — | `MIT-FT96-PS1-E3` | `61A-MT1-2.P3` | `UA-P02-E4b` | `FRSF-lambda-estrategias` (en cálculo lambda) | — | `61A-MT1-2.P3` (6.1) |
| Los dos mayores de tres (SICP 1.3) | — | `MIT-FT98-PS1-T1` | `61A-L1b.3` | `CHI-EJ-1.2` | — | — | `61A-L1b.3` (1.6) |
| Móvil (SICP 2.29) | `C211-24-ps6b` | — | `61A-H5.3` | — | — | — | `61A-H5.3` (4.2) |
| Variables libres y ligadas | `C311-a2-9`–`11`, `HtDP2e-mp-33.1` | `MIT-P5-CE9` | — | `CHI-C1-2` | `FRSF-guia1-ej2` | — | `FRSF-guia1-ej2` (6.4) |
| Polinomios como listas | — | — | — | `UNAM-P2-E3` | `FRSF-parcial-1C2015-ej3` | — | `FRSF-parcial-1C2015-ej3` (3.5) |

En total son **51 grupos de equivalencias**. En cada uno se elige un ítem y los demás se citan
como equivalentes. En 7 de ellos, además, un problema parecido se mantiene aparte, marcado
«otro problema» o «cercano», porque no es el mismo. Ejemplos: P08 frente a quitar todos los
repetidos; P62B frente al recorrido por niveles; `FRSF-guia2-ej36` frente al evaluador.

## 8. Huecos

Secciones donde ninguna fuente da material suficiente y el curso tiene que escribir el suyo. La
mayoría las señalan los propios inventarios; donde la conclusión es mía va marcada.

| Sección | Qué falta | Qué hay | Cómo se cubre |
|---|---|---|---|
| 2.1, 2.2 | Ejercicios: las fuentes solo traen ejemplos | `MIT-L1-ej1`, `FRBA-S4`, `61A-MT1-3.P4` | MacLennan 1.1–1.3, con actividades propias de predicción |
| 2.7 | Razonamiento ecuacional con ejercicios comprobables | Dos o tres ejercicios sueltos | Material propio. Verificar comprueba los casos, no la prueba escrita [inferido] |
| 4.6 | Pasar a posfija | Nada | Material propio |
| 4.7 | Era la sección más flaca de los inventarios; quedaba solo L-99 | Ahora la llenan `FRSF-guia2-ej32`, `ej33`, `ej39`, `ej41` y `FRSF-parcial-1C2023-ej4` | Cubierto |
| 5.7 | Las fuentes no tienen filas propias | `FRBA08-G4-1.2`, `C311-a2-3`, `FRSF-parcial-1C2024-map-condicional` | MacLennan 6.13–6.14 más esos tres ítems |
| 6.2 | Pocos ejercicios de promesas | Cuatro ítems cortos | Alcanza para 6.2; el peso va en 6.3 |
| 6.5 | **Grafo de reducción**: la Unidad 6 de FRSF lo nombra y ningún material lo trae, tampoco el de la cátedra que se leyó | Nada | Material propio y un formato de Verificar (lista de aristas) [inferido] |
| 6.4–6.5 | Un comprobador de pasos de reducción y de sustitución sin captura | Las reglas de FRSF y los ejercicios de C311 sobre variables | Herramienta propia (ver 10). Es el mismo motor del proyecto D |
| 6.6 | Booleanos y pares de Church como ejercicios | Solo los ejemplos de `FRSF-lambda-extra` | Ejercicios propios, siguiendo MacLennan 8.8–8.13 |
| 6.8 | Pruebas por inducción sobre listas | Ideas sueltas (`PRE-4.2`, que es ND, y las metáforas de FRBA) | MacLennan 3.x y 4.6, con ejercicios propios |
| 1.5 | `apply` y cantidad variable de argumentos | `UA-P04-E4b`, `61A-H4.3` | Alcanza |
| Recuadros Haskell/ML | Material propio de los recuadros | Mumuki (CC BY-SA) y las guías de FRBA | Adaptar Mumuki con atribución, o redactar de cero |
| Guía 3 de FRSF | La planificación anuncia tres guías; la carpeta solo tiene la 1 y la 2 | — | Pedirla a la cátedra (ver 10) |

## 9. Alineación con FRSF

Para que un estudiante de FRSF encuentre dónde se practica cada tema de su programa.

### Unidad 6 — Programación funcional y cálculo lambda

| Tema del programa | Sección del curso | Ítems |
|---|---|---|
| Concepto de función matemática y su empleo en un lenguaje | 2.1–2.4 | `FRSF-intro`, `MIT-L1-ej1`, `CS2500-S23-HW1-3` |
| El cálculo lambda como base de los lenguajes funcionales; sintaxis | 6.4 | `FRSF-guia1-ej1`, `FRSF-guia1-ej3`, `FRSF-mc-12` |
| Abstracción y aplicación funcional | 1.5, 6.4 | `FRSF-rkt01-repaso`, `FRSF-guia1-ej3`, `FRSF-mc-2` |
| Concepto de función de orden superior | 5.1, 6.4 | `FRSF-fos2026-definicion`, `FRSF-mc-6`, `FRSF-parcial-1C2015-ej1.4` |
| Variables libres y ligadas | 6.4 | `FRSF-guia1-ej2`, Ej. 2b de los parciales, `C311-a2-9`–`11` |
| Regla β: reglas y estrategias de reducción | 2.6, 6.5 | `FRSF-lambda-sust`, `FRSF-guia1-ej5`, `FRSF-guia1-ej6`, `FRSF-lambda-resol-2013`, `2014` |
| Forma normal, redex, existencia de forma normal | 6.5 | `FRSF-guia1-ej4`, `FRSF-mc-1`, `4`, `8`, `9`, `FRSF-parcial-2C2022-ej1a`, `b` |
| Estrategias de reducción | 6.1, 6.5 | `FRSF-lambda-estrategias`, `FRSF-mc-3`, `61A-MT1-2.P3`, `61A-H1.1` |
| Grafo de reducción | 6.5 | Material propio (hueco, ver 8) |
| Codificaciones de Church (material extra de la cátedra, fuera de examen) | 6.6–6.7 | `FRSF-lambda-extra`, `CS2500-S23-Lab8-14`–`17`, `MIT-L26-ej7`–`ej11` |

### Unidad 7 — Scheme

| Tema del programa | Sección del curso | Ítems |
|---|---|---|
| Scheme como lenguaje funcional | Caps. 1–2 | `FRSF-rkt01-repaso`, `FRSF-clase2511-formas` |
| Sintaxis y ciclo de evaluación | 1.1, 1.4, 2.6 | `UA-P01-E1`, `FRSF-clase2511-formas`, `HtDP2e-ej-21` |
| Estructura de datos básica | 1.3, 3.1 | `FRSF-carcdr-ej1`–`ej6`, `FRSF-parcial-2C2022-ej1d` |
| Definición de funciones con `lambda` | 1.5 | `FRSF-rkt01-repaso`, `FRSF-ejemplos-perimetro` |
| Funciones como argumento y como resultado | 5.1–5.8 | `FRSF-fos-*`, `FRSF-rkt03-B1`–`B6`, `FRSF-guia2-ej27`, `ej38`, `FRSF-clase2411-*` |
| Recursión de cola | 3.7 | `FRSF-fos-factorial-cola`, `FRSF-fos-fib-cola`, `FRSF-fos-cola-ej`, `FRSF-fos-primerosN`, `FRSF-tailrec` |
| Ejemplos de aplicación con el enfoque funcional | 3.2–3.9, 4.1–4.7, 7–10 | `FRSF-guia2-ej1`–`ej43`, `FRSF-tp3-2C2025-A`, `C`, `FRSF-varios-ej1`–`ej6` |
| Árboles binarios (no figuran en el programa, pero son los parciales de 2015, 2023, 2024 y 2025) | 4.2, 5.4 | `FRSF-rkt01-molde6`, `FRSF-guia2-ej9`–`ej13`, `ej16`, `ej35`, `FRSF-parcial-1C2023-ej3` |

### El formato de los parciales

| Ejercicio del parcial | Qué evalúa | Dónde se practica | Formato de Verificar |
|---|---|---|---|
| Ej. 1 (25 pts) | Opción múltiple sobre cálculo lambda y Scheme | 1.3, 2.6, 5.1, 6.1, 6.4, 6.5 | 3 |
| Ej. 2 (15 pts) | Un término: redex, tabla de libres y ligadas, forma normal con estrategia y reglas | 6.4, 6.5 | 4, 5 |
| Ej. 3 (25 pts) | Una función de orden superior que devuelve otra función (`reduceIz`, `ordenGenerico`, `los-que-cumplen`, `mapeoPares`, `map-condicional`) | 5.3–5.7 | 1, 18 |
| Ej. 4 (35 pts) | Procesar datos en listas o árboles (planilla, torneo, matriz rala, grafo de proceso, biblioteca) | 3.9, 4.1, 4.2, 4.7; proyecto B | 1, 18 |
| TP3 (grupal) | Funciones puras de R5RS sobre listas y una base de registros | 3.2–3.4, 4.1, 5.4 | 1 |

## 10. Próximos pasos

### Para el material FRSF

1. Pedir a la cátedra la **Guía 3** y volver a descargar los dos `.crdownload` que quedan
   (`TP3_Scheme_1C-2026.rkt` y el ZIP de parciales).
2. Pedir a la cátedra permiso para acreditar «basado en material de la cátedra de Paradigmas de
   Programación, UTN FRSF» en los ejercicios derivados de guías y parciales.
3. Agregar un inventario `banco-de-ejercicios/utn-frsf.md` con los ids de este documento. Debe
   tener descripciones propias, sin enunciados y sin nombres de personas.

### Para Verificar

4. Escribir las herramientas de los formatos 4, 5, 6, 16 y 17:
   - un analizador de la notación lambda de la cátedra;
   - un comprobador de pasos β por estrategia y de igualdad salvo renombrado α;
   - un comprobador de trazas de sustitución;
   - un analizador sintáctico que detecte formas prohibidas, recursión y posición de cola.

   Todas se escriben en Scheme y corren en Hoot, como el resto de Verificar. **Hecho de otra
   manera** (capítulo 6, 10/12/2026): el comprobador de pasos β y de igualdad salvo α existe en
   TypeScript (`src/core/predict/alpha.ts` y `beta.ts`, las tablas `; comparar: alfa` y
   `; comparar: beta`); el analizador de la notación de la cátedra es la etapa 9.1 del proyecto
   del capítulo 9, que escribe en Scheme la misma especificación que `beta.ts`.
5. Definir cómo se guardan las claves de opción múltiple en un sitio estático: a la vista para
   autoestudio, o con hash. **Hecho:** las opciones correctas y las respuestas de `escribir` viajan
   en la página codificadas, desplazadas según la fila (`src/core/predict/choices.ts`); los valores
   no viajan.

### Para el texto del curso

6. Redactar las secciones de la sección 8 a partir de MacLennan.
7. Escribir cada enunciado nuevo con otros datos y nombres, y citar «Basado en …» con el id de la
   fuente.
8. Actualizar [l-99.md](l-99.md) si se adopta la fusión de P96 con `FRSF-guia2-ej32` y el uso de
   los datos de `FRSF-guia2-ej41` en P80.

### Decisiones para el autor

**Resueltas el 1/12/2026** (el detalle está en [parte-1.md](parte-1.md), «Decisiones»):

1. **Licencia:** se escribe todo de nuevo, y el sitio queda bajo MIT.
2. **Notación lambda:** la de la cátedra en el texto. En Scheme, listas `(λ x M)` y `(M N)`, con
   traducción de ida y de vuelta. La notación de MacLennan se menciona una vez.
3. **Árbol vacío:** la sección 4.2 muestra `'()` y `'nil`, después la abstracción, y desde ahí la
   notación que convenga.
4. **Semana 6:** el proyecto empieza en la semana 5.
5. **Veintiuno:** va en la Parte II.
6. **SICP:** sus ejercicios se repiten en la Parte III.
7. **Nombres:** cada función se nombra por su resultado (`negado`); las estándar llevan la
   traducción de su nombre (`filtrar`, `plegar`).
8. **Proyecto:** los cuatro (A, B, D y E), cada uno en su capítulo (7 a 10), para elegir.

Las propuestas originales siguen abajo.

1. **Licencia del sitio.**
   - Si se adaptan enunciados de MIT OCW (BY-NC-SA) o de Mumuki (BY-SA), esas páginas llevan su
     licencia.
   - BY-SA y BY-NC-SA no se pueden mezclar en una misma página.
   - La propuesta es escribir todo de nuevo y adaptar solo el proyecto C, si se elige.
2. **Notación de los términos lambda.**
   - Se propone la de la cátedra, con la aplicación siempre entre paréntesis.
   - Falta decidir la representación interna en Scheme y si se muestra la notación de MacLennan
     como alternativa.
3. **Árbol vacío.** Se propone `'()` en todo el curso, como las guías de FRSF y L-99. `'nil`
   aparece solo como ejemplo de cambio de representación.
4. **Semana 6.**
   - La semana tiene 11 ★ propios más el proyecto integrador.
   - Opciones:
     - empezar el proyecto en la semana 5;
     - dejar los ★ de 6.6–6.8 como ejercicios;
     - leer 6.4–6.5 en la segunda semana, como permite [parte-1.md](parte-1.md) para quien siga el
       orden de FRSF.
5. **Veintiuno.** ¿Va en la Parte II, como dice [README.md](README.md), o como proyecto de la Parte
   I? Se propone la Parte II.
6. **Ejercicios de SICP en la Parte I** (1.3, 1.5, 1.6, 1.16, 1.41–1.43, 2.27, 2.29, 2.32, 2.54,
   2.56). Repetirlos en la Parte III o marcarlos allí como «ya resueltos».
7. **Nombres de las funciones de orden superior.**
   - La cátedra usa `mapeo`, `filtro`/`filtrar` y `acumular`; el plan usa `filtrar` y `plegar`.
   - Se propone `filtrar` y `plegar`, mencionando los nombres de la cátedra la primera vez.
8. **Proyecto integrador.**
   - Se recomienda A (rutas en un mapa), con B (base de datos al estilo del Ej. 4) como
     alternativa más cercana al examen.
   - El D (reductor lambda) conviene escribirlo igual como herramienta de Verificar, aunque no sea
     el proyecto de los estudiantes.
