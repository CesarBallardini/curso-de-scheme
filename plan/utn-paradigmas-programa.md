# Programa de Paradigmas de Programación en la UTN (Ingeniería en Sistemas de Información)

Relevamiento de los programas publicados de la asignatura, hecho el 30 de noviembre de 2026, para
ubicar el curso de Scheme frente a la unidad funcional que dicta cada facultad regional.

**Convención.** **[V]** marca un dato verificado: el texto entre comillas se copió del documento
consultado, cuya fuente figura en la sección «Fuentes». **[I]** marca una inferencia o una lectura
propia de esos datos. **[NV]** marca un dato que solo aparece en un fragmento de buscador, en una
página de terceros o en un documento que no se pudo abrir: no está confirmado.

## Resumen

- Los contenidos mínimos oficiales son muy escuetos y **no nombran ningún lenguaje**. La Ordenanza
  1150 (plan 2008) pide «Paradigma Funcional. Cálculo Lambda. Lenguajes de Programación Funcional».
  La Ordenanza 1877 (plan 2023) quita el cálculo lambda y deja «Paradigma Funcional» y «Lenguajes
  de Programación Funcional». **[V]**
- En todos los programas analíticos recientes que se pudieron leer, **el lenguaje de la unidad
  funcional es Haskell**. Así ocurre en FRBA (plan 2008 y plan 2023), en FRC (2010 a 2024) y en
  FRRo (plan 2023). FRC y FRRo usan Hugs/WinHugs y FRBA usa GHCi. **[V]**
- **Scheme solo aparece verificado en la Facultad Regional San Francisco** (Córdoba, no Santa Fe),
  en la planificación 2016 del plan 2008. Allí la unidad funcional usa «SCHEME (dialecto de LISP)» y
  el laboratorio usa Racket. **[V]** En otras facultades Scheme aparece solo en la bibliografía: FRC
  cita el R5RS y a Normark, y FRRo cita a Helo Guzmán. **[V]**
- **FRSF (Santa Fe), la facultad a la que apunta este curso, usa Scheme**: la planificación de cátedra
  2026 (plan 2023, Ord. 1877) dicta POO con Smalltalk (Pharo), lógico con Prolog (SWI-Prolog) y
  funcional con Scheme (DrRacket), con el R5RS y *The Scheme Programming Language* (3.ª ed.) como
  bibliografía obligatoria. El funcional ocupa las **semanas 12 a 16** de un cuatrimestre de 16, y
  empieza por el **cálculo lambda** (Unidad 6) antes que por Scheme (Unidad 7). **[V]** Detalle en
  [FRSF](#frsf-santa-fe-plan-2023-planificacion-2026).
- El programa FRRo de 1995 (plan 1995) habría tenido «Nociones sobre LISP». **[NV]** El PDF figura
  en el buscador, pero el servidor responde 404.
- No se encontró un programa oficial publicado de FRM (Mendoza), FRT (Tucumán) ni FRLP (La Plata). Para FRM hay una página de terceros que dice basarse en el «Programa de cátedra
  UTN FRM (2019)» y nombra Haskell, Prolog y Java. **[NV]**
- **Consecuencia para este curso [I]:** el curso sigue el programa de FRSF (Scheme, R5RS, cálculo
  lambda). Fuera de FRSF y San Francisco predomina Haskell, y los temas que los programas nombran de forma explícita tienen
  sabor Haskell: pattern matching, currificación, aplicación parcial, listas por comprensión,
  inferencia de tipos, tipos polimórficos y definidos por el usuario, evaluación diferida y listas
  infinitas, tuplas. Los recuadros «La misma idea en Haskell / ML» de la Parte I deberían cubrirlos
  todos.

## 1. Contenidos mínimos oficiales

### Plan 2008: Ordenanza CSU N° 1150

La Ordenanza 1150 lleva fecha del 30 de agosto de 2007 y se implementa «en forma integral a partir
del ciclo lectivo 2008». **[V]** La materia lleva el N° de orden 14: «Bloque: Tecnologías Básicas
Área: Programación», «Horas/semana: 4 Horas/Año: 128». **[V]**

> Objetivos:
> - Comprender los fundamentos de los paradigmas de programación básicos que son utilizados por los
>   lenguajes de programación actuales.
> - Conocer el modelo formal o semiformal subyacente de cada paradigma y la forma en que el mismo es
>   incorporado en un lenguaje de programación concreto.
> - Aplicar los diferentes paradigmas en la resolución de problemas.
>
> Contenidos Mínimos:
> - Concepto de Paradigmas de Programación. - Paradigmas Fundamentales. - Paradigma Funcional. -
>   Cálculo Lambda. - Lenguajes de Programación Funcional. - Paradigma Lógico. - Lógica de Predicados
>   de Primer Orden y Formas Restringidas. - Regla Inferencia de Resolución. - Lenguaje de
>   Programación Lógica. - Paradigma Orientado a Objetos. - Conceptos Básicos. - Clasificación, Clase
>   y Objeto. - Método y Mensaje. - Clase Abstracta y Concreta. - Herencia y Tipos de Herencia. -
>   Polimorfismo y Tipos de Polimorfismo en el Modelo de Objetos. - Lenguajes de Programación
>   Orientados a Objetos. - Extensiones al Modelo Básico de Objeto en un Lenguaje Particular.

**[V]** Fuente: texto de la Ordenanza 1150 publicado por FRRo.

En FRLP la materia figura como «Paradigmas de Programación (2° Cuatr.)», con 4 horas semanales en
régimen anual u 8 en régimen cuatrimestral, y correlativas 3-5 (Matemática Discreta, Algoritmos y
Estructuras de Datos). **[V]**

### Plan 2023: Ordenanza CSU N° 1877

La Ordenanza 1877 se firmó en Buenos Aires el 15 de junio de 2022 y aprueba el «Diseño Curricular de
la Carrera Ingeniería en Sistemas de Información - Plan 2023 – para todo el ámbito de la
Universidad». **[V]** La materia conserva el N° de orden 14: 4 horas cátedra semanales, 96 horas
reloj, nivel 2, bloque Tecnologías Básicas, área Desarrollo de Software. **[V]**

> Objetivos
> - Comprender los fundamentos de los paradigmas de programación asociados a lenguajes de
>   programación concretos.
> - Aplicar los diferentes paradigmas en la resolución de problemas. - Adquirir criterios para la
>   selección del paradigma de programación a utilizar en un caso concreto.
>
> Contenidos mínimos
> - Concepto de Paradigmas de Programación. - Paradigma Funcional. - Lenguajes de Programación
>   Funcional. - Paradigma Lógico. - Lenguaje de Programación Lógica. - Paradigma Orientado a
>   Objetos. - Lenguajes de Programación Orientados a Objetos.

**[V]** El mismo texto aparece en los programas plan 2023 de FRBA, FRRo y FRVT (Venado Tuerto).

**Diferencias [I]:**

- El plan 2023 elimina «Cálculo Lambda» y el desglose de lógica y objetos.
- Agrega el objetivo de «Adquirir criterios para la selección del paradigma».
- Quita «Conocer el modelo formal o semiformal subyacente».

Las facultades dictan la materia en un cuatrimestre con 8 horas cátedra semanales, equivalentes a
las 4 anuales del diseño. FRBA, FRC y FRRo lo declaran así. **[V]**

## 2. Programas analíticos por facultad

### FRBA (Buenos Aires): plan 2008 y plan 2023

**Documentos.**

- Programa plan 2008: archivo `ParadigmasdeProgramación_08.doc` del sitio de la cátedra (pdep),
  con «Año de dictado: 2009», código 082026, 8 h semanales y 128 h anuales. **[V]**
- Copia del mismo programa en el sitio de FRBA (`paradigmasdeprogramacion08web.pdf`), con la
  leyenda «Plan 2008». **[V]**
- Programa plan 2023 (`Paradigmas_de_Programacion_23.pdf`, subido en 2023-11 y otra vez en 2025-03).
  **[V]**

**Unidades [V]:**

1. Paradigmas de Programación.
2. Paradigma de Objetos, con Smalltalk.
3. Paradigma Funcional, con Haskell.
4. Paradigma Lógico, con Prolog.

**Unidad 3, texto idéntico en 2008/2009 y en 2023 [V]:**

> Unidad 3: Paradigma Funcional. Concepto de función. La función como bloque de construcción de
> programas. Concepto de programa en el paradigma funcional. Efecto de lado. Concepto de variable.
> Definición de tipo y valor. Definición de funciones. Funciones definidas por ramas. Pattern
> matching. Inferencia de tipos. Funciones recursivas. Prueba por inducción. Manejo de listas. Listas
> por comprensión. Funciones de orden superior. Currificación y aplicación parcial de funciones.
> Evaluación diferida y listas infinitas. Composición de funciones. Sistemas de tipos. Polimorfismo y
> tipos genéricos. Tuplas. Expresiones lambda. Lenguaje asociado: Haskell. Entorno de trabajo,
> definición de programas, uso del intérprete. Notación bidimensional. Módulos. Notación de listas
> [n..m]. Notación de listas por comprensión. Operadores infijos y prefijos. Reglas de precedencia.
> Prelude de Haskell. Funciones incorporadas en el prelude para manejo de listas, de tuplas, de
> funciones de orden superior.

La Unidad 1 ya trae como conceptos transversales: «Declaratividad», «Orden superior: concepto e
implicancias» y «Utilización de las variantes del polimorfismo en los diferentes paradigmas». **[V]**
La versión 2023 dice «Abstracción y popularización» donde la de 2009 dice «Abstracción y
modularización»: es una errata de la copia 2023. **[V]** (la errata) **[I]** (que sea errata)

**Unidad 2, Objetos [V]:** concepto de objeto, mensaje, estado, encapsulamiento, polimorfismo,
clases, herencia, «Efecto de lado y declaratividad en el paradigma de objetos», «Concepto de orden
superior en la programación orientada a objetos», con Smalltalk como lenguaje. **Unidad 4, Lógico
[V]:** unificación, «Inversibilidad», negación, listas, «Pattern Matching», «Predicados de orden
superior», «Functores», con Prolog como lenguaje.

**Bibliografía, plan 2008 (copia FRBA) [V]:**

- Watt, *Programming Languages Concepts and Paradigms* (1990).
- Van Roy y Haridi, *Concepts, Techniques, and Models of Computer Programming* (2003).
- Wirfs-Brock y otros, *Designing Object-Oriented Software* (1990).
- Smalltalk: Liu (2000), Beck (1995), Goldberg y Robson (1989).
- Bird y Wadler, *Introduction to Functional Programming* (Prentice Hall).
- José E. Labra G., *Introducción al lenguaje Haskell* (Universidad de Oviedo, 1998).
- Prolog: Giannesini y otros (1989), Baral y Gelfond (2002), el manual de Arity/Prolog.
- Tutoriales de haskell.org: *Real World Haskell*, *Learn You a Haskell for Great Good!*, *Yet
  Another Haskell Tutorial* (Hal Daumé III) y *A Gentle Introduction to Haskell* (Hudak, Peterson y
  Fasel).

La versión `.doc` de 2009 agrega Ghezzi y Jazayeri, Alonso y Segovia, Shafer y Morales Lozano, y Gamma
y otros (*Design Patterns*). **[V]**

**Bibliografía obligatoria, plan 2023 (cita textual) [V]:**

> Chitta, B. y Gelfond, M. (2002). Logic Programming and Knowledge Representation. · Hal, D. (2017).
> Yet Another Haskell. Ed. Prentice Hall. · Hudak, P. Peterson, J. y Fasel, J. (2019). Haskell's
> semantics. Ed. Prentice Hall. · Lipovača, M. (2018). Learn You a Haskell for Great Good!. · Miller,
> K. (2017). Haskell is not for production and other tale. Ed. Prentice Hall. · O'Sullivan, B., Don
> Stewart y Goerzen, J, (2014). Real World Haskell. · Peyton-Jones, S. (2017). Escape from the ivory
> tower: the Haskell journey. · Van Roy, P. y Haridi, S. (2003). Concepts, Techniques, and Models of
> Computer Programming.

La complementaria incluye a Watt (1990) y a Wirfs-Brock y otros (1990). **[V]**

**Observación [I]:** varias entradas de 2023 no coinciden con obras reales. *Yet Another Haskell
Tutorial* es un tutorial libre de Hal Daumé III, no un libro de Prentice Hall. *Escape from the ivory
tower* es una charla de Peyton Jones. «Haskell is not for production…» no se pudo identificar. Para
citar, conviene usar la lista de 2008.

**Cursada real en FRBA [V]:** las «Pautas básicas para una cursada feliz» de los cursos K2054 (2023)
y K2053 (2025) dicen: «Funcional: Haskell (ghci) · Lógico: Prolog (SWI-Prolog) · Objetos: Wollok».
En la cursada, Wollok reemplaza a Smalltalk. El curso K2053 de 2025 es anual y dedica a funcional
ocho clases, del 4/4 al 6/6/2025, más el parcial del 13/6:

| Clase | Tema |
|---|---|
| I | «Introducción Paradigma Funcional - Variable - Aplicación - Guardas - Tipos» |
| II | «Pattern Matching, Aplicación Parcial, Composición de funciones, Expresiones Lambda, Modelado de información» |
| III | «Data. Múltiples constructores. - Aplicación Parcial, Currificación - Composición» |
| IV | «Recursividad - Orden Superior map, filter, any, all» |
| V | «familia fold - foldl, foldr, $, foldr1» |
| VI | «Repaso Polimorfismo - Evaluación Diferida - Listas infinitas» |
| VII–VIII | Integración y simulación de parcial |

Después siguen lógico (unas cinco clases) y objetos (unas siete clases). Funcional va primero. **[V]**

### FRC (Córdoba): planificaciones 2010 a 2024

**Documentos [V]:**

- Modalidad PPR 2010.
- Modalidad 2013 («Desde 2do Cuatrimestre ciclo lectivo 2013», plan 2008).
- Modalidad 2016.
- Modalidad 2020 (plan 2008, «Contenidos Mínimos, según Diseño Curricular – Ordenanza 1150», 8 h
  semanales, cuatrimestral).
- Planificación 2022.
- Planificación 2024 («Planificación a partir del Ciclo Lectivo 2024», plan 2023, 96 h reloj).

**Unidades 2020 [V]:**

1. Introducción a los Lenguajes y Paradigmas.
2. Paradigma Imperativo, en C; en la práctica, «C/C++ o Python».
3. Orientación a Objetos, con Smalltalk/Pharo.
4. Paradigma Funcional, con Haskell/WinHugs.
5. Paradigma Lógico, con Prolog/Win Prolog.
6. Elementos constitutivos de Lenguajes y Paradigmas.

En 2024 la Unidad 2 pasa a Python. **[V]**

**Unidad 4, texto 2016–2024 [V]:**

> Introducción. Historia. Características. Ventajas/Desventajas. Áreas de Aplicación. Ejemplos de
> implementaciones. Familia de Lenguajes. Conceptos generales: Funciones matemáticas, Sintaxis en el
> paradigma funcional. Abstracción Funcional. Funciones de orden superior. Cálculo Lambda, evaluación
> postergada. Lenguaje Haskell. Introducción. Entorno de Haskell – HUGS. Sintaxis. Comentarios. Tipos
> de datos. Sistemas de inferencia de tipos. Flujo de control. Definición de Funciones. Currificación.
> Reducción de expresiones. Evaluación. Tuplas. Recursividad. Listas: definición, listas por
> comprensión. Tipos definidos por el usuario. Tipos polimórficos. Lenguaje asociado: Haskell Entorno
> asociado: WinHugs

**Variante 2013 [V]:** en 2013 era la Unidad 6 y decía: «Cálculo Lambda, Reglas y estrategias de
reducción. Reducción de expresiones y forma normal» y «Tipos polimórficos. Tipos recursivos». Es el
único programa que nombra de forma explícita las **estrategias de reducción**, es decir, el orden de
evaluación.

**Variante 2010 [V]:** la estructura era otra: OO avanzada en Java, concurrente, distribuida,
«Unidad Nro. 4: Programación Funcional» con «programas en lenguaje Haskell usando entorno Hugs», y
lógica. Haskell está presente en FRC al menos desde 2010.

**Semanas.**

- 2024 [V]: «Carga horaria por unidad»:

  | Unidad | Horas |
  |---|---|
  | U1 | 8 |
  | U2 | 8 |
  | U3 (objetos) | 48 |
  | U4 (funcional) | 28 |
  | U5 (lógico) | 28 |
  | U6 | 8 |

  Funcional recibe 28 de 128 horas cátedra: unas 3,5 semanas de 8 horas. [I]
- 2020 [V]: el cronograma de 15 semanas pone funcional después del primer parcial, desde la semana
  del 04/05/2020. La entrega del «Práctico N° 2» (funcional) es la «Semana del 25/05/2020». Son unas
  3 o 4 semanas. [I]

  | Clase | Tema |
  |---|---|
  | 1 | «Introducción a Haskell. Sintaxis. Tipos de datos, funciones y expresiones. Expresiones If-Then-Else, Case, guardas, definiciones locales» |
  | 2 | «Evaluación de expresiones composición de funciones» |
  | 3 | «Expresiones recursivas. Listas en Haskell, funciones predefinidas. Recorridos recursivos. Listas por comprensión» |
  | 4 | «Tuplas. Tipos definidos por el usuario y tipos polimorfismos» |

**Bibliografía de la unidad funcional, 2020 [V]:** la obligatoria es «Material correspondiente a
esta Unidad elaborado por los docentes de la Cátedra». La complementaria:

- Bird, *Introduction to Functional Programming using Haskell* (2.ª ed., 1997).
- Hudak, Peterson y Fasel, *A Gentle Introduction to Haskell 98* (1999).
- Hudak, *The Haskell School of Expression* (2000).
- Thompson, *Haskell: The Craft of Functional Programming* (1999).
- Labra, *Introducción al lenguaje Haskell* (Oviedo, 1998).
- **Kurt Normark, *Functional Programming in Scheme* (Aalborg, 2003).**
- **Kelsey, Clinger y Rees, *Revised⁵ Report on the Algorithmic Language Scheme* (1998).**
- Barendregt, *The Lambda Calculus* (1984).
- Varela, *Programming Languages* (RPI, 2011).
- Lucas Spigariol, *Paradigma Funcional* (FRBA, 2007).
- Alonso Jiménez, *Programación Declarativa: listas por comprensión* (Sevilla, 2010).

En 2013 figura además Cardelli, *Basic Polymorphic Typechecking*. **[V]** En 2024 la obligatoria
pasa a ser el apunte de la cátedra en el repositorio RIA-UTN (Unidad 4: hdl 20.500.12272/5217). La
optativa incluye a Sebesta (2011), Varela (2011) y Jiménez (2010). **[V]**

### FRRo (Rosario): plan 2023

**Documento:** resolución del Consejo Directivo de FRRo del 21 de diciembre de 2022 (N° 540 según el
OCR del escaneo). Aprueba el programa analítico «para el Segundo Nivel de la carrera Ingeniería en
Sistemas de Información - Plan 2023». **[V]** Datos: 8 horas cátedra semanales, 96 horas reloj, 10 %
no presencial, «Versión 2022 11 27». **[V]**

**Unidades [V]:**

1. Concepto de Paradigmas de Programación.
2. Paradigma Imperativo.
3. Orientación a Objetos, con «Dolphin - Smalltalk».
4. Paradigma Funcional.
5. Paradigma Lógico, con «Prolog. Entorno asociado: Win Prolog».

**Unidad 4 [V]:**

> Paradigma de Programacion Funcional. Introduccion. Historia. Caracteristicas. Ventajas/Desventajas.
> Areas de Aplicacion. Ejemplos de implementaciones. Familia de Lenguajes. Conceptos generales:
> Funciones matematicas, Sintaxis en el paradigma funcional. Abstraccion Funcional. Funciones de
> orden superior. Calculo Lambda, evaluacion postergada. Lenguaje Haskell. Introduccion. Entorno de
> Haskell - HUGS. Sintaxis. Comentarios. Tipos de datos. Sistemas de inferencia de tipos. Flujo de
> control. Definicion de Funciones. Currificacion. Reduccion de expresiones. Evaluacion. Tuplas.
> Recursividad. Listas: definicion, listas por comprension. Tipos definidos por el usuario. Tipos
> polimorficos. Lenguaje asociado: Haskell

El texto sale sin tildes por el OCR del documento. Es palabra por palabra el de FRC 2016–2024, y la
estructura de unidades también coincide con FRC: **las dos cátedras comparten origen**. **[I]**

**Bibliografía obligatoria [V]:** el único texto funcional es «Helo Guzman, J (2000) INTRODUCCION A
LA PROGRAMACION CON SCHEME. Cartago: Editorial Tecnologica de Costa Rica ISBN 9977-66-113-8». El resto
de la lista: Anes, Lalonde (*Descubra Smalltalk*), Pérez (*Programación lógica*), compilados de la
cátedra sobre POO, y como optativa Gabbrielli y Martini (*Programming Languages: Principles and
Paradigms*) y Valloud. **Contradicción [I]:** el lenguaje asociado es Haskell, pero la única
bibliografía funcional es un libro de Scheme. Puede quedar de una versión anterior en Scheme.

**Programa de 1995 [NV]:** el buscador indexa
`frro.utn.edu.ar/plan_estudio_materia/5_2_isi_-_1995_-_paradigmas_de_programacion.pdf` con un
fragmento que menciona «Nociones sobre LISP» y un libro de Lisp en la bibliografía. El enlace
devuelve 404 y no hay copia en archive.org.

### FRSF (Santa Fe): plan 2023, planificación 2026

Planificación de cátedra del ciclo lectivo 2026, provista por la cátedra (copia local, no versionada).
Todo lo de esta sección es **[V]** salvo donde se marca otra cosa.

- **Datos administrativos:** Ord. 1877; 2.° nivel, 2.° cuatrimestre, obligatoria; 8 h cátedra
  semanales (4 en aula y 4 en laboratorio), 96 h reloj en total; 16 semanas. Correlativas para
  cursar: Algoritmos y Estructuras de Datos, y Lógica y Estructuras Discretas (cursadas).
- **Paradigmas:** orientado a objetos, lógico y funcional; «El paradigma imperativo no se trata en
  esta asignatura, ya que se analizó en las asignaturas previas».
- **Unidad 6, Programación Funcional (16 h, 4 de resolución de problemas):** «Desarrollo del
  concepto de función matemática y su empleo en un lenguaje de programación. El Cálculo Lambda como
  base de lenguajes funcionales. Sintaxis. Abstracción y aplicación funcional. Concepto de funciones
  de orden superior. Variables libres y ligadas. Regla Beta: Reglas y estrategias de reducción.
  Formal Normal. Redex. Existencia de forma normal. Estrategias de reducción. Grafo de reducción.»
- **Unidad 7, Scheme (24 h: 8 de formación experimental, 16 de resolución de problemas):** «Scheme
  como lenguaje funcional. Sintaxis de Scheme y ciclo de evaluación. Estructura de datos básica de
  Scheme. Definición de funciones lambda en Scheme. Expresiones de orden superior: funciones como
  argumento y resultado de la evaluación de funciones. Recursión de cola. Resolución de ejemplos de
  aplicación empleando el enfoque funcional.»
- **Resultados de aprendizaje del funcional:** «RA N° 5: Formula la solución a un problema sencillo
  empleando el Paradigma de Programación Funcional (PF)» y «RA N° 6: Desarrolla software empleando
  un lenguaje de programación que implementa el Paradigma de PF para resolver problemas sencillos».
- **Metodología:** tres guías de ejercicios por paradigma: «la 1ra se focaliza en los aspectos
  conceptuales del paradigma con independencia de un lenguaje de programación»; la 2.ª trae
  «problemas simples y básicos para introducir al alumno en el uso del lenguaje»; la 3.ª, «problemas
  un poco más complejos». En el laboratorio se resuelve una parte de cada guía; el resto queda para
  el estudio fuera de clase, con clases de consulta.
- **Cronograma:** objetos en las semanas 1–6 (parcial 1 en la 8), lógico en las 7–11, **funcional en
  las 12–16**. El parcial 2 (lógico y funcional) es en la semana 16 y el trabajo práctico 3 (grupal,
  en máquina) en la 15. Recuperatorio en la 18.
- **Entornos:** Pharo Smalltalk, SWI-Prolog, DrRacket (Scheme).
- **Bibliografía obligatoria de Scheme:** Dybvig, *The Scheme Programming Language*, 3.ª ed. (MIT
  Press, 2003), y el *Revised⁵ Report on the Algorithmic Language Scheme* (Kelsey, Clinger y Rees,
  1998). **Optativa:** SICP (2.ª ed.), MacLennan, *Functional Programming: Practice and Theory* (1990),
  la documentación de Racket.

**Lectura [I]:**

- El funcional tiene **5 semanas de clase** (12 a 16), con unas 30 h reloj presenciales, y la última
  semana comparte el parcial con el lógico.
- El orden del programa va de la teoría al lenguaje: cálculo lambda (Unidad 6) y después Scheme
  (Unidad 7). La «Regla Beta», las estrategias de reducción, la existencia de forma normal y el
  **grafo de reducción** son contenidos explícitos.
- La bibliografía coincide con las fuentes del curso: R5RS, TSPL (la 3.ª edición es la de R5RS; la
  4.ª, de 2009, sigue R6RS), SICP y MacLennan.
- No figuran evaluación diferida, listas infinitas ni prueba por inducción: el capítulo 6 de la
  Parte I los cubre por los otros programas de UTN.

### FR San Francisco (provincia de Córdoba): plan 2008, planificación 2016

No es Santa Fe (FRSF), pero es el único programa con Scheme que se encontró. **[V]**

**Documento:** «Planificación ciclo lectivo 2016», plan 2008, 2.° nivel, 8 horas, cuatrimestral,
16 semanas. **[V]**

**Objetivo funcional [V]:**

> En lo referente al paradigma funcional, el alumno deberá: a) Manejar los principios básicos del
> cálculo lambda b) Comprender el diseño funcional de programas y que el problema a tratar es
> caracterizarlo como una función entre conjuntos a ser definida. Para el logro de tales conceptos
> se eligió el lenguaje SCHEME (dialecto de LISP) que soporta el paradigma. c) Capacidad para
> utilizar los conceptos para el diseño de programas sencillos.

**Unidades [V]:**

1. Introducción.
2. Paradigma funcional.
3. El cálculo lambda.
4. Paradigma lógico, con Turbo/Visual Prolog.
5. Orientado a objetos, con Java.
6. Ciclo de desarrollo TOO.

**Unidad 2 [V]:**

> Lenguajes Funcionales. - Estructura de los lenguajes funcionales y su importancia. - Especificación
> de algoritmos funcionales. - Identificadores - Especificación con condiciones - Especificación
> funcional operacional. - Sub expresiones, condicional, recursividad, clases de recursividad,
> notación. - Funciones, problemas y diseño modular.

Los contenidos procedimentales de la Unidad 2 son «Análisis dimensional de fórmulas. - Desarrollo del
diseño. - Programación en Scheme». Los actitudinales incluyen: «Entender el concepto de "orden
superior", que autoriza a realizar abstracciones sobre funciones». **[V]**

**Unidad 3 [V]:**

> Introducción. - Reglas del cálculo lambda. - Igualdad en cálculos lambda puros. - Variables libres
> y acotadas. - Sustitución. - Axiomas y reglas de igualdad beta. - Reducciones (redex) - Introducción.
> - Reglas de cálculo. - Forma normal.

Incluye la «Aplicación y transferencia del cálculo lambda a la programación en Scheme». **[V]**

**Horas y laboratorio [V]:**

| Unidad | Horas | Semanas |
|---|---|---|
| U1 | 8 | |
| U2 (funcional) | 24 | 3 |
| U3 (cálculo lambda) | 20 | 3 |
| U4 (lógico) | 28 | |
| U5 (objetos) | 32 | |
| U6 | 4 | |

Funcional y lambda suman 44 horas, unas 6 de 16 semanas. **[I]** El laboratorio: «Implementación de
programas en Java, Visual Prolog y Racket». **[V]**

**Bibliografía [V]:** ningún libro específico de Scheme. La lista obligatoria incluye a Vidart y
Tasistro, *Programación lógica y funcional* (EBAI, 1988), Louden y Sethi. En soporte digital figura
«Drraket [en línea]. [Guía de ayuda en línea sobre este lenguaje de programación sucesor del PC
Scheme]. Disponible en: racket-lang.org [Consulta 14 Marzo 2016]».

### Otras facultades

- **FRVT (Venado Tuerto), plan 2023 [V]:** la ficha publicada solo reproduce objetivos y contenidos
  mínimos de la Ordenanza 1877, encabezada por el título intermedio «Analista Desarrollador
  Universitario de Sistemas de Información». No tiene programa analítico.
- **FRLP (La Plata) [V]:** solo se encontró la grilla del plan (Ord. 1150): 2.° cuatrimestre, 8 h,
  correlativas 3-5. No hay programa analítico publicado.
- **FRM (Mendoza) [NV]:** no se encontró programa oficial. Un sitio de estudio de terceros
  (`jbarrancogit.github.io/paradigmas-dashboard`) dice basarse en el «Programa de cátedra UTN FRM
  (2019)». Nombra Haskell (pattern matching, recursión, funciones de orden superior, currificación,
  evaluación perezosa, cálculo lambda, tipos de datos), Prolog y Java. Cita a Ruiz y Jiménez
  (*Razonando con Haskell*), Bird, Julián y Alpuente (*Programación lógica*) y Schildt (*Java 7*).
- **FRT (Tucumán) [NV]:** no se encontró programa. Un resumen de buscador menciona una guía de
  trabajos prácticos de 2021 con Haskell 98, que no se pudo localizar.

## 3. Temas de la unidad funcional por facultad

Columnas:

- **Ord. 1150** y **Ord. 1877**: contenidos mínimos oficiales.
- **FRBA**: programa 2009 = 2023.
- **FRBA-c**: cursada K2053 de 2025.
- **FRC**: 2016–2024 (con 2013 entre paréntesis).
- **FRRo**: plan 2023.
- **FRSFco**: San Francisco, 2016.
- **FRSF**: Santa Fe, planificación 2026.

«Sí» indica que el tema figura con ese nombre o con uno equivalente citado. «—» indica que no figura.
Todas las celdas «Sí» son **[V]**.

| Tema | Ord. 1150 | Ord. 1877 | FRBA | FRBA-c | FRC | FRRo | FRSFco | FRSF |
|---|---|---|---|---|---|---|---|---|
| Transparencia referencial (nombrada) | — | — | — | — | — | — | — | — |
| Funciones puras / funciones matemáticas | — | — | «Concepto de función» | — | «Funciones matemáticas» | «Funciones matematicas» | «función entre conjuntos» | «concepto de función matemática» |
| Efecto de lado (colateral) | — | — | Sí | — | — | — | — | — |
| Concepto de variable | — | — | Sí | Sí | — | — | — | — |
| Recursividad | — | — | «Funciones recursivas» | Sí | Sí | Sí | «clases de recursividad» | «Recursión de cola» |
| Prueba por inducción | — | — | Sí | — | — | — | — | — |
| Listas | — | — | «Manejo de listas» | Sí | «Listas: definición» | Sí | — | «Estructura de datos básica de Scheme» |
| Listas por comprensión | — | — | Sí | — | Sí | Sí | — | — |
| Pattern matching | — | — | Sí | Sí | — (2020: «Case, guardas» en el cronograma) | — | — | — |
| Funciones por ramas / guardas | — | — | «definidas por ramas» | «Guardas» | (2020, cronograma) | — | «Especificación con condiciones» | — |
| Funciones de orden superior | — | — | Sí | Sí («map, filter», «fold») | Sí | Sí | Sí («orden superior») | Sí (también en el cálculo lambda) |
| Currificación | — | — | Sí | Sí | Sí | Sí | — | — |
| Aplicación parcial | — | — | Sí | Sí | — | — | — | — |
| Composición de funciones | — | — | Sí | Sí | (2020, cronograma) | — | — | — |
| Evaluación diferida / perezosa | — | — | «Evaluación diferida» | Sí | «evaluación postergada» | Sí | — | — |
| Estructuras (listas) infinitas | — | — | Sí | Sí | — | — | — | — |
| Orden de evaluación / reducción | — | — | — | — | «Reducción de expresiones. Evaluación» (2013: «Reglas y estrategias de reducción… forma normal») | «Reduccion de expresiones» | «Reducciones (redex)… Forma normal» | «Reglas y estrategias de reducción. Forma Normal. Redex. Existencia de forma normal… Grafo de reducción»; «ciclo de evaluación» |
| Cálculo lambda | Sí | — | — | — | Sí | Sí | Sí (unidad propia) | Sí (unidad propia, antes de Scheme) |
| Expresiones lambda (en el lenguaje) | — | — | Sí | Sí | — | — | — | «funciones lambda en Scheme» |
| Tipos e inferencia de tipos | — | — | «Inferencia de tipos», «Sistemas de tipos» | «Tipos» | «Sistemas de inferencia de tipos» | Sí | — | — |
| Polimorfismo | — | — | «Polimorfismo y tipos genéricos» | Sí | «Tipos polimórficos» | Sí | — | — |
| Tipos definidos por el usuario | — | — | — | «Data. Múltiples constructores» | Sí (2013: + «Tipos recursivos») | Sí | — | — |
| Tuplas | — | — | Sí | — | Sí | Sí | — | — |
| Abstracción funcional / diseño modular | — | — | «Módulos» | — | «Abstracción Funcional» | Sí | «diseño modular» | «Abstracción y aplicación funcional» (cálculo lambda) |
| Lenguaje | (ninguno) | (ninguno) | Haskell | Haskell (ghci) | Haskell (Hugs/WinHugs) | Haskell (Hugs) | Scheme / Racket | Scheme (R5RS) / DrRacket |

**Lectura [I]:**

- Ningún programa nombra «transparencia referencial» ni «funciones puras». FRBA es el único que trae
  el par «Efecto de lado / Concepto de variable», que es el modo en que esa cátedra presenta la idea.
- Las «estructuras infinitas» solo aparecen en FRBA.
- El «orden de evaluación» aparece como «reducción de expresiones» en FRC y FRRo, y como reducciones
  y forma normal del cálculo lambda en San Francisco y en Santa Fe (que suma el grafo de reducción).
- El núcleo común a todos los programas Haskell: orden superior, currificación, recursividad, listas,
  listas por comprensión, tipos e inferencia, polimorfismo, tuplas, evaluación diferida.

## 4. Lenguaje de la unidad funcional por facultad y fecha

| Facultad | Fecha del documento | Plan | Lenguaje funcional | Otros paradigmas | Estado |
|---|---|---|---|---|---|
| FRRo | 1995 | 1995 | Lisp («Nociones sobre LISP») | Prolog | [NV] (404) |
| FRBA | 2009 (programa plan 2008) | 2008 | Haskell | Smalltalk, Prolog | [V] |
| FRBA | 2023 / 2025 (programa plan 2023) | 2023 | Haskell | Smalltalk, Prolog | [V] |
| FRBA | cursadas 2023 y 2025 | 2023 | Haskell (ghci) | Wollok, SWI-Prolog | [V] |
| FRC | 2010 | 2008 | Haskell (Hugs) | Java, Prolog | [V] |
| FRC | 2013, 2016, 2020, 2022 | 2008 | Haskell (HUGS/WinHugs) | Smalltalk (Squeak, luego Pharo), Prolog | [V] |
| FRC | 2024 | 2023 | Haskell (WinHugs) | Python, Smalltalk/Pharo, WinProlog | [V] |
| FR San Francisco | 2016 | 2008 | **Scheme** (laboratorio en **Racket**) | Java, Turbo/Visual Prolog | [V] |
| FRRo | 2022-12 (vigente desde 2023) | 2023 | Haskell (HUGS); bibliografía de **Scheme** | Dolphin Smalltalk, Win Prolog | [V] |
| FRM | 2019 (según terceros) | 2008 | Haskell | Java, Prolog | [NV] |
| **FRSF** | 2026 | 2023 | **Scheme** (DrRacket; R5RS y TSPL 3.ª ed.) | Smalltalk (Pharo), SWI-Prolog | [V] |
| FRT, FRLP, FRVT | — | — | sin programa analítico hallado | — | — |

## 5. Bibliografía funcional citada en los programas

**Haskell y funcional en general:**

- Bird y Wadler, *Introduction to Functional Programming*, Prentice Hall; el programa le pone 1998
  (FRBA 2008).
- Bird, *Introduction to Functional Programming using Haskell*, 2.ª ed., 1997 (FRC 2013–2020).
- Hudak, Peterson y Fasel, *A Gentle Introduction to Haskell (98)* (FRBA 2008, FRC).
- Hudak, *The Haskell School of Expression*, 2000 (FRC).
- Thompson, *Haskell: The Craft of Functional Programming* (FRC).
- Lipovača, *Learn You a Haskell for Great Good!* (FRBA 2008 y 2023).
- O'Sullivan, Stewart y Goerzen, *Real World Haskell* (FRBA 2008 y 2023).
- Daumé III, *Yet Another Haskell Tutorial* (FRBA 2008 y 2023).
- Labra, *Introducción al lenguaje Haskell*, Oviedo, 1998 (FRBA 2008, FRC).
- Spigariol, *Paradigma Funcional*, apunte FRBA, 2007/2008 (FRC 2020).
- Alonso Jiménez, *Programación Declarativa: listas por comprensión*, Sevilla, 2010 (FRC 2020, 2024).
- Cardelli, *Basic Polymorphic Typechecking* (FRC 2013).
- Ruiz y Jiménez, *Razonando con Haskell* (FRM según terceros, [NV]).

**Scheme y Lisp:**

- Kelsey, Clinger y Rees, *R5RS*, 1998 (FRC 2013–2022).
- Normark, *Functional Programming in Scheme*, Aalborg, 2003 (FRC 2013–2022).
- Helo Guzmán, *Introducción a la programación con Scheme*, Editorial Tecnológica de Costa Rica,
  2000 (FRRo 2023).
- DrRacket, documentación en línea (FR San Francisco 2016).

**Teoría y lenguajes:**

- Barendregt, *The Lambda Calculus* (FRC).
- Vidart y Tasistro, *Programación lógica y funcional*, EBAI, 1988 (FRC, FR San Francisco).
- Van Roy y Haridi, *CTM* (FRBA).
- Watt, *Programming Languages Concepts and Paradigms* (FRBA).
- Varela, *Programming Languages*, RPI, 2011 (FRC).
- Sebesta, *Concepts of Programming Languages* (FRC 2024).
- Louden; Sethi (FR San Francisco).
- Gabbrielli y Martini (FRRo 2023).

## Fuentes

Todas se consultaron el 30 de noviembre de 2026.

- Ordenanza CSU 1150 (plan 2008), texto completo publicado por FRRo:
  <https://www.frro.utn.edu.ar/repositorio/departamentos/sistemas/archivos/plan2008.pdf>
- Plan vigente Ord. 1150, grilla de FRLP:
  <https://www.frlp.utn.edu.ar/sites/default/files/ing_sistemas_1150.pdf>
- Ordenanza CSU 1877 (plan 2023), copia de FRVT: <https://frvt.utn.edu.ar/wp-content/uploads/2024/07/1877.pdf>
  (copia de FRBA: <https://www.frba.utn.edu.ar/wp-content/uploads/2023/09/1877.pdf>)
- FRBA, programa plan 2008 (año de dictado 2009):
  <https://pdep-utn.github.io/viejogooglesite/programa/ParadigmasdeProgramación_08.doc>
- FRBA, programa plan 2008 (copia institucional):
  <https://www.frba.utn.edu.ar/wp-content/uploads/2022/02/paradigmasdeprogramacion08web.pdf>
- FRBA, programa plan 2023:
  <https://www.frba.utn.edu.ar/wp-content/uploads/2023/11/Paradigmas_de_Programacion_23.pdf> y
  <https://frba.utn.edu.ar/wp-content/uploads/2025/03/Paradigmas-de-Programacion_23.pdf>
- FRBA, pautas y cronograma del curso K2053 (2025):
  <https://docs.google.com/document/d/1v4DUkazDN38KaujUNmKBZCf3WjJCTCASi9MHq_l6cNM/export?format=txt>
- FRBA, pautas y cronograma del curso K2054 (2023):
  <https://docs.google.com/document/d/1ZPaQ2aQ8Ycc1Bot-XIr80d6tLAi7343676Wcrlp__LI/export?format=txt>
- FRC, modalidad 2010:
  <https://www.institucional.frc.utn.edu.ar/sistemas/Download/ModalidadesAcademicas/2010/Modalidad_PPR_2010.pdf>
- FRC, modalidad 2013: <https://www.institucional.frc.utn.edu.ar/sistemas/noticias/ACA/Modalidades/2013/ppr_2013.pdf>
- FRC, modalidad 2016:
  <https://www.institucional.frc.utn.edu.ar/sistemas/noticias/ACA/Modalidades/2016/E76_ppr_2016.pdf>
- FRC, modalidad 2020:
  <https://www.institucional.frc.utn.edu.ar/sistemas/noticias/ACA/Modalidades/2020/F2E_ppr_2020.pdf>
- FRC, planificación 2022:
  <https://www.institucional.frc.utn.edu.ar/sistemas/noticias/ACA/Modalidades/2022/A60_ppr.pdf>
- FRC, planificación 2024 (plan 2023):
  <https://www.institucional.frc.utn.edu.ar/sistemas/noticias/ACA/Modalidades/2024/80A_2024_-_ppr_-_planificacion_paradigmas_de_programacion_-_con_marca.pdf>
- FRRo, resolución CD y programa analítico plan 2023 (diciembre de 2022):
  <https://www.frro.utn.edu.ar/ordenanzas/archivo/9106/>
- FRRo, programa 1995 (indexado, hoy 404) [NV]:
  <https://www.frro.utn.edu.ar/plan_estudio_materia/5_2_isi_-_1995_-_paradigmas_de_programacion.pdf>
- FR San Francisco, planificación 2016:
  <http://sac.sanfrancisco.utn.edu.ar/documentos/archivos/planificaciones/ing_en_sistemas/segundo_nivel/Paradigmas_de_Programacion.pdf>
- FRVT, ficha plan 2023:
  <https://frvt.utn.edu.ar/wp-content/uploads/analiticos/sistemas-informacion/PARADIGMAS%20DE%20PROGRAMACION.pdf>
- FRM, sitio de estudio de terceros [NV]: <https://jbarrancogit.github.io/paradigmas-dashboard/>
- FRSF, planificación de cátedra del 2.° cuatrimestre de 2026, provista por la cátedra. No está
  publicada en línea; la copia local queda fuera del repositorio, en `libros/`.
